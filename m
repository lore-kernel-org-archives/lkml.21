Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797890000;
	b=bxZdefDJnQ+6tR0ZInchR4TGPwM5RSfwRvnvTfsYI5FZUAXVxMVu3HTzhgMjA3Ixgcro
	 55oq1yDUcx8v4Wmv8ek3B71UQzXS3huIb/fCEVAGw1+h5+FNdXAOyZF+qL2eK/6aaEqNY
	 EVRYhwCdVyNFjD/o5xEth3aikQv93UKLdzDWCxq+Pr489UiathWs3dEtH+VdQHpHknDWm
	 SleSGYXxV7COSggEu/qVGYhqNhxqiXVOGYJ2x2Ildsvhw7ck/mgLlwKHE46vaPRpewu6p
	 mYOdneGOskXfX/2lxJ/lIZCZKW9Esl9AxZ34YdFaQPDfcLopAsV40yj8QGshbrTLr3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890000;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rE2JbSNp7QrTLGcY9MvL1yTIEJqIoZYillwHJ3sddPc=;
	b=M93RcMWb9xxEgS6tImwy3jiOZLQHKeYzxVgYU3amht9FtqF/phSyYgatwtkUyzQTealO
	 /jwQ2XRONcBizI1QlS49wZyiuFdMneSwH3cwYiu/rcJtEzXRPz8qEf4/2ufvy+wKOG/lb
	 nzFQOGQRBTB/jE9R4MbwLXy+XqN5zSUE7iH5SIeYXuHsyDerGYUleazkwT07P2SP1KxUi
	 +9SHaLwYnzxt8Fs2hTgCD5TPxrt58eWlXoEtNQ/j+D8mijdxrjr2oaatUZ1gGVfp816ei
	 X7IJzynvI7QsO2mbo6aXZDkLhji1CKGFz28M6rJ4b9SpzTiPdZ3ZH1r/1KBQqzN1fRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEtE7jKx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A63606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEtE7jKx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797890000;
	b=dkhGph3L1jr/2XL62eVJqS1p6xmW+0OAs6hGUxBpDMoTODYrWH4z6CF6b6V+4l1dzl56
	 NTHSPZnA17pVBnnjy9bdRo07losm9K5ySsQy/2XHv9CEVq1XOPDO9G4jY200n+udhCRV9
	 T3oSexTZUukxnydpRLQ5LjtsZCr3LNq0Cd0ozKCth0CGBeqANx/XJLiBjLQPXxzbn0V0B
	 C82COBKB0kkHLQqhWajKg19kmhwtwgo1isFFIM7nfB0FV9EVdsOxtWkrIL34VX098gBdS
	 ZiRBrDqgMUNFMcXmsAXx7nVZ9wWt0TPkR8WKrt0skzDILxhSQ4yRUyxZYlOWTCH0Uiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797890000;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rE2JbSNp7QrTLGcY9MvL1yTIEJqIoZYillwHJ3sddPc=;
	b=QMAsRxGzlljDOlYOC2G/3CIDUV70yus9hTtcPcPtAoA1I86+Qws9N56wYzh0n5EBiisf
	 GC3EodFEzj5JBLo4lTO4x6aTS/gYJGAG7uyPPsw4NSktlaDCugVUSQ6jdCokmAdBEOFKs
	 HeZrx/HtGJDIdjB4vn+hXoV5v7i9JGcAvTWHTo8Tb0U2/CE7MUd8jcA3Y7KIinU6zwmwX
	 2fuykp3y7R8bVv9cyn3WiNAOkfeLQdXdFtntpyLJz4knamf7zoijzLzL/rElriP+GmsYs
	 EK4/tESQq9wtvwqpRFFa4sCgiG52inT6J6Z7S+9BeaLz6tuXj/z+SMPzjUmg1oIswIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D70791F000DD;
	Mon, 21 Dec 2026 21:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890000;
	bh=rE2JbSNp7QrTLGcY9MvL1yTIEJqIoZYillwHJ3sddPc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PEtE7jKxpsWsZSpwPVp2QlI32cmEY5jSSliWrEMPbzliCZiemOLd0n1ITufhDoC6o
	 3I7JDvy/RzXHahBOzZmdfAXU/vYGZZTm+ktTzM+r1vqxxXuU3RdKWMLzpy/BkB5h9g
	 7qjuWpg23CeKzY7CDlBEvNCoiRCLjzIGWTWvRtOYz6+VcPzDLxt8z2j3riJSUkZREG
	 6Ap/0ld6BiE5Ly51/TLCf9E6hPWFzbvU+f6WyRZ315d4SLzyMukPoFlsR/tRsm8Rno
	 rF9D8PmJFTsoKv1F88u1t+cMMW1qRRTqnJa/MHbYPMefJGI2oXemqpphBw+o8zi5Pl
	 4dTOL3m02qS3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 69580564A9;
	Mon, 21 Dec 2026 21:53:19 +0000 (UTC)
From: Sidharth Saha via B4 Relay <devnull+ssaha2000.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 14:53:19 -0700
Subject: [PATCH v2 3/5] drm/vkms: Add KUnit tests for RGB332 and BGR233
 read conversion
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
Message-Id: <20261221-rgb565-test-v2-3-f6826e52c6f8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797889998; l=5114;
 i=ssaha2000@gmail.com; s=20261116; h=from:subject:message-id;
 bh=FoqzspEyvz6Tfp3BjYYxVwqyuabge1zsCsYh0an3hQo=;
 b=BsE0f0EwYGus+nzfd87BgT7iUsM9UknfLVH85C1PBdmfHmLQBGz71T0PDS2c9XYZ5qSfoSIA1
 gCo/y0TsToDCXyn1vZT00eVqNEDcmP01ap3+vvx90iNOdw3HIEFj0lK
X-Developer-Key: i=ssaha2000@gmail.com; a=ed25519;
 pk=wMWW9xOklVZkO7Yh4yIXvhVVRs/3ROsqgjTt8XBGybI=
X-Endpoint-Received: by B4 Relay for ssaha2000@gmail.com/20261116 with
 auth_id=1541
X-Original-From: Sidharth Saha <ssaha2000@gmail.com>
Reply-To: ssaha2000@gmail.com
Content-Transfer-Encoding: 7bit

From: Sidharth Saha <ssaha2000@gmail.com>

Test argb_u16_from_RGB332() and argb_u16_from_BGR233(), which expand
3/3/2-bit channels to 16 bits. Each case holds the same color packed
both ways, with expected values computed by hand, including channel
values 4-6, where the result must be rounded up.

Make both functions visible to KUnit so the tests can call them.

Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
---
 drivers/gpu/drm/vkms/tests/vkms_format_test.c | 49 +++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_formats.c           |  6 ++--
 drivers/gpu/drm/vkms/vkms_formats.h           |  2 ++
 3 files changed, 55 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_format_test.c b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
index f4299c15d41d..6a61fb3c7c97 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_format_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
@@ -315,10 +315,59 @@ static void vkms_format_test_argb_u16_to_BGR565(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, (v >> 11) & 0x1f, c->b);	/* blue: high bits */
 }
 
+struct u8_read_case {
+	const char *name;
+	u8 rgb332, bgr233;	/* the same color packed both ways */
+	u16 r, g, b;		/* expected 16-bit outputs */
+};
+
+static struct u8_read_case u8_read_cases[] = {
+	/*  name          RGB332 BGR233   r       g       b     */
+	{ "zero",         0x00,  0x00,    0,      0,      0     },
+	{ "max",          0xff,  0xff,    65535,  65535,  65535 },
+	{ "red-only",     0xe0,  0x07,    65535,  0,      0     },
+	{ "green-only",   0x1c,  0x38,    0,      65535,  0     },
+	{ "blue-only",    0x03,  0xc0,    0,      0,      65535 },
+	{ "low-steps",    0x29,  0x51,    9362,   18724,  21845 },  /* r=1 g=2 b=1 */
+	{ "round-up",     0x96,  0xac,    37449,  46811,  43690 },  /* r=4 g=5 b=2 */
+	{ "mixed",        0xcc,  0x1e,    56173,  28086,  0     },  /* r=6 g=3 b=0 */
+};
+
+static void vkms_format_test_u8_read_case_desc(struct u8_read_case *t, char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s", t->name);
+}
+
+KUNIT_ARRAY_PARAM(u8_read, u8_read_cases, vkms_format_test_u8_read_case_desc);
+
+static void vkms_format_test_argb_u16_from_RGB332(struct kunit *test)
+{
+	const struct u8_read_case *c = test->param_value;
+	struct pixel_argb_u16 out = argb_u16_from_RGB332(c->rgb332);
+
+	KUNIT_EXPECT_EQ(test, out.r, c->r);
+	KUNIT_EXPECT_EQ(test, out.g, c->g);
+	KUNIT_EXPECT_EQ(test, out.b, c->b);
+	KUNIT_EXPECT_EQ(test, out.a, 0xffff);	/* no alpha channel: always opaque */
+}
+
+static void vkms_format_test_argb_u16_from_BGR233(struct kunit *test)
+{
+	const struct u8_read_case *c = test->param_value;
+	struct pixel_argb_u16 out = argb_u16_from_BGR233(c->bgr233);
+
+	KUNIT_EXPECT_EQ(test, out.r, c->r);
+	KUNIT_EXPECT_EQ(test, out.g, c->g);
+	KUNIT_EXPECT_EQ(test, out.b, c->b);
+	KUNIT_EXPECT_EQ(test, out.a, 0xffff);
+}
+
 static struct kunit_case vkms_format_test_cases[] = {
 	KUNIT_CASE_PARAM(vkms_format_test_yuv_u16_to_argb_u16, yuv_u16_to_argb_u16_gen_params),
 	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_to_RGB565, rgb565_gen_params),
 	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_to_BGR565, rgb565_gen_params),
+	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_from_RGB332, u8_read_gen_params),
+	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_from_BGR233, u8_read_gen_params),
 	{}
 };
 
diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index 4a917d3b6a10..d37a0f15aa89 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.c
+++ b/drivers/gpu/drm/vkms/vkms_formats.c
@@ -267,17 +267,19 @@ static struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel)
 				    (bgr_565 >> 11) & 0x1f, 0xffff, 5, 6, 5, 0);
 }
 
-static struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel)
+VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel)
 {
 	return channels_to_argb_u16((pixel >> 5) & 0x7, (pixel >> 2) & 0x7,
 				    pixel & 0x3, 0xffff, 3, 3, 2, 0);
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_from_RGB332);
 
-static struct pixel_argb_u16 argb_u16_from_BGR233(u8 pixel)
+VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_BGR233(u8 pixel)
 {
 	return channels_to_argb_u16(pixel & 0x7, (pixel >> 3) & 0x7,
 				    (pixel >> 6) & 0x3, 0xffff, 3, 3, 2, 0);
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_from_BGR233);
 
 static struct pixel_argb_u16 argb_u16_from_gray8(u8 gray)
 {
diff --git a/drivers/gpu/drm/vkms/vkms_formats.h b/drivers/gpu/drm/vkms/vkms_formats.h
index 135bb60a554b..e23f4e810ed9 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.h
+++ b/drivers/gpu/drm/vkms/vkms_formats.h
@@ -18,6 +18,8 @@ struct pixel_argb_u16 argb_u16_from_yuv161616(const struct conversion_matrix *ma
 					      u16 y, u16 channel_1, u16 channel_2);
 void argb_u16_to_RGB565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
 void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
+struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel);
+struct pixel_argb_u16 argb_u16_from_BGR233(u8 pixel);
 #endif
 
 #endif /* _VKMS_FORMATS_H_ */

-- 
2.53.0


