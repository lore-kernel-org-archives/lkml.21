Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797469073;
	b=Q5f15xB5AJK7w295l42Wyxke7Le49IrB3WFb4h2fAGre6DZUU9+yAdKl2RHCmq5cmGCS
	 SeCSqxpRIg69XV415ZHOpKmxDuY2hJ6W/PcRLMaq/6zqFj0Nq4O7b8aRGodnwD5CNvVGD
	 TVEQC5ZGsXAIiaLvLBcMN6la9ZUejGlBbVxFYrW4L00WWj3/bYsnFDdYB1V3p6V+iVeE3
	 6FztiyjoGVbLvPN/3W+T7Eyg+tC+2zDisVM9m19hZzTsmYlpmWxst73VhMc7f/rPWi4ix
	 NBESIZ+D/iRovwxLUVM8RNNTepE/nWlgtbHwgk59Yc8m686mknd0e0gc32uuX5nPCRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469073;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hxbsw7Va3H4grPGE+PIBAExZFeqa8PReew8BkhGJAUc=;
	b=VtMvquwCJRpgvNIZ0xEo17wUWssi7x9pzYCL8MZMZY0fmNBxzzUc1/1u5Yu0aSPFAFwn
	 E2aUqi54DEIluh8RhOYoTxuoaUDal4BfZ1+0Wvv/+Ybk3mOrZ4W/8AMLY30fpNAd7LCHN
	 W/46WGhyvdLPwczmCV5tRr7CjX6ttOYDA372F2uWxg9JkuJ+ttrAQaunndMZ4FbqWdeG7
	 kiuWK2oTnx4ID8FMAt0NnS+jq/9Yaf4JVBN7bYkk4az2woP2aJvKMGA7jc/73+s4VapzV
	 bY4iEYvMJV2VjpubzHUO2VPTfZz4EysPDg63nDQia09OhAaGiYS6/mxmZKXlATmsaZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MegUeIQV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229EE606A320;
	Thu, 17 Dec 2026 00:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MegUeIQV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797469073;
	b=hlqFIaMfjTenszR2hs3QvMu0H+ex/lbWwddQg1UTOFw+bBgQSGyYJtkyQQESEtZpj82B
	 Jjl063pLpoaDotOl7+S+KBxs3mVuGaHp9tMBHkC1e3X82nxkYGQaectIGOjxghhECSie0
	 L4TMA7rvfk3+4GgBDnLIeecvmJj61ZnuLeGhJQ2LgDM2b5MsGHY3uYBV20FJKl28dqK7L
	 X1KdoI5/UakGZ8iagaRH0iB/wpfbcHp6cdWWnK2viRgxcC6nWXqmCpY/wjDwVNpD62Wwk
	 BlhlvXGOxPB4sfXxGXzD9+0z0iABql6Twbgw2/cl2E1PIw1mEn6rhrhKKL4sg8W70cw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797469073;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hxbsw7Va3H4grPGE+PIBAExZFeqa8PReew8BkhGJAUc=;
	b=NR6KV+VvhM81d9IVKaezM4PchYeQQzRK6Q/oDsei5Uuex+non3tQVqN09dML+7CiN8YH
	 u0UB/9EKySbfn2VU2Gz0ziiFaPooVc6RbWcWJjNwZcYMbt1rQwMTuNIgHgbzPY3jsYs19
	 QfGSLTROrgCQ93dBU1feb5D+D3pKpNxYwpCkrsC0WbYjAVHD/sFy2t6+gfWECJ5WQSyUd
	 vUqDMiSaEYLlkLwhCCAP4tydFWpiyTf2s6Nn8AXgkZIPxRJRVsGywUO/BCY7ys1CYZiJ5
	 TQa63aXJhVOIi/7Zq6rJC8M/cYqbuxRr7jtcF2/vYEUrjhGsz8XTJvlK4Yjumi1P48g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 644B51F00936;
	Thu, 17 Dec 2026 00:57:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797469072;
	bh=hxbsw7Va3H4grPGE+PIBAExZFeqa8PReew8BkhGJAUc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MegUeIQVtPfYkyQzhUJ+oKz9H5mRTIaRXi62VsoruBlPpYQOjDPqoJH/3iEtzk0M5
	 6ulRewwhQCs6/wJeoIzADstGX2dp1K9QfJzD5Ofo8ZJ6QaaB8wiSSKgl7YMMw66uni
	 AmrvFbTWvVS5kI4TUIIt/Zo3tS3zBdfkRe6UsKF/OBHrHFmrCRoMmdEC/j+wuU88RM
	 Jmz9JPCWuWwZ0VgeA1Y1DexGkROD7f43Y6Gxba+BEfCFAqtoI9Df0VkIBbkRRyZL9X
	 iDEuE0z4pFaVxdR8mXLf8cfOQTHorC6b5fQpNm6BubbjgMMUJ7SM8sYb9zsQb86voC
	 QfN/E0ifbptTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BA89D549B1;
	Thu, 17 Dec 2026 00:57:51 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Thu, 17 Dec 2026 01:57:47 +0100
Subject: [PATCH RFC] spmi: pmic-arb: Clear stale unmapped arbiter IRQs
 before enabling APID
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
Message-Id: <20261217-b4-spmi-pmic-arb-clear-stale-v1-1-b8a2b01e0b4b@ixit.cz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ7CMAyF4atUnrGUpChFrEgcgBUxOMGAUWkru
 1SVqt6dAMMb/jd8CxirsMG+WkB5EpO+K+E3FeQHdXdGuZaG4EL0wTeYtmjDS7AsI2nC3DIp2kg
 tY137uHNMMTYOCjEo32T+8Wc4HQ9w+Z/2Tk/O4xeGdf0AMGO59IUAAAA=
X-Change-ID: 20261217-b4-spmi-pmic-arb-clear-stale-331680ea6670
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5005; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=OtMWGu0b+N4M0RD+OwswYdHKiw75aAdkUn/vputUKjA=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrIzOPIpoijDcgpbZe4EeSd1aXkiGEh3/LPESjg
 B+CbbPYJveJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCayMzjwAKCRBgAj/E00kg
 csMoD/9qBpdueZipGLvrYPfhWdIrbhqprW03e+n1D6KuSRRKQ9uKIJhlAb+iov6w/Ez46EKQjC9
 w4nOmsg2PwKagjijlAH10e9jW3KURY6ozB2lj6HvmoczN65Xx6lRF0uUTh+Y3xE1KGfwrZCngRr
 0I8AGnYD0pu/Ntukw7ZSdH8ihs2pkoIoVGVJvKBt1LZYnO8su83P1qgOkJQHmdzRuGqphvxpaa7
 wyL1ZFsK20fZO934uH18zExYuYLsatx0VfPvv6EEvVTuytVIKAxXxPrG7LaLasGnLD+jax77EhE
 mfotAaWcTPlDu5LKXPoDV36HaZgEf/0uq8S70kqZFtkyKmt2cBQFTiRNcD/8X2h4MSLAC2KY4X5
 TD8mXOQmWwmmknUku19RsTTMmANbwWLIlHzqEfLoXIKqXjkE9j3lyBFyjLKfWl/BKNwYwvapHf1
 +buAC4mIh+2yTcpMASOBH503JQCEKWP+tmAHni86QFle16aYa3h9uP3TvJeXvdOvisg3TVQhF8Y
 XexXSDQknXi4rw/k5BsfSh+taBAJDuxpwQbd5rD20m8yODRRkHZBFpkIB8UdPB8UDrbqxPGJC7t
 dsmOx2XSG+KQEgQT1SEjTNnzDK2UZF1LOGu9ISvQAT/RY5AmHnI7LePKG1DRRq3YB6HkQkZoMV9
 +ll0z1yE27MzD6Q==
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
for those stale unmapped bits, triggering cleanup_irq() and
handle_bad_irq() (bad_chained_irq).

Clear the activated IRQ bit and any stale unmapped IRQ_STATUS bits for
the APID in qpnpint_irq_domain_activate(), and clear any remaining
unmapped IRQ_STATUS bits before setting ACC_ENABLE on the 0 -> 1
transition in qpnpint_irq_unmask(). Only bits with no mapping in
bus->domain are cleared, leaving mapped IRQs untouched and preserving
the cleanup_irq() behavior introduced by commit b6c176172119 ("spmi:
pmic-arb: do not ack and clear peripheral interrupts in cleanup_irq").

Signed-off-by: David Heidelberg <david@ixit.cz>
---
Found due PMI8998 fuel-gauge BATT_SOC lines msoc-low, msoc-high, and
msoc-full being unused at the point, after driver got initialized:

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
---
 drivers/spmi/spmi-pmic-arb.c | 37 +++++++++++++++++++++++++++++++++++--
 1 file changed, 35 insertions(+), 2 deletions(-)

diff --git a/drivers/spmi/spmi-pmic-arb.c b/drivers/spmi/spmi-pmic-arb.c
index 78b63fdae5b14..8a6c65b68a4c6 100644
--- a/drivers/spmi/spmi-pmic-arb.c
+++ b/drivers/spmi/spmi-pmic-arb.c
@@ -842,27 +842,58 @@ static void qpnpint_irq_ack(struct irq_data *d)
 static void qpnpint_irq_mask(struct irq_data *d)
 {
 	u8 irq = hwirq_to_irq(d->hwirq);
 	u8 data = BIT(irq);
 
 	qpnpint_spmi_write(d, QPNPINT_REG_EN_CLR, &data, 1);
 }
 
+static void qpnpint_clear_unmapped_irqs(struct spmi_pmic_arb_bus *bus, u16 apid)
+{
+	struct spmi_pmic_arb *pmic_arb = bus->pmic_arb;
+	const struct pmic_arb_ver_ops *ver_ops = pmic_arb->ver_ops;
+	u8 sid = (bus->apid_data[apid].ppid >> 8) & 0x1F;
+	u8 per = bus->apid_data[apid].ppid & 0xFF;
+	u32 status, id, clear = 0;
+
+	status = readl_relaxed(ver_ops->irq_status(bus, apid)) & 0xFF;
+	while (status) {
+		id = (ffs(status) - 1) & FIELD_MAX(HWIRQ_IRQID_MASK);
+		status &= ~BIT(id);
+		if (!irq_find_mapping(bus->domain,
+				      spec_to_hwirq(sid, per, id, apid)))
+			clear |= BIT(id);
+	}
+
+	if (clear)
+		writel_relaxed(clear, ver_ops->irq_clear(bus, apid));
+}
+
 static void qpnpint_irq_unmask(struct irq_data *d)
 {
 	struct spmi_pmic_arb_bus *bus = irq_data_get_irq_chip_data(d);
 	struct spmi_pmic_arb *pmic_arb = bus->pmic_arb;
 	const struct pmic_arb_ver_ops *ver_ops = pmic_arb->ver_ops;
 	u8 irq = hwirq_to_irq(d->hwirq);
 	u16 apid = hwirq_to_apid(d->hwirq);
+	unsigned long flags;
 	u8 buf[2];
 
-	writel_relaxed(SPMI_PIC_ACC_ENABLE_BIT,
-			ver_ops->acc_enable(bus, apid));
+	if (!(readl_relaxed(ver_ops->acc_enable(bus, apid)) &
+	      SPMI_PIC_ACC_ENABLE_BIT)) {
+		raw_spin_lock_irqsave(&bus->lock, flags);
+		if (!(readl_relaxed(ver_ops->acc_enable(bus, apid)) &
+		      SPMI_PIC_ACC_ENABLE_BIT)) {
+			qpnpint_clear_unmapped_irqs(bus, apid);
+			writel_relaxed(SPMI_PIC_ACC_ENABLE_BIT,
+				       ver_ops->acc_enable(bus, apid));
+		}
+		raw_spin_unlock_irqrestore(&bus->lock, flags);
+	}
 
 	qpnpint_spmi_read(d, QPNPINT_REG_EN_SET, &buf[0], 1);
 	if (!(buf[0] & BIT(irq))) {
 		/*
 		 * Since the interrupt is currently disabled, write to both the
 		 * LATCHED_CLR and EN_SET registers so that a spurious interrupt
 		 * cannot be triggered when the interrupt is enabled
 		 */
@@ -951,16 +982,18 @@ static int qpnpint_irq_domain_activate(struct irq_domain *domain,
 			sid, periph, irq, pmic_arb->ee,
 			bus->apid_data[apid].irq_ee);
 		return -ENODEV;
 	}
 
 	buf = BIT(irq);
 	qpnpint_spmi_write(d, QPNPINT_REG_EN_CLR, &buf, 1);
 	qpnpint_spmi_write(d, QPNPINT_REG_LATCHED_CLR, &buf, 1);
+	writel_relaxed(buf, pmic_arb->ver_ops->irq_clear(bus, apid));
+	qpnpint_clear_unmapped_irqs(bus, apid);
 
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


