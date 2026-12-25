Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241114;
	b=nFQn8K6Jl0F50F8h3KfKIusoI0dUO/3tgNHdViBiup+y4Q/BDyGWDpfZ8tMsQm4tRlhq
	 TPhp165IA1vEjc4aeBa+44+1GMMQ7k5JJOCZJa5MZvnf6Em0shcP/lQSkakAMvGWSU4ds
	 0DY3z/MCFfXVB3GJ9CKsKoyAqzOgNibmCBibqAJQKQ4AqvUHmL2ukGjsoXyrXCPC3xcMj
	 TELaMp3UAJWb4XpbiwibeD1A9+mP6gQH8zxpjscJLxmd3QNyBrf3b1juzrqkjOUDczg95
	 zDypy5JnhZXM1nKdVA6zr8m3A7vRzYZKajCFxc8ZWWgBJMXAkUbowYPpt3UIqGY60YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dMlnILIHWfbOi93EwIwdYXe+YSZvMFgZF+citP2ubi8=;
	b=ySAnsSQkQl4tWda5W6DRAPyXyhjSyF//WTEb3YKtv/A9RMnAcj9ncqp9Cky6niZmTcKf
	 n0JnB/X8ti1eXWcmAjmpB2HvIkRoV68njtaXkkUP5f0Q7/CCzBpZ45hn313fmAlEPfPC6
	 hgmQ5zboFxdk1kJA/yhA/0eWZ6AnPyDqbWT3OHxBpu+WaiYurkj66ruVCuHpagL+99nGR
	 F/6KgU3nfccQloJuMQlwyVXmCZYalQub8OoykbJz69QxMApMWhPfQY7T8Z+8809MyS7Rx
	 G79euegcduu894TJvp/GihXWHuQnbkYdj/RFv/kHXpk4+MYd9hgw2jaZjC8SVBVoPXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DF8V0u9c;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18383606A322
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18383606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DF8V0u9c
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f1540b4945so536048f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241112; x=1798845912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dMlnILIHWfbOi93EwIwdYXe+YSZvMFgZF+citP2ubi8=;
        b=DF8V0u9cURnSTXWK1snHDihoKZhJZMhErKpab+pf+UXa9dFFA4SgBpds+K8R5mATOB
         k732DZMAm3YGjnV9MltpMnu7+jJhxUnvBlbWaswdqZ2uGJ+Unb8PFyrooVqUoKrcHiXp
         0Q4wpDZg9g9p8yeOYk8PZ+uEr/NCMY4lokIIQHF4Pohur9SptPBUIz2gyuiYd67FfUhJ
         6kdMbBnxXY+Mg5nZYkigS17nzdnenPSNo5FZaaAvjMPbLcvHY5aclFRvgfNMNomKf5UA
         /qntddi0BdP+kH3NSCp5GMuKXZ+VCh4abq7PaQI2scognSG+E7gsabOcsYBkY12nzYTj
         j+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241112; x=1798845912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dMlnILIHWfbOi93EwIwdYXe+YSZvMFgZF+citP2ubi8=;
        b=zYvellwaeTb0LQSmHEy4IGHZ6VyfuMQri7GFvXgbHROspTECzW2GBBz+asueJAdg9Q
         k3w7tflyIXaLZ6R18I+fBy8WTP1pt8x6COLIdTwWbY05GTRvBmp9TYyMJuId+dbW67u/
         jkGB1m2WJB6sHgRvYJLAxoFTgH4X3AF8nIAASXrY3z+EmwBbCI39sBWnGPAP8R+NI0sA
         AOzF8CwvtUoR+bEsXI9Wt0g72QUY2xYpJv9chLwlW7ALcuIOm7GgIO1lUMa8AGR7YLXv
         rJ4CfdCznQ9LGCpJrvWiyqSUnCSZx/v4aPOkL6uyo/OzbfT75zN+hSsvgNVCjr5zD9MR
         Q4xQ==
X-Forwarded-Encrypted: i=1; AL+hErHYPVBEqYijdn7FU07a/zHYsfuMukt2dWX4FeeFUhcJ5UlXETFU6615CYk7kdp1OC2PpXhpL1UpVWLn+v8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHU3I90XInx3HkAffCIzPJsW8ya1O47zSVTGpSzTlIztFy0pMDF
	f4yv0js8AgV2qffd9CB/jXFlrbeqo5DyvPibRptD1+PxekxB6xy8v8A=
X-Gm-Gg: AZFdTZdDMUVUwhEgip1wZUccLAQMBKlhY0z0LanZyQTPDiiLy1mvjVSoG4HY7XWUfZs
	q8v5QKy53+MYyIYV130qAM5sYtYwzCvQq5BmKevYI3q4sxJHYSKC+ECpH29w7x2FbnZV/oJc8eY
	rEMuLvFw9nhqhZve9lifZaPMJvrY6ecRFVUe/HJlA2+3ejq94SV0igTTAHeDO+T/NtRFNBgapi1
	G+CUO+mNfTW+65o4gZsbrrU8X1J+wTEmToRFKoHllny4nWeulFoXeJejPtzFVlPeorpfF+Hzbyz
	RR3d+FRwTx34GbG1KMs3jC4FQNOZK3Jipw26CvITqcsD+RS/2IuQr/0dQi5+YjCbZK9y5c90IrS
	jL7TABYxi8TBLq5kxtmPT0n8I9UK4K5NOI1zEiwkAceHeA7SRWxJ/7YF1sjOwqvrL133KMyGzfE
	buZQyjoA28bDySwJ57U3RccH+dcw0L7QAHkQlNn8sQygF9Wt1I8xQ4f7UpgBNtVOWbAam1mb1Vp
	aSGb0lkBHd9LNYWi9XrtpJRDb+p+iXa8iQWnvkJ1cUKzou+O4IV7kxnqhPgIS3Zbp3ImYG0jogs
	OivqB+37Hz/aRpOxhOAGtwirOl/z0qMvnLjIVy8x1bM75nZiPhGUAcFWUc4kiCrRzn/gtcoOefL
	YnLZQulayrZSjBoExqQ==
X-Received: by 2002:a05:6000:1849:b0:4f0:e68f:e2ce with SMTP id ffacd0b85a97d-4f0e68fe4c5mr21168507f8f.48.1798241112330;
        Fri, 25 Dec 2026 15:25:12 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:25:11 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephen Boyd <swboyd@chromium.org>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 1/5] drm/msm/dp: configure voltage swing and pre-emphasis for all active lanes
Date: Sat, 26 Dec 2026 00:24:41 +0100
Message-ID: <20261225232445.23102-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index c10f77486c9c..c67c174e66a5 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -1528,13 +1528,18 @@ static int msm_dp_ctrl_wait4video_ready(struct msm_dp_ctrl_private *ctrl)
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
2.50.1

