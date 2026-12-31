Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798695185;
	b=p11gGX00bAJ+AI7Yeeh3s88Ssq7EsiwiR/8p9Sn7bS6cmEZRyxn3iJe97FZ9CC120upi
	 dMyXuVla88xWx4kmwTOrzU3z1Kyvw1DUKrL20QwORIluZw0yGrPLQoe1kMkfwO3YX5Bvr
	 UqBx8tXHEINTkZM5Hsbjdw4wm/lFWfD0Cgi3Kzd9OxccuMipVBVhYmeQHyviAbKHqIKK2
	 Nka2/s/14qy16UxLlAG4pcZw3WRf4+azPwzzN8g1E5u5Qy/WGBsNe8VOjpKDncQCyo30x
	 NHJBT0T2v9qPp6UmxvEDZ5jObeV9vRuzq4uRKQ0Zq5/wCkQuukI/S0ZBePcFX7kuALw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798695185;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y7uVaT59ccv+9hGNZGTiO4KRxOlqLsCPbfm5op2Voco=;
	b=vgEsZDaJugg3d7hxY1hj/EsNlhOiShnQwP504KuABd8J+k1QSOMCKeZw1EySkdNaNVqS
	 JiPmjjfOVjWBPqVtakNvp4O2lAO1YJUHUH4c2Z7skQvRTQS0DpKlWUKH0i9G6ovPlWA4D
	 MskZNH0lkG/s3BPQrRYoqy//NGhYFNA4XUTz+NDjy850FTyh1kMGQog4qrnnFxPccSgMP
	 CHz/fVGCEXBcCUfjOeo4wl5w7k+/cdv5rDW11u+G9xFAl6EOe1wY74KmuY9BOgQ0b6ZPK
	 sHPeJVxsMdHfflAtpEgBq9seyL1+gRmxeZ5ghfho/oP3hBqIR4CgqGp7kWmym1BA55g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3LYRKvD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2955606A686
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3LYRKvD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798695185;
	b=wDzBUwMSy+dzWCiUwwd94rBEXlT/72nG1nen66/fayiCoTinp3cjRYOd3y8c6TL72SuU
	 dUtUwpqmBrYXKI4X+2i+k+q91U0+Q1JtXajR0qZI3xS7M0ZVi+47h6/L3H+pLgyOBo5Er
	 Zf0Um7nsWN8k2gTbYCBkFQujVUMalTWEjJ+5Kui926FHey7GH77P9qgnbXRVPMT92pwUB
	 NpPEEQEAtqkY2Drg7zyrc7VE9YNrRylELxD+RXhF7msAzQFis967R2co/KT3PjncfcEV7
	 eogdNtsYHaxKL3AydF/7rexfietvEkiwmQNA7UxHsRpgwZyIwUh0UOd5cgfLSth0aKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798695185;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y7uVaT59ccv+9hGNZGTiO4KRxOlqLsCPbfm5op2Voco=;
	b=TRSNca8KKTKV22+JVpnZTlvFSKmspH0IyLozVLmZqvNAVQ/ja+eOETzgG6UBCn7FW4yJ
	 LKNXyKAJDdqWZ325hP632QYT9WFEMlmy3OKI/ubL57c0NKaUzHVlLwCmjckI0wd3OGI99
	 z6w/eeQIyzvij6iXQ9J8JNiz0ZU3zLJWUW8Sulr+OcLL31SQohVZMyUaYvWfoD9uCo/gC
	 LAWXz9taY7+7bdeCsq+R0G2p5awsv/5VfY62FyGVDRxae6HyDfld5LzwjaHmoVbreLGI0
	 4eb9zs4DjFhw+Y1AbspPkVTlGA9m1tmnMKe7ljTZAZwiIHQeVtR2FuIIv7yOzuBYXsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D70BB1F000DD;
	Thu, 31 Dec 2026 05:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798695185;
	bh=y7uVaT59ccv+9hGNZGTiO4KRxOlqLsCPbfm5op2Voco=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I3LYRKvD3kUxVP3Jl4aDWxGirKWvpm9veukIc97ZiHD9Jui2A3rSyk6Wnw0Tlzy57
	 O+txWBSCNgLkmfOjcDiRMk40E34dg7nH1i99NtQUp+PJkN/wyVtHW4IVTshaEZi/0B
	 DBTfaw/0PRj9U69nc2ExWNXOZbg6BpFKx2OuukXi0svGo93D4VnZCoH4P3Gv2i8ISL
	 UbdVQ4b5PZoVXw4fW9FttFfeHQhUugmbGKTDDm7W9tScVVK9akPqX3lx2WjQJTlnP0
	 akuF5xswz4DTOXWaC1ZDK7K5FiBOXfgnUdc1VwDWnZFWoqV0TpMPjM/rHEG2SYf5KF
	 B6S9uuI3DFPiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62C4358D86;
	Thu, 31 Dec 2026 05:33:04 +0000 (UTC)
From: Sidharth Saha via B4 Relay <devnull+ssaha2000.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 22:33:01 -0700
Subject: [PATCH v4 3/3] drm/vkms: Add KUnit tests for RGB565 and BGR565
 read conversions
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
Message-Id: <20261230-rgb565-test-v4-3-df36eee3529b@gmail.com>
References: <20261230-rgb565-test-v4-0-df36eee3529b@gmail.com>
In-Reply-To: <20261230-rgb565-test-v4-0-df36eee3529b@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Sidharth Saha <ssaha2000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798695183; l=5405;
 i=ssaha2000@gmail.com; s=20261116; h=from:subject:message-id;
 bh=lu9qCBaC0+JFIGRLFa+JFVpwP/3xyCnpsJlEMejchHY=;
 b=WuMHycXPKzy6yGa+xSXrlNfYGFjP5w7GOcDS+VtGpQrXB32ghIHKtVTiP+E7BAuAz2V3ej8/j
 AVPw33DFC4PCQkWgXN1QWGcoCY/YTgjjPocr31eXWI7I+56j9PzTkc5
X-Developer-Key: i=ssaha2000@gmail.com; a=ed25519;
 pk=wMWW9xOklVZkO7Yh4yIXvhVVRs/3ROsqgjTt8XBGybI=
X-Endpoint-Received: by B4 Relay for ssaha2000@gmail.com/20261116 with
 auth_id=1541
X-Original-From: Sidharth Saha <ssaha2000@gmail.com>
Reply-To: ssaha2000@gmail.com
Content-Transfer-Encoding: 7bit

From: Sidharth Saha <ssaha2000@gmail.com>

argb_u16_from_RGB565() and argb_u16_from_BGR565() now use the
channels_to_argb_u16() helper added in commit 3d50b0358bb1 ("drm/vkms:
add a helper for channel to argb_u16 conversion"). Test them against
hand-computed values, using the same table-driven layout.

Make both functions visible to KUnit.

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
Acked-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
---
 drivers/gpu/drm/vkms/tests/vkms_format_test.c | 41 +++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_formats.c           |  6 ++--
 drivers/gpu/drm/vkms/vkms_formats.h           |  2 ++
 3 files changed, 47 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_format_test.c b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
index 674e9406d699..3cb92e4c9235 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_format_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
@@ -392,10 +392,51 @@ static void vkms_format_test_argb_u16_from_u8(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, out.a, 0xffff);
 }
 
+struct u16_565_read_case {
+	const char *name;
+	struct pixel_argb_u16 (*read)(const __le16 *pixel);
+	u16 in;
+	u16 r, g, b;
+};
+
+static const struct u16_565_read_case u16_565_read_cases[] = {
+	{ "RGB565/zero",       argb_u16_from_RGB565, 0x0000,     0,     0,     0 },
+	{ "RGB565/max",        argb_u16_from_RGB565, 0xffff, 65535, 65535, 65535 },
+	{ "RGB565/red-only",   argb_u16_from_RGB565, 0xf800, 65535,     0,     0 },
+	{ "RGB565/green-only", argb_u16_from_RGB565, 0x07e0,     0, 65535,     0 },
+	{ "RGB565/blue-only",  argb_u16_from_RGB565, 0x001f,     0,     0, 65535 },
+	{ "RGB565/low",        argb_u16_from_RGB565, 0x0821,  2114,  1040,  2114 }, /* 1,1,1 */
+	{ "RGB565/mid",        argb_u16_from_RGB565, 0x8410, 33825, 33288, 33825 }, /* 16,32,16 */
+	{ "RGB565/distinct",   argb_u16_from_RGB565, 0xfc00, 65535, 33288,     0 }, /* 31,32,0 */
+	{ "BGR565/zero",       argb_u16_from_BGR565, 0x0000,     0,     0,     0 },
+	{ "BGR565/max",        argb_u16_from_BGR565, 0xffff, 65535, 65535, 65535 },
+	{ "BGR565/red-only",   argb_u16_from_BGR565, 0x001f, 65535,     0,     0 },
+	{ "BGR565/green-only", argb_u16_from_BGR565, 0x07e0,     0, 65535,     0 },
+	{ "BGR565/blue-only",  argb_u16_from_BGR565, 0xf800,     0,     0, 65535 },
+	{ "BGR565/low",        argb_u16_from_BGR565, 0x0821,  2114,  1040,  2114 }, /* 1,1,1 */
+	{ "BGR565/mid",        argb_u16_from_BGR565, 0x8410, 33825, 33288, 33825 }, /* 16,32,16 */
+	{ "BGR565/distinct",   argb_u16_from_BGR565, 0x041f, 65535, 33288,     0 }, /* 31,32,0 */
+};
+
+KUNIT_ARRAY_PARAM_DESC(u16_565_read, u16_565_read_cases, name);
+
+static void vkms_format_test_argb_u16_from_le16(struct kunit *test)
+{
+	const struct u16_565_read_case *c = test->param_value;
+	__le16 px = cpu_to_le16(c->in);
+	struct pixel_argb_u16 out = c->read(&px);
+
+	KUNIT_EXPECT_EQ(test, out.r, c->r);
+	KUNIT_EXPECT_EQ(test, out.g, c->g);
+	KUNIT_EXPECT_EQ(test, out.b, c->b);
+	KUNIT_EXPECT_EQ(test, out.a, 0xffff);
+}
+
 static struct kunit_case vkms_format_test_cases[] = {
 	KUNIT_CASE_PARAM(vkms_format_test_yuv_u16_to_argb_u16, yuv_u16_to_argb_u16_gen_params),
 	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_to_packed, packed_write_gen_params),
 	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_from_u8, u8_read_gen_params),
+	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_from_le16, u16_565_read_gen_params),
 	{}
 };
 
diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index ed76d926bb88..6adff4b87b26 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.c
+++ b/drivers/gpu/drm/vkms/vkms_formats.c
@@ -251,21 +251,23 @@ static struct pixel_argb_u16 channels_to_argb_u16(u16 in_r, u16 in_g, u16 in_b,
 	return out_pixel;
 }
 
-static struct pixel_argb_u16 argb_u16_from_RGB565(const __le16 *pixel)
+VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_RGB565(const __le16 *pixel)
 {
 	u16 rgb_565 = le16_to_cpu(*pixel);
 
 	return channels_to_argb_u16((rgb_565 >> 11) & 0x1f, (rgb_565 >> 5) & 0x3f,
 				    rgb_565 & 0x1f, 0xffff, 5, 6, 5, 0);
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_from_RGB565);
 
-static struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel)
+VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel)
 {
 	u16 bgr_565 = le16_to_cpu(*pixel);
 
 	return channels_to_argb_u16(bgr_565 & 0x1f, (bgr_565 >> 5) & 0x3f,
 				    (bgr_565 >> 11) & 0x1f, 0xffff, 5, 6, 5, 0);
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_from_BGR565);
 
 VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel)
 {
diff --git a/drivers/gpu/drm/vkms/vkms_formats.h b/drivers/gpu/drm/vkms/vkms_formats.h
index 368b778592d4..32d6f8f12bf5 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.h
+++ b/drivers/gpu/drm/vkms/vkms_formats.h
@@ -22,6 +22,8 @@ struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel);
 struct pixel_argb_u16 argb_u16_from_BGR233(u8 pixel);
 void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
 void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
+struct pixel_argb_u16 argb_u16_from_RGB565(const __le16 *pixel);
+struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel);
 #endif
 
 #endif /* _VKMS_FORMATS_H_ */

-- 
2.53.0


