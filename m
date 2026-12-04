Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392401;
	b=G3BKKDv3Nuur2Ntcmm/gFdZFPMvAsKRmFM06Sj41Vtm8GQc6rzoZiTyKCMkWzzct4YyU
	 j+9JJKP1+CTsv8QrC0lZFprkdrfzwhbr/+vkSScQSAuf78J3CP2+NmPfpgKIVrkSLsaAE
	 Ac0tV1pTanljQWnb6nvp8kXEVrGrhYeM/TL7U0i0SHUKNptQD86wu6iRu7ZGxS9oI1ada
	 GeP0h2w+o4flDLmO4flUCNnIJ2PlXoThKCIPHU35aXx3tTEIEY1u5hDPonqFBpcLAqQho
	 oSYT5/rCQLc7enlevpFvPmn5JdqhvW5Hq0o4pq9d1UOIvcV9INMQvM680SKAcgCGMFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392401;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tCyeE6rjpRdfSk23z33g3QJTzulekZrt6itR/mSevTU=;
	b=5EW0Jj96lShWL1aWTFGSQXNfNqd7oZ3xvvB8/B8BKP/4dfsjkgas7LboiQW+ARGkQuw+
	 WttaQj6UONTxn9fAZ+Ir735/wa4ck2+PDEqI7oQMros0xo64rUtYvDAV/E8ta+u+8HuOI
	 1MGwU6dM6BofceuDJcCyUyWFto9p5IQe/FN0rIuqNdygmy0qojTT9U8u9C1refMR+SM6C
	 5ae3ZK3ReqCXxN0ZVnDs3IDyCu7BE7b/OInwWVM96ByY/GQSPccl43B1dAug8i4RXQsyV
	 NEj14FirpT8Zxu+OsmmAJqmBm31PNAmLUawpVGHAcewuxtCTtojxiACKNhshH/P7PFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=YZ8WT6qY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9A4606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A9A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=YZ8WT6qY
ARC-Seal: i=1; a=rsa-sha256; t=1796392358; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=WD4dZ1Vp/wrZDfo1BfMpyVuYl4cwO3S/Ucde5vKForzTswxSGQM7txcgkhTo2fpfWyylBSUVbYSbOLsaGKR9dJtyQ8S+46PTlOhOdz8wLqkLBlSXTvVFhw3jnVeypgN6TQUBFGsHeJsUonHtWmDWHPxjGnfF7E+lr2BSwpZkTds=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796392358; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=tCyeE6rjpRdfSk23z33g3QJTzulekZrt6itR/mSevTU=; 
	b=Nih+G6vhkXJw4Vt4jGZi1o4AMVS8BSxAEZsRRUpcJqRzA61wcQlBVIQSZiQoWgH3yAef/1KxFU35ajQ9Uh+EU5XYP7MpWJrGQeXFkYNplkirZ5aoIEJDCe+LoOD/oEZjxyhfv9EgaHG4iK+/kZx4bqmhGR3WV87aUvA2EeDe+2c=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=robert.mader@collabora.com;
	dmarc=pass header.from=<robert.mader@collabora.com>
DKIM-Signature: a=rsa-sha256; b=YZ8WT6qY2MGObxfndwdAWZslCVsteifZNo3f2i7nbmAFrBVMwzGUF75vBZP0RbQgLobJHHflZzDxMqviDV3D6Ac1txtdwBS5D4aB3WQuz/GVZVsSss+rmBk13H/6GrPpAgoBezbP79VwRP8Ep7X8M4Um0Y8TU8OhecrBbewY+hY=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=tCyeE6rjpRdfSk23z33g3QJTzulekZrt6itR/mSevTU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796392356471906.0954964379006;
	Fri, 4 Dec 2026 05:52:36 -0800 (PST)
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
Subject: [PATCH v1 2/4] drm/vkms: Make LUT test reusable
Date: Fri,  4 Dec 2026 14:50:36 +0100
Message-ID: <20261204135131.195561-3-robert.mader@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204135131.195561-1-robert.mader@collabora.com>
References: <20261204135131.195561-1-robert.mader@collabora.com>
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
 drivers/gpu/drm/vkms/tests/vkms_color_test.c | 29 +++++++++++++++-----
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_color_test.c b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
index c3c61037cb71..409e7a7d6861 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_color_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
@@ -120,20 +120,35 @@ static void vkms_color_test_linear(struct kunit *test)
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
+	u16 sum = 0;
+	u16 count = 0;
+	u16 tmp, final;
 	u32 x;
 
 	for (u32 i = 0; i <= 4095; i++) {
 		x = i * U16_MAX / 4095;
-		srgb = apply_lut_to_channel_value(&srgb_eotf, x, LUT_RED);
-		final = apply_lut_to_channel_value(&srgb_inv_eotf, srgb, LUT_RED);
+		tmp = apply_lut_to_channel_value(lut, x, LUT_RED);
+		final = apply_lut_to_channel_value(inv_lut, tmp, LUT_RED);
+
+		KUNIT_EXPECT_GE(test, final, (int)x - tolerance_max);
+		KUNIT_EXPECT_LE(test, final, (int)x + tolerance_max);
 
-		KUNIT_EXPECT_GE(test, final, (int)x - tolerance);
-		KUNIT_EXPECT_LE(test, final, (int)x + tolerance);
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

