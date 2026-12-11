Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972215;
	b=eGIIsqU5xOTuM94cA6H4kZtbateehJ4tIiiics3OX9AQJ2BoG3p2YoKSb5Wb9dLT6wgt
	 I4HRQI9nx79jw9CKgX84jYxxNlf5LcUZOJsVcs7JhXCp35nNHOjmPoNkkbB13ZrCu8Gu2
	 plnYVl0N6XTJhZ9ZZJwcfp5LBiuBHq0FssdKh+cj1BZMGowmPlUpeUQ8i5Ck/IRm2931T
	 Ef5cMInC3XjgxS/ciJI6Z9JpwwBEzpigseOcrBGYfcR9oh9Tw3qBwDOEoi4ds+i4bdi5M
	 oWeBLakPpMe1UfUkrYUb3gX9nPLPa8+tTA9eceXl91M249pX24TsZtLgz058BkxTuVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972215;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=p0cUZ1iD9zGMI1IFf6zYUcGGFzU0thPPCLvFzilA8yI=;
	b=xzlMErghE/Bu9Q3n+mxswsgLUzQlQgi6BvKWYR5jwL8taa+b43ESKI51yiyh6I0Rk8s0
	 ikweSaH5umZ3h+9qyueAXwGvzIY1c6QdLMwqciXF0thrVg0kJNA3MbiXrKnAx8zXAb67S
	 LJFRUS0oaZFN1Zu1XblBtrak76v1b+kI7EkFvMLU+5wdNMnE9+r8AYEiyMbi4esJ/5pZe
	 ak0srcUrQl/AumbMBtaE2X653p7buSiJhttXGGnNy7/o35KW/w/nSu/ZOADMJ3R9Cge20
	 JXVubuYW/1+jMC0ASwzCFGJGx1YvGyD/3b96EOBwk2bt/62K24N6q4lCrobxvgNgtLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=coc+E8JW;
	arc=none smtp.remote-ip=109.224.244.108
Received: from mail-244108.protonmail.ch (mail-244108.protonmail.ch [109.224.244.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96258606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96258606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=coc+E8JW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1796972211; x=1797231411;
	bh=p0cUZ1iD9zGMI1IFf6zYUcGGFzU0thPPCLvFzilA8yI=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=coc+E8JW9mOE7q/GwrHt/nbRViDc8LEWeq9/3l+w49K4tK2WY8cC9wYToHzCE0X/M
	 wLOpSOXohQHEfnZXhb526rf9RFJ5rkFGXaDXUZPTxovfJ4f2xWsulZ7CSZHdOunGTf
	 uHz7JgsOWN8dBEPPTxztGQ/e5FGOlIIGNiiwI0IG79oT1v/6KBUZT+rDFw5e4oo4h1
	 46DnnFCoSwJh4exxX3roF+yci+odAOHzQ64/Wn3xmk3OONjmSscI+sUB4yK4WJ9jgu
	 0AQALUpr0ndABJFpL6gSvDN0D7TaJJxFYqHaClZyNWbApsRpM2fOw8ab3YBxHinIMD
	 BRmlxnLm7yAKg==
X-Pm-Submission-Id: 4jm0jp6LtTz1DDrS
From: "Beat M. Liechti" <beat@softbase.tech>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Federico Amedeo Izzo <federico@izzo.pro>,
	Zhongyuan Zhang <zhongyuan026@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	"Beat M. Liechti" <beat@softbase.tech>
Subject: [PATCH v3 0/2] drm/msm: fix CTL/LM swap on color management changes
Date: Fri, 11 Dec 2026 07:56:30 +0100
Message-ID: <20261211065643.14520-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Closing the lid of an X1E laptop under GNOME with an external display
attached moves the still active external CRTC to other CTL/LM blocks
without a modeset, which ends in SMMU faults and a hung display
pipeline. Zhongyuan Zhang hit the same bug on SM8550 with KWin. Patch 1
fixes that in DPU. Patch 2 removes the CTM-only allow_modeset hack in
msm_atomic_check(), which patch 1 makes redundant.

Changes in v3:
- Patch 1: require a modeset only when CTM/GAMMA_LUT gets enabled, not
  when it gets disabled; drop the verbose comments (Dmitry)
- Patch 1: Zhongyuan's Tested-by not carried over, as the check changed
- Patch 2: commit message adjusted to the relaxed check in patch 1;
  picked up Reviewed-by (Dmitry) and Tested-by (Zhongyuan)
- Link to v2: https://lore.kernel.org/r/20261101122943.8155-2-beat@softbase.tech

Changes in v2:
- Patch 1: don't set allow_modeset on behalf of userspace (Dmitry)
- Patch 2: new, drops the legacy CTM check (Sashiko review)
- Link to v1: https://lore.kernel.org/r/20261101095754.33840-1-beat@softbase.tech

Beat M. Liechti (2):
  drm/msm/dpu: don't reassign resources on color management changes
  drm/msm: drop the CTM modeset hack from msm_atomic_check()

 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c |  9 +++++++--
 drivers/gpu/drm/msm/msm_atomic.c         | 17 +----------------
 2 files changed, 8 insertions(+), 18 deletions(-)

-- 
2.53.0

