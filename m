Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587559;
	b=b0YFxS+DtXc71nQBpu24/KLqFxGpG/bQafKLOnzFox56R5W2h12sZRTK2FREkO82zf5F
	 C12yOssaBKbMmznSIpjYJDrD0fOPGlemcGHo6J++RzxperAZa3Y/jXbB2f/2NFm1cJVN6
	 /o/QX9ieCrGZMRMaedMftNoyYq1+YHDsXvt1xGg0bwc5Y0vg8FhTAES+6IawhlbmhkCj8
	 OFl3TOXgKMq4g4hudaKTM21uPXOHlzfTBxx896yfNXXhvRUKIZREGCG5IKrZIk4v/gwEP
	 53y7taxUbU1V75m0UrruCIV3SftS3PJRweM1oYqrIab2j8MiA/HfHkNtK86NKx3zRow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587559;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Mr3Drda9viimlWGgdRQTtx2wcueURG/6yfoEyyv76o0=;
	b=GRlTNSVedgzGYRVkhTyl6iJdrSnpMb/zP6aO+6XY3Q+xM6WrtdULzkfP8lf3sjOPGpl5
	 7vlx1Cxc1BRNBfEkSZ9z6DGB/7zB2rOhAWr4kCbsZnXDDs+5MLsp+vmbpUMIBUhH0Gjb7
	 B5yNNhlSdkSZYrizDRri9ucyKgAdpqmclxZlVqIlkFMlcSbOuBYsnO9JmAIG9fz18U6rj
	 zfVyfYJ5TuS4b5S2J1k8pSBa47ETcyi1srL+lq2/RAdayAXduyQwcItZp9mZvkwhgM0yE
	 01CH5/gpw9P7cu08zV3o/wj90fuMFNv2+IRIBTieHLnnS5711XmKD8EzAQpNkfGPTow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=c+VzuTvx;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+7xa7Ppj;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C66606A32D;
	Fri, 18 Dec 2026 09:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C66606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=c+VzuTvx;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+7xa7Ppj
Date: Fri, 18 Dec 2026 09:52:36 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797587556;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Mr3Drda9viimlWGgdRQTtx2wcueURG/6yfoEyyv76o0=;
	b=c+VzuTvxPFq3JIYUgqviMuA7ZB9hxXDJX4zwj42zDbA+KSJiU4gaazEdRZjppx3OFtY3va
	7b9k1/RXdGAJFvJ04B/W9z9qrJOtTpsGAn6PqcXtTU7tu45eTyBGNU8vbjB/TjtyDTVWw0
	ZEj/L/YyvVn6HOdAGDKheAXQvpnypkDbl9rw0yP5RA2FhWRQ+vjVtPRBOY0etGQm/x+I10
	46otGKMqztGrQS3v7/tLoclSeZGQ/lFiB9ouC8PJzbwI3KaEcPmdZOZDXo6dKBFEyx1LHB
	zZQFLw4Hn0irepxCp8GszI+VBcsKf8iqr/4WFjwn0EJm04p0RvvHSBib+wbpkw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797587556;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Mr3Drda9viimlWGgdRQTtx2wcueURG/6yfoEyyv76o0=;
	b=+7xa7PpjxvUO3dygZVMmzSJ9vr3ETBSoUsp4Ji7WvjtooSd1S58zLLkt4EoObfStH/OR06
	aSDK1BmYd8LdFvDA==
From: "tip-bot2 for Shankar C" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/riscv-imsic: Use the global config for
 ACPI fwnode lookup
Cc: Shankar C <shankar.c@oss.qualcomm.com>, Thomas Gleixner <tglx@kernel.org>,
 Sunil V L <sunilvl@oss.qualcomm.com>, Anup Patel <anup@brainfault.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217090757.279294-1-shankar.c@oss.qualcomm.com>
References: <20261217090757.279294-1-shankar.c@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179758755620.3929465.1268339479019719225.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     c6fd6bc69baa589a5a13cc4c18202f78439e9895
Gitweb:        https://git.kernel.org/tip/c6fd6bc69baa589a5a13cc4c18202f78439=
e9895
Author:        Shankar C <shankar.c@oss.qualcomm.com>
AuthorDate:    Thu, 17 Dec 2026 09:07:57=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 18 Dec 2026 10:40:54 +01:00

irqchip/riscv-imsic: Use the global config for ACPI fwnode lookup

Use the fwnode exposed by the global configuration in commit
ff6f8cd2919b ("irqchip/riscv-imsic: Expose the fwnode via the global
config"). Remove the separate ACPI fwnode pointer to avoid duplicating
the reference.

Signed-off-by: Shankar C <shankar.c@oss.qualcomm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Sunil V L <sunilvl@oss.qualcomm.com>
Reviewed-by: Anup Patel <anup@brainfault.org>
Link: https://patch.msgid.link/20261217090757.279294-1-shankar.c@oss.qualcomm=
.com
---
 drivers/irqchip/irq-riscv-imsic-early.c | 16 +++++-----------
 include/linux/irqchip/riscv-imsic.h     |  8 +++++++-
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/irq-ri=
scv-imsic-early.c
index f16c8d4..ff11d31 100644
--- a/drivers/irqchip/irq-riscv-imsic-early.c
+++ b/drivers/irqchip/irq-riscv-imsic-early.c
@@ -246,18 +246,11 @@ IRQCHIP_DECLARE(riscv_imsic, "riscv,imsics", imsic_earl=
y_dt_init);
=20
 #ifdef CONFIG_ACPI
=20
-static struct fwnode_handle *imsic_acpi_fwnode;
-
-struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev)
-{
-	return imsic_acpi_fwnode;
-}
-EXPORT_SYMBOL_GPL(imsic_acpi_get_fwnode);
-
 static int __init imsic_early_acpi_init(union acpi_subtable_headers *header,
 					const unsigned long end)
 {
-	struct acpi_madt_imsic *imsic =3D (struct acpi_madt_imsic *)header;
+	struct fwnode_handle *imsic_acpi_fwnode;
+	struct acpi_madt_imsic *acpi_imsic =3D (struct acpi_madt_imsic *)header;
 	int rc;
=20
 	imsic_acpi_fwnode =3D irq_domain_alloc_named_fwnode("imsic");
@@ -267,7 +260,7 @@ static int __init imsic_early_acpi_init(union acpi_subtab=
le_headers *header,
 	}
=20
 	/* Setup IMSIC state */
-	rc =3D imsic_setup_state(imsic_acpi_fwnode, imsic);
+	rc =3D imsic_setup_state(imsic_acpi_fwnode, acpi_imsic);
 	if (rc) {
 		pr_err("%pfwP: failed to setup state (error %d)\n", imsic_acpi_fwnode, rc);
 		goto cleanup;
@@ -297,8 +290,9 @@ static int __init imsic_early_acpi_init(union acpi_subtab=
le_headers *header,
 	return 0;
=20
 cleanup:
+	if (imsic && imsic->global.fwnode =3D=3D imsic_acpi_fwnode)
+		imsic->global.fwnode =3D NULL;
 	irq_domain_free_fwnode(imsic_acpi_fwnode);
-	imsic_acpi_fwnode =3D NULL;
 	return rc;
 }
 IRQCHIP_ACPI_DECLARE(riscv_imsic, ACPI_MADT_TYPE_IMSIC, NULL,
diff --git a/include/linux/irqchip/riscv-imsic.h b/include/linux/irqchip/risc=
v-imsic.h
index b7be1aa..886f82e 100644
--- a/include/linux/irqchip/riscv-imsic.h
+++ b/include/linux/irqchip/riscv-imsic.h
@@ -96,7 +96,13 @@ static inline const struct imsic_global_config *imsic_get_=
global_config(void)
=20
 #if IS_ENABLED(CONFIG_ACPI) && IS_ENABLED(CONFIG_RISCV_IMSIC)
 int imsic_platform_acpi_probe(struct fwnode_handle *fwnode);
-struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev);
+
+static inline struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev)
+{
+	const struct imsic_global_config *global =3D imsic_get_global_config();
+
+	return global ? global->fwnode : NULL;
+}
 #else
 static inline struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev=
) { return NULL; }
 #endif
