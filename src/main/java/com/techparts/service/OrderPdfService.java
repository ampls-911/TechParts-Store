package com.techparts.service;

import com.lowagie.text.*;
import com.lowagie.text.Font;
import com.lowagie.text.Rectangle;
import com.lowagie.text.pdf.*;
import com.lowagie.text.pdf.draw.LineSeparator;
import com.techparts.entity.Order;
import com.techparts.entity.OrderItem;
import org.springframework.stereotype.Service;

import java.awt.*;
import java.io.ByteArrayOutputStream;
import java.time.format.DateTimeFormatter;

@Service
public class OrderPdfService {

    private static final Color PRIMARY   = new Color(79, 70, 229);   // indigo-600
    private static final Color DARK      = new Color(15, 23, 42);
    private static final Color MUTED     = new Color(100, 116, 139);
    private static final Color LIGHT_BG  = new Color(241, 245, 249);
    private static final Color WHITE     = Color.WHITE;

    private static final Font FONT_TITLE   = new Font(Font.HELVETICA, 22, Font.BOLD,   PRIMARY);
    private static final Font FONT_SECTION = new Font(Font.HELVETICA, 11, Font.BOLD,   DARK);
    private static final Font FONT_BODY     = new Font(Font.HELVETICA, 10, Font.NORMAL, DARK);
    private static final Font FONT_MUTED    = new Font(Font.HELVETICA,  9, Font.NORMAL, MUTED);
    private static final Font FONT_TH       = new Font(Font.HELVETICA, 10, Font.BOLD,   WHITE);
    private static final Font FONT_TOTAL    = new Font(Font.HELVETICA, 12, Font.BOLD,   PRIMARY);

    private static final DateTimeFormatter DATE_FMT =
            DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    public byte[] generateOrderPdf(Order order) {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();

        Document doc = new Document(PageSize.A4, 50, 50, 50, 50);
        PdfWriter writer = PdfWriter.getInstance(doc, baos);
        doc.open();

        addHeader(doc, writer);
        addOrderMeta(doc, order);
        addDivider(doc);
        addShippingAndStatus(doc, order);
        addDivider(doc);
        addItemsTable(doc, order);
        addTotalSection(doc, order);
        addFooter(doc);

        doc.close();
        return baos.toByteArray();
    }

    // ── Header ────────────────────────────────────────────────────────────────

    private void addHeader(Document doc, PdfWriter writer) {
        // Coloured top bar
        PdfContentByte cb = writer.getDirectContent();
        cb.setColorFill(PRIMARY);
        cb.rectangle(50, PageSize.A4.getHeight() - 80, PageSize.A4.getWidth() - 100, 40);
        cb.fill();

        // Logo text on the bar
        try {
            cb.beginText();
            cb.setFontAndSize(BaseFont.createFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, false), 16);
            cb.setColorFill(WHITE);
            cb.setTextMatrix(56, PageSize.A4.getHeight() - 62);
            cb.showText("TechParts Store");
            cb.endText();

            cb.beginText();
            cb.setFontAndSize(BaseFont.createFont(BaseFont.HELVETICA, BaseFont.CP1252, false), 9);
            cb.setColorFill(new Color(199, 210, 254));
            cb.setTextMatrix(56, PageSize.A4.getHeight() - 75);
            cb.showText("support@techparts.tn  |  +216 71 000 000  |  Avenue Habib Bourguiba, Tunis");
            cb.endText();

            // "ORDER RECEIPT" on the right
            cb.beginText();
            cb.setFontAndSize(BaseFont.createFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, false), 14);
            cb.setColorFill(WHITE);
            cb.setTextMatrix(PageSize.A4.getWidth() - 190, PageSize.A4.getHeight() - 62);
            cb.showText("ORDER RECEIPT");
            cb.endText();
        } catch (Exception ignored) {}

        doc.add(new Paragraph(" "));
        doc.add(new Paragraph(" "));
    }

    // ── Order meta (ID + date) ─────────────────────────────────────────────────

    private void addOrderMeta(Document doc, Order order) {
        PdfPTable meta = new PdfPTable(2);
        meta.setWidthPercentage(100);
        meta.setSpacingBefore(10);

        String orderId = order.getId();
        String shortId = orderId.length() > 8 ? orderId.substring(orderId.length() - 8).toUpperCase() : orderId.toUpperCase();

        PdfPCell left = new PdfPCell();
        left.setBorder(Rectangle.NO_BORDER);
        left.addElement(new Phrase("Order #" + shortId, FONT_TITLE));
        left.addElement(new Phrase("Full ID: " + orderId, FONT_MUTED));
        meta.addCell(left);

        PdfPCell right = new PdfPCell();
        right.setBorder(Rectangle.NO_BORDER);
        right.setHorizontalAlignment(Element.ALIGN_RIGHT);
        String dateStr = order.getOrderDate() != null
                ? order.getOrderDate().format(DATE_FMT)
                : "—";
        right.addElement(new Phrase("Date: " + dateStr, FONT_BODY));
        right.addElement(new Phrase("Status: " + order.getStatus(), FONT_SECTION));
        meta.addCell(right);

        doc.add(meta);
    }

    // ── Shipping + Status row ─────────────────────────────────────────────────

    private void addShippingAndStatus(Document doc, Order order) {
        PdfPTable info = new PdfPTable(2);
        info.setWidthPercentage(100);
        info.setSpacingBefore(6);

        // Customer info
        PdfPCell custCell = new PdfPCell();
        custCell.setBorder(Rectangle.NO_BORDER);
        custCell.setBackgroundColor(LIGHT_BG);
        custCell.setPadding(10);
        custCell.addElement(new Phrase("CUSTOMER", new Font(Font.HELVETICA, 8, Font.BOLD, MUTED)));
        custCell.addElement(new Phrase(
                order.getCustomerFirstName() + " " + order.getCustomerLastName(),
                FONT_SECTION));
        custCell.addElement(new Phrase(order.getCustomerEmail(), FONT_MUTED));
        info.addCell(custCell);

        // Shipping address
        PdfPCell addrCell = new PdfPCell();
        addrCell.setBorder(Rectangle.NO_BORDER);
        addrCell.setBackgroundColor(LIGHT_BG);
        addrCell.setPadding(10);
        addrCell.addElement(new Phrase("SHIPPING ADDRESS", new Font(Font.HELVETICA, 8, Font.BOLD, MUTED)));
        addrCell.addElement(new Phrase(order.getShippingAddress(), FONT_BODY));
        info.addCell(addrCell);

        doc.add(info);
    }

    // ── Items table ───────────────────────────────────────────────────────────

    private void addItemsTable(Document doc, Order order) {
        doc.add(new Paragraph("Items Ordered", FONT_SECTION));
        doc.add(new Paragraph(" "));

        PdfPTable table = new PdfPTable(new float[]{5, 1, 2, 2});
        table.setWidthPercentage(100);
        table.setSpacingBefore(4);

        // Header row
        for (String heading : new String[]{"Product", "Qty", "Unit Price", "Subtotal"}) {
            PdfPCell th = new PdfPCell(new Phrase(heading, FONT_TH));
            th.setBackgroundColor(PRIMARY);
            th.setPadding(8);
            th.setBorder(Rectangle.NO_BORDER);
            th.setHorizontalAlignment(heading.equals("Product") ? Element.ALIGN_LEFT : Element.ALIGN_RIGHT);
            table.addCell(th);
        }

        // Data rows
        boolean shade = false;
        for (OrderItem item : order.getItems()) {
            Color rowBg = shade ? LIGHT_BG : WHITE;

            PdfPCell nameCell = new PdfPCell();
            nameCell.setBorder(Rectangle.NO_BORDER);
            nameCell.setBackgroundColor(rowBg);
            nameCell.setPadding(7);
            nameCell.addElement(new Phrase(item.getProductName(), FONT_BODY));
            if (item.getProductBrand() != null) {
                nameCell.addElement(new Phrase(item.getProductBrand(), FONT_MUTED));
            }
            table.addCell(nameCell);

            table.addCell(styledCell(String.valueOf(item.getQuantity()), FONT_BODY, rowBg, Element.ALIGN_RIGHT));
            table.addCell(styledCell(formatDt(item.getPriceAtPurchase()), FONT_BODY, rowBg, Element.ALIGN_RIGHT));
            table.addCell(styledCell(formatDt(item.getLineTotal()), FONT_BODY, rowBg, Element.ALIGN_RIGHT));

            shade = !shade;
        }

        doc.add(table);
    }

    // ── Total section ─────────────────────────────────────────────────────────

    private void addTotalSection(Document doc, Order order) {
        doc.add(new Paragraph(" "));

        PdfPTable totals = new PdfPTable(new float[]{7, 3});
        totals.setWidthPercentage(100);

        // Subtotal
        totals.addCell(borderlessRight("Subtotal", FONT_BODY));
        totals.addCell(borderlessRight(formatDt(order.getTotalPrice()), FONT_BODY));

        // Shipping
        boolean freeShipping = order.getTotalPrice() != null &&
                order.getTotalPrice().compareTo(new java.math.BigDecimal("150")) >= 0;
        totals.addCell(borderlessRight("Shipping", FONT_BODY));
        totals.addCell(borderlessRight(freeShipping ? "Gratuite" : "7.000 DT", FONT_BODY));

        // Separator
        PdfPCell sep = new PdfPCell();
        sep.setColspan(2);
        sep.setBorderWidthTop(1);
        sep.setBorderColorTop(LIGHT_BG);
        sep.setBorderWidthBottom(0);
        sep.setBorderWidthLeft(0);
        sep.setBorderWidthRight(0);
        sep.setFixedHeight(2);
        totals.addCell(sep);

        // Grand total
        java.math.BigDecimal grandTotal = freeShipping
                ? order.getTotalPrice()
                : order.getTotalPrice().add(new java.math.BigDecimal("7"));

        totals.addCell(borderlessRight("TOTAL", FONT_TOTAL));
        totals.addCell(borderlessRight(formatDt(grandTotal), FONT_TOTAL));

        doc.add(totals);
    }

    // ── Footer ────────────────────────────────────────────────────────────────

    private void addFooter(Document doc) {
        doc.add(new Paragraph(" "));
        addDivider(doc);
        Paragraph footer = new Paragraph(
                "Thank you for shopping at TechParts Store!\n" +
                "For any questions regarding your order, contact us at support@techparts.tn",
                FONT_MUTED);
        footer.setAlignment(Element.ALIGN_CENTER);
        footer.setSpacingBefore(6);
        doc.add(footer);
    }

    // ── Helpers ───────────────────────────────────────────────────────────────

    private void addDivider(Document doc) {
        try {
            LineSeparator line = new LineSeparator(1, 100, LIGHT_BG, Element.ALIGN_CENTER, -2);
            doc.add(new Chunk(line));
            doc.add(new Paragraph(" "));
        } catch (Exception ignored) {}
    }

    private PdfPCell styledCell(String text, Font font, Color bg, int align) {
        PdfPCell cell = new PdfPCell(new Phrase(text, font));
        cell.setBorder(Rectangle.NO_BORDER);
        cell.setBackgroundColor(bg);
        cell.setPadding(7);
        cell.setHorizontalAlignment(align);
        return cell;
    }

    private PdfPCell borderlessRight(String text, Font font) {
        PdfPCell cell = new PdfPCell(new Phrase(text, font));
        cell.setBorder(Rectangle.NO_BORDER);
        cell.setHorizontalAlignment(Element.ALIGN_RIGHT);
        cell.setPaddingBottom(5);
        return cell;
    }

    private String formatDt(java.math.BigDecimal amount) {
        if (amount == null) return "0.000 DT";
        return String.format("%,.3f DT", amount);
    }
}
