Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924762;
	b=1WTEedaDm7NvlKTU2dFNK0eVF7FSgCtchuZF//6YiQSEmusW4KfBkUn4PGASJgbL/OfZ
	 DdZ7KwRLOWLTDuX3+9Z+CRVbGs31ES40gVpaIYrs85x9Qv2O1TzZpu0P7rBm9WHQBorSG
	 VFnm45bo+OhDCPaMMiD/2lAcyYgY1EwiONgdbHur2uZcYmillCXD7BEPgskAg1DcnXHOC
	 SJ5fOYUVbziVyk1MpjSwXMvjjOXzaJAKlSCcq1ML8Ply8PmqDMZs4oXy68hY1zefQp3ZG
	 Z4GLwW6fhDd0ahsypjwtXLUbYYbTY/eoD8cRB6C/4slyr2WtgCn100Z/FihtUuBDUfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924762;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1KpPO3HpAgc9ZXmdNzhxaCujBfbFUXuDJMkGjGkhHgA=;
	b=y0UVctITIUwGQU8RdzUbc+cKLs+c4rixSI175KAG2kSSpI4bfupRhhwpSgFPZzardHiP
	 MJOazkesznyKAL2F96MFgu5HLsHQP7DMas9bNrQCJL6HSShsN7OVmywR6wosjv5LR5601
	 bTgtmMZv3SszDqoiEP/Vnk7CQvPtZN8kpPk5ewJZxbL8uHMWC1rsbg2AyRo+sbES5Lvpp
	 BGA5dgtWkrAeTM3gSFv9DHFiVPZIfm2o60zL4ANVQqBhDGkfO5Zrsph6robKvXvGceKDs
	 IjeH0xH0XCKbQLw6zTgqEM3Yfk+Pd9NhZgoEBjRfbkY+AFOmIt17sA9v4uI7aJiRYZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8CACtdD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78128606A327;
	Thu, 10 Dec 2026 17:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8CACtdD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E59381F0092B;
	Thu, 10 Dec 2026 17:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924761;
	bh=1KpPO3HpAgc9ZXmdNzhxaCujBfbFUXuDJMkGjGkhHgA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=N8CACtdDaCKlrInmnJCsn1xG5hLy7G/4vnYGOlce6v2pL/rUcONZ09nzvZmWen0pZ
	 zlY+cUzGHB6iZRSQjEIcNROG2RUGOxzh+cLLAaoMtJ3JRc0iIj1yEHzwpsJUV/SyVr
	 5/Ou/Yti6aBJWm/V97XNvzsZlb7BNXZJmRTLPKbLpspi/i0rhYRNGl3w2e86lT4ZWh
	 XUYYEeL33Ui0IEPWUiaW53T7wwm7Y20gIfxmtF1kVsBWwrUxFhmwJgd1rTRl3QtDFe
	 DdXrX21ELGdC9hHgjxiHT9z9RnxskOQVXwhecRqe3v0NlEeIBEOfMxCrjJPngnAplZ
	 N69bglU/3EwUw==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 10 Dec 2026 18:45:11 +0100
Subject: [PATCH v2 07/16] drm/msm/a6xx: Clear boot slumber before legacy
 GMU shutdown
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
Message-Id: <20261210-topic-a6xx_ifpc-v2-7-84b7f1c14eef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796924717; l=829;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=VWa9/frtmpmW/ugne2h5976ukW49eZ/aMsWZ6Hcr7sQ=;
 b=Qljb7mdwq5DqMvbt3srvLVMVwjuiUwvTjN5Uc3FnBWSrEUONwvuYY85w5LriT3y3nHMrBz10q
 Vw9KCeAPa0fApMl1SGyiHupWdlJ54J88dgx0Pu+d45NM+fyJSeUNs1+
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clear GMU_OOB_BOOT_SLUMBER when a legacy GMU shuts down after a
resume that did not complete hw_init(), before waiting for idle.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..8bf72644c052 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1454,6 +1454,9 @@ static void a6xx_gmu_shutdown(struct a6xx_gmu *gmu)
 			goto force_off;
 
 		a6xx_gmu_clear_oob(&a6xx_gpu->gmu, GMU_OOB_GPU_SET);
+
+		if (gmu->legacy)
+			a6xx_gmu_clear_oob(gmu, GMU_OOB_BOOT_SLUMBER);
 	}
 
 	if (test_and_clear_bit(GMU_STATUS_OOB_PERF_SET, &gmu->status))

-- 
2.56.1

