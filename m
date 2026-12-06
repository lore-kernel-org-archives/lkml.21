Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585422;
	b=PvAdo0Aya+/PuGuXZhM5YOGo/WJSaClWtYKFCWXem5UB3ZdIq7dbmcglCELsjiyPt2Td
	 DoqcQAW9KBvDVhpj8aNKr21ZgZ0Uiu1VDTMi8hz0kIN4csJRtN7W635qUJrSTyAIZX90T
	 9nJzXnSM9MUkD86uOnmpltf63X+xOm8oJvZKmsj9afbqobf8S0dWxvq+KFxUaGqLEf+Yn
	 A/7E5O5e+ZqgKkiJciZAfI+LCnt6U5V+j18+L2cpah3256bCbPKRCFPn2eTog50FWxa/d
	 VJ6omj588tZpCUB/h1RW9tYB6WqAHvmn5VCnyoQl83fFfKA4TogGYwEfJn/e9oqwong==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585422;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xSmHbdD1+Z+JvpctSpl1Pyr6aALFzOV5JMTWr20c2YI=;
	b=RlvlZgzwt7+SdIQuHiPkN8OXsxKb1wkbRMpX/OTcmYTbro+41ukhgSshvKFw5b6aTY6Q
	 yGByvx4ZOOTV+EIEkB7I2HIj6NTZ6eMVIUqTwO5L/yQmiiQj3rnjS/424jySQl1NMeaW+
	 nFYIZ2PMVL00TT8MPWPLqBQ//YZSBVQSAxOPU1TgthAdx/VMCAB/2S1X8bT2jc0HO9tGu
	 acbjbewdLgT32Pi1kwRB4HB54yI+X+QvGn6Mlv2SVb13h09a/fue1pQNwoApofVSDHuWf
	 jh5kcutgcT0fKxvr+c7Pg2sj32khKJ7G0E8102PSvboQ+c81PKP4nS7NErxFAffC9sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U1wr/Svl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79028606A336;
	Sun,  6 Dec 2026 19:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1wr/Svl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585422;
	b=23fxEkYyMajbDO15Z6eLq7MPJdvzLy+v3UAxeC7IESLxqhZUvH4hRk8tfIlTfRRkaSLo
	 YLFCJ+JLI1PPfk/n4FMjxMZ2nA1fPJ80R1iNm4cgcIn8Z/aNd6rsIqo37PxhZlz+VqbF/
	 EcCTx9lCkTlenCqEUAlk67VMaV8D4cEBYuWbv/F6RtpIsC4Fm/5mXo/oN3wgC3l+JlSxF
	 bwaGF0W/5lpO//kc9hojq4RLvEAMPw7laRRtFf1K/gL9ndpo/Uxbr4O3lXhMipdA7Hyln
	 a0zpBn1J+5hLJAqFpVaXB1E7NlRugv0M/xWBGlGnZ0C6MhDDRtS07uS2t6oJ/TsXPcg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585422;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xSmHbdD1+Z+JvpctSpl1Pyr6aALFzOV5JMTWr20c2YI=;
	b=NJ3HoezGkE4NnlgytRpV52aeyHB1rkI3gUqQHQhwUMbL2nr2xoICqGwcj8ZtDZ1nLrSf
	 6/2uyd6j75JTRuFDT3Y67rZxHb3Pw1IwlvrZznrOBo5vqzciMOnsbPIHpED0JPvCgJdOJ
	 +354J8Zzj392aIbsc5N7JRLxJo+0hXtfxHaN+7spQde/8kbov+P/ASPvtDpTVlVRp2jFW
	 IPNCqh0Rpz2tqhD2/EFFE1Wa9KfhJGd4Le0YLbcbl440PFr6MkzJLU9aBkLqpTC5gOtxH
	 AR2rDeUwgAvEMM6HJzFhEXj6EgKijF+fDjorG3U7JMEcwyJHZ/RXn1+CjVKYz8sNZ0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC7721F0092B;
	Sun,  6 Dec 2026 19:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585422;
	bh=xSmHbdD1+Z+JvpctSpl1Pyr6aALFzOV5JMTWr20c2YI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U1wr/Svl1YeM9QHsLUgrp8e1yzBOCjnOtGcDQbyTDsTyQiVvNOVrGZqWdhqlSrC3r
	 D5lqHfY0wai49WaL2hOv6zvwr6uxam/toopZQl5l2DCrXlqJRO9yAAlGCT3N2JuW6p
	 iyG4etUgRc6sfN5zeiF8ncOuIY4fya+Xr111/Tcz2yH5WeadosKbWZma9iHj6XDgk7
	 hZnglgh0Urc67HqYd8gckdJDspSYtdKa5X63oMiyxZUX7x/5b/iEcBluDCKLIlf9Hj
	 NHNBvJSLXEDmJgGQWSdynRft1VUYIDwllbEYBeo2yGADd8hFWeIt+axkq/GEzB4SD/
	 1kmaXBDzhpCDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 405AB508AF;
	Sun,  6 Dec 2026 19:30:21 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:30:21 +0100
Subject: [PATCH v4 4/4] drm/msm/dp: reset and recalibrate AUX on hardware
 DP_AUX_ERR_TOUT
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
Message-Id: <20261206-drm-msm-dp-aux-resume-v4-4-d5de744e8e45@gmail.com>
References: <20261206-drm-msm-dp-aux-resume-v4-0-d5de744e8e45@gmail.com>
In-Reply-To: <20261206-drm-msm-dp-aux-resume-v4-0-d5de744e8e45@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585420; l=1385;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=rj3wffNSLJ6vHY3UpO/6OXb+QwkF0npBycIR8Np3bW4=;
 b=BwisO+GptYECOWBllWS0PJF8AT20Zy7fvE950NPgkSQGiRx77mYdoRlE3iE5siDSrm61aLBd0
 iNbDsOyJntoA1wp2HQyw/fU5Qa5G+KS9V5KSbGXXAv5uYykSkqTcBPp
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

When an AUX transaction signals a hardware timeout interrupt
(DP_AUX_ERR_TOUT), msm_dp_aux_cmd_fifo_tx() completes without hitting a
software completion timeout and returns 0. msm_dp_aux_transfer() then
takes the non-error branch, resets aux->retry_cnt to 0, and returns
-ETIMEDOUT without calibrating the PHY or resetting the AUX controller.

Convert hardware DP_AUX_ERR_TOUT completions to -ETIMEDOUT before the
ret < 0 check so hardware AUX timeouts go through retry accounting,
periodic phy_calibrate(), and msm_dp_aux_reset() just like software
completion timeouts.

Fixes: e305f678e987 ("drm/msm/dp: Handle aux timeouts, nacks, defers")
Fixes: 0b324564ff74 ("drm/msm/dp: reset aux controller after dp_aux_cmd_fifo_tx() failed.")
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index 5ef67b93173b..bf27f87c1c6b 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -426,6 +426,9 @@ static ssize_t msm_dp_aux_transfer(struct drm_dp_aux *msm_dp_aux,
 	}
 
 	ret = msm_dp_aux_cmd_fifo_tx(aux, msg);
+	if (ret >= 0 && aux->aux_error_num == DP_AUX_ERR_TOUT)
+		ret = -ETIMEDOUT;
+
 	if (ret < 0) {
 		if (aux->native) {
 			aux->retry_cnt++;

-- 
2.56.1


