Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890045;
	b=mck+JgWzGwmV76tyBCZ+XsmiWrrvgiFOFinQEVlXlgALv/UKBNITngdI9CqbhmuVXiFq
	 44vDXMKM70eayZ7sZgepip/NqYopIBI4RUehNNweA4lelc1bw2lz2LBnmqu5fq3vXCUoj
	 f7mutwrYtv+z8CRG0K3oRHjG/+pux1GUkVu9XV4r9XZj/UWKzLpvycyWP7EF/aqNwX8co
	 Hnw5SnFO0dmLCJHIlHHTBtsNjSjg4zpMcp1iRGwWjfZpYbA3NsFIQLan9bLQtOH+YCOZd
	 Zow3tTaW6NXHmzoUHVkq3Fe3TUD5gYEfbSB0P3ahLPOHibaac001PAP99yPq5+QQTqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jNYMppZjg59SlB0crJWhtTM6xqZHIPZ/g2F/6Oot1Wc=;
	b=oE/Mwp91z59efjblNUJE6qVvQ8h1SnPik5fLyem7rvTmogiyJba7vT6LRppSLFRfumbt
	 ETVvMAGNYDvKxOxWsabm9yH5gp8Hela3UTM/SIgGT8napCP8v/7O2KJQ5zEQPMBidP3sR
	 LdA44VG5N9JLx7gS31lqfI8tuBn10esRRfv/rTsPx2WeSkyn2tEGr1jRZzBMnzQt4B64t
	 8xC81fxu3zQCGP7zYAvjpA4nj54gdf5CPBqie4tuRzWVqLIcm2zGBN2wKPAuXLDInFkj7
	 hCdo+L0buI6WYZbywby7XhAtBDIKpjx7LNj7dIVOrDpjR/VuHJ743EaaWzNoB3GxbXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/QUHCVF";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0253606A321
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0253606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/QUHCVF
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so4967478f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795890043; x=1796494843; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNYMppZjg59SlB0crJWhtTM6xqZHIPZ/g2F/6Oot1Wc=;
        b=A/QUHCVFVsW1/Gr+uXnMvnOsGGVj52zuLdv3daxJIP9DYfYR7DnYGjXpwbvPjYPPFT
         0nvf+3JZakyqQ/z5TG3jNHtXGuNSDsj/0Q0BnGptR9e1iv7ERtjnGZTqVu+h5ixo6ok3
         y3Q8QFFZzHhtogPUbzhxSjegUY7zVz4XaW9NvTReLb6mlj/IZpA3fS4bkBeBH4xnv4I1
         Z16V4u8tCrcVWgDoZdZjCEggQ6oIllyvjP35IDxXRcGD6huI+8wlTUrn9rupptEfoNsw
         zq2Hlorj7eSx2XyBrQKySBEJ7OInJOvZqVLxAqXFEXJAxo3Or9AqtXhErib9Hvonpkog
         Mn1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890043; x=1796494843;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNYMppZjg59SlB0crJWhtTM6xqZHIPZ/g2F/6Oot1Wc=;
        b=W98jsajpNsqVpJeIB9mmde0vh1fHXxnzmC/amaq3vlMMjR1YQCLj1LErCcVe7fm4JZ
         ceoEl+5mavnG/VCTA79BRqx98JaJc/8KhhhTCLP1zkMGTQ/kHmup5bQNWewDl0xHrHaz
         suVKfAfTuB9ZAxIUkHUDcwTGjpxip3VdXltgLnHh1nIcunkYzrndKiQ8NBWG+jpq3V4A
         zf71xWNqhRYZBNJ6g2F6GMfVRsL2dt1t6Qb9j3luvXAV1zBN09suwsmt4NUtrDoEZuDY
         /NDdc5UhIIPXHhZtN8OJMLRUHyms9GyxZ+oWaHVAbMa7sAC92lQM09SZikssvMDJSNKn
         TJEw==
X-Forwarded-Encrypted: i=1; AL+hErETIWCZgElPkyjSzxMmrKG+oulbWc5KxluBQ5/2yBaMAj1I4Cvn+kS2sRfBnkNuCdGu6cT/HBfkBqmdntE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+O7PKegX9Nitoc+/2mMGlv3TWj+XNEA/W9ISS42d0pmiV1u2RN
	EXpojCeQipq2FUHU9/EFY37Q8z1KWJhN4FTmpgFAcL6VZPgchq+ZgkiB
X-Gm-Gg: AZFdTZenM/q06m4FBaOF6vWla7CXAh5QDe5vdIyZ9A+dYqSUSNT3PEHs4VXqz4TGE+H
	/uYpDJTFzUj4tRBIwO4aAfOgqSWFv473L9VOsuffwOf+X9guUKZ/wRuGnbrchVD/7AFhiOed0om
	E/hABAJDxLZrOmjmB3iMXOwTkcVeMz1+nXT7fRSSVBzs9mDolO/6PtGlbViar2JhTV71lz7LRQS
	YsPUPIs5xdQpzO0DMRHJ2PufosDxUTRx9EHLIha2wS3H8sUJ3hnwMZhqo1mCxVumpJdWzh0g0gk
	wIySAmbNxG1OTO20iR8PWxK0DRBeuvhNhBCcvy8RTNyaiRda0sNaTOhfDXFA6XAT+tnWDmlWHp9
	V6JBWA5HGqPjLqawbRlDLI9QoUA8hv2zJu4bMv3Yx5+CigNeyqIKKAJNLrFfbfn9lvxySVlglAQ
	BvLwOXZC+z4iSWLnN0VZBE85HQ/DRS+myw3m4MehyJt7ZEOjhFy1M+bQTs4Phjg6o4srmD95kZk
	j20UjkoNR70yQ31QTBlCD7drBpoyXreB9S4EQ2vzF5awa8QBKh3lRD/qYj/GM2XBBve1ftK0go3
	ss2OczBgusTl3zkPNDmuhUzwQ3gjrWz4fOfY2w==
X-Received: by 2002:a05:600c:3113:b0:4bb:693e:4c8e with SMTP id 5b1f17b1804b1-4bb88816a53mr607500035e9.21.1795890043043;
        Sat, 28 Nov 2026 10:20:43 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1101005055e9.13.2026.11.28.10.20.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:20:42 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Sat, 28 Nov 2026 19:19:45 +0100
Subject: [PATCH v2 7/7] drm/vkms: add KUnit coverage for the 3D LUT and
 multiplier colorops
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
Message-Id: <20261128-colorop-v2-7-6e76c66cf1eb@gmail.com>
References: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
In-Reply-To: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Alex Hung <alex.hung@amd.com>, 
 Robert Mader <robert.mader@collabora.com>, 
 Harry Wentland <harry.wentland@amd.com>, Simon Ser <contact@emersion.fr>, 
 Daniel Stone <daniels@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

The 3D LUT test uses a 2x2x2 identity LUT with inputs that reach all six
tetrahedra, and checks that values outside [0, 1] saturate. The
multiplier test covers gains of 1.0, 0.5, 2.0 and -0.5.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/tests/vkms_color_test.c | 105 +++++++++++++++++++++++++++
 1 file changed, 105 insertions(+)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_color_test.c b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
index 0d68de6462d9..15f71a977ed9 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_color_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
@@ -205,6 +205,108 @@ static void vkms_color_test_lut32_single_entry(struct kunit *test)
 						     0xffff, LUT_RED));
 }
 
+/*
+ * A 2x2x2 identity LUT: every corner maps the axis index to the same
+ * value, so any input has to come back unchanged. The entries are ordered
+ * with red as the fastest moving index, as the uapi documents.
+ */
+static const struct drm_color_lut32 test_lut3d_identity[] = {
+	{ 0x00000000, 0x00000000, 0x00000000, 0 },
+	{ 0xffffffff, 0x00000000, 0x00000000, 0 },
+	{ 0x00000000, 0xffffffff, 0x00000000, 0 },
+	{ 0xffffffff, 0xffffffff, 0x00000000, 0 },
+	{ 0x00000000, 0x00000000, 0xffffffff, 0 },
+	{ 0xffffffff, 0x00000000, 0xffffffff, 0 },
+	{ 0x00000000, 0xffffffff, 0xffffffff, 0 },
+	{ 0xffffffff, 0xffffffff, 0xffffffff, 0 },
+};
+
+static void vkms_color_test_lut3d_identity(struct kunit *test)
+{
+	static const struct {
+		u16 r, g, b;
+	} cases[] = {
+		{ 0x0000, 0x0000, 0x0000 },
+		{ 0xffff, 0xffff, 0xffff },
+		{ 0x8000, 0x8000, 0x8000 },
+		{ 0xffff, 0x0000, 0x0000 },
+		{ 0x0000, 0xffff, 0x0000 },
+		{ 0x0000, 0x0000, 0xffff },
+		{ 0x8000, 0x4000, 0x1000 },
+		/* One input per tetrahedron the lists above do not reach. */
+		{ 0x9000, 0x1000, 0x5000 },
+		{ 0x5000, 0x1000, 0x9000 },
+		{ 0x1000, 0x9000, 0x5000 },
+		{ 0x1000, 0x5000, 0x9000 },
+	};
+
+	for (size_t i = 0; i < ARRAY_SIZE(cases); i++) {
+		struct pixel_argb_s32 pixel = {
+			.r = cases[i].r,
+			.g = cases[i].g,
+			.b = cases[i].b,
+			.a = 0xffff,
+		};
+
+		apply_3dlut_to_pixel(&pixel, test_lut3d_identity, 2);
+
+		KUNIT_EXPECT_EQ(test, cases[i].r, pixel.r);
+		KUNIT_EXPECT_EQ(test, cases[i].g, pixel.g);
+		KUNIT_EXPECT_EQ(test, cases[i].b, pixel.b);
+		KUNIT_EXPECT_EQ(test, 0xffff, pixel.a);
+	}
+}
+
+/* A value outside [0, 1] saturates at the LUT input instead of wrapping. */
+static void vkms_color_test_lut3d_clamp(struct kunit *test)
+{
+	struct pixel_argb_s32 pixel = {
+		.r = -1,
+		.g = 0x10000,
+		.b = 0xffff,
+		.a = 0xffff,
+	};
+
+	apply_3dlut_to_pixel(&pixel, test_lut3d_identity, 2);
+
+	KUNIT_EXPECT_EQ(test, 0x0000, pixel.r);
+	KUNIT_EXPECT_EQ(test, 0xffff, pixel.g);
+	KUNIT_EXPECT_EQ(test, 0xffff, pixel.b);
+}
+
+static void vkms_color_test_multiplier(struct kunit *test)
+{
+	struct pixel_argb_s32 pixel;
+
+	/* 1.0 leaves the pixel unchanged. */
+	pixel = (struct pixel_argb_s32){ .r = 0x8000, .g = 0x4000, .b = 0x2000 };
+	apply_multiplier_to_pixel(&pixel, 1ULL << 32);
+	KUNIT_EXPECT_EQ(test, 0x8000, pixel.r);
+	KUNIT_EXPECT_EQ(test, 0x4000, pixel.g);
+	KUNIT_EXPECT_EQ(test, 0x2000, pixel.b);
+
+	/* 0.5 halves every channel. */
+	pixel = (struct pixel_argb_s32){ .r = 0x8000, .g = 0x4000, .b = 0x2000 };
+	apply_multiplier_to_pixel(&pixel, 1ULL << 31);
+	KUNIT_EXPECT_EQ(test, 0x4000, pixel.r);
+	KUNIT_EXPECT_EQ(test, 0x2000, pixel.g);
+	KUNIT_EXPECT_EQ(test, 0x1000, pixel.b);
+
+	/* 2.0 doubles every channel. */
+	pixel = (struct pixel_argb_s32){ .r = 0x4000, .g = 0x2000, .b = 0x1000 };
+	apply_multiplier_to_pixel(&pixel, 1ULL << 33);
+	KUNIT_EXPECT_EQ(test, 0x8000, pixel.r);
+	KUNIT_EXPECT_EQ(test, 0x4000, pixel.g);
+	KUNIT_EXPECT_EQ(test, 0x2000, pixel.b);
+
+	/* A negative gain flips the sign; the composer clamps it at the end. */
+	pixel = (struct pixel_argb_s32){ .r = 0x8000, .g = 0x4000, .b = 0x2000 };
+	apply_multiplier_to_pixel(&pixel, (1ULL << 63) | (1ULL << 31));
+	KUNIT_EXPECT_EQ(test, -0x4000, pixel.r);
+	KUNIT_EXPECT_EQ(test, -0x2000, pixel.g);
+	KUNIT_EXPECT_EQ(test, -0x1000, pixel.b);
+}
+
 static void vkms_color_srgb_inv_srgb(struct kunit *test)
 {
 	u16 srgb, final;
@@ -474,6 +576,9 @@ static struct kunit_case vkms_color_test_cases[] = {
 	KUNIT_CASE(vkms_color_test_lut32_three_points),
 	KUNIT_CASE(vkms_color_test_lut32_single_entry),
 	KUNIT_CASE(vkms_color_test_lut32_descending),
+	KUNIT_CASE(vkms_color_test_lut3d_identity),
+	KUNIT_CASE(vkms_color_test_lut3d_clamp),
+	KUNIT_CASE(vkms_color_test_multiplier),
 	KUNIT_CASE(vkms_color_srgb_inv_srgb),
 	KUNIT_CASE(vkms_color_ctm_3x4_50_desat),
 	KUNIT_CASE(vkms_color_ctm_3x4_bt709),

-- 
2.56.1

