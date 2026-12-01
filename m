Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116520;
	b=b1HZAj7ipZtPZ/FTyad+J+mdWPtpIhR39RNgldiAot8yVB8NuhyfR6v1PzlYx+HWxaiI
	 obSjFFis+4Ra6VmM/W4ZaNwvWwtsk40PKtxgDhQtQ+HVHZvWVoNHjAVmHYIqz3a7KxYKJ
	 sFSEYNLHv6lrrx7A1GXCYE+O38YovKzk4vPRNAOb5gGYoaFM8/2RaXHqL1GSLMQNtTWtj
	 mJB5f72Nph5Noc32DBNiFRH8fcR6/iL0hWdXwck2tZNeq1gWzQox5nbaLPt/N8ZXEsnft
	 UGRJspKVN5nV/b8XJYjohz+iJwGQ9hgFJqm7K3AVelgXDz1nqmUUdc8ldYZyesnUFDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116520;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=v+vmyk13+eKq6yooiR5xi63RGg3BOb7MMAPsaQNW5Lc=;
	b=ytXWEMQiniUdiSB7lAaRqntjappu6j494sTAQGhd2emfjvYuhNAG9pFyT+SMaaEVsEq4
	 6XPYMnvY4o5vpsmJXOxxe0TOXRBpNMyDUILxby4a1kNfTTeE9dNSrcbfkfd7N/4cFRvPu
	 7ILpryTp79K/GShh1EybM0zt79TXJ8/VWFkduglMY5Uho6WBMb1MfjYw9m/J7tLZGODwy
	 iQXlTdis6yyV9gNa1PGwIYXts/BtbVF7s+clIzG+LCjpKvynYdjMaYNnDvNtGGM+HnnEr
	 lOmtEo/meZFV7Io9OEkus0EHEhEYDgPQ5D4NXAOzSTP4VzXUllix+mHwQUyleoEr0sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=AM8NWL01;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Ga+Gt05d;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE631606A33C;
	Tue,  1 Dec 2026 09:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE631606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=AM8NWL01;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Ga+Gt05d
Date: Tue, 01 Dec 2026 09:15:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796116518;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v+vmyk13+eKq6yooiR5xi63RGg3BOb7MMAPsaQNW5Lc=;
	b=AM8NWL019wWAD0N1IEcFvJ5zjS9FVoO66tEie15wjEKjp4DNrNhroWnDIllFwsfR8kQZgN
	byehZZhPGLlRxO7e4KwHGH1DDEBMAa0q+jkB8/RlYqQgWGNozX0AMYcvGwe4bFqS93c9GU
	mdQKt1biLx9igZox0HzCdDh4xTlWCfrSRqrVBMQBweG4O8Q0PP92RLQn9nwDg6t1vcuPe/
	JTd2mXMsUWk9GFWApVTyGWq+fc/BeRzOMIsgRvxk8vqOVmUtFJQ/eBpLgVdCPVMqBjqKl2
	FkRE3BC/0PXOBjq0Lk7o2sTQ8T73cXsHbfDIGCSmwl11HmBjbJd6xgR7UIlKwQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796116518;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v+vmyk13+eKq6yooiR5xi63RGg3BOb7MMAPsaQNW5Lc=;
	b=Ga+Gt05dgBehHYtwSZld7ru0IACd0TrrGHk+ebO8yqJ2jviG21Fweb57quh8GKkFQfCPH+
	w5loAI+fMIiOpICg==
From: "tip-bot2 for Troy Mitchell" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/riscv-aplic: Apply pending affinity
 changes for level MSI sources
Cc: Troy Mitchell <troy.mitchell@linux.dev>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261112-aplic-affinity-fix-v3-2-943d25cfbfad@linux.dev>
References: <20261112-aplic-affinity-fix-v3-2-943d25cfbfad@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179611651615.1190409.17845255311854014440.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     a87b931d61f827534fe20730120a5b97d2a4ed53
Gitweb:        https://git.kernel.org/tip/a87b931d61f827534fe20730120a5b97d2a=
4ed53
Author:        Troy Mitchell <troy.mitchell@linux.dev>
AuthorDate:    Thu, 12 Nov 2026 08:14:43=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 10:10:44 +01:00

irqchip/riscv-aplic: Apply pending affinity changes for level MSI sources

IMSIC rejects an affinity change with -EBUSY while a previous vector
move is still in flight, and the IRQ core then records the new mask as
pending. The change is applied by irq_move_irq() in the IMSIC irq_ack
callback, but level-triggered APLIC MSI interrupts are handled by
handle_fasteoi_irq(), which never calls irq_ack.

The pending change is therefore never applied. While it is pending,
later affinity changes only update the pending mask, so the interrupt
stays on its old CPU.

Use handle_fasteoi_ack_irq() for level-triggered sources. It acks the
interrupt before invoking the handler, so a pending affinity change is
applied on the next interrupt, and the EOI retrigger then targets the
new CPU.

Fixes: 58d868b67a9a ("RISC-V: Select CONFIG_GENERIC_PENDING_IRQ")
Signed-off-by: Troy Mitchell <troy.mitchell@linux.dev>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261112-aplic-affinity-fix-v3-2-943d25cfbfad@=
linux.dev
---
 drivers/irqchip/Kconfig               | 1 +
 drivers/irqchip/irq-riscv-aplic-msi.c | 7 +++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 90daedb..aafd2e6 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -645,6 +645,7 @@ config RISCV_APLIC_MSI
 	bool
 	depends on RISCV_APLIC
 	select GENERIC_MSI_IRQ
+	select IRQ_FASTEOI_HIERARCHY_HANDLERS
 	default RISCV_APLIC
=20
 config RISCV_IMSIC
diff --git a/drivers/irqchip/irq-riscv-aplic-msi.c b/drivers/irqchip/irq-risc=
v-aplic-msi.c
index 5aa9607..7a8e569 100644
--- a/drivers/irqchip/irq-riscv-aplic-msi.c
+++ b/drivers/irqchip/irq-riscv-aplic-msi.c
@@ -75,13 +75,16 @@ static int aplic_msi_irq_set_type(struct irq_data *d, uns=
igned int type)
 	 * acknowledged before the handler runs. The edge flow handler also
 	 * replays an interrupt which arrives while the previous one is
 	 * still being handled on another CPU after an affinity change.
+	 *
+	 * Level-triggered sources use the fasteoi flow, but still need the
+	 * ack so that the IMSIC parent applies deferred affinity changes.
 	 */
 	if (type & IRQ_TYPE_EDGE_BOTH) {
 		irq_set_chip_handler_name_locked(d, irq_data_get_irq_chip(d),
 						 handle_edge_irq, "edge");
 	} else {
 		irq_set_chip_handler_name_locked(d, irq_data_get_irq_chip(d),
-						 handle_fasteoi_irq, "fasteoi");
+						 handle_fasteoi_ack_irq, "fasteoi");
 	}
=20
 	/*
@@ -182,7 +185,7 @@ static const struct msi_domain_template aplic_msi_templat=
e =3D {
 	.info =3D {
 		.bus_token		=3D DOMAIN_BUS_WIRED_TO_MSI,
 		.flags			=3D MSI_FLAG_USE_DEV_FWNODE,
-		.handler		=3D handle_fasteoi_irq,
+		.handler		=3D handle_fasteoi_ack_irq,
 		.handler_name		=3D "fasteoi",
 	},
 };
