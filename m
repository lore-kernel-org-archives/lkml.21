Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924749;
	b=uWVdHhiMD1tR2uQOuWGbcNYYFxPh3W21JhMFXsCwAFHFg4/zo7RFYuE52C80EMVf30z4
	 LY1wBypfdGcvbv5leXBILKgG+0+9BC2XtC9srFmKe09u6PlMDX1cVWKqmMMCqbNiCZaEt
	 Ax5eJuQ/V5Ho43QZHDVmjtiIYeermpuUmXGSQPQSHCR2zAITUKtlKA/Zyyj5CwzNdm7go
	 5rxIcd+ngrSeNVUr0jr7P7iGq73jARsyp4dNyUL5dCptSsguAyISUI/A23TVZ2JXU8C4z
	 I7Foiq18t9B3H4jAkhvInNrl5DxYMKGkWjh1wUiPYJPiJlvBdaG7dElf2Xy185bZ/kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924749;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jUulcIhfwgAigKIvqSAib8CI5beMmxryGvEsnOL4T9k=;
	b=jgLoP4zBiQ0QgMMamH4HIsJ9kP58Pe+WEq5yVuE8EX3f+R2VhMlH+05b0ceBIOu3w4JQ
	 da+sypPrUmYrX7JKA1uRkzIjVzineHKDyONFs7IdJc6ghDQZYyC/S3MVx8PoPGZ2ROZgZ
	 fHmxxQIDAoMK3Fal4PIWeaM7U+PDYkELLnKceFw/3TTGOsJWD/6uhktQE0XK0Tn3wS/2Q
	 W7prcCddpE+Vf861Wzr1kG54fMlTsrFZxnLkiHu7kb/ntjWykBY/Om6eouWxlfzFvUkIT
	 DVoFV0lKOPI3BNDmiD9MoQaMyyShWCGlpDjCBbUM4UWfZ87p5PMlfOtFto8lRKgT40w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7cow2Si;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D0F606A329;
	Thu, 10 Dec 2026 17:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7cow2Si
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC0A1F00A07;
	Thu, 10 Dec 2026 17:45:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924748;
	bh=jUulcIhfwgAigKIvqSAib8CI5beMmxryGvEsnOL4T9k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=c7cow2SiZwGEFsgQ4VJH8y3FisYdgle4cFo4/cUUf6EDJat6bMjC0Ce8li05LV+mS
	 ZCMFHPW59SZd9tP1czn3K5Xvt0HVPs2j3HPgADIJV+v2Vw8AmmQGb2xfJBmoq4TUzT
	 XMqTwf2fsIiRG+wiz49xVJiIyYrJmPQwCxReC+RIbk+t6U6iPxeqiqR8ck8EMt/aQy
	 bqhLAUh+1TUIvh7QiqfAcKc2UcuurpXmdDKhI6p2IIKd0h/2HCcIQkYVOiZHYG3Il3
	 fLrZtuZi9Zr0XITZv3zlzWi6b3QqooPesGCpyAQyLrJbb0/tasBN6oPlmQVBlaiAQm
	 z9AXn308uyhnQ==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 10 Dec 2026 18:45:09 +0100
Subject: [PATCH v2 05/16] drm/msm/a6xx: Program SP_DBG_ECO_CNTL ECO on A635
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
Message-Id: <20261210-topic-a6xx_ifpc-v2-5-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Danila Tikhonov <danila@mainlining.org>, Jonathan Marek <jonathan@marek.ca>, 
 Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796924717; l=918;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=F+2ITizZy4hErrh0/mnra6jQS8deO7Y/IVbHU+Nh/VI=;
 b=XmlS6W5SAzwDulhaMzNlbCzJnAkjpf71UKk1X4S+uS2Zwphvwm50OblYDJjNmbxTu6VE+BMxh
 qHJToceyN+JAuqBQcWobkynyv6C7p/M24f0YV9hh1T9mGOr6LDMGVTo
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Port over a workaround from kgsl to align with recommendations for this
SKU.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index d2ebe7a044de..00d71383b443 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1335,6 +1335,11 @@ static int hw_init(struct msm_gpu *gpu)
 		gpu_write(gpu, REG_A6XX_PC_DBG_ECO_CNTL,
 			  adreno_gpu->info->a6xx->prim_fifo_threshold);
 
+	/* Fixup for SP instruction fetching */
+	if (adreno_is_7c3(adreno_gpu))
+		gpu_rmw(gpu, REG_A6XX_SP_DBG_ECO_CNTL, GENMASK(2, 1),
+			FIELD_PREP(GENMASK(2, 1), 0x3));
+
 	/* Set the AHB default slave response to "ERROR" */
 	gpu_write(gpu, REG_A6XX_CP_AHB_CNTL, 0x1);
 

-- 
2.56.1

