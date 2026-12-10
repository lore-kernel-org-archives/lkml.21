Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924811;
	b=NnPKyqyXOPlmd+FV3ax+KgmSk/cRdnPDRuqStlJa/Su/KrBzDpFYA7nq7lU8dSsKKUeB
	 h94M8QKCnjnhmDRPeK2wAPkaHYMv9oMjIG1XWCvTv038oVrDs3eM0ZaXyL9OP/esiT+ku
	 H/lYlUkX5LjRH2+EpT0yQTXwO3eX2AUKAEo2sBOcJs7L48DP00z0SWScaWE978+NH3wNb
	 WHCnkfFInakjjpzJrrvRX+tXgJOIyCWFAqf3BrofeARR0LrzRWNPvwM9vGKrtT+sWv+zA
	 Ef42ZalfbHGCgCWY951BoVLwwJM3jSF6MziQCsWK5uwZCtE9JxYo4jbFiv1xaLW0pnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924811;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sC80EEqf4jlfHau6D5TZjY1RwQOjGOQ82t+vYkR+tj4=;
	b=EhgQqqOksKyw+esp/2p3uKdEYpCE/TNVI2d2R0QcuXV+HrTUAOsmE0Ww/IErYEt5/Qbc
	 mQT+z+ipYyirJhFc5NFtzsYLbrTzf3W1Lq7uKWe8S26QLpzrDT8ySou0Lo+2VkMXC5zoB
	 IG5wfiYXIbZu8itBysSD9eo98WBWYUmG2RiD9/aPmEUe2D1AJgfZbk2f/KOwEggjh8C7Q
	 zwIvu/0jQ+Zk/S1gCVaDPL6BxSWPjbm3IjJ//pvzt/8zfPkGBt/+E+tX7LqH1e3NGAvgQ
	 cUCHtXrx9tpsVC1axOwAHu9vXcGwrG086QUWYzIoKLJ3OeZdxYxVfeJgctrPbkhPUTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZzJLA1k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1334606A33B;
	Thu, 10 Dec 2026 17:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZzJLA1k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 522BA1F00A04;
	Thu, 10 Dec 2026 17:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924811;
	bh=sC80EEqf4jlfHau6D5TZjY1RwQOjGOQ82t+vYkR+tj4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JZzJLA1ki3UYS8wYU+XDqoujK6ZPUYnl9POW0Y1x3cPoa6+C9l3P1eFTmeioTJt3I
	 TQICMe5pcmKTH0w+5113JqyQlohapAlMCxTEywhcEa6Zbwq19R2rvUhBhnndjq/yfj
	 gNbBxYngpTQvNTNtssXIN2yEBCdz3i9mhgjgeLqsuZvNLEbs2ivQcfscU5RLyl+iaO
	 j7RWOvDD/Yq8jolo/KUPLFRCkR+LKpLlRqEVAj7KUxvWNc+sSNBfCs+AJYF3NV7KLD
	 KFM0LRu32AajxfdkZN7XcmefNoAW1gtsbOE3ckS17nl9mRAR6UGuK42qD2qmRD3EA9
	 ezsaz0m2M3Hng==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 10 Dec 2026 18:45:20 +0100
Subject: [PATCH RFT v2 16/16] drm/msm/a6xx: Wire up IFPC on A623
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
Message-Id: <20261210-topic-a6xx_ifpc-v2-16-84b7f1c14eef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796924717; l=1408;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=QxP1QL/XpdCNptD0GB4EpbfwoyXCRgbxeQwkN7BgSyo=;
 b=RkYvng1j+u2gfTnkfv5MxeacpUKUNywYnr0dNAJkmd+gOlGQq+J6+LCR1x9uzTD6NEfN2ANuR
 by9uZAlpL66BdVT3FDXhomlBraUk6WRLIH+EfmFKQi7MUMWSmqZZjUP
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

A623 is a member of the A650 family (together with A620). Reuse the
same IFPC tables to enable the feature on this SKU. KGSL doesn't do so,
but that may change soon.

Keep this a separate commit in case we need to revert it.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_catalog.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
index 3daef8483043..8f377f7911fa 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
@@ -1216,7 +1216,8 @@ static const struct adreno_info a6xx_gpus[] = {
 		.gmem = SZ_512K,
 		.inactive_period = DRM_MSM_INACTIVE_PERIOD,
 		.quirks = ADRENO_QUIRK_HAS_CACHED_COHERENT |
-			ADRENO_QUIRK_HAS_HW_APRIV,
+			ADRENO_QUIRK_HAS_HW_APRIV |
+			ADRENO_QUIRK_IFPC,
 		.funcs = &a6xx_gpu_funcs,
 		.a6xx = &(const struct a6xx_info) {
 			.hwcg = a690_hwcg,
@@ -1224,6 +1225,8 @@ static const struct adreno_info a6xx_gpus[] = {
 			.gbif_cx = a640_gbif,
 			.gmu_cgc_mode = 0x00020200,
 			.prim_fifo_threshold = 0x00010000,
+			.ifpc_reglist = &a650_ifpc_reglist,
+			.pwrup_reglist = &a650_pwrup_reglist,
 			.bcms = (const struct a6xx_bcm[]) {
 				{ .name = "SH0", .buswidth = 16 },
 				{ .name = "MC0", .buswidth = 4 },

-- 
2.56.1

