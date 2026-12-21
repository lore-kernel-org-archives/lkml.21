Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797860671;
	b=vM4Q46NJ+pzqj+ZPt49yGgek8lEObYsHAdQIKWrqs5Zmk1WHvNRs8JizTq49FuT2ez3Y
	 ELFg6aDJPw2bPpN3j/meqAZtnhEJm7FXh9RdwavO7xQTQO9x5KCeMhA854Nt5Dkeb6rp4
	 //HNYlFWeiYRURFAZr0zEeoOq2WiGbjxCZExD8PrXMK3ghsxmRDDH41MKh8Q8iLTb4gZt
	 Qxbt+axjxMbfuy0uPvHqV6miO5aKQ0OLCZsqkBurrUEmO7WXn+YNsOWMd/Fc8GApeVhPR
	 d0xaP3Rs6cIzg5di9akQ5hA1JwDRJH7kgW64dyEWdFCd4rQ2c1AUV3+xAVV9fRbC1wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860671;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TDCqZpibkDocJG0ng/i+MrpvRmnSgIY4VGrBF4pYM44=;
	b=Kvy7Hjla7UvKaI/c6oHN1SrtkGXktPsZX6xJyywoM2sY8oP9IaqMJjZgXlybn6rcVGWI
	 kVpExEzFagXstDDqfddJvq8a7LnLWSi136jSya2WuhVfP4OB8xHbqbUmRGXdh9UvA7hJT
	 w8g43ml92MAudvGKRKOZ5MSLroviAIlOSmK/hmM6o5okafTr8vQD23OIsPdTy1qOywn7V
	 2TePRVfq2BM0TdfiQAOd7ce9e71JPPNJ9eim118FNRQmSOib6aTCwXrm5wzHu6Pe1s5lG
	 2n8jhqbEMPSpRXLKzS2XoezAD5ppM0qV/+LVjnE+K45ZYu1Lm/A953t1NZ+u6sxpshA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZiWcOLO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085A5606A339;
	Mon, 21 Dec 2026 13:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZiWcOLO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797860670;
	b=KYRO5OgHCpE26gwBgDc045bvM5UK5CtrFdl7Hlnt0i11GKyjoWy+EY70gAQj62KgpWve
	 nYT+chccx5cpWDXpmoevwlAMKoOzvoW6R2u1tq+VDaKp1Zofiejx2Rn03iG3qKHk+MMnp
	 C/7qbtyzLWYjFxF9EPyTBS19kylkyB4gzH3XCQ1yiluMLeMavsh+IfIeN5Z6GtY1L/vH1
	 fmV/A78hEdfXa3fbn00I7Ts6AVXbcQwCEuW6Pz+tTZG/cxfEb/L/HRjL3y4hSX0nXjHq5
	 Kqdh/ejhQsuzOiiGR/Pzj31rNLWC4oeN4GITP89yCMY6Xk5nCR/wFrO+A1EMlReVxHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797860670;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TDCqZpibkDocJG0ng/i+MrpvRmnSgIY4VGrBF4pYM44=;
	b=gWk7p45rol1lMxW+SID8Zdfh6Shwf5x1LTIaP+w+P2GCcrsw0SgNZo98g10ZhmGNwFuN
	 kjr/H8LgJLlXbsuq93jTkZncXyrmsWDyHxTXPGAMW13EOcXIqAMRN4XD8ttBGlo2lghjh
	 bturJbwokP3K/p9JE3hLATkRFa8klz0/91td1NzHCQe2BjDm/PIm+eWB0GmwWOzTEXAGf
	 urnDuFLTucLhOqtE+1aKrpSFWiUJk8eTdBzEqyN75mlVoAmVrRVbEK1jsfzFDSwTWllBh
	 KeZ6o3i7QVMx1ylIUQzrh8velDYZbJTt4/iVKbP/E4tDxr8d3+BQS4jPoNba2xmr2VQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 034DB1F000DE;
	Mon, 21 Dec 2026 13:44:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860670;
	bh=TDCqZpibkDocJG0ng/i+MrpvRmnSgIY4VGrBF4pYM44=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=NZiWcOLOpFA7uRC6sjYqJPHwycaqN+qOs3RNm3MbPRob4zrrBP7cbj6I9qyBnlh2y
	 nAH69k3H1MSAEagqBm2yW4uS3FujcIzMx4NV/+AIvCzvNkmYMlkFGJEK13kp5KT9ar
	 p1gqj57FYC2iezMpCJSp8bgl01cvWInyyuxgwV455DWUKD215NuGvfNgBSppNxtUxq
	 peUBkfOWNBGbvaqlgWbov/kYW/+iRGdn7WGe8BNc5P61o5HrazasR6uq+2qcebEEbg
	 iFzr1NZ/LN9aIF79agPawo6rho5Hk0fdus+CTJwFzJRcDf6Ch7ZqI4Q53HTPlBIhEy
	 1U/fVsrVksnKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 54FFC5628D;
	Mon, 21 Dec 2026 13:44:29 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 21 Dec 2026 14:44:19 +0100
Subject: [PATCH v2] spmi: pmic-arb: Clear stale unmapped arbiter IRQs on
 IRQ activation
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-b4-spmi-pmic-arb-clear-stale-v2-1-0cc23cf43848@ixit.cz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ6CMBBFr0K6dkynkEJceQ/Doq2jjEEgbSUo6
 d0teAEXf/GSn/dWEcgzBXEqVuFp5sDjkEEdCuE6M9wJ+JpZKKk0KqzBVhCmJ0OeA+MtuJ6MhxB
 NT1CWqBtJRutaiqyYPN142fWX9sfhZR/k4ubcHh2HOPr33p9x+/2ZmhEQbGOUlUjSVvbMC8ej+
 4g2pfQFLPGyRtgAAAA=
X-Change-ID: 20261217-b4-spmi-pmic-arb-clear-stale-331680ea6670
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5618; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=RJ725VlZqlz/7y0JQ9OJPJVsEziErFpyfHgARqyIYGU=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrKS088Mjoy49q842MBnz/4FkPBQ8QRVwxtfoMP
 +7bKO10RK2JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCayktPAAKCRBgAj/E00kg
 cs8VD/wLUJKfdIzlg8bXJxu+aMwOUJg5anN4JXRCmo58qSIJStz1nzl1dRd8xJecVasBUHqK0GV
 pcSF9pzLtAck1xcOUQvBCRsOpT9B68dqnxKqGNTY/MMAgM555gyyrOTWeNuNizvdZaD7xD1lAOw
 LKrwjqf1ZZR+xSZaHEEexGjknx2iRBDosPdY/RfUwRCDsKKE1IHGj4q2yWAW3ofc2F7xWWCILiJ
 tiB+ZYkb9R0AlVHYaaKunfGCdTKb7mt+ZgZblC0MFFAPYJcg4z6d+p72DvC/mxYoca4ywQ96uZv
 jJmT9NREAXkgiMTxgdK920kJQsYXaqXAoYBiidAIygwRdvn5PWLqA+cFEgCbnMMGz2Nez2maJ3P
 yOf8mNP53BHqEPxJTFtkBdqS6VwYyia7nQsZUAl8Y1g+AHyO1cWSUSspm5nB6CZUVhv5vlrCBdx
 u79ZFQgWmqq2N628tOM7s/msvsKDPoDGUfT7t9zKQSj4lczMEcacOGql51S6SUgeMNypyIFZC9N
 ErctuzzROv4RhQDz4q1KxZlvmB0pvactvSmokQnZbsYfGOBM+aiEU/5wioLsZNt1vTyIJpPddN4
 IIsvd0LLx+whLwbTYtklK4pwzkfhSY80Glp8rO5xkrTll9YGhIYmONRXrvNkoBQ4gJENhbc3vfX
 TDTyzkj2je17gHA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The SPMI PMIC arbiter enables interrupt accumulation (ACC_ENABLE) per
peripheral (APID) rather than per individual IRQ line, while IRQ_STATUS
holds 8 latched interrupt bits independently of the PMIC peripheral's
own LATCHED_STS register.

Because qpnpint_irq_domain_activate() only clears the requested bit in
the PMIC and never clears the arbiter's IRQ_STATUS, unmasking any IRQ on
that APID sets ACC_ENABLE and immediately raises the parent chained IRQ
for any stale unmapped bits, triggering cleanup_irq() and a
bad_chained_irq dump at boot. For example, on PMI8998 with unused
fuel-gauge BATT_SOC lines (msoc-low, msoc-high, msoc-full):

spmi spmi-0: cleanup_irq apid=219 sid=0x2 per=0x40 irq=4
spmi spmi-0: cleanup_irq apid=219 sid=0x2 per=0x40 irq=6
spmi spmi-0: cleanup_irq apid=219 sid=0x2 per=0x40 irq=7
irq 84, desc: 00000000b5e0b9ef, depth: 0, count: 0, unhandled: 0
 ->handle_irq():  0000000026ba2ac1, pmic_arb_chained_irq+0x0/0x2ec
 ->irq_data.chip(): 000000006692380f, qcom_pdc_gic_chip+0x0/0x118
 ->action(): 00000000f3da14a0
 ->action->handler(): 0000000049e7e57f, bad_chained_irq+0x0/0x4c
     IRQ_LEVEL set
    IRQ_NOPROBE set
  IRQ_NOREQUEST set
 IRQ_NOTHREAD set

In qpnpint_irq_domain_activate(), clear the arbiter's IRQ_STATUS bit for
the IRQ being activated (dropping any edge latched before request_irq())
together with any stale unmapped IRQ_STATUS bits for the same APID in a
single IRQ_CLEAR write. Other mapped IRQs on the APID are left untouched,
preserving the cleanup_irq() behavior introduced by commit b6c176172119
("spmi: pmic-arb: do not ack and clear peripheral interrupts in cleanup_irq").

Signed-off-by: David Heidelberg <david@ixit.cz>
---
Question: I'm using the SID GENMASK(12, 8), which is more or less V8
PPID_MASK, but since it's only for reading, I assume I don't have to do
any acrobatics about (11, 8) x (12, 8) bits in v8?

Thanks!
---
Changes in v2:
- Drop qpnpint_irq_unmask() clearing and locking; clear in activate() only.
  (Abel)
- Rename helper to pmic_arb_clear_stale_irqs() next to cleanup_irq().
  (Abel)
- Drop redundant FIELD_MAX() mask (Abel); use for_each_set_bit().
- Fold activating IRQ bit into a single IRQ_CLEAR write. (Abel)
- Clarify commit message and include boot log. (Abel)
- Lower case hex.
- Link to v1: https://patch.msgid.link/20261217-b4-spmi-pmic-arb-clear-stale-v1-1-b8a2b01e0b4b@ixit.cz

To: Abel Vesa <abelvesa@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 drivers/spmi/spmi-pmic-arb.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/spmi/spmi-pmic-arb.c b/drivers/spmi/spmi-pmic-arb.c
index 78b63fdae5b14..c0d38c01b5899 100644
--- a/drivers/spmi/spmi-pmic-arb.c
+++ b/drivers/spmi/spmi-pmic-arb.c
@@ -101,16 +101,19 @@ enum pmic_arb_channel {
 #define PMIC_ARB_MAX_PERIPHS_V8		8192
 #define PMIC_ARB_TIMEOUT_US		1000
 #define PMIC_ARB_MAX_TRANS_BYTES	(8)
 
 #define PMIC_ARB_APID_MASK		0xFF
 #define PMIC_ARB_PPID_MASK		GENMASK(11, 0)
 #define PMIC_ARB_V8_PPID_MASK		GENMASK(12, 0)
 
+#define PMIC_ARB_PPID_SID_MASK		GENMASK(12, 8)
+#define PMIC_ARB_PPID_PER_MASK		GENMASK(7, 0)
+
 /* interrupt enable bit */
 #define SPMI_PIC_ACC_ENABLE_BIT		BIT(0)
 
 #define HWIRQ_SID_MASK	GENMASK(28, 24)
 #define HWIRQ_PID_MASK	GENMASK(23, 16)
 #define HWIRQ_IRQID_MASK	GENMASK(15, 13)
 #define HWIRQ_APID_MASK	GENMASK(12, 0)
 
@@ -721,16 +724,40 @@ static void cleanup_irq(struct spmi_pmic_arb_bus *bus, u16 apid, int id)
 	u8 per = ppid & 0xFF;
 	u8 irq_mask = BIT(id);
 
 	dev_err_ratelimited(&bus->spmic->dev, "%s apid=%d sid=0x%x per=0x%x irq=%d\n",
 			    __func__, apid, sid, per, id);
 	writel_relaxed(irq_mask, pmic_arb->ver_ops->irq_clear(bus, apid));
 }
 
+static void pmic_arb_clear_stale_irqs(struct spmi_pmic_arb_bus *bus, u16 apid,
+				      u32 clear)
+{
+	struct spmi_pmic_arb *pmic_arb = bus->pmic_arb;
+	const struct pmic_arb_ver_ops *ver_ops = pmic_arb->ver_ops;
+	u16 ppid = bus->apid_data[apid].ppid;
+	u8 sid = FIELD_GET(PMIC_ARB_PPID_SID_MASK, ppid);
+	u8 per = FIELD_GET(PMIC_ARB_PPID_PER_MASK, ppid);
+	unsigned long status;
+	unsigned long id;
+
+	status = readl_relaxed(ver_ops->irq_status(bus, apid))
+		   & PMIC_ARB_PPID_PER_MASK;
+	status &= ~clear;
+	for_each_set_bit(id, &status, BITS_PER_BYTE) {
+		if (!irq_find_mapping(bus->domain,
+				      spec_to_hwirq(sid, per, id, apid)))
+			clear |= BIT(id);
+	}
+
+	if (clear)
+		writel_relaxed(clear, ver_ops->irq_clear(bus, apid));
+}
+
 static int periph_interrupt(struct spmi_pmic_arb_bus *bus, u16 apid)
 {
 	struct spmi_pmic_arb *pmic_arb = bus->pmic_arb;
 	unsigned int irq;
 	u32 status, id;
 	int handled = 0;
 	u8 sid = (bus->apid_data[apid].ppid >> 8) & 0x1F;
 	u8 per = bus->apid_data[apid].ppid & 0xFF;
@@ -951,16 +978,17 @@ static int qpnpint_irq_domain_activate(struct irq_domain *domain,
 			sid, periph, irq, pmic_arb->ee,
 			bus->apid_data[apid].irq_ee);
 		return -ENODEV;
 	}
 
 	buf = BIT(irq);
 	qpnpint_spmi_write(d, QPNPINT_REG_EN_CLR, &buf, 1);
 	qpnpint_spmi_write(d, QPNPINT_REG_LATCHED_CLR, &buf, 1);
+	pmic_arb_clear_stale_irqs(bus, apid, buf);
 
 	return 0;
 }
 
 static struct irq_chip pmic_arb_irqchip = {
 	.name		= "pmic_arb",
 	.irq_ack	= qpnpint_irq_ack,
 	.irq_mask	= qpnpint_irq_mask,

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261217-b4-spmi-pmic-arb-clear-stale-331680ea6670

Best regards,
--  
David Heidelberg <david@ixit.cz>


