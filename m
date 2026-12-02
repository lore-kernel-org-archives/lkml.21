Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255211;
	b=Ks44PFhl0aSbMbVuIdGjQt+SnHYMRVQRDd6PVnW1ukdZedKIFskcmhGocjxk+5htAXt+
	 PgCrVzPdrd+TTrlGYS1PgQTmKkYheJhSrWDxlfNob6jzOcyOFWmp1TgnfALhuRyhnvysI
	 hQTKEqz5QLyEE4kinLUgLcDtF5si05MslpG1TSa+1qE0wt+lnhQJV3vmd1W1Pfx0FGWKA
	 bP+IuW/cNy/bGCXS1MTPLnd6nz2aCkYujHR1ro69silyaje1bpj6pPSEHNvdI/04mTCrI
	 V2Pw4zyiJ+zg9kxsRMVnCR+hDR5sdtd5PaF70BE6Qkh36oGtPIdJEDuq5VYU+jiWpSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mLyO4AhRjnRtKKiwchzwSdvyP2jX085GcQOLd7xPquo=;
	b=guvIfm7wx01lU6rGWJTOdJagZPWrU+ETa0BjVulMW+mQbgb01ITsVxrVeWeZbJeJ8a4N
	 +ewHqFvGj+bzcOg5EQ/bJlW2Ei6loDO7j4o80sGMSotc94HFEe4lyxB4RSWDMgc9DTSvW
	 R5lYYoDktpYbyeplvA/cmoj+XFSDbXOGWpszdQ8Jza2qdIFEZpN28K7Da6Ay0wtPvwB/7
	 M47tYSM4JkC/Vg+YLTDMfkVFyr3DQU6edLco932wH9HyFz/4k4LiVb5+Pk5/bIoyRXRRl
	 0QmgvUr+S6IIv2NkDcenPjy0XeCcnVfMX0AtSL6XJjD5ldHpRj+P9uBD2agdLZXuJNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5NrQdX+;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0312A606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0312A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5NrQdX+
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso12225065f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255209; x=1796860009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mLyO4AhRjnRtKKiwchzwSdvyP2jX085GcQOLd7xPquo=;
        b=l5NrQdX+eXo8xEJ58zl2opJ3gP2tKA0pcfdfS1IKhr6GhKK1fuVGEAYDTM7hTIqtom
         nMUgJpodgX/uqJjsJq8ECRl+5riqEhUJwbBSHAe+Viy4d5mN7Js8s0bTGI13AM72T82k
         9UJvO3C1dmKO4IzRkiMEBdivOeWo2IAXofoCox5W2fQLoTQm9sia3h6w4UE66V3l4TEv
         oAshyudSRRFkq/slgrLA+X6M/kbwypzQpECkqXhojO5BVZ8RStwyLG7ybFB/6OOVxLmj
         piQBoBjI6e6Utc7f+DCV1uJ89p9CMJ1Cy61RapCP7skxCDtnUDOdxFsd72Z+p/g0f298
         AXQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255209; x=1796860009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mLyO4AhRjnRtKKiwchzwSdvyP2jX085GcQOLd7xPquo=;
        b=wA3bIX0nfO7eL8hYXkRW4sTIdwuLvRnIlZnKNOUdTiz910oRweMFCW240mhf/cqfbY
         xcCeZCAICQ+TPKvihkyfqTzfKg5e8Z4WDwcW7CIqcJ8+Yv1ARey7bfMyV22FGPhDuFoD
         nGJL5eLOHgZGXeAbH6kL83cGIv3cVtLBeoQokRMainzQz6zcjBMQ363rfBsWCG8SHnUw
         /FJvXE56Ob3s5qB78hSAfyLwKzkMecq/CPqeiN5HRfsqKsX/AIeJ0av5059ecbScusj6
         IdeE6UvVcUzdB5Z9fSzlRkqL0NCk2Y8BD+VhbEbyF5oS161gYi9Fr6WnhkMbewr1HB49
         HupQ==
X-Forwarded-Encrypted: i=1; AL+hErGycTa8B4Pc36yRW5TVZdkoe3W+GIQ7687+oOgeITMpsmntgFCPqgCOxbwsjs+sSXG0hWIx3xcjJgPI00g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PV7VOLhiKHJ2cYSkeuIMUN2PDuLSNiNhSfXxEVgyT50yz3Y1p
	StVdDrA6znvPuCspmieoRJiLLJBUt6nmfWg8y9r41bZBPuVFwSU6ngs=
X-Gm-Gg: AZFdTZdO1JE90yz/Dp6zB6gVEToBVYaon/Fi33kHvPJCyGW3WXc+4L3ZTSrz2B3j+G4
	tV9kkGeyDj2tZuVjWE/W6wuHpg/hydzjaXTwv9hMsuvdVxdl1KPNMc1u4AptKy5t10C4lCOFPm7
	a+2jrUn0OVqJTQJ3pBx7Z+WAwSE/14OrVWnsMDpYDfJda3mu/CD5EYzvn2La0oCfRHuhO86CHjS
	dI6FUOhauFakHYZWP+3hKBSaOpRcDf6ELJ7nPt/o2qA/MZcDSqSqOgidEIEvHwDOaGk5UtPxk1U
	lQO4S4FcKXs1iFbhTFwBqmsTbs2wevEfiVkkjMizgtx/4tjcW7KAC6uH53WcwnS26yrtKSd1bq5
	RYW9S0GNcPhHOyNXInUREtGzGE3G8zlYR4QOQQFIULiLhuN91+ML9myLmoCPO3iodDqrBCJIRKJ
	jw7jEb9RIq6xfcbMaaivtTxq4y05foJPr/CdCEm6EfZiJSWejaFDBVdj2PgGCFSC2+xohvWonHH
	8jrVroHlIhEzH8wFb5nIgy41WqohhxSGhUugdYZArjWURn4D12lGS/7ZN3zQXaMIUkHXmo0hggd
	54+qGmQR2PFhoGd/Bak69XlFDS6/ZfwNMohAr8cvNdrvvXuufRBPtSRNWZD9elY1rwPMhErNJNs
	pR4rAwya4O0/sBj4=
X-Received: by 2002:a05:6000:4705:b0:48f:c4fb:6bb6 with SMTP id ffacd0b85a97d-4abb400bb83mr79936222f8f.12.1796255209357;
        Wed, 02 Dec 2026 15:46:49 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:46:49 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
	Dale Whinham <daleyo@gmail.com>,
	Stephen Boyd <swboyd@chromium.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3 01/11] drm/msm/dp: configure voltage swing and pre-emphasis for all active lanes
Date: Thu,  3 Dec 2026 00:46:30 +0100
Message-Id: <20261202234640.9379-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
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

msm_dp_ctrl_set_vx_px() only populated voltage[0] and pre[0] in struct
phy_configure_opts_dp and relied on phy_opts->dp.lanes and
phy_opts->dp.link_rate remaining unchanged since
msm_dp_ctrl_enable_mainlink_clocks(), which leaves them stale if link
parameters change during link maintenance (e.g. DP_TEST_LINK_TRAINING).

Populate phy_opts->dp.lanes and phy_opts->dp.link_rate from the active
link parameters and program voltage swing and pre-emphasis across all
active lanes to match the generic PHY DP configuration contract.

Fixes: 937f941ca06f ("drm/msm/dp: Use qmp phy for DP PLL and PHY")
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index abd3dcdad03c..b896196cf244 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -1374,13 +1374,18 @@ static int msm_dp_ctrl_wait4video_ready(struct msm_dp_ctrl_private *ctrl)
 }
 
 static int msm_dp_ctrl_set_vx_px(struct msm_dp_ctrl_private *ctrl,
-			     u8 v_level, u8 p_level)
+				 u8 v_level, u8 p_level)
 {
 	union phy_configure_opts *phy_opts = &ctrl->phy_opts;
+	int i;
+
+	phy_opts->dp.lanes = ctrl->link->link_params.num_lanes;
+	phy_opts->dp.link_rate = ctrl->link->link_params.rate / 100;
 
-	/* TODO: Update for all lanes instead of just first one */
-	phy_opts->dp.voltage[0] = v_level;
-	phy_opts->dp.pre[0] = p_level;
+	for (i = 0; i < phy_opts->dp.lanes; i++) {
+		phy_opts->dp.voltage[i] = v_level;
+		phy_opts->dp.pre[i] = p_level;
+	}
 	phy_opts->dp.set_voltages = 1;
 	phy_configure(ctrl->phy, phy_opts);
 	phy_opts->dp.set_voltages = 0;
-- 
2.25.1

