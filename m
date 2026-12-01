Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146952;
	b=myaaLMeLIjSHb/ggoHlehpzR3N+a5uUrvY9AoeRpicJtTWF+e28Vbb631zO9xe+1H2Kk
	 fbf3mcvdIy9su/3r7uNS6s3tyrox9wXch4/1bV6XcaGNHzFXiosxkJjwTc8iMr7cye4rJ
	 aQgzPmadmCaSTMajppongiNk8qsiAvpQYN47MSF+eGMAG6dT7YINz2sUEJw6mIRJWEmfL
	 YmWfWXJ6lAHMY90DwPPtRw9mfhEYNmCVwL4OdAO5wtu9xCFmk26D9yaH8mhTdAGL8SLLK
	 Xhb04asjqopdA0psTZRfP3JQuPCB1RiChs679qc7ehKEAo+phiaFlEvNv0zuqZ5im/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ABMJK9yGucpmzJjbnLrU2tmLmsD8crf5MwIT6j+YNgg=;
	b=fkmX6D0IRbU0FWUjLD0jMspIjZtdh2cVugFimFWbUT4s2zH4Pj7Ed0JMSySiUj3YnvPn
	 enCt+kLVOV/ZjRHrFBq590RPKY3Yj5e4t2Hd9//hX8J98j6GdChXY9pkRP/Tgjd7R8iXq
	 5QtOUgOCM5iqk4UluNK5gBdq1ZedLOIpufYqUijNPMtqZbeOnrF2l9/V5TNWGXgfiCyXl
	 nOWoK007usfUs3KxUOJYWg3sI3/x9zxm7P+krL5XOoeo6uB9JkGUipVadR7GpmhFaiqPw
	 pjF+RdQMSKUTWHMqcXqGkX4/RBamxgv9eJuLlS7bCCNU/0iUpmCfJLEyX8RifvEkVYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ISnivxH1;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98945606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98945606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ISnivxH1
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869865a304so14003992eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146952; x=1796751752; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ABMJK9yGucpmzJjbnLrU2tmLmsD8crf5MwIT6j+YNgg=;
        b=ISnivxH1ESy1pN/A0S0bPN//SES1zGJ+DUVBy1Ddy11qq6fSDg6qc4hlWw8P4xEEZL
         aqCXx5jRsEaXszbJ84Jz3miPJgeaDufyV+lnwXvqnfB3otikz1K1ZcTnzLE13RYinID7
         /f5DhM1nZRPhWgAeQxCOVj6cndY2HRhMR1CbeNiFAWQl9lCu+du9sH2D2MyldMp349/V
         NUPheXDk/oJH1Vz9sP4ZyV4EHoCmuWUJE9jTqv8rwnyCGop4uYZJpHS++ZG2L/cKixVx
         zWupoItUfowjwrpE16iox5GeqPMPVcJKrgpPEf7TsqADLqvQX4zEkx5fW44q8Ln4C3XM
         hZXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146952; x=1796751752;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ABMJK9yGucpmzJjbnLrU2tmLmsD8crf5MwIT6j+YNgg=;
        b=iGqy84YWei488IMlV/HIM4YnrzyIFZF8BElhPowfcV/nOeIXopr4kpwQpYRAC8mFmq
         eHH/MYLKXWdbPa0Aen3pdchm/BC+IliMhDAIyRhEL0bEqd81on90OTuZY51jfbQQsaZG
         4Lf5yyIGmS+SudnHat2+JQeTToBWZwOK/xuQuLU9dYvZgQWesXQ3ksETqRK6/azbgIMe
         f3DIKkgXWacaagrV6hyu3zracrpUtO0z+1s3yXqxxFNKy33lTZB5AV237XPCvZ6PZBZe
         Kcqolre/EByYDntZ1OTwibjdZ+oFXtOxRb3T86vaVq5ZT3xu/NJDJyhysRUqdZlkmhvV
         N2xQ==
X-Forwarded-Encrypted: i=1; AL+hErEYFUJPAOv0N0AROTo9rZ8GnD+PE1nJ/yIZX2wh6SJ6LqPMQE62xyGDA/mJJcQxt8SOfq8eE6q2wmD7TAk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+U80XFN89dNBx+oI682wSepXyzl7pRGfjBWH4QP0gHKFYSCqrK
	dDxNr3+kgWv69g51JGzrCWxAdjIf1WskBUMW6qsbGuf6GZU3we0/BZsCiradZ+sV+HgfhooNTho
	uShK7r9e9+A==
X-Received: from dyaw26-n1.prod.google.com ([2002:a05:693c:415a:10b0:359:a8c8:38e2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6018:b0:381:9593:9984
 with SMTP id 5a478bee46e88-3857151d6abmr34216667eec.37.1796146951228; Tue, 01
 Dec 2026 09:42:31 -0800 (PST)
Date: Tue,  1 Dec 2026 09:42:06 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201174206.1431879-1-irogers@google.com>
Subject: [PATCH v2] drm/msm/dp: Return MODE_ERROR in dp_display and drop dead
 eDP check
From: Ian Rogers <irogers@google.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Guodong Xu <guodong.xu@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
	Marijn Suijten <marijn.suijten@somainline.org>, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

msm_dp_display_mode_valid() and msm_edp_bridge_mode_valid() return
enum drm_mode_status, yet both returned -EINVAL (-22) on an invalid
parameter check for !dp || !mode_pclk_khz || !dp->connector.

Today neither check can trigger because drm_mode_validate_basic()
rejects mode->clock == 0 before bridge .mode_valid() runs, and dp and
dp->connector are initialized before mode validation. Keep the guard in
the shared msm_dp_display_mode_valid() helper but return MODE_ERROR
instead of -EINVAL, and drop the unreachable check from the static
msm_edp_bridge_mode_valid() callback.

Found with Clang's -Wassign-enum on an x86_64 allyesconfig build; Gemini
helped analyze the callers and prepare the patch and commit message.
Compile-tested on dp_display.o and dp_drm.o with LLVM=1 W=1 (-Werror)
and -Wassign-enum; not runtime-tested because Qualcomm Snapdragon
DP/eDP hardware is not available.

Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Return MODE_ERROR instead of MODE_BAD in msm_dp_display_mode_valid()
        to match the "invalid params" error (Guodong Xu).
      - Drop the dead if (!dp || !mode_pclk_khz || !dp->connector) check in
        the static msm_edp_bridge_mode_valid() callback and drop Fixes tags
        since the checks are currently unreachable (Guodong Xu).
    
    v1: https://lore.kernel.org/r/20261119171046.1536673-1-irogers@google.com

 drivers/gpu/drm/msm/dp/dp_display.c | 2 +-
 drivers/gpu/drm/msm/dp/dp_drm.c     | 5 -----
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index c0c150e2c575..e01a43b17ca3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -759,7 +759,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 
 	if (!dp || !mode_pclk_khz || !dp->connector) {
 		DRM_ERROR("invalid params\n");
-		return -EINVAL;
+		return MODE_ERROR;
 	}
 
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index c1e4147bfef1..c21e2bf4f22c 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -249,11 +249,6 @@ static enum drm_mode_status msm_edp_bridge_mode_valid(struct drm_bridge *bridge,
 
 	dp = to_dp_bridge(bridge)->msm_dp_display;
 
-	if (!dp || !mode_pclk_khz || !dp->connector) {
-		DRM_ERROR("invalid params\n");
-		return -EINVAL;
-	}
-
 	if (msm_dp_wide_bus_available(dp))
 		mode_pclk_khz /= 2;
 
-- 
2.56.1.839.g22a8290db9-goog

