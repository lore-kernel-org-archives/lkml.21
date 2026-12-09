Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800902;
	b=uiWCUrsQELhlFafVHLbe5vnkJE/St0BXZt8lnz0LIlH4Vt0IidZbux/b0nnDIQEgfm9p
	 XhjU43wC35FadzFUx0w9qsLz9p1UqQRaNh68nVs9CW1i1ACmKuQ5BkeQvsqxUbDohZjWI
	 hL0/QdoFmbH9TygfvsV+fBtOP60Dt4bSUJIQtXe4A3LFXVshorIKtKp5o6U+iaHKTfb0i
	 hAx1krltWq1riLcXt6at1Zr7KWZWS71ZcYLCseR3BBc7Jmd0KaPdxNFKFRAmQMaeMJTTN
	 adZ5nZX+uutpc7k5y4f4LJd5aORcGldri+bJkcaXYqE+Z9yLbbSDhROgJMEH71LddHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rR+E0sPUkuIjJnFso683DY7g0sACW7Jy5z9rpwuy6Qs=;
	b=NclWxY9XIoDwykhHOy393GReVEb43a11KngP0DvPU0CzLkIZ0ADh9wjZQGCu8Srfa5YT
	 DXboJrAPupLP4Aqsm6HOH3cDmwtD0AJhmsuLPYgJk3MBBiiU6HfPsGvjYX+q3aAvz/IFw
	 adoQiZTuL3Ipp99HYTGiEgjk4yaQzPwzvq4pdJsEV8H+N7vCpdcKgzviS9ataVqIqqCaZ
	 oOPldQ1vOb3wv4nteQ8cwjsT861ZxejdjB8nz1CRFHhX9wNkhmgu45cMPBmTUbYCazxAz
	 6/7Fgj2ckWeHx8mgHURtl7p95BiLX1bwdLtiTDP79+LdVFWNyQt8X3+QQGUZgyV/XSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2lWif9g;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E641C606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E641C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2lWif9g
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so5389675e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800900; x=1797405700; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rR+E0sPUkuIjJnFso683DY7g0sACW7Jy5z9rpwuy6Qs=;
        b=M2lWif9gFvEYyblg8gduK6tgumibOG1rfC/T9NHZ6xsn1cT6jbPr1iYmlh3/4ojn0x
         pFDbn4pqvSmq6yhYZ+06wYNDGWVOM0Xvk3ey4BJPXLsDIEoNyaLT9+7OKqwW+nzpy6FY
         1i0+uS0XoRnT1cwsBvMZzLrdJ4/U86Yg9gG79ThU/TBK5YfiIf57apO7bvQhCrI5FWRb
         AIiH3exBXYjcNfBnpHUzkTHMFLBN6X7XeMRz6M1FtdWgh/dN1mEuOj/Q3C2J/RM3H0qW
         VsD29cj6Gc5SWfPFMOdMHdgUxtykHZLlyy1XwM5BrlHbo9Xzlrs3+LTa3INH9jW6JlW1
         ig2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800900; x=1797405700;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rR+E0sPUkuIjJnFso683DY7g0sACW7Jy5z9rpwuy6Qs=;
        b=XI/Xt0qP83IekA7o1j4MNZYg+JuJDzWYPIdxVTVtoAKicCvEcZpe3WeBMJ9f0IIA5H
         UseBRanyLdVYfAWDVy+hrI8rAdsMWT4uhBsd29sGz8Pgh10Ep5xvDcxVBISxM5oZJ6Nh
         z1L/5q52MnV3WxTg1YRmpHf1q0h3FpsPx8uOWMqRy/gnAN6A0DlSnb6wKnewK/6PPxXR
         OJOcU5D+KkyDmcJAK4p7MaBHWtZpKqhOgB8VtQmUmPdgYORZAZlB85PuwFwuK1iWBkiO
         R0lmyEOcPLS1iWcCnODpQ9NTN6FbrXp70nZB/9tYlDrDYBrufcFzj5l4OZqNCWMJM6Jm
         jw8g==
X-Forwarded-Encrypted: i=1; AL+hErEbruBISJp7Qq6gCloWxvAaxd43lRSV4kniGB9WOerateDwTruJ4CGb/lZWU0UR1MhcCvK9p9S0aGaBc/Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Iz+nUoM8EjfFSky2NA7/ct+t4BBcoJ3+JwCTix1qERVyibLeu
	Qx5s8rCw0YfQHb8XE/QdKIdU9E1au6cC/4x7gsVMSJqXr3wYM40aT6A+
X-Gm-Gg: AZFdTZfpFa9uYW5iAu8T46PcpTEbrgB4Vumeh8wFSKL5rTFEp2g4N6l0BuxWdUYOWbQ
	rXA9C1B1n0eQJWGmdmd45n/1gyPVKrFQYLzkpUAeOfOCNEXKgJj3jdRIO1PrlzZN7I5tbvp+EJk
	EzU/VcdqITmORN7dwPNrGF88qpcLfSp7MpFIst3jLEZretK7W34+OqhEd/Z0xqb09kcDlOmPFkr
	y3ASZs5e7+3UEw0GwZgj/DQPg/w8ouKAnoDgzG9jBTBUy3iqiySl+ZQDjRn/I365L6mgOdfPxpQ
	05llUj94kEJzY5bfUlu/ZyPE47TMNzhDtQYsJR+ref26FxVek+8mYduHwBwu8yhpNFC/5PEZ/cz
	V2gwT4kgJuHb4LEyH4hb76jwKGwsLDLmcUKgHAoIf8GQmBt9TtaT/9brZxRbtKFk9pz3fyNC2VL
	f9Y72oowFzL9FRUtP8SJtJ01aXsHR+/jwoQRNSFwuvkNFYO7Iw9jixliuK9VSwLvHNhDZfHTJok
	ywYB2KHDvUTfEZeiQy6obcne62LvpIpnabRskS7F6l3d+I2ks/PFAYTAyBdXkClmbkbks0PbFSx
	T+fbexSn6OouH2exao+/5/UTNeWitVCBofGChC3WIoGQ8ofuGkpZcnAPV14=
X-Received: by 2002:a05:600c:548d:b0:4bb:68c4:2044 with SMTP id 5b1f17b1804b1-4bc0ed2ff7bmr29982595e9.11.1796800900272;
        Tue, 08 Dec 2026 23:21:40 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm4376523f8f.52.2026.12.08.23.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:21:39 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 08:21:04 +0100
Subject: [PATCH v2 3/4] drm/vkms: add a KUnit test for the precomputed LUT
 table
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
Message-Id: <20261209-lut-v2-3-2011a8ad0c5f@gmail.com>
References: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
In-Reply-To: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mairacanal@riseup.net>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Arthur Grillo <arthurgrillo@riseup.net>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

build_lut_table() turns a per-pixel interpolation into a table lookup, so
a wrong entry changes the composed output with no other symptom.

Compare every entry against apply_lut_to_channel_value() for the same
channel and value, for a 4-entry uniform LUT whose channels differ and
for the non-uniform sRGB LUT. The check stops at the first mismatch and
prints its channel, value and both results.

The tables are built with apply_lut_to_channel_value(), so this proves the
lookup matches the interpolation, not that the LUT arithmetic is right;
vkms_color_srgb_inv_srgb() covers the latter.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/tests/vkms_color_test.c | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_color_test.c b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
index c3c61037cb71..b2151b92b278 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_color_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
@@ -86,6 +86,21 @@ static const struct vkms_color_lut test_linear_lut = {
 	.channel_value2index_ratio = 0xf000fll
 };
 
+/* Channels differ, so a table built with the wrong channel does not match. */
+static struct drm_color_lut test_distinct_array[] = {
+	{ 0x0000, 0x0000, 0x0000, 0 },
+	{ 0x1000, 0x6000, 0xb000, 0 },
+	{ 0x2000, 0x4000, 0x9000, 0 },
+	{ 0xffff, 0xffff, 0xffff, 0 },
+};
+
+static const struct vkms_color_lut test_distinct_lut = {
+	.y = test_distinct_array,
+	.lut_length = ARRAY_SIZE(test_distinct_array),
+	/* drm_fixp_div(drm_int2fixp(lut_length - 1), drm_int2fixp(0xffff)) */
+	.channel_value2index_ratio = 0x30003ll
+};
+
 static void vkms_color_test_get_uniform_lut_index(struct kunit *test)
 {
 	s64 lut_index;
@@ -381,6 +396,44 @@ static void vkms_color_ctm_3x4_bt709(struct kunit *test)
 	KUNIT_EXPECT_LT(test, out.b, 0x100);
 }
 
+static void vkms_color_test_check_lut_table(struct kunit *test,
+					    const struct vkms_color_lut *lut,
+					    const u16 *table)
+{
+	int i;
+
+	for (i = 0; i < LUT_RESERVED * LUT_TABLE_ENTRIES; i++) {
+		enum lut_channel channel = i / LUT_TABLE_ENTRIES;
+		u16 value = i % LUT_TABLE_ENTRIES;
+		u16 expected = apply_lut_to_channel_value(lut, value, channel);
+
+		if (table[i] != expected) {
+			KUNIT_FAIL(test, "channel %d, value %#06x: 0x%04x != 0x%04x",
+				   channel, value, table[i], expected);
+			return;
+		}
+	}
+}
+
+static void vkms_color_test_build_lut_table(struct kunit *test)
+{
+	const struct vkms_color_lut *luts[] = {
+		&test_distinct_lut,
+		&srgb_eotf,
+	};
+	u16 *table;
+	int l;
+
+	table = kunit_kzalloc(test, LUT_RESERVED * LUT_TABLE_ENTRIES * sizeof(*table),
+			      GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, table);
+
+	for (l = 0; l < ARRAY_SIZE(luts); l++) {
+		build_lut_table(luts[l], table);
+		vkms_color_test_check_lut_table(test, luts[l], table);
+	}
+}
+
 static struct kunit_case vkms_color_test_cases[] = {
 	KUNIT_CASE(vkms_color_test_get_uniform_lut_index),
 	KUNIT_CASE(vkms_color_test_lerp),
@@ -388,6 +441,7 @@ static struct kunit_case vkms_color_test_cases[] = {
 	KUNIT_CASE(vkms_color_srgb_inv_srgb),
 	KUNIT_CASE(vkms_color_ctm_3x4_50_desat),
 	KUNIT_CASE(vkms_color_ctm_3x4_bt709),
+	KUNIT_CASE(vkms_color_test_build_lut_table),
 	{}
 };
 

-- 
2.56.1

