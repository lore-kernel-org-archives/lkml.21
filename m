Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801347;
	b=qYssqbGaLPkVPg4DeSmeamhN4zF2pI9IxK2swu8DEzvugbdqyXBWh6+ounb67GnKOe95
	 igF32qrUndipCWwpTogwBJogL0UN34X28Py3etFa/2pR4txHsRWbD1oHT9D0wNoXqKObJ
	 GzN8ZykbpXtX4AMJq4Yrc0uhTQCvG0stWxuEKm/hq6z/eH7EafJQ2lhuShqnZHYBcG+KY
	 H9SftEyYWAf9pVzNSO1aeZOTBtFBRSUSI3Iwn5LCRtTXqhVWIUiKwXkrjxA5rTfUGbUxk
	 Lspi0dr0bEzCwHIMmk3Rv/BO0ikiag+KKsquHy62lU37Pp38AgAnLymm6dMzwvo40kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OzC+6v7FexK/eLc6YRwPxayblW+FQxhoLUJDvFVqrCw=;
	b=gzVkbsKYULAimUIyS9grWlAE4F/BDmrIJ6QIx3nwyJrfrx9AIbV438eRaWf4OBJLbZmB
	 5htC4fw/tJqLBbwdw60hWcSWFEcrqGlz0+Vb0Mp9Bp74ZDuOpPUDdyUcy6fUyqHlb+k7b
	 atTKAul9GfbStH3tVu33EusTR4Qf3brwVJlSkYgyZ22SVBPhDjWFsaR67uM3xlphx4kEU
	 mSbPSt2d1OjSSQatUjDXbOeahKgwHiS2ZeySL5SGxISUXX/UJGIfVHciTZJA2gWV6fG4l
	 2pFpOkHXx8VMS/boO5cZpMke351TFDCIeWX3dPN8raFYHoOM2JzxtSDHw8fGpQisfHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AyV/yq4N";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAD5606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FAD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AyV/yq4N
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49412eb1474so380143f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801346; x=1797406146; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OzC+6v7FexK/eLc6YRwPxayblW+FQxhoLUJDvFVqrCw=;
        b=AyV/yq4N9EjHiPpIdPWnwrKT6pYfWYYNM5WW22U+gty7gOn+1IHX0e0JMTH5SQhb2N
         5RZcuAros6pylL23L9aBfGZiDN5Nw0AmTHzrqIiXPESb17EI6w6oCmVLWePxDF/GlGZl
         9nyk/GcGWxVmhHRru4An9WNmRtaG8g+HK6sPbQ3wcabGCaouZ5cYzqqq8zoiRkraz89x
         Bk6C03X2OxwDoGci3twyWl5ojjAAbPcdTCyAACEpBhhKJOb6/b0PE5/mlcevDeFdUKxl
         IBorHzebSbxIQmjjb3XQJrn7fjWaDpm84UJjo7CeWJc/TGRK0XWolojUXL1yoIfG37LX
         ETvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801346; x=1797406146;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzC+6v7FexK/eLc6YRwPxayblW+FQxhoLUJDvFVqrCw=;
        b=Noajp9uX5RhUfV7xwFjDUGo2f4/8TfRrVGR2+tH3hkcSGgPYNyIaWlThks44zOD6p/
         N70ydApJXlIQs7eOu3oGYAb0H/vTqeTLzOmjZ/4Xi54tkIHUhB3SsyD8Dxn3CXesnYHy
         1DSIjr27RPJUe+ownakNxGIFbTNlc3aPayWNY6byorUSyhjRKNzwFVkjbVaAwmVkSzan
         /HpPb2LM+xgaMcp7kNPx9AsYiRwbsftRiCVxZwxCad0U8HzRseRYYNDz5pPsmFeF4xqo
         LOjnAAAY00cVxdpgdArKRTT379FaByk/4bU6BntwIy2eiceZzVf5PypH2wmTABdsOpGi
         5qNw==
X-Forwarded-Encrypted: i=1; AL+hErGCysQKSDIinmyOFjVgF0JGfmvDg4b7zXZE4hXejQ9eDu+5vg9rbC1MTcYqabrfIhhlE+qIjk76AfwWdng=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu9pdNtuZeMSLavJdCTFXCcwXe6Jp0VzPeZZNn+nys7hFGyEwu
	R+okX3FTTL/ebOdYJzlYNtJz+ClMkN8BOEZnbFqNa700/feF5LQg5Ujq
X-Gm-Gg: AZFdTZeK892tyghhm2iTz66GPWg4t84J3KGXjdIDUPcNw9Lpcgh13WbBJTu2Q7PZVXQ
	ymODMoDzED5LmzJsGtMoLRc7b6hbbfRcmolx+BJD93LbkOhTBk5Av5PvnzlI/7+JbFBsVWOsa+8
	bJ4POFfErDksZmYK3pVXUc7PYDhUh6NKftmxtvNiNQhB64lzq/h+tive2lihfYKFgqvYcs6r4EO
	y/8jITfzRLnsEWm8Tz8VE0vARrj6eeEyXGHShhgNW6yChkS7JD8H0Y68GITY7oB+Mwhi/mmXCbz
	SM3UJF5wERVYzShhjo4JCJECm6g2E+W3n+vYlAha59Dfa4dVXXgANqUDZcvO5NEKlOOlQjl4+4q
	Kgv4Gy+xP9Uiw80nsAsi5JAzPYSGfQhwVzq4Rb4C5YhA+8/BEof6iiVm0f0GW8xam+OoqGI7T6i
	BV/VAbC8d9StyQ4xPDp4DZkJT0cBeJAvqwv7nWB+bP7eF6VRLoxrO/aMjoSnX0wLDakiE21QXCJ
	2qFEfdd6AvkhwvbuLTcqjtq+j7Si10c9ipCJtx1pksA5CGxCXP5moioOFpHBM+KCnaigVEzSDqg
	/gramNdXGSkY9ucd+kpwIBrZhERFleWYbkmBdg==
X-Received: by 2002:a05:6000:454f:b0:4b7:6dcb:e90c with SMTP id ffacd0b85a97d-4e04b4a34c2mr2124094f8f.17.1796801345719;
        Tue, 08 Dec 2026 23:29:05 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006239sm4104600f8f.33.2026.12.08.23.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:29:05 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 08:28:36 +0100
Subject: [PATCH RESEND v2 3/4] drm/vkms: add a KUnit test for the
 precomputed LUT table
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
Message-Id: <20261209-lut-v2-3-38e1ed2ce47c@gmail.com>
References: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
In-Reply-To: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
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

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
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

