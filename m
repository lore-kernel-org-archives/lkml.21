Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798463621;
	b=qVUIan61nLcisImtzngRl8DZiZnTHd+/0GnRPHPs42FK+XUVyATMNw0cnUXgIjbyOiCx
	 csCnhfTBwCE2dzJhQbZKE4V+Xe7DRFPzngy4B3TCGI9ShsEuRNWvss0N0+tN0Lr0mKiIx
	 /WxXXmB7aBB0xzCPZCrC8OW1qJATZRoOQsYH3CoAOX8jakUfTH4Xlc/qkEumcPxW3i7/H
	 KsNc8aUbMIS0z2cMrtBGRDx9pixmNGfby9330U1GH3DPdrdKKod9cfy6wsAZzuBqsHQ5C
	 twsckN5VoiTz2aRskvHQ6igQH5CKnjbujQt/f3rGmM81n9KNoo4jdGNjDhl+KnJ/k4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=4gqhXsdYrgLOHT3GPcTe3fXz/iiXZ11T2VzRs2ldoWY=;
	b=YXsEvgXuOYDzQAIbSd/Evnf25IgbnyGlGwITfn7sy9vSmyCr4YELzbfmulL7tfuFR9cA
	 SRmD52gqvzBgoOwmcG+S/kS6e1xJHGNWEz/74YU/7K/p7kSQNdsANFcalj2eG2hyxHhds
	 szaqVHhvhEvj36VAwKRCXwoh/B4rIuuCruZAuv8qdPGnEpLLnGHSE2QNIpzM01P1A34vm
	 CgjttuS9ALinQYP0oAYOEyI1BPhq36xcW+vSbNrADKBPggLDPXD8NGhwvn978ryFhtqSX
	 BdkZ+qXnpq7knYWreVkTgVQzdN7ueiqGUwLKH/X/QJpzScXeiC2WRY2r49dc+puErsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahcy0PCk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.69
Received: from mail-lr2-f5.google.com (mail-lr2-f5.google.com [74.125.230.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2169606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2169606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahcy0PCk
Received: by mail-lr2-f5.google.com with SMTP id 38308e7fff4ca-3c424a73a45so21589031fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:13:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463619; cv=none;
        d=google.com; s=arc-20260327;
        b=jTWNEsjuEyRx+Iamxd7qFeaVVbVNY9uoNORL6W6j3WheFIbJ5MIkE9HbkvvSN+/9ps
         VWl67tGa0t2EF4cqQjqEqBHaby1PWIF3G/7ldEClG4yQxPSKkJtLGdkHfWoDtxjEFpId
         m+WbOfT7ptCfnGCzcGvIkXrYDpXOjuavEOCsLy8OiNdoxIJxyea2/s2vnqfAlXH+wTUS
         bUFA+HxFFWVnEsDLVyw6i70C4jsF+GElBaMmDRa66s29/sZW8oBPbp1igb+fdPp3AJcN
         fEP72zyYg2Nqh7rBxkriJprIhtpIGlt8h+Eg9fn7j3PM0Eho/HM8EBOEjUqyYi/DRZep
         jclQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=4gqhXsdYrgLOHT3GPcTe3fXz/iiXZ11T2VzRs2ldoWY=;
        fh=+Aa3XHKttjUCEba71BBWpOUQiTi7bkWVj3gCG1A5U40=;
        b=rsDUD3bjgsGv9GeUE8+ZIj2Op0+DqkJjUKLHEr4Ff92N/4C9N2KTr32jRUfOl45ZgJ
         CVfcZ8fOx920kdmGovcu7XSmq6yxGvdJ4ZkWB3eBV9NjCWnZ6g5UnTHdOgQmsGvziZcL
         OcqbhD71ywj7t2Bgl35nbEwCkU/QQA8kbnhQALgG20DnSYaiAnM2oHrsiuo6l6gMb58e
         RbZYWLqsy1v6PmGqVNasSdrVGu8ZrcNm1B8SD9Eav+0PU5tKXWV+8zmkui8GuM5rGxMF
         MXc/qHAA4PN/DalhetLe/kis0bb8GvjmZTPficwb6VMcB+Retv0mUExrQJTl2YgA/AaH
         nZcw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798463619; x=1799068419; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gqhXsdYrgLOHT3GPcTe3fXz/iiXZ11T2VzRs2ldoWY=;
        b=ahcy0PCkf0xBjIO4p8OZzALD6atBB79NtUR4WhTOQ0lB67782/TxeZ+dV1/d3Xthj+
         73oe706poc0lQ1QoAWjtMVoQNt0xMvCujIX4KOgsPdyUbkQSGQbbNBdq+tK2bla4sKuP
         ClivzD6djTtyRbllKWMKzViiQbsBcp6qfhrmzzpU2+Z2veQj803gJERRn2Eq/u6Hrsrj
         RGRtnv98FcuXWun9kL1Qe+X37Key9TDGvtorWSYhyqayvx742wmdorBx65i4LgZ+f/y3
         ZNivY9JlpKJCVdWuWiiVs/PnsHeRrLU32ZvbhW3VqQb0e428TT2qftC6isukb1TXObbC
         2arA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463619; x=1799068419;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4gqhXsdYrgLOHT3GPcTe3fXz/iiXZ11T2VzRs2ldoWY=;
        b=XWO4QErENPhueXD4Y5wGYjQqoPHQs/nHBLMEdifJeHMUcm0xurkHJcAGNIxMIfenUr
         s3Z/icoTcf1TYZEm34vjz5O4aiVn9kQzzumUBH/0Ic0ts6nUM5eiSBG82uMe9To3aa2D
         JvO8FzGEWnhX+v2WfRt1vntmoz2zcvyQKD6UC8X9x25z6kJbYSBGqXggo4s634SToYcS
         a4MfLWDxIHD3w0TggypS2kDxaJyQHZYdFAwjKVc7vjStuaLGBaQPm+6E842wmuHNPMvr
         hhyY14Coy8ENdbphWFOUQZg1kHrlE1HCuIAYdBQkn90suRkYIk9/Fnd2dTh1CQxuXAHM
         iLOQ==
X-Forwarded-Encrypted: i=1; AL+hErG5AEBBD6Zj28sQfrPSEA7srIWMxCFuLj+DfZQkETRHll2zYG0KYOz6hYeFN7b1e2rN3ZzwpMgpMaZDzqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBXxIDrfQY1TmsyzyTG9m3hNzMCK5UUQHq+Y9FL8MzOKyPl27t
	be30K3iQqEW3ceqGRjVUyTfwnU/eh5Ot31M4d8zSPbBfbhXOc9PXytQkDhIjJr9fXwaefhCVG7A
	RhFqOlZHIYlatO0hQQNr4I/hGYn3AulE=
X-Gm-Gg: AZFdTZdgvjbg+S18EP1uWkRPAllHuVnv0zrdok/yS2wZUmoGVocipZ97oRFVV+3AjNR
	C+NMNbibJakf9hE5PMIgqNWt/69GfLNu4j+eJXNOjnDSZ8jwaHq9QmIBYhTEa5u56QeDI363+xK
	m36yMKLpDfEDgXC0v9nGGbjYsHuAfTi1qow2WHivy9q+9LWNn+Wtjr6IQlUJ17eReGpS6WGe+ZA
	L/100MkOdEWQ96QCn4pA4iBoz3K2pxPvLylm+ze4cwq4TfKSFPuKXyh3+XPQrg5sWjhUuRhwv6F
	7vbUB7XfhHsRlXM4OnvsQQikwuxT8K4KQ3itNmdX6XmPiq6h/ywYVf+r6eFE8aOhzAB7a3ffCYa
	VIufLkEVug5bcYm3xEKAhKu1D0c5fp4Rm/dfSStWnMqim95USqBL4IzLGSVIrULHTEz0coIErHh
	W/KwAmydeBwW3iGQ==
X-Received: by 2002:a05:6512:2513:b0:5c5:c52c:de32 with SMTP id
 2adb3069b0e04-5c5c52cdf95mr3898061e87.7.1798463618537; Mon, 28 Dec 2026
 05:13:38 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:13:37 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:13:37 -0800
X-Gm-Features: Aa3M54pvqZ62FFveBRptqIDG_sf9f6mvNzbEzmZ902z68ij7v2fhxCbKE6rPuD4
Message-ID: <CAKoTxXPtHG3ch7qytx-D_fdKm=aZesh+-BL8qC7=YzGoUx-6VA@mail.gmail.com>
Subject: [PATCH] drm/xlnx: zynqmp_disp: use clipped plane coordinates
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Michal Simek <michal.simek@amd.com>, dri-devel@lists.freedesktop.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

zynqmp_disp_layer_update() computes the DMA dimensions from the raw CRTC
width and height and starts from the unclipped framebuffer address.
Plane clipping from drm_atomic_helper_check_plane_state() is stored in
state->dst and state->src, so a plane larger than the CRTC still fetches
the full requested rectangle.

Use the clipped destination dimensions and
drm_fb_dma_get_gem_clipped_addr() for the DMA descriptors.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/xlnx/zynqmp_disp.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xlnx/zynqmp_disp.c
b/drivers/gpu/drm/xlnx/zynqmp_disp.c
index 0753236b9546..70621e62fce5 100644
--- a/drivers/gpu/drm/xlnx/zynqmp_disp.c
+++ b/drivers/gpu/drm/xlnx/zynqmp_disp.c
@@ -1165,10 +1165,10 @@ int zynqmp_disp_layer_update(struct
zynqmp_disp_layer *layer,
 		unsigned int width;
 		unsigned int height;

-		width = drm_format_info_plane_width(info, state->crtc_w, i);
-		height = drm_format_info_plane_height(info, state->crtc_h, i);
+		width = drm_format_info_plane_width(info, drm_rect_width(&state->dst), i);
+		height = drm_format_info_plane_height(info, drm_rect_height(&state->dst), i);

-		dma_addr = drm_fb_dma_get_gem_addr(state->fb, state, i);
+		dma_addr = drm_fb_dma_get_gem_clipped_addr(state->fb, state, i);

 		dma->xt.numf = height;
 		dma->sgl.size = drm_format_info_min_pitch(info, i, width);
-- 
2.98.0
