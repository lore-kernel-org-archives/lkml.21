Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850242;
	b=xuY7oPCSN/83GBJl7FmSc5+yq0Glt6e9BVQfktBlPFiMi7rNQhW0hXkPqNGDKUhqxHVB
	 cAxBlj8kVoKexskhLN1Z0R+QZSovnXYNFtHnOSFLfab2tTNbeh/fYYn2lenrGtoVEVbl7
	 PfPu1HbAuUGnJLTH5KBwrlhXxOsjw0Z88N3gNJE59RgaiNS85AEOT0qdvs458+qbeM2i9
	 QUgUpCraFocQ8UbcfKh9Ae8bzJBsWkPEj4KpHZaxa9M0/eQF2MH3xrUl/puvjHyPEPVkL
	 colseyVjHsYOXUK2ZBxHW2x0kl4EjLVPB9rHjw5SE6QyLp0Nr/0kwqb0OcVSNKdXKzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QrmCCkSuPIXpCXDIWMQ5d6kIYrTcaIsqlR2xaErlynA=;
	b=4x7YQf9ipv9rCgSkngV+eXoV9Z0WGF0JfKuZajp3SoPv7wZL/SMjTc2i4lxK729+68+D
	 2TQapsXD/FJQy409tMld4JhfT72suzA1YrH0DXkNOxP/TFN/DOJWrFgc05ZeOQwRYKyQ6
	 1oLY+ieVeMvfoHej5I79EWWI4bdji8PJS+eu8a6cMPDtk91eIIKKN1TLtWdGAusXUQyaI
	 22WsRTPbfsjGO9/M25TZi209wC3w7LzyFyLLCFKigWgHKM4jKL0SsYDTKQCVGCVVrkgMM
	 mAsdXpYJ3gRdOKJmub5TWf2dzxSaSKje2AXxbJqSuVIidNEIk3AMfJF23jyT2zcxRGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=rn09vcOa;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6155F606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6155F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=rn09vcOa
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so1167752a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797850241; x=1798455041; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QrmCCkSuPIXpCXDIWMQ5d6kIYrTcaIsqlR2xaErlynA=;
        b=rn09vcOa5ICqy8anRDEMArpJZh752aEXUHGI51noTpVCOIPCPqC2LP+draP+xQ16h2
         oGXy5DvGzNiw03d7nRz8pQ3GrwNdHMNQEAt8ykkk0BbHH85c7jEGM3UdJCyu3JgipUWT
         nWGBkExmLmNYPjp1ZJPNVbBT5gYh9lNjdU6uT7ev9Xp80i24QBKkJ4nNcZFbUYE9MQLZ
         oD6lFhoRGZA7zSEIpv+GsnReHXFHVSppUFlL52dnuUCXOgD28yHQW5UZBYhiEuPFH9FC
         YodVqHP6aCx1kH0LGTOtNgr5Ffe9bcR6m+fCHVsOcMCU/Bo52nHpHe1uJ7tld5rnY0c8
         5shw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850241; x=1798455041;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QrmCCkSuPIXpCXDIWMQ5d6kIYrTcaIsqlR2xaErlynA=;
        b=NUouMZHqfWhWjiJ/AbisWDePX+47NeCFLXqpQuxgpYrqusauBH8JxpQKRtwUj35BXO
         lXy1NxJuur57vbLQRYUzFQzvCgzhIPQeMDohBrlyI/h117Pi64jtvQHa//VAT0hBaKNb
         ea2FXOYS4J9muHt/M8Up3WZOwZnGjer0uPX4R/vbOqQT5wfMuh9vsKn9cUWZt18c3Ymw
         ZrQ30wdSTTn+sAzlsx2ABT4AcX5Own/d0oKw0+PFT5q3AGqMcE5iff1zbRN1INocA6Ko
         A6zQzep/dPZ/uwpoAU0yC6yK0OfterPcXfq83mV/QuQFZF/zv3taOj1gRecW1n3pPyQy
         YudA==
X-Forwarded-Encrypted: i=1; AL+hErFYeLXBgPdL90cjWIYj5HbLGpvql+WxFRowoEiik7L1+lShQ/cUG5tK0clK8B9kzJRALT+lnnrBOHonArI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP/cSx6SJ/jwcYwfcavEzgeWq0W21q7Cphroid74MkPcV5nSMR
	0yhyCfqSrKxekDp9cCrQa9NUNrYwrB0FLyAKcgEdhQJpo0Ge74t7INpwFJeFfewwGPE=
X-Gm-Gg: AZFdTZdi9CunedTcJim9QQkiwYHZ1goIRrXrabTbKttzh9wLf2askp4PvzDA5BcC+gx
	8qEF37bEgjBN76akVqZtSBmisJ8TkyCh9DbhF5/T0jnr1sxGGvI7ANQS8HYnsZ4FafFQ3uHRwkr
	S05YMsa12+ENtWFdnGrUDv0oe7/NyXk5lw7cq2xdwxT5hroECaU6FI66H7kSrd/d8PUxy69JG/6
	Z6+TirtfeFQZWYR0TqO8tHJl+3rnSql/m1kEH2mptvv2qp1ceWp4nJOn7JBs3kWbBNab8heMshn
	peSzIrSuNjcu4tcSmWE/pRsj32WOQBDk8imqdmlDfqA0JFR9eF3EjnvYrIEg82TFrD8ciULfJa9
	T7kByVc85oIln7lLDdQknGL3oClWzkxAtfpUv0dysYAFeob3tUh3BTLD6sQXq172BYEfaumiqhb
	SkDaz+M9G94exYr8DDWxVkhjQQzSlzMgjDh838XjqL4LR++q6/7KkXfYQNfyupypMeWpCZhpG6+
	l13BzmBm3oGCwGZvJQfNQv5g+KXE0tmfCW5flLdrH5giRzUAyTJ+bw4CJhxiSLFSl5qg+KiKzmz
	Ami89l600Yauk6s+PB2MFbtytxUHEuPmEEUJhbBBJCh9/nUVSyiznTHO0JVj+98UTL29c15Ba64
	iQNl9WfroajbL3cxfWKgT98ozPxyfAeQ=
X-Received: by 2002:a05:6402:280d:b0:6bb:bf76:37a0 with SMTP id 4fb4d7f45d1cf-6ce64e62053mr3505333a12.32.1797850240686;
        Mon, 21 Dec 2026 02:50:40 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm866941a12.25.2026.12.21.02.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:50:40 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 14:50:25 +0400
Subject: [PATCH 2/3] drm/tests: edid: Add an EDID with 600MHz TMDS but no
 SCDC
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-hdmi-scdc-max-rate-v1-2-d0c2a13cb690@flipper.net>
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
In-Reply-To: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7619; i=alchark@flipper.net;
 h=from:subject:message-id; bh=j8/PdCO3iju7Lout2e07unzJm1v86RUDvXNa7jpq8ZE=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrstRubV59Xe3Cl6INHUmlTVo9W5gNTvFyWORkf6xe7
 W/q/Sa0YyILgxgXg6WYIsvcb0tspxrxzdrl4fEVZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 NNIx1jFi4OIUgKmWYWdkmLRiu6hBgnRxaJML06dZ3gF1+nILDF1//Ok4c+XAOcVFLYwMd5zk4y5
 F9yx+8oTN9E5K8+q8l0rrrrs4JHI/5KrhncXGBgA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Some sinks advertise a Max_TMDS_Character_Rate above 340MHz in their
HDMI Forum VSDB while leaving SCDC_Present clear, so a source may not
set up the scrambling such rates require. Add an EDID with the VSDBs and
preferred mode of one of them, the Acer V277U, plus a 3840x2160@60Hz
mode, so the HDMI state helper tests can check that such rates are never
selected.

Its preferred 2560x1440@75Hz mode fits below 340MHz only at 8 bpc, so
the atomic check has to fall back from 10 bpc, and the 3840x2160@60Hz
mode needs 594MHz at any bpc, so mode validation has to drop it.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpu/drm/tests/drm_kunit_edid.c | 126 +++++++++++++++++++++++++++++++++
 drivers/gpu/drm/tests/drm_kunit_edid.h |   1 +
 2 files changed, 127 insertions(+)

diff --git a/drivers/gpu/drm/tests/drm_kunit_edid.c b/drivers/gpu/drm/tests/drm_kunit_edid.c
index c807ae0d9faa..d5bdd6132c33 100644
--- a/drivers/gpu/drm/tests/drm_kunit_edid.c
+++ b/drivers/gpu/drm/tests/drm_kunit_edid.c
@@ -990,6 +990,132 @@ const unsigned char test_edid_hdmi_4k_rgb_yuv420_dc_max_340mhz[] = {
 };
 EXPORT_SYMBOL(test_edid_hdmi_4k_rgb_yuv420_dc_max_340mhz);
 
+/*
+ * Preferred:      2560x1440@75Hz with RGB
+ * Max resolution: 3840x2160@60Hz with RGB
+ * Max BPC:        10
+ * Max TMDS clock: 300 MHz in the HDMI VSDB, 600 MHz in the HDMI Forum VSDB
+ *
+ * The HDMI Forum VSDB leaves SCDC_Present clear, so the source may not use
+ * SCDC, hence scrambling, which puts rates above 340 MHz out of reach. The
+ * VSDBs and the preferred mode follow the Acer V277U; the 3840x2160@60Hz
+ * mode is added as one that needs such a rate even at 8 bpc.
+ *
+ * edid-decode (hex):
+ *
+ * 00 ff ff ff ff ff ff 00 31 d8 35 00 00 00 00 00
+ * 00 23 01 03 80 3c 22 78 0f ee 91 a3 54 4c 99 26
+ * 0f 50 54 20 00 00 01 01 01 01 01 01 01 01 01 01
+ * 01 01 01 01 01 01 f0 73 00 a0 a0 a0 0f 50 30 20
+ * 35 00 58 54 21 00 00 1a 00 00 00 fc 00 54 65 73
+ * 74 20 45 44 49 44 0a 20 20 20 00 00 00 fd 00 18
+ * 55 18 87 3c 00 0a 20 20 20 20 20 20 00 00 00 10
+ * 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 6e
+ *
+ * 02 03 19 80 41 61 e2 00 ca 67 03 0c 00 10 00 10
+ * 3c 67 d8 5d c4 01 78 00 00 00 00 00 00 00 00 00
+ * 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+ * 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+ * 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+ * 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+ * 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+ * 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 69
+ *
+ * ----------------
+ *
+ * Block 0, Base EDID:
+ *   EDID Structure Version & Revision: 1.3
+ *   Vendor & Product Identification:
+ *     Manufacturer: LNX
+ *     Model: 53
+ *     Made in: 2025
+ *   Basic Display Parameters & Features:
+ *     Digital display
+ *     Maximum image size: 60 cm x 34 cm
+ *     Gamma: 2.20
+ *     RGB color display
+ *     Default (sRGB) color space is primary color space
+ *     First detailed timing is the preferred timing
+ *     Supports GTF timings within operating range
+ *   Color Characteristics:
+ *     Red  : 0.6396, 0.3300
+ *     Green: 0.2998, 0.5996
+ *     Blue : 0.1503, 0.0595
+ *     White: 0.3125, 0.3291
+ *   Established Timings I & II:
+ *     DMT 0x04:   640x480    59.940476 Hz   4:3     31.469 kHz     25.175000 MHz
+ *   Standard Timings: none
+ *   Detailed Timing Descriptors:
+ *     DTD 1:  2560x1440   74.994946 Hz  16:9    109.118 kHz    296.800000 MHz (600 mm x 340 mm)
+ *                  Hfront   48 Hsync  32 Hback   80 Hpol P
+ *                  Vfront    3 Vsync   5 Vback    7 Vpol N
+ *     Display Product Name: 'Test EDID'
+ *     Display Range Limits:
+ *       Monitor ranges (GTF): 24-85 Hz V, 24-135 kHz H, max dotclock 600 MHz
+ *     Dummy Descriptor:
+ *   Extension blocks: 1
+ * Checksum: 0x6e
+ *
+ * ----------------
+ *
+ * Block 1, CTA-861 Extension Block:
+ *   Revision: 3
+ *   Underscans IT Video Formats by default
+ *   Native detailed modes: 0
+ *   Video Data Block:
+ *     VIC  97:  3840x2160   60.000000 Hz  16:9    135.000 kHz    594.000000 MHz
+ *   Video Capability Data Block:
+ *     YCbCr quantization: Selectable (via AVI YQ)
+ *     RGB quantization: Selectable (via AVI Q)
+ *     PT scan behavior: No Data
+ *     IT scan behavior: Always Underscanned
+ *     CE scan behavior: Always Underscanned
+ *   Vendor-Specific Data Block (HDMI), OUI 00-0C-03:
+ *     Source physical address: 1.0.0.0
+ *     DC_30bit
+ *     Maximum TMDS clock: 300 MHz
+ *   Vendor-Specific Data Block (HDMI Forum), OUI C4-5D-D8:
+ *     Version: 1
+ *     Maximum TMDS Character Rate: 600 MHz
+ * Checksum: 0x69  Unused space in Extension Block: 102 bytes
+ *
+ * ----------------
+ *
+ * edid-decode 1.32.0
+ *
+ * Warnings:
+ *
+ * Block 1, CTA-861 Extension Block:
+ *   Video Data Block: VIC 97 and the first DTD are not identical. Is this intended?
+ *
+ * EDID conformity: PASS
+ */
+const unsigned char test_edid_hdmi_4k_rgb_dc_max_600mhz_no_scdc[] = {
+	0x00, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0x00, 0x31, 0xd8, 0x35, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x23, 0x01, 0x03, 0x80, 0x3c, 0x22, 0x78,
+	0x0f, 0xee, 0x91, 0xa3, 0x54, 0x4c, 0x99, 0x26, 0x0f, 0x50, 0x54, 0x20,
+	0x00, 0x00, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01,
+	0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0xf0, 0x73, 0x00, 0xa0, 0xa0, 0xa0,
+	0x0f, 0x50, 0x30, 0x20, 0x35, 0x00, 0x58, 0x54, 0x21, 0x00, 0x00, 0x1a,
+	0x00, 0x00, 0x00, 0xfc, 0x00, 0x54, 0x65, 0x73, 0x74, 0x20, 0x45, 0x44,
+	0x49, 0x44, 0x0a, 0x20, 0x20, 0x20, 0x00, 0x00, 0x00, 0xfd, 0x00, 0x18,
+	0x55, 0x18, 0x87, 0x3c, 0x00, 0x0a, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
+	0x00, 0x00, 0x00, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x6e, 0x02, 0x03, 0x19, 0x80,
+	0x41, 0x61, 0xe2, 0x00, 0xca, 0x67, 0x03, 0x0c, 0x00, 0x10, 0x00, 0x10,
+	0x3c, 0x67, 0xd8, 0x5d, 0xc4, 0x01, 0x78, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x69
+};
+EXPORT_SYMBOL(test_edid_hdmi_4k_rgb_dc_max_600mhz_no_scdc);
+
 MODULE_AUTHOR("Maxime Ripard <mripard@kernel.org>");
 MODULE_DESCRIPTION("EDID Definitions for KUnit tests");
 MODULE_LICENSE("GPL");
diff --git a/drivers/gpu/drm/tests/drm_kunit_edid.h b/drivers/gpu/drm/tests/drm_kunit_edid.h
index 28b4df93a555..dac0d83c8b14 100644
--- a/drivers/gpu/drm/tests/drm_kunit_edid.h
+++ b/drivers/gpu/drm/tests/drm_kunit_edid.h
@@ -12,5 +12,6 @@ extern const unsigned char test_edid_hdmi_1080p_rgb_yuv_dc_max_200mhz[256];
 extern const unsigned char test_edid_hdmi_1080p_rgb_yuv_dc_max_340mhz[256];
 extern const unsigned char test_edid_hdmi_1080p_rgb_yuv_4k_yuv420_dc_max_200mhz[256];
 extern const unsigned char test_edid_hdmi_4k_rgb_yuv420_dc_max_340mhz[256];
+extern const unsigned char test_edid_hdmi_4k_rgb_dc_max_600mhz_no_scdc[256];
 
 #endif // DRM_KUNIT_EDID_H_

-- 
2.56.1

