Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924744;
	b=fHL8Bm1V4P6Cbil8S0DjhElfdoQNOU6W90FrQfuTu/hAa3NcPB+rdtI1UGaSFCabTnSx
	 VPahJeV2zEkQLF1zfxpEgHGLPUjq3BiHDCS3CW0NZlOzGRTqjtZBcJh7cKNdDUNRuXLFb
	 D65uvP5zeYGyU8z4zYGuavbqdvmbu5Uc7iBKeGsxNV2RL9z9uLHqPeCDCnDvWSBs7Z3Db
	 NTiofzkmQQzjPIWdyM6lIHAijWIiTI/N78sJjIgqMD720fL6M+psQWdTLXLJ1O9NTDLKz
	 uxwu3pdFXPD9e73YyYlxf8RVFgTmk1L9NUt4H4p1gZYO10Rc6yAr85u0TbSeyQB1JkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924744;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IGpJVYfW0C8ZZBOuDNK22MUKeCSEiFaV/DDEy8U5hNE=;
	b=XQ38WcW06cSl8z3piRn3U0RdsajEYyCk2buarGuM+6fOegUhTfb3ac3yQ07VNsSAkWQf
	 mBsNEHNX5+3NERKFP+w0YaRc198QX0akI7S/eTh8zIfjTEG7H2py5STOruiYwA8eeJMpv
	 MF0BLi/h2OB6q75y3J+nLb0gc3GxJDcXnAXxpUAsYxYmzGLR57nNR3/WtIRAmYWeiVbFl
	 9XtmWU3EebqtP7vPwqjaxjXjB/1l1EmwXtuT+Rs61XrA/2WCkj5wcYgkxSb3ReVGpEkoM
	 V0dddc9i/HRPfTGdfTWS3pas44ljAZTTWkhymQD6D8XqPMvcE86Vwc23or2U65sJSLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqBYDs9h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA6C606A31D;
	Thu, 10 Dec 2026 17:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqBYDs9h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 702351F00A10;
	Thu, 10 Dec 2026 17:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924743;
	bh=IGpJVYfW0C8ZZBOuDNK22MUKeCSEiFaV/DDEy8U5hNE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CqBYDs9hU5Uns+EtOQEwKqRdvQG+POHGQNergWiy5I6AFmYRdos/04tHzsdx7Ldec
	 QM+JocZsP1xhV+d+lhhKmNBiII0iF/1DnxDKpL4sjZ+vb7aC9i1FjhL70cLpbF0AYp
	 X4rvW7rKzt706Sup31uEzwxca5F9pTXdZvoPYB2D/OPWtw5Tu8v9O04q59rj8IHy96
	 ufiv9D2Waxlva+f6DVps75RIxoYqRqLB7h1c/SgTBi1eiXHfaQ8To1Ue0vFdgRugrd
	 5713UgbBWf79ZlLQRgF6QNvNLq51FXlmv/b5jiHhct93OGGGTTIdoRnLWPJ69yB20c
	 x3YHo1c9XYkWA==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 10 Dec 2026 18:45:08 +0100
Subject: [PATCH v2 04/16] drm/msm/a6xx: Protect GMU DTCM in the A660-family
 CP_PROTECT table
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
Message-Id: <20261210-topic-a6xx_ifpc-v2-4-84b7f1c14eef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796924717; l=1097;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=hzYLJyrm6ZQIZ59o6UkqCbAdkMppQ1ggvQSEu53ksHc=;
 b=Y5C/1TobMIf7bZ2MDQtCspTleGtK17NsNOAP7ElZSQlF0jUVsN98VdUNOGwEjfJdrnbmte1fc
 23ZvnxZ+yBnBK+n0s0xneMBkXyRYXxD6svbarivBV0FqqGCzIM+8Jhs
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The a660_protect table protects the GMU ITCM (0x1a400-0x1c3ff) but not
the DTCM that immediately follows it (GMU_CM3_DTCM_START is 0x1c400).
Add a no-read/no-write span for 0x1c400-0x1e3ff so the DTCM is
protected like the ITCM, matching the downstream KGSL table.

Fixes: f6d62d091cfd ("drm/msm/a6xx: add support for Adreno 660 GPU")
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_catalog.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
index 04a9e4ca408b..cf0720c8e015 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
@@ -622,6 +622,7 @@ static const u32 a660_protect_regs[] = {
 	A6XX_PROTECT_RDONLY(0x0fc00, 0x1fff),
 	A6XX_PROTECT_NORDWR(0x18400, 0x1fff),
 	A6XX_PROTECT_NORDWR(0x1a400, 0x1fff),
+	A6XX_PROTECT_NORDWR(0x1c400, 0x1fff),
 	A6XX_PROTECT_NORDWR(0x1f400, 0x0443),
 	A6XX_PROTECT_RDONLY(0x1f844, 0x007b),
 	A6XX_PROTECT_NORDWR(0x1f860, 0x0000),

-- 
2.56.1

