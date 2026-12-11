Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024827;
	b=23Z8CKLTXHcQUafWlXqZLmWbej0qkpI9j2tiQnPHegjxtpRkditq01FDlIEld6fvmkOg
	 lQTezt4yoCPzGuXyN2qYj2ssGgMnTBylEcf7CODEvY6tEt6rt4u71KFh8pyxF32hwsLWP
	 xRLw/abcByDWpCfz6d49l7KSu1Cr0KplPmYgxsOMIU/R6ti5P4ySSghJxNFfsatYkvNHM
	 ZRBJDFZg7NyqNc5YsY22uRxya1YngHxJhRI8dGjiNmsG2+ito3sXwn1l1I4y5D3voivvc
	 q5i+Ar4ToLu7BZ2Rcke+UKU7IQxUAcjcZBVmBLtf9bYo3uPUMefQeP3BmtYKvz/hKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024827;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=kpkVSS2cAWmBQvN9XsOdLT0E0x5fKJ8DHXwaG3yde7s=;
	b=xNHIG8nx0DFWnL4tTMR1ORFynBIII/3a4r+oQvyx44RLTtQbKHZG3Mv/gCQp04ciGiM1
	 bAQXAiO6yY7Tk0O/22zOsgldyIuL59B9O4Bdlw4DlpQHyeN2pC9aft3LdSvCMas9PTZeD
	 gEoKON9gPb4NtCq41dtXaFuikHS+i8bAXbAh29j8/CyG6Ypa2zYfp2rZ70Hvm2fmDEDsJ
	 +9gJjn7w9r0tiAnlpHz+88tkQchljDrG3KUdIASDcifRGcMkITYgWaoMfV6MXDWSsA1UF
	 Mvy0zqn1H0DHorihXWsWkJPHyD0wndTFVWlAIZ3vjhw3lrL0jQaDJzxnjUOlyQDp0rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=K7QNhOeU;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BNT7fVEx;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACE5606A687;
	Fri, 11 Dec 2026 21:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACE5606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=K7QNhOeU;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BNT7fVEx
Date: Fri, 11 Dec 2026 21:33:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797024824;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kpkVSS2cAWmBQvN9XsOdLT0E0x5fKJ8DHXwaG3yde7s=;
	b=K7QNhOeUKb56krpphQQSVjj3mRSlwQ9M5sXFy2fw+Q5QkZtZtjP3ukN1K8poamkJcRIfKn
	cJZrI0xVk3GBfVf8NA42FUUJ6JSal6LJHT9a87Q147xj/1Kf+hGFQQRX0DH+A8b+zregCl
	qkkUq7eDfkLXt16Z6aRbXs48XSm39du8fyhAGww72VkRMkkk81Q2hgJPkumu49iukBqOT5
	/97+bPqgLM9DobmvWroG0CjbaN5egLfAU+TjrbZQHgGWKgv2P/hEypsKYuUAXEiMfaDsQI
	Cc4rMpTy0dz+rj9pbTi3fY3e9EFRfnNY3FJIQoypFpjIj7OV22gKu3vFbsANWg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797024824;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kpkVSS2cAWmBQvN9XsOdLT0E0x5fKJ8DHXwaG3yde7s=;
	b=BNT7fVExVbilDPUXMK//iNpIEPDxB1vAaU/Ogii2KIKCInz4hWxcDqQV5vGu9ctLeE07MH
	BWRRZMgrhAwcFuBQ==
From: "tip-bot2 for Zenghui Yu" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v5: Replace the dead linear IST ID cap
 with a build-time check
Cc: Zenghui Yu <yuzenghui@huawei.com>, Thomas Gleixner <tglx@kernel.org>,
 Marc Zyngier <maz@kernel.org>, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261211040141.213-3-yuzenghui@huawei.com>
References: <20261211040141.213-3-yuzenghui@huawei.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179702482394.3159326.6237365255788564386.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     2204e3b351575f9afd192735f7fa7defbe48bf7b
Gitweb:        https://git.kernel.org/tip/2204e3b351575f9afd192735f7fa7defbe4=
8bf7b
Author:        Zenghui Yu <yuzenghui@huawei.com>
AuthorDate:    Fri, 11 Dec 2026 12:01:41 +08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 11 Dec 2026 22:27:12 +01:00

irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time check

gicv5_irs_init_ist_linear() has a cap intended to keep the linear IST
within the kmalloc() limit. It is broken in two ways:

(a) It adds @istsz instead of subtracting it when computing the ID bits;

(b) and it only updates its local lpi_id_bits, so the caller keeps using
    the original, uncapped value when publishing the LPI ID space
    (gicv5_init_lpis()).

The branch is dead code, though.

On 1-level-only HW, lpi_id_bits is at most max(LPI_ID_BITS_LINEAR,
MIN_LPI_ID_BITS). We currently choose LPI_ID_BITS_LINEAR as 12; and
MIN_LPI_ID_BITS is at most 14 as per the architecture. A table with 14 LPI
ID bits and 16-byte ISTEs is 256KB, while KMALLOC_MAX_SIZE is 4MB on arm64
with 4K pages and larger with 16K/64K pages.

On 2-level-capable HW, a linear table is used only when the whole ID space
fits in one L2 table. The table is then at most 64KB, which is far smaller
than KMALLOC_MAX_SIZE.

Rather than fixing the dead code, remove the cap and add a build-time
assertion: the maximum possible linear table, derived from
GICV5_LINEAR_IST_ID_BITS_MAX and the largest ISTE, must fit in
KMALLOC_MAX_SIZE. This catches a future increase of LPI_ID_BITS_LINEAR or a
page/MAX_ORDER configuration that would make the table too large.

Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Link: https://patch.msgid.link/20261211040141.213-3-yuzenghui@huawei.com
---
 drivers/irqchip/irq-gic-v5-irs.c   | 39 +++++++++++++----------------
 include/linux/irqchip/arm-gic-v5.h |  1 +-
 2 files changed, 19 insertions(+), 21 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-ir=
s.c
index ead7656..4d4933b 100644
--- a/drivers/irqchip/irq-gic-v5-irs.c
+++ b/drivers/irqchip/irq-gic-v5-irs.c
@@ -7,7 +7,6 @@
=20
 #include <linux/acpi.h>
 #include <linux/kmemleak.h>
-#include <linux/log2.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/spinlock.h>
@@ -16,11 +15,23 @@
 #include <linux/irqchip/arm-gic-v5.h>
=20
 /*
- * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
- * table. Systems supporting only a 1-level IST table aren't expected
- * to require more than 2^12 LPIs. Tweak as required.
+ * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks f=
or
+ * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
+ * LPI_ID_BITS_LINEAR represents the default number of LPI ID bits for such
+ * systems, which aren't expected to require too many LPIs. MIN_LPI_ID_BITS =
is
+ * at most 14 as per the architecture.
+ *
+ * On hardware with 2-level IST support, the driver opts into a linear table
+ * only when the whole ID space fits in one L2 table. The table is then at m=
ost
+ * 64KB, which is smaller than the size required in the linear table worst c=
ase
+ * scenario outlined above.
  */
 #define LPI_ID_BITS_LINEAR		12
+#define GICV5_LINEAR_IST_ID_BITS_MAX	MAX(LPI_ID_BITS_LINEAR, 14)
+
+static_assert(GICV5_LINEAR_IST_SIZE(GICV5_LINEAR_IST_ID_BITS_MAX,
+				    GICV5_IRS_IST_CFGR_ISTSZ_MAX) <=3D KMALLOC_MAX_SIZE,
+	      "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");
=20
 static DEFINE_PER_CPU_READ_MOSTLY(struct gicv5_irs_chip_data *, per_cpu_irs_=
data);
 /* Synchronization requests must not overlap in an IRS Domain. */
@@ -81,20 +92,6 @@ static int __init gicv5_irs_init_ist_linear(struct gicv5_i=
rs_chip_data *irs_data
 	n =3D max(5, lpi_id_bits + 1 + istsz);
=20
 	l2istsz =3D BIT(n + 1);
-	/*
-	 * Check memory requirements. For a linear IST we cap the
-	 * number of ID bits to a value that should never exceed
-	 * kmalloc interface memory allocation limits, so this
-	 * check is really belt and braces.
-	 */
-	if (l2istsz > KMALLOC_MAX_SIZE) {
-		u8 lpi_id_cap =3D ilog2(KMALLOC_MAX_SIZE) - 2 + istsz;
-
-		pr_warn("Limiting LPI ID bits from %u to %u\n",
-			lpi_id_bits, lpi_id_cap);
-		lpi_id_bits =3D lpi_id_cap;
-		l2istsz =3D KMALLOC_MAX_SIZE;
-	}
=20
 	ist =3D kzalloc(l2istsz, GFP_KERNEL);
 	if (!ist)
@@ -320,9 +317,9 @@ static int __init gicv5_irs_init_ist(struct gicv5_irs_chi=
p_data *irs_data)
 	 * number of IDs.
 	 *
 	 * For 1-level tables, we should support a number of bits that
-	 * is >=3D min_lpi_id_bits but cap it to LPI_ID_BITS_LINEAR lest
-	 * the level 1-table gets too large and its memory allocation
-	 * may fail.
+	 * is >=3D min_lpi_id_bits but default to LPI_ID_BITS_LINEAR to keep
+	 * the table small. The worst case is checked at build time, see
+	 * GICV5_LINEAR_IST_ID_BITS_MAX.
 	 */
 	if (two_levels) {
 		lpi_id_bits =3D idr2_id_bits;
diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-g=
ic-v5.h
index 734a106..d673ac5 100644
--- a/include/linux/irqchip/arm-gic-v5.h
+++ b/include/linux/irqchip/arm-gic-v5.h
@@ -251,6 +251,7 @@
 #define GICV5_IRS_IST_CFGR_ISTSZ_4	0b00
 #define GICV5_IRS_IST_CFGR_ISTSZ_8	0b01
 #define GICV5_IRS_IST_CFGR_ISTSZ_16	0b10
+#define GICV5_IRS_IST_CFGR_ISTSZ_MAX	GICV5_IRS_IST_CFGR_ISTSZ_16
=20
 #define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
 #define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
