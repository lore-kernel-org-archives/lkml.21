Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637775;
	b=iowETcWIeU92EWrrMYGmhO3KfBHZNpq47gUJsmNhYhL9fAznWPkzN/U4px0Ym/UpsLDt
	 dyCEpsxV8O6R1EmHu85tyurg41rkyB/+qV3ZIC+8k87WL9Ou57FSO+xvF5Ce9s1lemf/o
	 7w5g1Uz9LavNRpSPvPIi7d+RiVWqI0T8fSQi3ICfKY+3lWgelrHc1CoXu2oTjYj0yAqzP
	 oFZ2LCNxL9kSBJQIngndqMqk1juPziWwEDMN8nClFyN42pzktvaFuQclV93TM3Paj1dIY
	 HVXhKF46Srwss2c9FZNCuRn4vmm70Vw21YWIzHHv4zrCO0CliLh4DrNytL3x5+H1S9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637775;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=YUF35PgxndQUVS5aNlqwIP4tSjh99PC6WsZ80++FSdQ=;
	b=w7vRXtlZjboKPVcEoWUBPOjrnNRFoSoeAkH7+94Hz6hyEAQSSRNNypxQHgUVG9CoyllV
	 cSP2nt5h0OB++o48B4deXakOrOrdxDziqF36IE+uO6TFj5l4M8drXya5TNMMzBsAF3hjO
	 VNSv77EO9sywLSIQQD4uwrkssO8UuUltKb3frPOYz4iWLO0ngyFPqG9FFmrgy9DrtqRO5
	 poug2d0G9FYY6PUFWB5iDrxKpxxwYJvfJmVefMBQ0eYc3scdXXBy6Bpw1F8USd8xDPDqm
	 W3XJPm9Liv6xgMvsBd3PvpOwyz2yaMxJkEIqWJLTRHTgPWOx8Qz5QdjYn5yS1zq2LDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3HBCaUqL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zHaZudIz;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CBA606A322;
	Mon,  7 Dec 2026 10:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CBA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3HBCaUqL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zHaZudIz
Date: Mon, 07 Dec 2026 10:02:51 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637773;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YUF35PgxndQUVS5aNlqwIP4tSjh99PC6WsZ80++FSdQ=;
	b=3HBCaUqLoDjlrR8oPdJuy3ygrGdGe/Y5oDimW8sAeXao/poF01XxA4WbbmK7TiI/HtaXDu
	1L7ISWA3yuSALmHiuFB2hUnHJQ7JqYJWl2LjTlLgad2JanQm9xMIdYao7ZZzfwICBZfTjz
	Pt1Q5tTP4fcNVCncgzOrV8aNyP5M8sDy5qg5xnjoPTaCTKVpbJXA3Sy+id4PnRvvBi22cW
	VwWWm4iIcgmPjzpJWRX96pVIVq5Cxm7rvgX/6d3jsgh4F/QbLZAmbiHvDVKXF2wjERbt3h
	KM/6oLkxWd3i9YaSEaeyUzLuSwgkxHtMJMlZzac7e2ph6r2LA9tjmj5N+qEo6g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637773;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YUF35PgxndQUVS5aNlqwIP4tSjh99PC6WsZ80++FSdQ=;
	b=zHaZudIz9lyboSI1gZ5VR8ZWQgZ9waMibZky+izoa37KBxy68ObM2Y5G6vmX2V5/snSXSZ
	Mpa4MqVuToitTkDA==
From: "tip-bot2 for Keith Busch" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/msi] PCI/MSI: Add pci_msix_write_vector_ctrl_and_flush()
Cc: Thomas Gleixner <tglx@kernel.org>, Keith Busch <kbusch@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261202211611.1523977-3-kbusch@meta.com>
References: <20261202211611.1523977-3-kbusch@meta.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663777120.2286038.7175117694545596137.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/msi branch of tip:

Commit-ID:     20a0fab68f64c13b1f9458c5645644d6a20547de
Gitweb:        https://git.kernel.org/tip/20a0fab68f64c13b1f9458c5645644d6a20=
547de
Author:        Keith Busch <kbusch@kernel.org>
AuthorDate:    Wed, 02 Dec 2026 13:16:10 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 11:00:48 +01:00

PCI/MSI: Add pci_msix_write_vector_ctrl_and_flush()

pci_msix_mask() open codes an offline check and a flushing read around
pci_msix_write_vector_ctrl(). Move both into a helper so the mask path
reads as a single flushed write. No functional change.

Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261202211611.1523977-3-kbusch@meta.com
---
 drivers/pci/msi/msi.h | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/msi/msi.h b/drivers/pci/msi/msi.h
index f987cf8..1a34af8 100644
--- a/drivers/pci/msi/msi.h
+++ b/drivers/pci/msi/msi.h
@@ -44,18 +44,21 @@ static inline void pci_msix_write_vector_ctrl(struct msi_=
desc *desc, u32 ctrl)
 		writel(ctrl, desc_addr + PCI_MSIX_ENTRY_VECTOR_CTRL);
 }
=20
-static inline void pci_msix_mask(struct msi_desc *desc)
+static inline void pci_msix_write_vector_ctrl_and_flush(struct msi_desc *des=
c, u32 ctrl)
 {
-	desc->pci.msix_ctrl |=3D PCI_MSIX_ENTRY_CTRL_MASKBIT;
-
 	if (pci_channel_offline(msi_desc_to_pci_dev(desc)))
 		return;
=20
-	pci_msix_write_vector_ctrl(desc, desc->pci.msix_ctrl);
-	/* Flush write to device */
+	pci_msix_write_vector_ctrl(desc, ctrl);
 	readl(desc->pci.mask_base);
 }
=20
+static inline void pci_msix_mask(struct msi_desc *desc)
+{
+	desc->pci.msix_ctrl |=3D PCI_MSIX_ENTRY_CTRL_MASKBIT;
+	pci_msix_write_vector_ctrl_and_flush(desc, desc->pci.msix_ctrl);
+}
+
 static inline void pci_msix_unmask(struct msi_desc *desc)
 {
 	desc->pci.msix_ctrl &=3D ~PCI_MSIX_ENTRY_CTRL_MASKBIT;
