Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755487;
	b=f5NwLCzXcoTCr5gI7Y7VHwNbCyt3D4boH2F6Ep1S8kEYSUNao0Xd7q7GKojGZJ/AQu+S
	 Kdurd1znr/jsz5vRuBZEviwnQopSSP8t/4nfq63Qu2lyx2/mfrJwqvqQQXCPY4yktPLPW
	 h2mbIFS4pRfxDrlYGu8Enbu9gGSti1c5VzxSe+VamYdxpb4njcNHLwfU7UmLjY4NLIxiS
	 Baijknj/mkY58a1/oqshReUZnYyxHVChcDCfdC7YoDasG0YSGW8UDHXajdjJRMr0J8YxC
	 T5T5NiLk1128023Oa8x+hIMxta6aAPoXXJpt3JQb9tUbVnErN1szUFkLjr2vwOdiV+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dcuWBEl8R23qKsnW2xMDZtwXcYg+SCAH8bXIFeBnsvQ=;
	b=RDkqf2ypRnbzXNuptFZr9a8AgiLvBW0F67KzggPhXPsXzoBhH/sGLNfyPsQIQvWgH13q
	 5JxjbKNBfn6jJdJkz3KeUM6gtqIUDPJGRBMMFLMPnBvwjRMKrDcGaMB4D9saJUSGjVj+j
	 CwtX/pOnO33OgYs7rLRAKiVL6LoxTftllZsMdCIkvHetoda9/DaGgCPZZmhJIOH+IRHpT
	 3KFGdR52oPXTLekZd3w0IDQWh45+NjQhUxu+x0T0/AAAbs9XlWx0kbbRQoXJMQOfJ5KP2
	 uP2hHmUdD/bhI4ArWcSJ2UA6OpqJaWS689JN0/cCe3i32WIokYx4WU1yt8Hnfapma3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rC0AGEIF;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382A0606A697
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382A0606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rC0AGEIF
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso148706f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755485; x=1797360285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcuWBEl8R23qKsnW2xMDZtwXcYg+SCAH8bXIFeBnsvQ=;
        b=rC0AGEIFSBkQGSQ971Z/diiUsjwrx4nVdvmWVX03wXOIlI4hNPCSd11dvvjBKEgvm/
         VUI8vCPY+Nv0TVnKX9HKujWHbzUyLWKxNc1HS806wMI6XbYwjrylCGEs1lZWom4MreTE
         pVsye6vSSIa7cDQPWdR0jgiN/vZX+a+EL9gIjyzbUBQeUKPWNlTjWd+KBwuBmmcvxUhi
         y8iMPboZMoIBv1E3EGBntZ/HKU8pVC8gWa2KhLMVre6G/vz/J+FC9TAdU1jnljuQV9DB
         ryXrW5z12EnkPE/glOQgR1XDSQasAxkOr8YpoM9JPdRhUOoaHdmClTtOALnoZoO19Wr7
         i4Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755485; x=1797360285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dcuWBEl8R23qKsnW2xMDZtwXcYg+SCAH8bXIFeBnsvQ=;
        b=NVC2v2cvZC5oYY0OVPdPd93c/Y+XnzoxHdI0Anci8GrRE/vwz+e2dUMNrgnz/7g8hx
         r5IruU/iLGef3lTZ3ujQRXWFSS3aP9klNesgGvhzkZE9x7RrC/WOcK8vyjRiiYUa1KA0
         CxbA4naW3ehYOO3Z8sTVjh/gONqjyFWDjsIvjyvZ7n7rNhfj2IzqPEvRoJY2/Xn964kq
         GfDlHHDACC0MjAdDVg8E+wbKxTXQjo5xlThkPb4BIsOF4rP2Z78wbDldQc88sP6nDLOf
         UVbDhc/sSYI/MRIh1ATZxErt6l07Sd3A8fLYHB2Q7UfWfPQE7mNzXG0iDvC++beSpxvq
         CQUA==
X-Forwarded-Encrypted: i=1; AL+hErESpe5EPQbriAMr8jFbKbvPxeiRO6nW5qcgjDY939o7iA8YA0S+7tKBvMo5bSoKGm3xSbYHW7oZWl3kVjg=@vger.kernel.org
X-Gm-Message-State: AB4q+uENSYgcoOfORAbeEEjMkdTNtsQ2gekHqMdWLHf3C/coQsNLxux8
	2FlM5FVtYNoHAs/+tvoha7ID2RfVQ78QmXSCobcp90Bb2rc4HB+4+E3H
X-Gm-Gg: AZFdTZeXElMRmhZFXglesSgZW+HikLSfVcwlNp5RwLeyGNj0dZUJSuDNbjNc0XELSUH
	Y4tx2M1U9VJLuwoxZKk5hyoEGhU+YXYm1kXwHXfXVr8cxAy7Tp9jgu4RN0zUZm9Ybgqs/uUMJrE
	h/L/keVfFc4OaF00v/Du5jRV0lqpWVL1LxZkqPOR1h2HV+lC3788vfl5b4LbAonmPeEUcfdK/vM
	6V5Dlhzg3bgxxMvo17ok5LguhjlKX2a4v6zt0qZ+rOhrxWbj3SHPeiceAPxcVwl6ek2JZYokxM3
	jAp/F+mna59i7j0mF++nBS1CV1X70S98687ZVjxVL0vFkzYLo9i+llhhk56PJ2DT56ZGXAoMiOV
	YcrJOylH5DP+IfhoUP9CLxj7aAwJ2aPQ5IvnD8drmKRiGbQoVOffjjcUvTNKi5gwdJRdjf9L6g5
	CDWBAdJwhziCw6uMz1qXqLvGSH/WjCyT1olEyIi9nozCnOnfJRKTflRnUrSjv4AJBXa2/LcbXIz
	IgIrinPBwMBcpKY1Twf4ysNC0ifUutp7ngEY04JcFMxCrzOquVR26dgt7MyiVz5QboJ61ijnaQ1
	eLI14+dnUfEDZMBdeiS2LutAVNcuqYY5NIiTU/iHKB3Wn/aUNTLKj28LC1c8YWPSMy0Z6ayid/F
	3lCt8pGkX5BC3JhUCSzkIMTL8mI06nyALcxrtQSsUXq0=
X-Received: by 2002:a05:6000:200f:b0:4ae:e824:1fa8 with SMTP id ffacd0b85a97d-4e048b6e64emr425455f8f.9.1796755485558;
        Tue, 08 Dec 2026 10:44:45 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1608sm735348f8f.40.2026.12.08.10.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:44:45 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH 2/2] drm/msm: keep the self refresh entry delay at around half a second
Date: Tue,  8 Dec 2026 18:44:38 +0000
Message-ID: <20261208184438.3580083-3-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184438.3580083-1-ramonjesusmiranda@gmail.com>
References: <20261208184438.3580083-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

The self refresh helper enters self refresh after twice the average
duration of the entry and exit commits. On the eDP PSR path of the Surface
Pro 11 those take about 40 ms and 2 ms, so the panel goes into PSR some
90 ms after the last frame (measured: 89, 92 and 94 ms on an idle desktop).
A video player that misses a frame or two makes the panel bounce in and
out of PSR: 16 entries in 8 s were seen with a browser presenting 25 fps
video with gaps of up to 100 ms.

Feed one more sample per self refresh transition to the helper averages
(psr_entry_bias_ms, 300 by default, 0 to disable) so that the entry delay
settles at around half a second.

Tested on the Surface Pro 11: the entry delay measured with ftrace between
the last commit and drm_self_refresh_helper_entry_work() was 578-622 ms
with the default (89-94 ms, and 182, 172, 153, 128 ms right after boot,
without the change). A 10 fps video (100 ms between frames) and a browser
presenting 25 fps video no longer make the panel enter self refresh.

Not done: no measurement of the power cost of the longer delay on an idle
desktop, and only eDP PSR on X1E80100 was tested.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/gpu/drm/msm/msm_atomic.c | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_atomic.c b/drivers/gpu/drm/msm/msm_atomic.c
index c26b0c7acdfa..1593c96d0169 100644
--- a/drivers/gpu/drm/msm/msm_atomic.c
+++ b/drivers/gpu/drm/msm/msm_atomic.c
@@ -5,6 +5,7 @@
  */
 
 #include <drm/drm_atomic_uapi.h>
+#include <drm/drm_self_refresh_helper.h>
 #include <drm/drm_vblank.h>
 
 #include "msm_atomic_trace.h"
@@ -211,6 +212,43 @@ int msm_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state)
 	return drm_atomic_helper_check(dev, state);
 }
 
+static unsigned int psr_entry_bias_ms = 300;
+module_param(psr_entry_bias_ms, uint, 0644);
+MODULE_PARM_DESC(psr_entry_bias_ms,
+		 "Weight (ms) added to the self refresh entry delay average on each PSR transition (0: off)");
+
+/*
+ * The self refresh helper enters self refresh after twice the average
+ * duration of the entry and exit commits. On the eDP PSR path those take
+ * about 40 ms and 2 ms, so the panel goes into PSR some 90 ms after the last
+ * frame and any hiccup in a video stream makes it bounce in and out.
+ * Feed one more sample per transition to the averages so that the delay
+ * settles at around half a second.
+ */
+static void msm_atomic_bias_self_refresh(struct drm_atomic_commit *state)
+{
+	struct drm_crtc_state *old_crtc_state, *new_crtc_state;
+	unsigned int bias = READ_ONCE(psr_entry_bias_ms);
+	unsigned int entering = 0;
+	struct drm_crtc *crtc;
+	bool changed = false;
+	int i;
+
+	if (!bias)
+		return;
+
+	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state, new_crtc_state, i) {
+		if (old_crtc_state->self_refresh_active == new_crtc_state->self_refresh_active)
+			continue;
+		changed = true;
+		if (new_crtc_state->self_refresh_active)
+			entering |= BIT(i);
+	}
+
+	if (changed)
+		drm_self_refresh_helper_update_avg_times(state, bias, entering);
+}
+
 void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 {
 	struct drm_device *dev = state->dev;
@@ -222,6 +260,8 @@ void msm_atomic_commit_tail(struct drm_atomic_commit *state)
 
 	trace_msm_atomic_commit_tail_start(async, crtc_mask);
 
+	msm_atomic_bias_self_refresh(state);
+
 	kms->funcs->enable_commit(kms);
 
 	/*
-- 
2.43.0

