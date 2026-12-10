Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924755;
	b=dg2ljeiMfmS8NiwJ0GNiUS+ERSo+BOAPI8vhub346pybME0tfR+mXf+O9jWvGNkiqn9u
	 aFJxxZu3rkH6ihBX0PUsvQH2y+bB9l9fLEUcN22ZCVBg0qzJrWFl0qv1g2euZlJfz078s
	 Em8zFwkly3UL9DNt6aq5lV32d6/y9Xp8uwoj02zGpEAXJVfW1jBOSc171Td9hU+YvgnVw
	 lT5JCIiVrqcyQfy8FeadOYDeZ8/56Miue2wM6B+I/YcCVxM1j2AtusD4seZzhzXaCafoi
	 5WjoDJ5jW18iluiqN2Tltjblk4BJoNnHIA3q+UGaDaPOQt9fzCRUisYBE5JWjXW6p0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924755;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=o9xtZv01gdCP3R1rHM42uZ67Jjn7KQS/D9GOsh/+RJc=;
	b=oLOe7UHMdUqdfPz6FxyRjJ2cGpgS4dXxPfIpeeMnn+PBMZzEXk475jG6X/gjAEHpmrjM
	 1YYlzhvoWRlJld8lCHgn5cX1QNB4ybQjluEwmQb1IxiWkzDv2muKTVHbUKnEXLBXq2AYY
	 o6GhHCNe/GxjMPN83Ak+Fhfp4BjCf/nc/H12eJBG9FNZMI3HVZb3xUYQwRZLD8CInODO0
	 wSCOVxN+L/yxA3Is/6x5BikMNUq5dno9Fq+yk9WATgXSPAkMu9qYVuJ049WXFtZq/TZHH
	 lilBFPQpbSZA54VRR8q1b59fdcrhJ1aXqAo/RpJSAXB0CDNBD0qzspbWHi+ERmeCFAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjEqinKk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3650606A325;
	Thu, 10 Dec 2026 17:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjEqinKk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 912CD1F00936;
	Thu, 10 Dec 2026 17:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924755;
	bh=o9xtZv01gdCP3R1rHM42uZ67Jjn7KQS/D9GOsh/+RJc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hjEqinKkt9R1M8Z/GGaHdWk4G606INZUyDLGqDTADyp8ZwPnypKLajaFyCJ0LfLGJ
	 iGkicfnEc86QTlXI/ava0AKrXutloj/pIMrbaIs6v73X637eBC9iSo2ukagk6stgEi
	 BoTXRRzIkyq92vHWR1YMa6pXejRoz7Dh0tQ+m5Sjgbf4QcqNO8lYRlytNrHCp9e6zZ
	 N6+quVtatLtVSk2EFIayq1149KwNKjWVg0U/RBQU/ITGZOopsQe4sUgm4xlazXnJ4e
	 MO2s4JPMDN76Q19Qm0HArp0CLCWajY1ZTxVLLqVbXZxucSfZ5yq27Sk/W97JjogDQA
	 Tuu1edEQwn7dw==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 10 Dec 2026 18:45:10 +0100
Subject: [PATCH v2 06/16] drm/msm/a6xx: Fix up some magic writes for A690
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
Message-Id: <20261210-topic-a6xx_ifpc-v2-6-84b7f1c14eef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796924717; l=2211;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=AyX3/pxuDo6C1BDQ7vYfwf5ZN6+bQz5f7RLs2La1eIw=;
 b=PxHoAQskd2ld13Qy8ZSC9+f2MxDdoo0V76nucg6YaYNPIUIliaQIw16GpbXZQQEMgTxfW4RZQ
 5IojCoLNBroC51uLG3pvkkvvyh1UYt5GbItvxPWExh/MDLx9ueJjpDS
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some writes carry over from A660, bring it in line with kgsl.

Fixes: 5e7665b5e484 ("drm/msm/adreno: Add Adreno A690 support")
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 00d71383b443..7a29eeb24507 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1256,9 +1256,11 @@ static int hw_init(struct msm_gpu *gpu)
 		gpu_write(gpu, REG_A6XX_GBIF_QSB_SIDE3, 0x00071620);
 	}
 
-	if (adreno_is_a610_family(adreno_gpu) ||
-	    adreno_is_a640_family(adreno_gpu) ||
-	    adreno_is_a650_family(adreno_gpu)) {
+	if (adreno_is_a690(adreno_gpu)) {
+		gpu_write(gpu, REG_A6XX_RBBM_GBIF_CLIENT_QOS_CNTL, 0x0);
+	} else if (adreno_is_a610_family(adreno_gpu) ||
+		   adreno_is_a640_family(adreno_gpu) ||
+		   adreno_is_a650_family(adreno_gpu)) {
 		gpu_write(gpu, REG_A6XX_RBBM_GBIF_CLIENT_QOS_CNTL, 0x3);
 	} else if (adreno_is_a7xx(adreno_gpu)) {
 		gpu_write(gpu, REG_A6XX_RBBM_GBIF_CLIENT_QOS_CNTL, 0x2120212);
@@ -1316,9 +1318,12 @@ static int hw_init(struct msm_gpu *gpu)
 		gpu_write(gpu, REG_A6XX_CP_ROQ_THRESHOLDS_1, 0x8040362c);
 	}
 
-	if (adreno_is_a660_family(adreno_gpu))
+	if (adreno_is_a660_family(adreno_gpu) || adreno_is_a690(adreno_gpu))
 		gpu_write(gpu, REG_A7XX_CP_LPAC_PROG_FIFO_SIZE, 0x00000020);
 
+	if (adreno_is_a690(adreno_gpu))
+		gpu_write(gpu, REG_A6XX_RBBM_LPAC_GBIF_CLIENT_QOS_CNTL, 0x0);
+
 	/* Setting the mem pool size */
 	if (adreno_is_a610(adreno_gpu) || adreno_is_a612(adreno_gpu)) {
 		gpu_write(gpu, REG_A6XX_CP_MEM_POOL_SIZE, 48);
@@ -2013,7 +2018,7 @@ static void a6xx_llc_activate(struct a6xx_gpu *a6xx_gpu)
 		/* On A660, the SCID programming for UCHE traffic is done in
 		 * A6XX_GBIF_SCACHE_CNTL0[14:10]
 		 */
-		if (adreno_is_a660_family(adreno_gpu))
+		if (adreno_is_a660_family(adreno_gpu) || adreno_is_a690(adreno_gpu))
 			gpu_rmw(gpu, REG_A6XX_GBIF_SCACHE_CNTL0, (0x1f << 10) |
 				(1 << 8), (gpu_scid << 10) | (1 << 8));
 	}

-- 
2.56.1

