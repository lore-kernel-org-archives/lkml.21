Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924733;
	b=jswgmnKT9fEWkZVVRfoSqOwxAnW0wnlLcPCPPpoF+M5QfPH15OuFZdwWQ7YtyDpDBMME
	 us7hAi8g8SO916f0r5xdO6E1oPCqq3vUPCdWmLFptaCKYS3LbiZehDFyGFkzt3FiSoXHY
	 /4Z/63OXJP4ZUc5CGSlpwduYjoqP7TjFQzGfVhp9YVcH7XvK+PmxWekPk22oqktWFzmWl
	 CaPb4EIdHB3SFaHgZ/XJAOetHuIwDK+Q9iXaES9lSX6MH/eaqctJxXvwghIX3Pvl3MXxQ
	 yihHebNo8cH3qz6XEOTB/qD+g6PDyZUPZKyQdpm9jtymwyiJD+oPqUljrVvYVLlS/pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924733;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=W+mR1A8aN3dQeXcG02buW/2TCTNOIaKMzrV6IHwquCk=;
	b=3/3a+yQaFrLJ9f/fZO3D4VB4sjpQxPycjis1k1NBbdaJqxgHjKZ3KDtEZylTqDId3E3p
	 M5YtrCgQkXoFDUjCzrzqPbSVwxzecK/YZGPg+H84te9CV38747INubfmKe0+K72IERZjy
	 NYMriugL1WJ1UH3Qi6YFISE0Dd8rssO61dWPNFpPJqxjpJ0C+KHgyUZiDLFJyNw/Zhjo1
	 UCEk+Fkc9cEDpL5lbltqqHaXMj02/Hs+wK6NgfGU6ghBv269erAuOpiWlTEHnzuTY1jN6
	 KY/KVlB9/5/QQZiPVlJlaOiW5HgmoKa+CY0Hco5kD73qo4sDYx0qzu4kwBCIqkLslnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4f7AS4c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC3B606A331;
	Thu, 10 Dec 2026 17:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4f7AS4c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCB211F00A04;
	Thu, 10 Dec 2026 17:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924733;
	bh=W+mR1A8aN3dQeXcG02buW/2TCTNOIaKMzrV6IHwquCk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=A4f7AS4cv2nliU56TVMOwnkx5NpLcDXR3QMuX2N0cw62feXjq11LlASB2/z1jEtfK
	 13Orm9afzhrV6pcPdwY5dfh3BoajE03TIPhCD7kl/+CRqXp60L6oaj12QL0U1q+oIX
	 dkL2gwoi8kFZui6OPrkA2cTwMVlwIf11lL3gtHnwYmbLzqRYFcfwFg4i12X0QcaTh6
	 BEf66xbRXRoIIxggiFS7v2fanrnjEyigPyVMeVdgExQXOHPa63Sj7S375JRYOkMkhd
	 kcd3KRAFV1+MQxGLb6qN9dmKDx0gi1MUj3alFiUKpIGfUBgOaqH7VbYDl7qqBIGSh/
	 Fcy3Tn832bv2g==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 10 Dec 2026 18:45:06 +0100
Subject: [PATCH v2 02/16] drm/msm/a6xx: Configure GMU WFI state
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
Message-Id: <20261210-topic-a6xx_ifpc-v2-2-84b7f1c14eef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796924717; l=2500;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=Rh5Atljob6IIe4Di5cnPI/DQkqw5E5Pa7LfmrL4QbmI=;
 b=y6ZIOvIUiuN7RHQNQjq9y4LxMwIqDjamh71S+cuD7+FzH0BqAB0iNrzbii0iCqvuYEW15Fh3G
 W0TVir0GyEpCbc7eho2IwQNS8IDw65CxpMchXXMZmY4qbI8Lb+woKT1
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

This was omitted before, program the right values.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c             | 11 +++++++++++
 drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml |  1 +
 2 files changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 14e81e571c5b..d2ebe7a044de 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -650,6 +650,7 @@ static void a6xx_set_hwcg(struct msm_gpu *gpu, bool state)
 	unsigned int i;
 	u32 cgc_delay, cgc_hyst;
 	u32 val, clock_cntl_on;
+	u32 gmu_wfi_config;
 
 	if (!(adreno_gpu->info->a6xx->hwcg || adreno_is_a7xx(adreno_gpu)))
 		return;
@@ -680,12 +681,22 @@ static void a6xx_set_hwcg(struct msm_gpu *gpu, bool state)
 	else
 		cgc_hyst = 0x5555;
 
+	/* TODO: Also A620 */
+	if (adreno_is_a640(adreno_gpu) || adreno_is_a650(adreno_gpu) ||
+	    adreno_is_a680(adreno_gpu))
+		gmu_wfi_config = 0x2;
+	else
+		gmu_wfi_config = 0;
+
 	gmu_write(&a6xx_gpu->gmu, REG_A6XX_GPU_GMU_AO_GMU_CGC_MODE_CNTL,
 			state ? adreno_gpu->info->a6xx->gmu_cgc_mode : 0);
 	gmu_write(&a6xx_gpu->gmu, REG_A6XX_GPU_GMU_AO_GMU_CGC_DELAY_CNTL,
 			state ? cgc_delay : 0);
 	gmu_write(&a6xx_gpu->gmu, REG_A6XX_GPU_GMU_AO_GMU_CGC_HYST_CNTL,
 			state ? cgc_hyst : 0);
+	if (adreno_is_a6xx(adreno_gpu))
+		gmu_write(&a6xx_gpu->gmu, REG_A6XX_GMU_CX_GMU_WFI_CONFIG,
+			  state ? gmu_wfi_config : 0);
 
 	if (!adreno_gpu->info->a6xx->hwcg) {
 		gpu_write(gpu, REG_A7XX_RBBM_CLOCK_CNTL_GLOBAL, 1);
diff --git a/drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml b/drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml
index b1ee790e8031..a030be6a9c5e 100644
--- a/drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml
+++ b/drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml
@@ -68,6 +68,7 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 	<reg32 offset="0x1f82d" name="GMU_CM3_CFG"/>
 	<reg32 offset="0x1f840" name="GMU_CX_GMU_POWER_COUNTER_ENABLE"/>
 	<reg32 offset="0x1fc10" name="GMU_CX_GMU_POWER_COUNTER_ENABLE" variants="A8XX"/>
+	<reg32 offset="0x1f802" name="GMU_CX_GMU_WFI_CONFIG"/>
 	<reg32 offset="0x1f841" name="GMU_CX_GMU_POWER_COUNTER_SELECT_0"/>
 	<reg32 offset="0x1f842" name="GMU_CX_GMU_POWER_COUNTER_SELECT_1"/>
 	<reg32 offset="0x1fc40" name="GMU_CX_GMU_POWER_COUNTER_SELECT_XOCLK_0" variants="A8XX-"/>

-- 
2.56.1

