Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638984;
	b=M/53V4he7/Lnz0VhZ/cJjzaaX9THKX10zv0MF5cl/rWHylJshWMxsnM0j0GzLXMwlWi+
	 bUhPeMmoORWQkzHgenjvEhR9aO9DnKODrgM3Pt6RXDXkeFSGdfw+Y7kxQMCHAcdsixc7l
	 6HquyFtYF2tSFWyQ5NeXuaXTKibNraDUHnRXB4Cw2pFnswLwf4Cm3c6TzCGb0vyybCits
	 6zSfVOatfZ6HB5Ki6claeNsqq4gxQ+pPFNi18EcH2Nw1Gttbm96dBCEJK8lx+i0FDkUCl
	 vWoaZQ47G3kud2QKpsynRYzbMn1KR2uvqDi5WzbvVonpiY+Qj6dpHW4GVU4XOEfmhbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C8x2crPRzkqvwGYpHzp/tVrfoZCw+435kvYfh60zBQI=;
	b=1rmEfKzqFgb3kX3jSGQMP02WuP0xpwLtcbm5wXA0ID8cI8ldxYyd4UvqLSfJkgdzRScC
	 ze9T2M/lfwiel3yIgNjckz/Q/yF6Nxj/9iX24X+55X1m6Gg2gZvZdPOPInXKMMOvMPwmz
	 GpwEkB5xrxqXu5VkK9CN8EX2bHdByWLDf3oIGJeOg06ZO1yagM0U872OdOhTSFH55TlaY
	 87f5pXYrmhxnFEp/kL/LFiD7h5UWJtF3TJXP+OqbRHmaBYIbeY8RhKKaS6zWqdxBiROUp
	 hEtY9mQjhT/v6zV5lOs6FKQCwzaGeNwk6++7WJlcxTlACVTP4ei6krIYagtqnESTTuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3lYwjy2;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9A9606A33F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9A9606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3lYwjy2
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3933642eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638983; x=1798243783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C8x2crPRzkqvwGYpHzp/tVrfoZCw+435kvYfh60zBQI=;
        b=b3lYwjy245nFizZq61LeHIoGDMEEXu1zZg4k8iDLPj97HnCjTg/msvBCdjWM8TTicF
         rNRg8t6H6I6k59rsAF1yhkMSea9BxnQ9F08PlmC7YVcvJ83LnbjgApn64KYBDssLL4eU
         /MDDf5yg5FP9rGLywDSYtmLqk/wRhA+COxi+X6a6uKgsGFy79svR/FhE0HdOa7YLtAHH
         eD0uT7jTka8CBPIUBUQP5JacH2VcLLQRjt2Is2+AXpRA3vTAVFlk24/Dy8Ua/TNAknwR
         e4hxOBVx+O5+XU99YhiYt3HAJ0idaglSZ7frWS2JvD1+X+5uJJKPulQFniTY7GYHseZU
         8hiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638983; x=1798243783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C8x2crPRzkqvwGYpHzp/tVrfoZCw+435kvYfh60zBQI=;
        b=QLDWsWd+6lQqBHssFaq5QKxu0CEH7FRid8pMZiMjbs5cEz/a030zBJls3WwyPgQSyC
         VjShZ2NaX8yg3quyzNbp/Kn+xexfEGXLd6dDxbBecALFHgy5H8XkA+G+RHqroPcpf9SH
         ut5cW8g58oHUjze9aEm+PU6ILvWij/e9d7bcCNP879zvq4XXsphjW09osPLskKzf6yPg
         xNw9bDcL4ckf1oFB4pSPmFI7blCUBVwCxWnwqpj3PnzabAg+1KJxrmpH2E5+oFIX1bln
         +LXHQCB8/c/AtQ2gWjqJD9XnRTBc+krT6gK2jxcNH9OfX4aTOmNNQU3JQkgANRqSO6/u
         Qr3g==
X-Forwarded-Encrypted: i=1; AL+hErFWxpskEP/Bchw24J32NvQc6I849tZbSBvETbPH1JT1yMBOkgCnsMybfb5ZLJzNP/kg2x3ChGpawt7nHS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEn6IKr/1y1xv+KFcrnL5CF+PuKuvqAIOUDzMzqPBIBFCWjmnI
	8Xf+3JfWkNO09jLEGD+o/8KdOgIoh70A5Eo2vWizLi6AfsYM3ZddEoop
X-Gm-Gg: AZFdTZdu6Lcm8PQnDnlcL2X9HPNHMOLCqR4QbCnrau5KxGeEizqfD1hFcp7NJYi3aus
	aIy9AR1ZQ/rWuZTZIT/AdhKi3vxvUW1P1LQguhLFX/KzYtONENcEJ9kg3HEhh+wyhY1mGmmM9QB
	tUhTY88g5CY+rhdm7A5hgelFxJFcFBJNOyMaDEcNiOoDuULz1zpkGjkc9pe1nVXR93EMKAZQvUP
	xIAj3O2S4mPwQ4SQXaNKcN4QuIs9BDz7dD4X9WW8VPVChCJcNHwiIQQZpgqeHVXKW+sNyoR+5Js
	4W//aCJ7TcuzknsVnxXdDiu8InJC8AMLEFGZQDAa6Tc82yMPwrIEkrsZosljVLJBDAr7wX6t2tY
	wV20A7N6urETSWsJxtpskOi4Hmx0JYFiO/GcJd0uZ8ujQj8PfQ/6d2OP1fR4bv+bkGbntdnKLp/
	OngNGeOBfOBx4SRUu3beO+E800kUzMrgxZDlDrFAv86E9BESyJjJMVsb/A4WoiZ46TtnWMGWtEb
	dWwbtXBasV/GXz2AZ7VHgg+AWR2jFDlAb6GvIzJsWSgWFsZiYsWlO7qHSsodu7gPMuWrdJwJMD9
	QKfej7gWHVzUkjd9JF/Pn5Q8K/1wzExwMbf43EJ0kLAyNn7xrhtT0zWQznuxVNSCgVhBIhodPD6
	DVK4Wz51Jllo=
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c14ef97258mr354479c88.17.1797638983034;
        Fri, 18 Dec 2026 16:09:43 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac0:1000:dd7::198:ee])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm602382c88.9.2026.12.18.16.09.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:09:42 -0800 (PST)
From: Clemens Zangl <clemens.zangl@gmail.com>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Clemens Zangl <clemens.zangl@gmail.com>
Subject: [PATCH 1/2] fbdev: tdfxfb: Keep the strap bits when booting a card
Date: Sat, 19 Dec 2026 09:09:23 +0900
Message-ID: <20261219000924.53230-2-clemens.zangl@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261219000924.53230-1-clemens.zangl@gmail.com>
References: <20261219000924.53230-1-clemens.zangl@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The number and size of the memory chips in DRAMINIT0, the memory type in
DRAMINIT1 (SDRAM or SGRAM) and the PCI configuration in MISCINIT1 are
configured using physical resistors on the PCB (straps) and latched at
power-on.

The OEM config table of the BIOS is generic and does not provide the
board's hardware memory configuration. On a Voodoo Banshee with 16 MiB of
SGRAM, the table has DRAMINIT0 = 0x001798e9, while the memory strap bits
are set in the register after power-on.

Writing the values from the BIOS config table as-is clears these bits,
and do_lfb_size() then reports 8 MiB instead of 16 MiB. Comparing
DRAMINIT0 with the table directly also fails for a card whose straps are
set, so such a card is booted again even though its BIOS already ran.

Keep the strap bits when booting, and ignore them when checking whether
the card was already booted.

Reference: 3dfx Napalm (VSA-100) Datasheet Rev. 1.12, Section 4,
Table 4.1 (Configuration Strapping: strapInfo0, pp. 50-51):
  - dramInit0[26]    (Number Chipsets) <- strapInfo0[5] (VMI_HD5)
  - dramInit0[29:27] (Device Size)     <- strapInfo0[15,14,6]
                                          (TV_DATA3, TV_DATA2, VMI_HD6)
  - dramInit1[30]    (SGRAM/SDRAM)     <- strapInfo0[10] (VMI_HA2)
  - miscInit1[28:24] (PCI DEVSEL, BIOS size, 66 MHz, AGP, device type)
                                       <- strapInfo0[4:0] (VMI_HD[4:0])

The datasheet is for Napalm (VSA-100) as no Banshee datasheet is
available, but testing on a real Voodoo Banshee confirms the strap
layout is identical and the board comes up with the full 16 MiB of SGRAM.

Signed-off-by: Clemens Zangl <clemens.zangl@gmail.com>
---
 drivers/video/fbdev/tdfxfb.c | 29 +++++++++++++++++++++++++----
 include/video/tdfx.h         |  1 +
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/video/fbdev/tdfxfb.c b/drivers/video/fbdev/tdfxfb.c
index 2819875..997fb2b 100644
--- a/drivers/video/fbdev/tdfxfb.c
+++ b/drivers/video/fbdev/tdfxfb.c
@@ -415,6 +415,19 @@ out:
 	return false;
 }
 
+/*
+ * Bits that are latched from the board's strapping resistors at power
+ * on. The BIOS config table doesn't hold them, so booting must not
+ * clear them: do_lfb_size() works out the memory size from the DRAM ones.
+ */
+#define DRAMINIT0_STRAPS	(DRAMINIT0_SGRAM_NUM | DRAMINIT0_SGRAM_TYPE_MASK)
+#define DRAMINIT1_STRAPS	DRAMINIT1_MEM_SDRAM
+
+static u32 tdfx_keep_straps(u32 val, u32 cur, u32 straps)
+{
+	return (val & ~straps) | (cur & straps);
+}
+
 /*
  * Try to work out if the card was booted or not, just checks if
  * one of the dram config registers matches what is in the config
@@ -437,8 +450,11 @@ static int tdfxfb_hw_init(struct fb_info *info, struct pci_dev *pdev)
 	if (!have_cfg)
 		return 0;
 
+	draminit0 = tdfx_inl(par, DRAMINIT0);
+
 	/* Card is, probably, already configured. */
-	if (tdfx_inl(par, DRAMINIT0) == le32_to_cpu(cfg.draminit0))
+	if ((draminit0 & ~DRAMINIT0_STRAPS) ==
+	    (le32_to_cpu(cfg.draminit0) & ~DRAMINIT0_STRAPS))
 		return 0;
 
 	dev_info(&pdev->dev,
@@ -446,9 +462,14 @@ static int tdfxfb_hw_init(struct fb_info *info, struct pci_dev *pdev)
 
 	mempll = le32_to_cpu(cfg.pllctrl1);
 	gfxpll = le32_to_cpu(cfg.pllctrl2);
-	draminit0 = le32_to_cpu(cfg.draminit0);
-	draminit1 = le32_to_cpu(cfg.draminit1);
-	miscinit1 = le32_to_cpu(cfg.miscinit1);
+	draminit0 = tdfx_keep_straps(le32_to_cpu(cfg.draminit0), draminit0,
+				     DRAMINIT0_STRAPS);
+	draminit1 = tdfx_keep_straps(le32_to_cpu(cfg.draminit1),
+				     tdfx_inl(par, DRAMINIT1),
+				     DRAMINIT1_STRAPS);
+	miscinit1 = tdfx_keep_straps(le32_to_cpu(cfg.miscinit1),
+				     tdfx_inl(par, MISCINIT1),
+				     MISCINIT1_PCI_STRAPS);
 	dram_mode = le32_to_cpu(cfg.sgrammode);
 	tdfx_outl(par, PCIINIT0, le32_to_cpu(cfg.pciinit0));
 	tdfx_outl(par, AGPINIT, le32_to_cpu(cfg.agpinit0));
diff --git a/include/video/tdfx.h b/include/video/tdfx.h
index 6144633..d6669b9 100644
--- a/include/video/tdfx.h
+++ b/include/video/tdfx.h
@@ -104,6 +104,7 @@
 #define DRAMINIT0_SGRAM_TYPE_MASK       (BIT(27) | BIT(28) | BIT(29))
 #define DRAMINIT0_SGRAM_TYPE_SHIFT      27
 #define DRAMINIT1_MEM_SDRAM		BIT(30)
+#define MISCINIT1_PCI_STRAPS		GENMASK(28, 24)
 #define VGAINIT0_VGA_DISABLE		BIT(0)
 #define VGAINIT0_EXT_TIMING		BIT(1)
 #define VGAINIT0_8BIT_DAC		BIT(2)
-- 
2.56.0
