Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796396136;
	b=vDZBeeJ4+zjKAD84/pnKaUOgVp/EzyqBUPkSErT2eva3vqZGAyBFMqQwsb4wOo/cm+9+
	 f4tuBwx+qGXphV+ZFTOkEr1oil//vxvLCamMVp3vXtLp4Zwa//rVYMngko4Qlfy7gTpKy
	 2Qm+aei58seDO3wuQstWGj/WAAe424TxG7ia2USPeTmTAEn1CEzo4GLGngINGcHj5uIW7
	 3N/OJlah6MRgKiq0+k489LOtJu+8w3ta6GNKlNxg+z9YHcxOI39Ww8Ru2ARP+eCIIHjVA
	 w3ovLYwadeQ1f8i5AjXdK+OWxVPGsorha+2vhjAq5e1eingUbkz2TljmyZgH8MsCp4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396136;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XVq4s3wCg2U0x21H6ubDcIdTcGf+v2N3VBPWafXyTv4=;
	b=c6hUfIBKzHBpCtU0Bf6QVZezPUmhbVzx2+U+9h26I+JNJLyhXAXiR7JtkqkdXT55GFIu
	 8/evCyBd564Set/prVR72FwjnvNmyRgLjemVa2SPr1/Jv9Po97KEYFYSFsMcN7ofijlnC
	 qpMgk1y4WyI8cN16cSnVtCjknY34677S3k524cl43NHdNmLHKX8qeyVrzOfDat0QPlShM
	 7/t6R2v8W4wKSOTQlI3FFi+rQFDfDnL2BGrHQJ4FgkF90kjEVTV6l4SAhiNeeTkEBYrIT
	 UTMcKhtLxZk/fd/lIfgBvEEqwhJKpgr3+q7qDnYn2KfoGFpxr6VjmKbaxtEL39lr6zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=N3J3ohhD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15483606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15483606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=N3J3ohhD
ARC-Seal: i=1; a=rsa-sha256; t=1796396104; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=SxRE2RIqabbBKgzgaGNP2HqGsrCHXIW1JTeoHjQDXa9q+e6VIm4LFR++bv1Srfb03fsNLK1BAS6zujbC7INTmKRfXtLXJlFI9lfrNeF8ZdjjfB9JBgwOCyn0oeaTAtKxS4M/lcXrEDlgVTuBNaXWKn0mfjB7Htiue3Gq+X1KtM8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796396104; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=XVq4s3wCg2U0x21H6ubDcIdTcGf+v2N3VBPWafXyTv4=; 
	b=QAQkGXJfuKR1d8gFJqxsCEm4nN0E3n6dR40bdQHpFv+NqKsEY/nEoo7k7lJG5SNjhxIvsP4LgSLdqctewyT+xz+iF07VfN9wsRqHBj4/hLyfQba0cQlX3+7GNGECi4WbdM7YifhiGPcG8AYbZSjnDjCKthO63Lhnx3jXQ49rM24=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=robert.mader@collabora.com;
	dmarc=pass header.from=<robert.mader@collabora.com>
DKIM-Signature: a=rsa-sha256; b=N3J3ohhD2TfBvTNshwvCjcGeAMc+l2GTWRSp/rZKYY4HFCOY3psVY3P7LLNZr2ayn8PatfbOQVnscHBwQMy31CjSMEAEaw7tw+eFzgx/tw+BZ4cJVYKY9pqNOyf4JsRJx2az1j3ERvcsN1AacTwHiC5cyzTgqUD7mdv0w8THujM=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=XVq4s3wCg2U0x21H6ubDcIdTcGf+v2N3VBPWafXyTv4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796396102263195.19334577829272;
	Fri, 4 Dec 2026 06:55:02 -0800 (PST)
From: Robert Mader <robert.mader@collabora.com>
To: dri-devel@lists.freedesktop.org
Cc: Pekka Paalanen <pekka.paalanen@collabora.com>,
	Harry Wentland <harry.wentland@amd.com>,
	Melissa Wen <mwen@igalia.com>,
	Sebastian Wick <sebastian.wick@redhat.com>,
	Robert Mader <robert.mader@collabora.com>,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Oarora Etimis <oaroraetimis@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Leandro Ribeiro <leandro.ribeiro@collabora.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/4] drm/vkms: Make LUT test reusable
Date: Fri,  4 Dec 2026 15:53:41 +0100
Message-ID: <20261204145427.221618-3-robert.mader@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204145427.221618-1-robert.mader@collabora.com>
References: <20261204145427.221618-1-robert.mader@collabora.com>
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

Factor out the logic so we can reuse it for other LUTs and, While on it,
add an average error which will become useful in follow-up commits.

Signed-off-by: Robert Mader <robert.mader@collabora.com>
---
 drivers/gpu/drm/vkms/tests/vkms_color_test.c | 32 +++++++++++++++-----
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_color_test.c b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
index c3c61037cb71..c031718b0a41 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_color_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
@@ -120,20 +120,36 @@ static void vkms_color_test_linear(struct kunit *test)
 	}
 }
 
-static void vkms_color_srgb_inv_srgb(struct kunit *test)
+static void vkms_color_test_inv_lut(struct kunit *test,
+				    const struct vkms_color_lut *lut,
+				    const struct vkms_color_lut *inv_lut,
+				    u16 tolerance_max,
+				    u16 tolerance_avg)
 {
-	u16 srgb, final;
-	u16 tolerance = 11;
-	u32 x;
+	u32 sum = 0;
+	u16 count = 0;
 
 	for (u32 i = 0; i <= 4095; i++) {
+		u16 tmp, final;
+		u32 x;
+
 		x = i * U16_MAX / 4095;
-		srgb = apply_lut_to_channel_value(&srgb_eotf, x, LUT_RED);
-		final = apply_lut_to_channel_value(&srgb_inv_eotf, srgb, LUT_RED);
+		tmp = apply_lut_to_channel_value(lut, x, LUT_RED);
+		final = apply_lut_to_channel_value(inv_lut, tmp, LUT_RED);
 
-		KUNIT_EXPECT_GE(test, final, (int)x - tolerance);
-		KUNIT_EXPECT_LE(test, final, (int)x + tolerance);
+		KUNIT_EXPECT_GE(test, final, (int)x - tolerance_max);
+		KUNIT_EXPECT_LE(test, final, (int)x + tolerance_max);
+
+		sum += abs((int)x - final);
+		count++;
 	}
+
+	KUNIT_EXPECT_LE(test, sum / count, tolerance_avg);
+}
+
+static void vkms_color_srgb_inv_srgb(struct kunit *test)
+{
+	vkms_color_test_inv_lut(test, &srgb_eotf, &srgb_inv_eotf, 11, 0);
 }
 
 #define FIXPT_HALF        (DRM_FIXED_ONE >> 1)
-- 
2.56.1

