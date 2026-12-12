Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047630;
	b=ZCP4mSnYzH2VsvpfxruG4rpg9b/OuJgq/SgOflU9VFoLN63pj5XrlfsgDs2IwdjCs6fj
	 cgdg9rBralUBrlafktORSV8IThPrE6aFnwiGbzO9EoofVoG1wRa+1GyUssp0aU1gc153B
	 kUOnQhuBJPvLIwajOB8CVMu01TtHpZvJDChnp4obP8DQZkBDFfjbyvVKyOR7WfaRAm7F5
	 JsqQbUkBqOipFI58hUIKvLo7UQwZQluaoaJHSGLq8y07T6vf+CSLijkw/UIrxDeF2TW6+
	 LccQ8zEWcW+U/MH9xtKgXtHrzRGrswFtonN4fKjVwWdt7CZ/o4g/QaZ9TZGleuzV0oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ErONX/xympDkqAB9SUP+Udidvvvx6oLpyTNeALX7dn4=;
	b=q6kEw3/IeRdBtNjVQGt1gTy4PN5g1tkc+F32p9q9llg8Hz2xHSAg/ibNDLUV8yh5Hu/u
	 9C370tzfiS4LJqxCZBx5PyZnd6R+uTxSrXd2Loim/LhNJfKbw3eJn3bcL/G5fP39SmId4
	 PfYKNbI37Y6My26L/U6bCe2GfTc/mDIKe52mpy6UWSIYLTbdzflL+UXPjlbrTtMioN75X
	 5TCBMqDf19wmO585IfMnEZEkGqe0nh7e1d2VoIRtpikpN+2J68PHrLAi+N2ax1KxnhZ5W
	 gp0WpaaPbfCm5tiCznVEvnbRTxuzCUmSUbaN/OSHGuO9nnXn2PiQaZWs3Vo6ei9HyuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q68Qyvj6;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81924606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81924606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q68Qyvj6
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so696445b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047629; x=1797652429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ErONX/xympDkqAB9SUP+Udidvvvx6oLpyTNeALX7dn4=;
        b=Q68Qyvj6V1AIiGrPjeX26qK3drV/1Q997Z02a4fYmMmQfr4Gw6n+wI5D9CFkt2MkKM
         yXPpRGoDAIOM/ZP2GdnGXNb0p5i15HU/aJd4maiIaVVDaO9ml5JwPFczq3ATSqDwmE8o
         umZKlkQgV6V+iDpaziJAe+P4QUtNcmT4d6p2uStkGGs1Z7UwQe2tY8Q3aDrccJz+xWlf
         mjR+y1mb1VTiZAB2Rkq6PuzLxLj4U4aD01z2Z1Hb7zYVTvZTH6+tstRtiu9mgriKKQoP
         Id9rVNhkN+ov5jYTg9NWQITVjlowJmaspHNw7e9AFAzhsIHW7F1OLbkVZBoPS6hWH0wM
         RO3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047629; x=1797652429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ErONX/xympDkqAB9SUP+Udidvvvx6oLpyTNeALX7dn4=;
        b=r8r1LE4zkv+R7ZK860YBidHx1aVi1s7O3HkWSjezSboECJIAqRXHVsCTGsKETZ7foD
         DRwrxZ0Yzd//xyticLEN16r/6bqyxd19AFfnGBcsvtMNKeJSQCMid5DXEEVjFrpT5uHt
         9NV7d6InF/RIqV0/yBh+GGZkiCCveI2u1z3Qv7iu9xyRBcIkfZPr15/0a3JFfi8vczUa
         DcZZ4pjrrA575HeOi0ZwIZPatdnk1xm7VfM64Bmrybtv2CR4+W35ABISPrVAUbXgdqtg
         V/Ophxf0CkIG19N/JrK+oC3uJ798WKMYulviOcah0/1EIX9zkkbx0lLTewTFKBop8yc1
         TT3Q==
X-Forwarded-Encrypted: i=1; AL+hErFgFW67D7K+szIUd52FV6ncS09LgB3CiqLTq/vA67ypyHjHVsrjFDgHeKOoYxhf2P0vjfXOU/gtXjKJzk4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGObFzs7DABQ433AX/fq91LcE8TZZyQ95bAqwPiW3JjcEzbUh+z
	Krn1p9mTzyBCOneUFw4/lSl0w1BcPIHYm238Xe9gtDFsBSHq+xq9LOpr
X-Gm-Gg: AZFdTZfL7CeNiWERtfnkOkYPc5rZL3LnaNEl4/4nt/xBZmk2a6qhP/cK+kpwqDIG/MQ
	ccvtZ7hF3IhQCXyls0Y2CjxoyLGsJElcAZ6ztr5XC18cJPNWJrR42YQibcKZrgpCApmeMrFfvKV
	3VkFUD12LoSIOHxg0LSVUll2fQpiZaU0YL3lPliJWNbmdpsUvf4Iy5nVIHdMoYI6LDYEGLgDFbn
	Rplo8vw6z3/C7/g/sgKHD4KKSFRyKcToYbzjpzFQ9R2t1BPeLqboMDWb4+qla0ySCpUwa/j9WzX
	+IK/S4HP5ssThluZfmRwear3K3/vIOGuVpmYYERywKwsx0v5ZjqqE5DVQ1Y3QzbxX/8XzsK8mrj
	Xi1RszRli5kN5eGdybDeguqCl3qh7mK/eUoxZkDB1zg/YfA4ytOmMO3koaQztjrqRLUahVL/t+0
	J3FBeUDeFYczGyTAN/PYXa6oUDNEDS5AvmeOXATpme8onkhCqzZubdkUTiZjyjnnFDsrb/BlXP9
	sopS/0Apj2VOb4dn6jbb7I50GK9rhhI5IKyYgEHG5cHkHx+LMNxvSmCWc7Fw9gHp5wk35n6wPjX
	MNvwXb9XOXs8jqLLXX3loDEhyzKtt1jJPM6QlzU90W0=
X-Received: by 2002:a17:90b:258f:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b8e0624c83mr538792a91.13.1797047628782;
        Fri, 11 Dec 2026 19:53:48 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:48 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] media: exynos-gsc: update the frame the selection was validated for
Date: Sat, 12 Dec 2026 12:53:20 +0900
Message-ID: <20261212035339.4046385-2-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212035339.4046385-1-nirvanahyj@gmail.com>
References: <20261212035339.4046385-1-nirvanahyj@gmail.com>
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

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

gsc_m2m_s_selection() checks the rectangle with gsc_try_selection(),
which bounds it by the frame of the queue in s->type (OUTPUT: source
frame, CAPTURE: destination frame), but then picks the frame to update
by s->target: COMPOSE targets update the source frame and CROP targets
the destination frame.

For OUTPUT + CROP and CAPTURE + COMPOSE, the rectangle that was checked
against one frame is written into the other one. GStreamer's
v4l2convert sets a 1920x1080 crop on the OUTPUT queue for a 1920x1088
NV12 source; it ends up as the crop of a 1280x720 destination, the
scaler accesses memory past the end of the destination buffer and, as
exynos-iommu panics on a fault that no driver handles, the system goes
down:

  exynos-sysmmu 13e90000.sysmmu: 13e10000.video-scaler: [READ] PAGE FAULT occurred at 0x171000
  Kernel panic - not syncing: Unrecoverable System MMU Fault!

Update the frame of s->type, the one gsc_try_selection() checked. The
two other combinations (OUTPUT + COMPOSE, CAPTURE + CROP) already
updated that frame and do not change.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index 3c7cc00c9803..e8bd4d82ba3c 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -505,19 +505,18 @@ static int gsc_m2m_s_selection(struct file *file, void *fh,
 	case V4L2_SEL_TGT_COMPOSE_BOUNDS:
 	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
 	case V4L2_SEL_TGT_COMPOSE:
-		frame = &ctx->s_frame;
-		break;
-
 	case V4L2_SEL_TGT_CROP_BOUNDS:
 	case V4L2_SEL_TGT_CROP:
 	case V4L2_SEL_TGT_CROP_DEFAULT:
-		frame = &ctx->d_frame;
 		break;
 
 	default:
 		return -EINVAL;
 	}
 
+	/* gsc_try_selection() checked the rectangle against this frame */
+	frame = V4L2_TYPE_IS_OUTPUT(s->type) ? &ctx->s_frame : &ctx->d_frame;
+
 	/* Check to see if scaling ratio is within supported range */
 	if (gsc_ctx_state_is_set(GSC_DST_FMT | GSC_SRC_FMT, ctx)) {
 		if (s->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
-- 
2.47.3

