Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116524;
	b=vx5c6fkpIjSCHwuRbzhxSu+Usj/AgWG05SKswGZVLVVCWIKDN50cpbuBlkOxjy9jwkUC
	 Xi4siKLh/s+kAFOom5zdQHWqYaTCh9/I1aMmmbfEwfIyVxj/WnkFiKetd9GwIl0ACrhFT
	 mclABcSTuc0hUYYNsueCf2l/x9QA+39//XcyVWMUM/RZSDgj0JGnkWMyf/Dyhnog8G61m
	 3+8aAs5IvCcFWeh2earhy3eiJBj7xJj3GjHSlV5/8UeoFyrYj46V2/c+fOBRuUTJdA6st
	 eXn25UILOUBjIG9lc8xNoU3meX+NwkflcIVyZwzImZCvUsh/yKG7F26DyeMC0uv5Buw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116524;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=VPS3DZHD9GEGjr4AlaVFFJmp1qNC0FWFQFHep4WjC9I=;
	b=gX/+ogZ5OUn2Ys5AG9md/TQGeb4bnod8lME/9E+vV7JP0fkbd4vVemoJk7eGMEgYjc7T
	 ugkYJIzEsW+yq6PUyLpIpWN8X+nilquf0MblVK0LFRUmg41Rtv99f4+y8SWMNbSovyFaA
	 YPsStLsK/clK4ZCKGV14tuJXQu7pxKJiLMmsgJMI8uTOFbO6v3S3Sv8YuPe72bAvsQ64Z
	 uPLw1Vi/bTNXwBCyU9mK7MpTAJba+JX3zkx6YiEkXESB+Sh8vA6aSu3IuvDYitNvS96AX
	 55aIXzbaekFnQTJQMSn/7jpZMNZxJ3x7Ioum1GB9LRWQE85W0fJG5p6/tJpNp5O1L/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jdeRi44e;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="Ka0FhK+/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A61E606A32D;
	Tue,  1 Dec 2026 09:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A61E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jdeRi44e;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Ka0FhK+/
Date: Tue, 01 Dec 2026 09:15:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796116520;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VPS3DZHD9GEGjr4AlaVFFJmp1qNC0FWFQFHep4WjC9I=;
	b=jdeRi44eOe40AmTCf44Fo1PWgJnV88A0dNJ5DI9tx40XbvneEtzboJUkC+JZReBPf+LgwC
	/swU0TeRfE0U/wLbKer+CZ704KXAezp8+Pg2I7L48Xi7h+NWYm2gaHeEkAaDSm84BOMCMH
	1aOGWEhm2m5GDfqEs9caJRjQ2veMu/P/XYlMSWEz3xOl1gFpUIc54tuG7PA/eaczBiP+Dv
	XuIdv1LV2r7rt45LOjsv3QmaXDwpnBV9vnL+CCyt1McAEYdH1seJD4s2UtwPsT+u0nqvHV
	g2bWfOz84hBhm7HYb61PSfICiTIsSAKC6csnalFUE+CATRAip5xdvXZe32jJLQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796116520;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VPS3DZHD9GEGjr4AlaVFFJmp1qNC0FWFQFHep4WjC9I=;
	b=Ka0FhK+/zRBd8N4u56S9ykESHufVRxcuKtagidgQnuOoM4xw0VqiSRQDjlPABOeENZIWLo
	vvD0skrz5ATsalAg==
From: "tip-bot2 for Troy Mitchell" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/riscv-aplic: Use handle_edge_irq() for
 edge-triggered MSI sources
Cc: Thomas Gleixner <tglx@kernel.org>, Troy Mitchell <troy.mitchell@linux.dev>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261112-aplic-affinity-fix-v3-1-943d25cfbfad@linux.dev>
References: <20261112-aplic-affinity-fix-v3-1-943d25cfbfad@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179611651815.1190409.15272477046559691201.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     89d715966357491fe6bbc7be6c71d420492664b5
Gitweb:        https://git.kernel.org/tip/89d715966357491fe6bbc7be6c71d420492=
664b5
Author:        Troy Mitchell <troy.mitchell@linux.dev>
AuthorDate:    Thu, 12 Nov 2026 08:14:42=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 10:10:44 +01:00

irqchip/riscv-aplic: Use handle_edge_irq() for edge-triggered MSI sources

In MSI mode, all APLIC interrupts are handled by handle_fasteoi_irq().
For an edge-triggered source the APLIC forwards each edge as an MSI and
keeps no state after that, so an edge which the CPU side drops is lost.
After an affinity change, the next MSI can arrive on the new CPU while
the previous one is still being handled on the old CPU, and
handle_fasteoi_irq() then drops it.

The fasteoi flow also never calls irq_ack(), which is where IMSIC applies
an affinity change that was deferred while a previous vector move was in
flight. Such a change stays pending, and later affinity changes of the
interrupt only update the pending mask.

Use handle_edge_irq() for edge-triggered sources. It acknowledges the
interrupt before invoking the handler. If the interrupt is still in
progress on the previous target CPU, it either waits for it to complete
or marks it pending so that the handler runs again.

Fixes: ca8df97fe679 ("irqchip/riscv-aplic: Add support for MSI-mode")
Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.dev>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261112-aplic-affinity-fix-v3-1-943d25cfbfad@=
linux.dev
---
 drivers/irqchip/irq-riscv-aplic-msi.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/irqchip/irq-riscv-aplic-msi.c b/drivers/irqchip/irq-risc=
v-aplic-msi.c
index fb8d183..5aa9607 100644
--- a/drivers/irqchip/irq-riscv-aplic-msi.c
+++ b/drivers/irqchip/irq-riscv-aplic-msi.c
@@ -69,6 +69,21 @@ static int aplic_msi_irq_set_type(struct irq_data *d, unsi=
gned int type)
=20
 	if (rc)
 		return rc;
+
+	/*
+	 * Edge-triggered sources are fire and forget, so they must be
+	 * acknowledged before the handler runs. The edge flow handler also
+	 * replays an interrupt which arrives while the previous one is
+	 * still being handled on another CPU after an affinity change.
+	 */
+	if (type & IRQ_TYPE_EDGE_BOTH) {
+		irq_set_chip_handler_name_locked(d, irq_data_get_irq_chip(d),
+						 handle_edge_irq, "edge");
+	} else {
+		irq_set_chip_handler_name_locked(d, irq_data_get_irq_chip(d),
+						 handle_fasteoi_irq, "fasteoi");
+	}
+
 	/*
 	 * Updating sourcecfg register for level-triggered interrupts
 	 * requires interrupt retriggering when APLIC is in MSI mode.
