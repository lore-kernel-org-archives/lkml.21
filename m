Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924807;
	b=o6L6ckpbMpFshky9hZNUw6xQqHbWicif/wlTwh/sfhe/8Uw+OtIT4QRXG2t5E6njDeol
	 PkkTF0SqofMzol2S8Q4reZUA35aar7g/30KKTuJyfFR9DonyrxlgdAa+xZWGS8EZlMI/h
	 gbBVEA99L2SUvwAJweceU8AzfkxmxfiwhK0oGb6ZhB/0p1YP8rdJyaoMhurm7B4AYplZv
	 qMKfR60Cf2Yia4Zr34pE1CJoPzw58JJ4yg0klokmfN1LRcK05HCbAtZwCXWX7Xi67sOea
	 dhUtCnAb/s2OARJuCZMvNOQ0ioy9WuCkfPhuD8sdNDQxNIudD9BJsiJlhOtVTcHVyog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924807;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cjJX5JH8HRbFn9yiOqxa6E/xGF21xn6EU65Fm3DTcGs=;
	b=jmrqq+M2pE4KLB4TA5VRCpFgg+EKeOD7kApbJ3LiGAkOyFBfzwOI6BxOMcx0qx+N5hg2
	 YYRINYFtBait0kwpa3zTejnRd8hTzIFSVVy8vSrS/IQGpBp3jKhai+gCpgpiUEjaOj4dg
	 /VieQWXXz3bz/mOk7kabj8Rw23yR4xHpJDR7ZkA13hrVkyOO9abtzIikh2dWfNfaTpjVz
	 qoIlAb91PqixH8voZHnayflsWerP5kJpA4RHtmPfxsZoIf5YfSIJDhOwNxJy/pGTDqs1r
	 cf6/MX0zM8r+f+nMuFT8RqeaL50F+UCEwC3bkvWLDE1O9fIuisBqr8rYqf+MhMnXF9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8FmCH25;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297D6606A31D;
	Thu, 10 Dec 2026 17:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8FmCH25
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3261F00A04;
	Thu, 10 Dec 2026 17:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924806;
	bh=cjJX5JH8HRbFn9yiOqxa6E/xGF21xn6EU65Fm3DTcGs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=M8FmCH25CRMc9Y1vAx9hgTZL0gFFGxMzk4XGi8OyeIKarrnufaiPhPMPgxF2+WFUj
	 DETxYx2OSZ32+xEY45UCbRh9VoiWWBmOxH+lMAuWHhgNmV+oIw24TN3cYdd3TmhFkG
	 MW47yBdez1YGoX7zR6qdtQlbuvNlHoeOcifPTys6qto5GcUEU5nQUk7x0cE7aObEyh
	 cxYw5GE973kMu6SOkEXkW45Tz8CFtDgu0uvqUaMqvOLH3FwVr0xmDCeWFkeYwJQkOS
	 9zJz0jfbhwi+tE3/z4WHof8O2cUBxaKNib90CV9tm2ZLWGstnKqBLM/i7RoUbVzPYD
	 kNOKcwmiM0CTQ==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 10 Dec 2026 18:45:19 +0100
Subject: [PATCH v2 15/16] drm/msm/a6xx: Wire up IFPC on A690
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
Message-Id: <20261210-topic-a6xx_ifpc-v2-15-84b7f1c14eef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796924717; l=1470;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=hD3wBsBA5lzLL8rS4V4BY8wCKobI0YdFx6mooXn5HCg=;
 b=e1ncUJCdePuZqRRqnRmZAHsxY93EJK4DWVFUB3UtypmFmuWdJB2KcxXN8l1HZqKhQQuPatAAe
 TRivpZtxvReANq3BjVumL7dgYtx7KblXQbviBsClRsP4DnwjN9o6ZI6
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

A690 lies somewhere between A650 and A660 as far as features go.
Both of those families share a common set of IFPC tables. KGSL doesn't
enable it on A690, but that's mainly because support for that SKU was
only partially enabled.

Reuse these tables on A690 to enable IFPC. Keep this a separate commit
in case we need to revert it.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_catalog.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
index 256eb5630804..3daef8483043 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
@@ -1437,7 +1437,8 @@ static const struct adreno_info a6xx_gpus[] = {
 		.gmem = SZ_4M,
 		.inactive_period = DRM_MSM_INACTIVE_PERIOD,
 		.quirks = ADRENO_QUIRK_HAS_CACHED_COHERENT |
-			ADRENO_QUIRK_HAS_HW_APRIV,
+			ADRENO_QUIRK_HAS_HW_APRIV |
+			ADRENO_QUIRK_IFPC,
 		.funcs = &a6xx_gpu_funcs,
 		.zapfw = "a690_zap.mdt",
 		.a6xx = &(const struct a6xx_info) {
@@ -1446,6 +1447,8 @@ static const struct adreno_info a6xx_gpus[] = {
 			.gbif_cx = a640_gbif,
 			.gmu_cgc_mode = 0x00020200,
 			.prim_fifo_threshold = 0x00800200,
+			.ifpc_reglist = &a650_ifpc_reglist,
+			.pwrup_reglist = &a650_pwrup_reglist,
 		},
 	}, {
 		.chip_ids = ADRENO_CHIP_IDS(0x07000200, 0x07000400),

-- 
2.56.1

