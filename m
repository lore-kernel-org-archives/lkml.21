Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693271;
	b=A+SxsWM1vXZKi/xLZEvJ2WpIiuktsv+/v/Gd7EFY268GnWoR5C7w2/yt3kBjmXu/b2Dy
	 wa+JyVaXD+Nq+MYn+rkRjNxBwJyqBXcOi5y+1lT1I0nVTYXGm9w7YCFu/V6Y+Uxpe4l5I
	 xjyytj4V2xbyOlp0aEjnAChVtPOUKh1Hrqm7Xirl/4I5vWlQn2mTtRAuTFeIW6ksDgrFc
	 4n0GZL/1QcELGD01YQqzcbEpxZB/i2PPYR1rhJl3z6WFe3vblaBLQwJpbb/fZBPgg7Ss0
	 m41NCZwjKeXKINHBJnK45eM4i6QGIZ5qGtJnF4p0NW82DNUvlkU3QeaHopZp0/HE5UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693271;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=SMVF1z7rhe0l/6cXKxYI7eiIamuCkiH1g/3djm8QIdI=;
	b=4G0BJ1hxMnpry5+Xf1ZyIZb7VFousNEw+nnTtUdnjVaMOsmKknF9YiWfLP5KSz+E7CLp
	 wYIdLxPCLMfitZPzewG9lfZC8ujrApq+Z7W2T02Hy7lboY25/QJrP+vze6VIls5BTp80l
	 SlGXAudTkeTPybQ6BCQqjdIy2ATx0yy3wJIWnzh+ctiMWqYbkPPGRdS5PPZu+dgxLn0Sc
	 XFPLu5/Dpk9WvGocBL+Zns89DAplHXYV3WK9PJ6e9OfKSM4R/qbtTeuBYs+IuTJh6sA4P
	 RRoJboG2lOOimwpcjr9smjCjKuRQSbYaAJdK8dx1OrF5WjLrxf+WiB8Ch3yAjbslm3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=0mcjzHZ+;
	arc=none smtp.remote-ip=109.224.244.107
Received: from mail-244107.protonmail.ch (mail-244107.protonmail.ch [109.224.244.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CAD606A687
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CAD606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=0mcjzHZ+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1797693268; x=1797952468;
	bh=SMVF1z7rhe0l/6cXKxYI7eiIamuCkiH1g/3djm8QIdI=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=0mcjzHZ+CaTjpGfAjikN/qpqFnZgntesxGJj70xnccTWaKWLhemtil2AeCoRLwY+5
	 v/6AFhfPIFYt6pvutYjz4OJslBr56B66FwH4nwIg78b2bZunjIpvv9RlvtzRx1C64w
	 YGUBEoXVoPCkD8FS7MRakEHMmrK0qyTWqNjN03EwDMmeH7bOS1N3X2brgMnu4H0GFQ
	 Sisp95eyIJiwu+laI/RQeubSlBXVt+HFlpIaYL4cb2utCxoyFHgiwSWF512hHnrPxy
	 lFwndi7bpthIfzMseNs7U+Ib2AiWsAhk58uWW03aRxMymFm70q+6E3fFvoISIAyFmI
	 mqlCvPUiGOdCw==
X-Pm-Submission-Id: 4js7NH5tx4z2Sccf
From: "Beat M. Liechti" <beat@softbase.tech>
Date: Sat, 19 Dec 2026 16:14:19 +0100
Subject: [PATCH v4 1/3] drm/msm/dpu: clear stale mixer state when
 reassigning CRTC resources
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
Message-Id: <20261219-dpu-no-resource-swap-v3-v4-1-bc2ca86ca387@softbase.tech>
References: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech>
In-Reply-To: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>, 
 Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 "Beat M. Liechti" <beat@softbase.tech>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

dpu_crtc_assign_resources() fills cstate->mixers[] with the blocks
reserved for the CRTC, but it never clears entries it does not fill.
As the CRTC state is duplicated with kmemdup(), a modeset that releases
the DSPPs of a CRTC (neither CTM nor GAMMA_LUT set any more) leaves
mixers[i].hw_dspp pointing to the released DSPPs, and a modeset that
reduces the number of mixers leaves stale entries behind num_mixers.

_dpu_crtc_setup_cp_blocks() then keeps programming and flushing these
DSPPs on later modesets and color management changes, although they
may be reserved by another CRTC by then.

The code this was moved from cleared the array first and set hw_dspp
to NULL for mixers without a DSPP. Restore that by clearing the mixers
before filling them with the newly reserved blocks.

Fixes: 17666e764f38 ("drm/msm/dpu: fill CRTC resources in dpu_crtc.c")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Beat M. Liechti <beat@softbase.tech>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 42d0a529b..0860f7bd8 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1461,6 +1461,7 @@ static int dpu_crtc_assign_resources(struct drm_crtc *crtc,
 		return ret;
 
 	cstate = to_dpu_crtc_state(crtc_state);
+	memset(cstate->mixers, 0, sizeof(cstate->mixers));
 
 	num_ctl = dpu_rm_get_assigned_resources(&dpu_kms->rm, global_state,
 						crtc_state->crtc,

-- 
2.53.0

