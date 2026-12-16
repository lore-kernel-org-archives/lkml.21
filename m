Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436126;
	b=SoIo8HvVNhuEcGyZ2GGwv6LvZoTL7gTnukDVqueSNsPvYH+6T40jO/YUd3u8z56jySKn
	 7lyiOSgomih0204T+ytBKdWfGOf3BfXNJGsjemS+YqWXIjdWlN4QV+4eL+r3bVsxQzxGF
	 9v1bX16Om73ShG4UWKz+2zaYuXp/R0ay12rwSOUPPR4ob6DfV08ZAHX0kHsrAH0vBDmB+
	 PUWuIoWg5uv8MK8AKUR2QaIMmy39GfDX544YCnbMYKaLOwJjZw9RNQkmCj8MlFtP6gJQl
	 m1E5WGHnmNrGhU3YbwOiZ0dDsKssXE8f/uvYsG9TLQMMFR+7qSBsFrf5DKjeBgCuAaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436126;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o7qUxkWYRMAZlzItXg6JqXqPyIebY9a8fxD0oDB/Lgk=;
	b=blc9B4pEqqrnmI6+p0ZcF7SAXnpad87yDkep6X7x9NnoGjo3JyeTw7Jwn+7KV3XcoQwD
	 tk4pmp6E4iQ/ttgs3v+jL6ZbT/13iYGvVJCem1ErCR2NpQDdTqWy74RkSxbeiOpp8jHEf
	 pQi6XOajxaEePnC5lVHwHXKdB54s6LwdisE1SZMQ1CjOGtrzHIdqj80PN3ESq7owwU7db
	 J68+fQ31KQkw2qajCXKz2cFyEkepobyLJaaNFTRCQeqwnXW3svQeTCSncNmrUp4kT1pUg
	 cSyp0o7hBHR3EUtohJd80XA8qKmWaOEqexH9znBUwNf5YJe+Kd2vwuKA7d4HiP3wNeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNbAoBJD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DD3606A33B;
	Wed, 16 Dec 2026 15:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNbAoBJD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436126;
	b=AuqzrmQoJDYpI4W6fKOuFUJgRc93ft9WERtgybBjWS/UyB5odoFeXYx/q2RjvGbkvc42
	 flRI7q1CD+lSQIyTbl/zu1EGVOHovejVdQCs7xZ22yHxUTAnIes6GUWAacC0seqn3GkQi
	 boBomv+dAfo+VufE9sSugQRDCcfbDQvqW316ph2bgL/Iyl/soHCfCxKAAZ+bsGVx5k4HP
	 Ek85+QCJczt/77aGX0ddBowlsIXvnRqJkG4nkjKy9PPR6lgQfgnr0PY+pwVmaIrumjwUY
	 YNiTXiBQ0D/FJHIItnreO+H+i4BcXO4o6LcXA7vnWSg3sxEst5yOBEH7oOv3u2VcmRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436126;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o7qUxkWYRMAZlzItXg6JqXqPyIebY9a8fxD0oDB/Lgk=;
	b=f3TUVUYhq/IfI+pIKtBcVM+4OF9YYEAsM/FUNpquJK3pTYQVvt9+nOr7jcZRGg0pDcq5
	 o7VUgKTrZuLfPHHEUXwWCZBd+jUSbqWx+Xle8jbqUNB9WGGHUBY8iBra/8vyyryRr1mqS
	 U94FICbS/AoaZ8GrYVAQA0A3w0jPqphPdOaUVl+iODGeaZXi688a/BgpW8PEefAeHpP/5
	 78ypjcfa/KIiM8IAujwTtLb9AIwoRJlK3sjOw8Xfpp44Ziai0AkjvXofZEkpWrAAA8GWK
	 CLQ3OHGOtALxoMGRr+CWra1FqCEdZiGA1fZexS1tRoA+s5LM6J71lBtdRFH6T9VKf5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 941091F00936;
	Wed, 16 Dec 2026 15:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436126;
	bh=o7qUxkWYRMAZlzItXg6JqXqPyIebY9a8fxD0oDB/Lgk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kNbAoBJDuoVcuOz+GaqU7Y+7CnWdp2d9u5FTwDGUQhEaSbclxvwCyAMNQCiz0xhrV
	 VMYd+wohLShK2LUWW3j21JAcqk6zDFbyXtZqq4mLI9OyfM/4RFqTFcdknKE9J4yZ3J
	 fh4dqwLz7LnVdndxsL+g42fvBxRGYC3Oz7/G3I5M6CujtQXu5/BB+j7FadEFGPEoSd
	 5S4LB40d5jcUuFXLpI/GLOo2XTaAENtZhJI/1R2megk4J39/rEq4crJ0ZzwkiVhM1M
	 Cvw8I6+rwhiNt0ravyvObQMEnk2En3lDxfcvpe6QXG3+qVk+ANV9Tl2TIyoG+d2LuI
	 GUfX/vMfN6aCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20E1E547AB;
	Wed, 16 Dec 2026 15:48:45 +0000 (UTC)
From: Ishu Brar via B4 Relay <devnull+patches.brar.si@kernel.org>
Date: Wed, 16 Dec 2026 21:18:43 +0530
Subject: [PATCH v5 3/5] drm/msm/a6xx: Program the PDC sequencer on Adreno
 620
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
Message-Id: <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
In-Reply-To: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ishu Brar <patches@brar.si>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436122; l=3572;
 i=patches@brar.si; h=from:subject:message-id;
 bh=Yl2nIdiPdyDLIJVMSdAPZHEzihXbCE0ml3eT4Zmgf78=;
 b=e3H6NFO2CmPbpVVwUfZH7RTboP1/u+Hnvq1GmPodL5sTfED0P5A3dv7DTrWb7y3tNdmNzq2iU
 qqDNH0JjOogCQ7U48vCCYyI3j7AmsFmsjy2p29TwdOl5uHa1CE77/K3
X-Developer-Key: i=patches@brar.si; a=ed25519;
 pk=Ds+E23E3ntzjPzuBDyVRkOouclcNI5k75R+N42yJtCk=
X-Endpoint-Received: by B4 Relay for patches@brar.si/default with
 auth_id=1189
X-Original-From: Ishu Brar <patches@brar.si>
Reply-To: patches@brar.si
Content-Transfer-Encoding: 7bit

From: Ishu Brar <patches@brar.si>

Unlike the rest of the A650 family, the A620 does not get its PDC set up
by AOP (the downstream devicetree has no pdc_in_aop for it). Without the
sequence, the RSC never acks the second power-up ("Unable to power on
the GPU RSC") and the device hangs.

Program the sequence from the driver on A620. Like the downstream kgsl
driver, also program the VRM command when cmd-db has a vrm.soc
resource. Add adreno_is_a620() for the selection.

Signed-off-by: Ishu Brar <patches@brar.si>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c   | 20 ++++++++++++++++++--
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  5 +++++
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 3173ab9e77f0..876a1052e7a1 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -691,6 +691,7 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 	u32 pdc_address_offset = cmd_db_read_addr("xo.lvl");
 	u32 mx_addr = cmd_db_read_addr("mx.lvl");
 	u32 cx_addr = cmd_db_read_addr("cx.lvl");
+	u32 vrm_addr = 0;
 	void __iomem *pdcptr;
 	bool pdc_in_aop = false;
 
@@ -702,8 +703,11 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 	if (IS_ERR(pdcptr))
 		return;
 
-	if (adreno_is_a650_family(adreno_gpu) ||
-	    adreno_is_a7xx(adreno_gpu))
+	/* Unlike the rest of the A650 family, A620 has no PDC setup from AOP */
+	if (adreno_is_a620(adreno_gpu))
+		vrm_addr = cmd_db_read_addr("vrm.soc");
+	else if (adreno_is_a650_family(adreno_gpu) ||
+		 adreno_is_a7xx(adreno_gpu))
 		pdc_in_aop = true;
 
 	if (!pdc_in_aop && (!pdc_address_offset || !mx_addr || !cx_addr)) {
@@ -780,6 +784,12 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_ADDR + 8, pdc_address_offset);
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_DATA + 8, 0x0);
 
+	if (vrm_addr) {
+		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_MSGID + 12, 0x10108);
+		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_ADDR + 12, vrm_addr + 0x4);
+		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS1_CMD0_DATA + 12, 0x0);
+	}
+
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD_ENABLE_BANK, 7);
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD_WAIT_FOR_CMPL_BANK, 0);
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CONTROL, 0);
@@ -798,6 +808,12 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_ADDR + 8, pdc_address_offset);
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_DATA + 8, 0x3);
 
+	if (vrm_addr) {
+		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_MSGID + 12, 0x10108);
+		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_ADDR + 12, vrm_addr + 0x4);
+		pdc_write(pdcptr, REG_A6XX_PDC_GPU_TCS3_CMD0_DATA + 12, 0x1);
+	}
+
 	/* Setup GPU PDC */
 setup_pdc:
 	pdc_write(pdcptr, REG_A6XX_PDC_GPU_SEQ_START_ADDR, 0);
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 5598eb336be2..74d3b799202b 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -445,6 +445,11 @@ static inline int adreno_is_a619_holi(const struct adreno_gpu *gpu)
 	return adreno_is_a619(gpu) && adreno_has_gmu_wrapper(gpu);
 }
 
+static inline int adreno_is_a620(const struct adreno_gpu *gpu)
+{
+	return gpu->info->chip_ids[0] == 0x06020000;
+}
+
 static inline int adreno_is_a621(const struct adreno_gpu *gpu)
 {
 	return gpu->info->chip_ids[0] == 0x06020100;

-- 
2.56.1


