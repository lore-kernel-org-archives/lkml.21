Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024827;
	b=jvqwVriLrppitqLUYNIsNvk19HXRRWRDKtcl1TLk2WaDgV3X2u/qVlhcq88o3L41XiRM
	 +JMZebgDnfi8f1VOyYho5Ws7MGWvyJ75XbqKFxCK2UpxrNvV0naTRJ6ebVgCuZNWDO6T3
	 uY6CCD6tusRHRJoxWKL0aQScBaCTCSpivalPJCliHRBYCySYnLZnCjSXMAWgk5J67NwTd
	 WCYQ4VbIMfmkwc9L7O7X6IdspPFVDjssD36RGkx4sRCD45UC0GgpctisF6BB41pbTCQlq
	 gqmWlcdg19aVFAXD5JgBt+etLWlyPELLUfCHd8UQlxLCRDMpoE0vGDHM4XeYZ7A0i2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024827;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=cbVDECmFBlXU8Oo7hyvwv5G8UypDfi1XD8yAoUBlgOE=;
	b=YL35NkoY8GdURrCVAkod7lQgjzwyzde76f1ECyVUPbxD46ctC33QzyJ1rF3vytxjQMCr
	 Cax7qsg8Ts2oHOF6O1RduE9syXAXTviyRjTVHDCr7mlSPIpK+ZPRFqZTOwX45khFVXd7c
	 qvwwsqenU80DKXl367nRwp2hYqQow0x2NnliElxZjHeBCeVe8wpzV4MR7WAyFnL+40GXR
	 Kk1xxhOsnG8D+PJUKo6raiJ2YsCTzHfrMkamWl4rtA+G9Jim5o2WFEwYSTqIiY4HtpxUl
	 PdbX+TVLYVLh6tQC9TLlgZqx/gjM9PCFbKbkHiqc5kl6gMIoEtPh0fhD3zR+jcmZJ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MTfOjATA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fMm8MOOK;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACB3606A336;
	Fri, 11 Dec 2026 21:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACB3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MTfOjATA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fMm8MOOK
Date: Fri, 11 Dec 2026 21:33:44 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797024824;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cbVDECmFBlXU8Oo7hyvwv5G8UypDfi1XD8yAoUBlgOE=;
	b=MTfOjATAonoIUru6iV3mFqnuddPjniIsnRB7WvATfzqEloSO4aBa7+8BXA0wDMCFOGwgSC
	5qII3fMaQjecszJGVtC03Y247mMnNvEYk2gA4gZMYL3kTFMJFuaW/3PRnpoNqrWMSVB240
	GarM4GqmJL3ePkaB8m/LDr+g4+f4jW/yiFy7noY7M6P12XI0eVEyS1cWLhVYZDScz9oNkE
	AgiDxtBrUo3FN07HiWInRI/ZiLbhknb/Q52kXgym1Ed4TNUMywb6oBdfbo0hA0nPgq7mdj
	u+1Gr6oP1H7klthSzl6Df5Eb257vDOcdErrmE09bXxQmpVfpjUFGWPJHQLZeNA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797024824;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cbVDECmFBlXU8Oo7hyvwv5G8UypDfi1XD8yAoUBlgOE=;
	b=fMm8MOOK+NBmTpfH+HtpJYrzcSmEzMhww+A7RhvwF2Q1mGe50oW3QeBuaCQYsFLItFGuNu
	8CB5JIPc9nv4/6Bw==
From: "tip-bot2 for Zenghui Yu" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v5: Move the ISTE/IST size helpers to
 the shared header
Cc: Zenghui Yu <yuzenghui@huawei.com>, Thomas Gleixner <tglx@kernel.org>,
 Marc Zyngier <maz@kernel.org>, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261211040141.213-2-yuzenghui@huawei.com>
References: <20261211040141.213-2-yuzenghui@huawei.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179702482421.3159326.4082602042059703222.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     5a90e36416653181adbe7666a6cceb104faa40dc
Gitweb:        https://git.kernel.org/tip/5a90e36416653181adbe7666a6cceb104fa=
a40dc
Author:        Zenghui Yu <yuzenghui@huawei.com>
AuthorDate:    Fri, 11 Dec 2026 12:01:40 +08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 11 Dec 2026 22:27:12 +01:00

irqchip/gic-v5: Move the ISTE/IST size helpers to the shared header

Move GICV5_ISTE_SIZE() and GICV5_LINEAR_IST_SIZE() from KVM to arm-gic-v5.h
so that they can be shared by both the host and KVM code.

Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Link: https://patch.msgid.link/20261211040141.213-2-yuzenghui@huawei.com
---
 arch/arm64/kvm/vgic/vgic-v5-tables.c | 4 ----
 include/linux/irqchip/arm-gic-v5.h   | 4 ++++
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v5-tables.c b/arch/arm64/kvm/vgic/vgic-=
v5-tables.c
index d577e48..ac797ed 100644
--- a/arch/arm64/kvm/vgic/vgic-v5-tables.c
+++ b/arch/arm64/kvm/vgic/vgic-v5-tables.c
@@ -75,10 +75,6 @@ static DEFINE_XARRAY(vm_info);
 #define GICV5_ISTL2E_PRIORITY		GENMASK(15, 11)
 #define GICV5_ISTL2E_IAFFID		GENMASK(31, 16)
=20
-#define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
-#define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
-	(BIT(id_bits) * GICV5_ISTE_SIZE(istsz))
-
 /*
  * The LPI and SPI configuration is stored in the 2nd and 3rd 64-bit chunks =
of
  * the VMTE (0-based). We call this a section here in an attempt to simplify=
 the
diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-g=
ic-v5.h
index 34e22e7..734a106 100644
--- a/include/linux/irqchip/arm-gic-v5.h
+++ b/include/linux/irqchip/arm-gic-v5.h
@@ -252,6 +252,10 @@
 #define GICV5_IRS_IST_CFGR_ISTSZ_8	0b01
 #define GICV5_IRS_IST_CFGR_ISTSZ_16	0b10
=20
+#define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
+#define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
+	(BIT(id_bits) * GICV5_ISTE_SIZE(istsz))
+
 #define GICV5_IRS_IST_CFGR_L2SZ_4K	0b00
 #define GICV5_IRS_IST_CFGR_L2SZ_16K	0b01
 #define GICV5_IRS_IST_CFGR_L2SZ_64K	0b10
