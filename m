Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797890000;
	b=1rhdpLzZb1sUt+MhcVKwbSiuWhE5JcYHShxKYqywLzO9bvzhlmluEV4ervVyMmEIT2/Y
	 bjlxc3VgdoiqdKKBXjIALifLVzTqOl8H+bifHjvDeZhOiNgiTUu7k19vEbqlvz4rZhpd0
	 dTpLiqNjfFM5h9cCIEnOw516yKkpx9nMxdCuo7W5/8XeRHC+cVfIIWzOT2xCi2HXOGhij
	 DLpWwOSrzHx8+gxQKNbYca9fMCUnT7C20ZYM5bx+bmb1z8pj64rCBQgB5bb33Z50NFVBv
	 r31eLdv50nW5zPhBhdAOcMqAwtyxmPMV7bD1ENYZu1lXQTCx1aTbNxuZGGBhMXBqSFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890000;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wbFojm8D6tDu7vrv4gYdVAEwrod6Pz4lHqpj6HjRXfQ=;
	b=JF7MkgojJq6THWVAtIC77qcMl5N5skspV0GBINc/33nIBPMG7utKsM/UTQhOTeJ41Oax
	 bHz0tkbtnnz0GGyqeK/MkvZ/IfKCShA8b/FJk3Ro5B0mgcG1J51KMKLRc2CqlqGmxs/B2
	 16/cNdBJP3M3rUrOOElAxcC29U6dQIVlSTPjlXC8TagiTpci7QGsSmioAWnha6acas+YC
	 4DATB8MLuB+ZEiN/KpTGaBFV94Pm//KSYJ3WWD8dDVV/sh36SXR/lnjtU8ohAPYrQiL1P
	 xgO/25Gp7NK2eRfnnD66BBKq9wU9uY4ZHum2CYjAczyAlrnPSQ5/3HnlFnGzZyI80fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Fn0Xt/m/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B154606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fn0Xt/m/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797890000;
	b=y7OYODIoBm2hMRplYEBWu31rAjCS7UHclaK3jyCjZ3htAdbD1rCnhu5UPEfX1zLOdlhC
	 +7HI5/SwVHuC+kkjpJMQY2h2+5hEJg6sKcSBPSVcxqYkOLVOdbymlW7Ed2KvXwmV5a0H5
	 1gSB11InhWjC+4nQhmXjVf+nON+n1+UjvAmgiCdZ1KmmwaPtA6SBkB0XE0gaqFj1aOE3q
	 AJw9sVxXRyFCfMOkG62UOYu0XG5nbDlpcUFx465DMzSTyi7PaM7rUxfoAf8fkN82RRHBr
	 hmnC7/mi+/YkhKk5BQMos3/4gFWh4fh1ogQ8n0BHLRxfxuq4dFfREknIF4mBtM/VgcQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797890000;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wbFojm8D6tDu7vrv4gYdVAEwrod6Pz4lHqpj6HjRXfQ=;
	b=hVV1OtnHzCE9is8XkRBsJ0suLEPqKi1zJaPcUa/ZAb7Z0Ty7fZcseF34X8BiHdcmYku3
	 1DSVFI59cj+37UKWi/eoVTF+425CgJ9pMIezU1UNFNNhJ5I+0YV1bConkTml+sCu3+RhY
	 JziHSN+ZgCILfDDZHCkz1DgmbVLDMauabQ4muPQSSm6rnUOkvSb68GuXlM1cY6OWz6uHa
	 BdBXJaej2N81nutDaGU857m9kFi3oPKo3pIehcqaZcs4YIA9StcwcGDcoi5IkDSPStwqk
	 qVgERYiXuy/IvxbeL+esTIj/ePNoVTAjD0XFDkREkitZgO7ddIYwglMynLRI6ft/6UQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9BD1F1F000DB;
	Mon, 21 Dec 2026 21:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890000;
	bh=wbFojm8D6tDu7vrv4gYdVAEwrod6Pz4lHqpj6HjRXfQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Fn0Xt/m/Wbg9lZCkpiigf/h7y2IB9t4DNnSUh6BYdL7uDnwxSWOiR2D8i+SpPgfv3
	 lRR5WaynmQrUsdTJENjuc42yfQzuVQKBqdJN3LfR/ezAhEyhkPoBdZmP8Ug3IO0xTS
	 wrlulB/M+8cmP/vLoTEGxusmrVIyZtLzBvfTwXaQBz0yeKR5yEP6ItW5VMirfFO8D+
	 jOjbtiqTzIYAIZW4pV4VHcINkxZ+cNFZPww7K70eeA6p48l97WmHFKY3h1HrQQkW9M
	 qQNrXEmAgrTBUHmIoXnhBlCDY/KnNz9QkUZkROiYYCkjcjfoMi0cniNoA3FfzKzXAZ
	 K0eBfe3v474ww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2F886564A5;
	Mon, 21 Dec 2026 21:53:19 +0000 (UTC)
From: Sidharth Saha via B4 Relay <devnull+ssaha2000.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 14:53:18 -0700
Subject: [PATCH v2 2/5] drm/vkms: Add KUnit test for BGR565 writeback
 conversion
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
Message-Id: <20261221-rgb565-test-v2-2-f6826e52c6f8@gmail.com>
References: <20261221-rgb565-test-v2-0-f6826e52c6f8@gmail.com>
In-Reply-To: <20261221-rgb565-test-v2-0-f6826e52c6f8@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Sidharth Saha <ssaha2000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797889998; l=3282;
 i=ssaha2000@gmail.com; s=20261116; h=from:subject:message-id;
 bh=gr8IUeqagBnAES6Tx7BRMX5Vr60kPGieBm7GTL6wGAg=;
 b=+MfGvbXqOxRa7z3XjsXmTrmNB/KZjE6eMZ/1q2w43Ah7lhtKAZz1K9Zg6wrtZvIwjkYNwonoY
 V+4YB0he/jUA6EwyUhGzDK2z/O0ha9RpDe5pvzI69srYOZBgQnZPkO6
X-Developer-Key: i=ssaha2000@gmail.com; a=ed25519;
 pk=wMWW9xOklVZkO7Yh4yIXvhVVRs/3ROsqgjTt8XBGybI=
X-Endpoint-Received: by B4 Relay for ssaha2000@gmail.com/20261116 with
 auth_id=1541
X-Original-From: Sidharth Saha <ssaha2000@gmail.com>
Reply-To: ssaha2000@gmail.com
Content-Transfer-Encoding: 7bit

From: Sidharth Saha <ssaha2000@gmail.com>

Reuse the RGB565 writeback cases to test argb_u16_to_BGR565(), which
packs the same 5/6/5-bit channels with red and blue swapped. The
distinct-channel case checks that red and blue land in the right bits.

Make argb_u16_to_BGR565() visible to KUnit so the test can call it.

Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
---
 drivers/gpu/drm/vkms/tests/vkms_format_test.c | 15 +++++++++++++++
 drivers/gpu/drm/vkms/vkms_formats.c           |  3 ++-
 drivers/gpu/drm/vkms/vkms_formats.h           |  1 +
 3 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_format_test.c b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
index 9de1054ad554..f4299c15d41d 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_format_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
@@ -301,9 +301,24 @@ static void vkms_format_test_argb_u16_to_RGB565(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, v & 0x1f, c->b);
 }
 
+static void vkms_format_test_argb_u16_to_BGR565(struct kunit *test)
+{
+	const struct rgb565_case *c = test->param_value;
+	__le16 out;
+	u16 v;
+
+	argb_u16_to_BGR565((u8 *)&out, &c->in);
+	v = le16_to_cpu(out);
+
+	KUNIT_EXPECT_EQ(test, v & 0x1f, c->r);		/* red: low bits */
+	KUNIT_EXPECT_EQ(test, (v >> 5) & 0x3f, c->g);
+	KUNIT_EXPECT_EQ(test, (v >> 11) & 0x1f, c->b);	/* blue: high bits */
+}
+
 static struct kunit_case vkms_format_test_cases[] = {
 	KUNIT_CASE_PARAM(vkms_format_test_yuv_u16_to_argb_u16, yuv_u16_to_argb_u16_gen_params),
 	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_to_RGB565, rgb565_gen_params),
+	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_to_BGR565, rgb565_gen_params),
 	{}
 };
 
diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index 5a35c3b4444c..4a917d3b6a10 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.c
+++ b/drivers/gpu/drm/vkms/vkms_formats.c
@@ -704,7 +704,7 @@ VISIBLE_IF_KUNIT void argb_u16_to_RGB565(u8 *out_pixel, const struct pixel_argb_
 }
 EXPORT_SYMBOL_IF_KUNIT(argb_u16_to_RGB565);
 
-static void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
+VISIBLE_IF_KUNIT void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
 {
 	__le16 *pixel = (__le16 *)out_pixel;
 	u16 r, g, b;
@@ -713,6 +713,7 @@ static void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pi
 
 	*pixel = cpu_to_le16(b << 11 | g << 5 | r);
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_to_BGR565);
 
 static void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
 {
diff --git a/drivers/gpu/drm/vkms/vkms_formats.h b/drivers/gpu/drm/vkms/vkms_formats.h
index 2b8a1c4a5d46..135bb60a554b 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.h
+++ b/drivers/gpu/drm/vkms/vkms_formats.h
@@ -17,6 +17,7 @@ void get_conversion_matrix_to_argb_u16(u32 format, enum drm_color_encoding encod
 struct pixel_argb_u16 argb_u16_from_yuv161616(const struct conversion_matrix *matrix,
 					      u16 y, u16 channel_1, u16 channel_2);
 void argb_u16_to_RGB565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
+void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
 #endif
 
 #endif /* _VKMS_FORMATS_H_ */

-- 
2.53.0


