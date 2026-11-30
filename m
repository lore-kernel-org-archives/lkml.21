Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025235;
	b=p0LXpMTLrXMw+dS846x+jI+Q9GlLTiMyvh4X4M1Bjcx3paZeX1hvz6AmEZGSrzZEYdkk
	 OjNh8FTUX8AJvJo9us0dL6N+OlIXvaFuIciGiyjnH/r6JHtyOHS49/0N9v3/dkMZ3Hwb8
	 6vBZ2gM5dzSMjDeYe9joehVZMAi2OVxzcCf0kujSLat+miceXqP4IkZYLmYOMtPLDd0NU
	 FYcsueTwQvdzmxyDgPwQrjnSulB+XLlxk3VQnG8ayjPbnZxbSiqFtWD1Qu7k+STvzDGjM
	 54JB4vl3L+JeVFriDHMuhs4VpdWwR2SKcd9/VhmjoFeZRIBA9v2VuQO3CkWP/MGJvlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cdXqh7/u7KNrxTyhTjJo4MSm30iaT4TYV+ZnHOSBPfI=;
	b=KEPaHmE8xirVqBTa5Mvk7wzVuUHTzqXupZO3GuN+DS59gsZ7EfMTX2S8eVJ7HDpZ8+LK
	 RCkzAtYgxSlG1jD1frtaxcm/SKWFJRz4VH/heDypPv2LA41qpCV14UhXhJiCIKmOjEx1f
	 YekVbbLrI1UNNR8EhM4PMnNMbWZBr7Vw6JiV5s9GmH/PAmzoM2tH+fNxwX7f/9xLVA6XK
	 Ym7iMws6f2VtOuKbxiPRjYe1uMpygnYBpv3TmCGQG7dwBL9mu1DHuqvbTtfU1HadCV7GE
	 wUr1ApupJ8ACtgUpZ4s/2css4f1xYO2p1xegcoamlgj1TZchB18iqK+DHAhIY8lt3kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dpq4D97v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZLt4BlQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEEF606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FEEF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dpq4D97v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZLt4BlQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5H0Cl2040281
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:53:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=cdXqh7/u7KN
	rxTyhTjJo4MSm30iaT4TYV+ZnHOSBPfI=; b=Dpq4D97vPVC/kv2FPEC3muMEVQ3
	VK/jwbituWj/SbjhaXpmbIeLgE211rNxh9+lJWUKUwkao2SK+kzjjcWS3UvflTUK
	E5DWD+nLjMsBxfFVrVmV0aLF0z6cIPmQJOUksmo2su//VYJFm6Fcx9aRS8GGZsuN
	xWB12oYsePyAoCxfV++0gvgd0UZjztijJvYnwomVWOc+NvbB7yIdB7NDVkoxQTpe
	GFnpa1A+6G6FQes0um8VPiYzkrpWOqhQRgNRt05O01yMLnziJWF6bgzJogOINcK4
	4TXVkNGKjcijYrwqNsIlPdvtucCLALKqC4y4MqiS+3KkTt0Bmy2gxTQGF5Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurjct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:53:54 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3854627c1c8so13222722eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796025234; x=1796630034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdXqh7/u7KNrxTyhTjJo4MSm30iaT4TYV+ZnHOSBPfI=;
        b=MZLt4BlQMmXFiQgl7I8MHxZQigYGtOJ+lbmvT3g8Flmb9uxCcctFt9XOkw86MMi72z
         d7vKwWiMAHXafxlELPACeYRNE8AQzCvTgW+985XSVeqcgxkjy9T+QgyRKAyjXNzDD/sl
         C+gWf1dMAxbV/XwMDGvFyZ0l7EMCfHgZDT72OSK0ojo4Zlt8/GkVn6yy8/uByZvEYf5+
         vIGNwJhSk4ZtQ4YstXQJ6QabLM2GYuKWcNwdnisnGYAcqu/M/pijNGBnjYhsVbSz9pWJ
         iJXfz/tHLCkKPHd6f2Rj/guph7NQIccED9LT+nyCg5i4qOYJLgroksGLtQEk/8nKyiYL
         Oe3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025234; x=1796630034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cdXqh7/u7KNrxTyhTjJo4MSm30iaT4TYV+ZnHOSBPfI=;
        b=uFVQUq4rDDsNjZ4Bl4A3WG/xeoksIX5p1vYrwbXVRpHRXgEVTmluGp8Jins2ZgEJVU
         VBtKXhJC/Vl3eZ8AlwQaQBQ3vjVbra1NIpWNxLr4UbZHcAtFv5Ifh4EuIt09KQjc4qbG
         uyFf6dHYvsc1ETTB67rHvQGnL398f9eE9DyflAkv3FxRqEYvjvMnoYKkcibXnBp7y9vW
         pNEBEiV4IQzLU23USEkuCJwY+VkNa0WyjDkk/mvE+gTIc8dQ/WitaM9ZHI+RmzEXrdAx
         yJh5yLDfpjHJweNcSp6f0UzUjTFrEvboZ+p4ffyGcfCBAz+xOZ1tgPr4dDra2xAzNpDv
         +dmQ==
X-Forwarded-Encrypted: i=1; AL+hErEhy/NKlIPslaSk2uDLHptDYz90VS0lcH0vC5EsLLTNMsN1lSPXsBNppCu2z2cfcN/VnIVerLNQu8pl9OU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RdU9npX592uas0xLLjhNQVtMM+S4AcwMPGnbLXTbtTJRtWTh9
	M8+Xx1UBc7mCT1sHTjn+Ux/hnrBjTblxC6aY/oPNul4DaifiBRRHD2Y9bcYQTFP6zhfOkUuorpZ
	rdmBfBGPpOWB0z/Wes9b/nNVdwAkhmhOX2ra9uzOiufLQPbVKFa+cO66voK/oHcPDftV0Mh6HsE
	nXjRTg
X-Gm-Gg: AZFdTZdwZ9RZn68/RBe1kr7SDQM0rrR1FtDWaTePIhFSS7Al63r4qdW//Ld0JqSNZIa
	lNH9FEwrObcbMQTRBm/qwOpeA4xqWzm9cPfzqMK4hP2lVuUG7VnqEI8Y1oYbbtikwB9VZBB1JMg
	IGKZqUOp8p6rgCorVlVYW8H+up5H4covFocz4gQydIEd6moMCPTVxZDBYGg/5eOWzVhyNSN7nwX
	JJrUf+qqXOZPF+QNVI2BELiDc7gc622/6p/cfWpETRrSgj3CPidtP/oj/4ui4xVbTOdjfxBnKv2
	gBvg6+nmBkR3Gz/K9BbnEtOsQHJqO1wZXaisHUpapcqKweaYzFMWpDOrg47HVAHjLJlnaIto6xT
	0Hn6RiIcTs1SCDhpPZ7m2Bs99dB8ctRQgco7ofyHyqdSo5SV0hTq3c/FCwwxQqPeF/NDLHE07Vh
	nIVmC4mabn52tzfAUy5gqf2ROVOy/xuS4l
X-Received: by 2002:a05:7300:8807:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3856ff5bb62mr33282462eec.28.1796025233343;
        Sun, 29 Nov 2026 23:53:53 -0800 (PST)
X-Received: by 2002:a05:7300:8807:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3856ff5bb62mr33282438eec.28.1796025232805;
        Sun, 29 Nov 2026 23:53:52 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm19865156eec.4.2026.11.29.23.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:53:52 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 2/3] ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after a DSP restart
Date: Mon, 30 Nov 2026 15:53:32 +0800
Message-ID: <20261130075333.43354-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: medB4BUeo6-e9Egn1J0GTJkeTgpW1MLA
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d2b92 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=ZRQYKWXtZuY-NXeCwRUA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfXwBHuXZpvSe45
 m8ew1Qqm5wgC5phKeNrd3SUTR/sBki8R0PCZTv6SnGMUul4B47Sob7lLHKuVgjFkPHu3zICdktl
 FR10IOUYwP2difFC+w0NpHnYgDHk7xojj7GHzxsQ3W2xWlTNqY8uMbDQJ4m+J6dj69bTq7t6nnp
 stZspzOC4vIjr4QzI49MMf2TrWSs6OhW0NP7DYTp71yXhnjYwGjQyNZLls/1lFk02rLFa7GPaOn
 V8AAR6UdejS5yPhXKclQ15bdfjQeLIuJioW4GcJquO4zVXLzx6etWvLi2nWSdMunP5Y8yoM+Gn0
 N0W3+FEXU7O5jJGZXi8zUlVbzeX+PBWco7pKTm/PL7XoVURISBdqJetr11cByC2a733HlSJGMMo
 EDho/XjdH+4M8laNcIRg1veIZf9+PTh1sNlfv3hTI9IDEmNrBqm3Oboxuwyxl1bztKRuHFaqREo
 e8nTDUt+0y5Fs5SeV9A==
X-Proofpoint-ORIG-GUID: medB4BUeo6-e9Egn1J0GTJkeTgpW1MLA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfX3ZqZTy5/70yL
 TXrVSpOzNSf2CmnDqMivWMxVXoi6UQoumUeInO694L/WnOb3lVd11bDgbVQtSyAMAdV8HBACmT3
 oip1yNrYySxlKOCQnlL9hCbQwHy+Tjw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300031

The DSP forgets all clock requests and votes when it stops. A consumer
that still holds a clock prepared across a DSP restart then holds a
clock that the DSP no longer provides, and its later unprepare releases
a request the DSP never saw.

Track which clocks are prepared, and add q6dsp_clock_dsp_down() and
q6dsp_clock_dsp_up() for the DSP service driver to call when the DSP
goes away and comes back. dsp_down() marks the prepared clocks as lost.
dsp_up() requests them again at their current rate, or votes for them
again. Unpreparing a lost clock skips the release, since the DSP holds
nothing for it.

Fold the prepare/unprepare ops of rate and vote clocks into one pair,
so both kinds share the request/release helpers used by the restore
path. A mutex serializes prepare/unprepare against dsp_down/up.

This patch does not change behaviour on its own: no driver calls the
new functions yet.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 147 ++++++++++++++++++----
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h |   2 +
 2 files changed, 123 insertions(+), 26 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
index c3628f90fdb2..0fa4be64489b 100644
--- a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
+++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/device.h>
 #include <linux/platform_device.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/slab.h>
 #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
@@ -22,6 +23,10 @@ struct q6dsp_clk {
 	int attributes;
 	int rate;
 	uint32_t handle;
+	bool vote;
+	bool prepared;
+	/* Still prepared, but dropped by the DSP when it stopped */
+	bool lost;
 	struct clk_hw hw;
 };
 
@@ -29,17 +34,45 @@ struct q6dsp_clk {
 
 struct q6dsp_cc {
 	struct device *dev;
+	/* Serializes clock requests against DSP down/up */
+	struct mutex lock;
 	struct q6dsp_clk *clks[Q6DSP_MAX_CLK_ID];
 	const struct q6dsp_clk_desc *desc;
 };
 
+static int q6dsp_clk_request(struct q6dsp_cc *cc, struct q6dsp_clk *clk)
+{
+	if (clk->vote)
+		return cc->desc->lpass_vote_clk(clk->dev, clk->q6dsp_clk_id,
+						clk_hw_get_name(&clk->hw),
+						&clk->handle);
+
+	return cc->desc->lpass_set_clk(clk->dev, clk->q6dsp_clk_id, clk->attributes,
+				       Q6DSP_LPASS_CLK_ROOT_DEFAULT, clk->rate);
+}
+
+static void q6dsp_clk_release(struct q6dsp_cc *cc, struct q6dsp_clk *clk)
+{
+	if (clk->vote)
+		cc->desc->lpass_unvote_clk(clk->dev, clk->q6dsp_clk_id, clk->handle);
+	else
+		cc->desc->lpass_set_clk(clk->dev, clk->q6dsp_clk_id, clk->attributes,
+					Q6DSP_LPASS_CLK_ROOT_DEFAULT, 0);
+}
+
 static int clk_q6dsp_prepare(struct clk_hw *hw)
 {
 	struct q6dsp_clk *clk = to_q6dsp_clk(hw);
 	struct q6dsp_cc *cc = dev_get_drvdata(clk->dev);
+	int ret;
 
-	return cc->desc->lpass_set_clk(clk->dev, clk->q6dsp_clk_id, clk->attributes,
-				     Q6DSP_LPASS_CLK_ROOT_DEFAULT, clk->rate);
+	guard(mutex)(&cc->lock);
+
+	ret = q6dsp_clk_request(cc, clk);
+	if (!ret)
+		clk->prepared = true;
+
+	return ret;
 }
 
 static void clk_q6dsp_unprepare(struct clk_hw *hw)
@@ -47,8 +80,14 @@ static void clk_q6dsp_unprepare(struct clk_hw *hw)
 	struct q6dsp_clk *clk = to_q6dsp_clk(hw);
 	struct q6dsp_cc *cc = dev_get_drvdata(clk->dev);
 
-	cc->desc->lpass_set_clk(clk->dev, clk->q6dsp_clk_id, clk->attributes,
-			      Q6DSP_LPASS_CLK_ROOT_DEFAULT, 0);
+	guard(mutex)(&cc->lock);
+
+	/* A lost clock is not held by the DSP, so there is nothing to release */
+	if (!clk->lost)
+		q6dsp_clk_release(cc, clk);
+
+	clk->prepared = false;
+	clk->lost = false;
 }
 
 static int clk_q6dsp_set_rate(struct clk_hw *hw, unsigned long rate,
@@ -83,26 +122,9 @@ static const struct clk_ops clk_q6dsp_ops = {
 	.recalc_rate	= clk_q6dsp_recalc_rate,
 };
 
-static int clk_vote_q6dsp_block(struct clk_hw *hw)
-{
-	struct q6dsp_clk *clk = to_q6dsp_clk(hw);
-	struct q6dsp_cc *cc = dev_get_drvdata(clk->dev);
-
-	return cc->desc->lpass_vote_clk(clk->dev, clk->q6dsp_clk_id,
-				  clk_hw_get_name(&clk->hw), &clk->handle);
-}
-
-static void clk_unvote_q6dsp_block(struct clk_hw *hw)
-{
-	struct q6dsp_clk *clk = to_q6dsp_clk(hw);
-	struct q6dsp_cc *cc = dev_get_drvdata(clk->dev);
-
-	cc->desc->lpass_unvote_clk(clk->dev, clk->q6dsp_clk_id, clk->handle);
-}
-
 static const struct clk_ops clk_vote_q6dsp_ops = {
-	.prepare	= clk_vote_q6dsp_block,
-	.unprepare	= clk_unvote_q6dsp_block,
+	.prepare	= clk_q6dsp_prepare,
+	.unprepare	= clk_q6dsp_unprepare,
 };
 
 
@@ -146,6 +168,10 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)
 	cc->dev = dev;
 	q6dsp_clks = desc->clks;
 
+	ret = devm_mutex_init(dev, &cc->lock);
+	if (ret)
+		return ret;
+
 	/*
 	 * The clk ops look up cc through the driver data, so set it before
 	 * any of the clocks can be prepared.
@@ -166,12 +192,13 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)
 		clk->dev = dev;
 		clk->q6dsp_clk_id = q6dsp_clks[i].q6dsp_clk_id;
 		clk->rate = q6dsp_clks[i].rate;
+		clk->vote = !clk->rate;
 		clk->hw.init = &init;
 
-		if (clk->rate)
-			init.ops = &clk_q6dsp_ops;
-		else
+		if (clk->vote)
 			init.ops = &clk_vote_q6dsp_ops;
+		else
+			init.ops = &clk_q6dsp_ops;
 
 		cc->clks[id] = clk;
 
@@ -183,3 +210,71 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)
 	return devm_of_clk_add_hw_provider(dev, q6dsp_of_clk_hw_get, cc);
 }
 EXPORT_SYMBOL_GPL(q6dsp_clock_dev_probe);
+
+/**
+ * q6dsp_clock_dsp_down() - Mark the clocks dropped by a stopped DSP
+ * @dev: clock controller device
+ *
+ * The DSP forgets all clock requests when it stops. Remember the clocks that
+ * consumers still hold prepared, so q6dsp_clock_dsp_up() can request them
+ * again once the DSP is back.
+ */
+void q6dsp_clock_dsp_down(struct device *dev)
+{
+	struct q6dsp_cc *cc;
+	int i;
+
+	guard(device)(dev);
+
+	cc = dev_get_drvdata(dev);
+	if (!cc)
+		return;
+
+	guard(mutex)(&cc->lock);
+
+	for (i = 0; i < Q6DSP_MAX_CLK_ID; i++) {
+		struct q6dsp_clk *clk = cc->clks[i];
+
+		if (clk && clk->prepared)
+			clk->lost = true;
+	}
+}
+EXPORT_SYMBOL_GPL(q6dsp_clock_dsp_down);
+
+/**
+ * q6dsp_clock_dsp_up() - Restore the clocks dropped by a stopped DSP
+ * @dev: clock controller device
+ *
+ * Request again, at their current rate, the clocks that were still prepared
+ * when the DSP stopped.
+ */
+void q6dsp_clock_dsp_up(struct device *dev)
+{
+	struct q6dsp_cc *cc;
+	int i, ret;
+
+	guard(device)(dev);
+
+	cc = dev_get_drvdata(dev);
+	if (!cc)
+		return;
+
+	guard(mutex)(&cc->lock);
+
+	for (i = 0; i < Q6DSP_MAX_CLK_ID; i++) {
+		struct q6dsp_clk *clk = cc->clks[i];
+
+		if (!clk || !clk->lost)
+			continue;
+
+		ret = q6dsp_clk_request(cc, clk);
+		if (ret) {
+			dev_err(dev, "Failed to restore %s: %d\n",
+				clk_hw_get_name(&clk->hw), ret);
+			continue;
+		}
+
+		clk->lost = false;
+	}
+}
+EXPORT_SYMBOL_GPL(q6dsp_clock_dsp_up);
diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h
index 3770d81f2bd6..e4655a0b77c6 100644
--- a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h
+++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h
@@ -26,5 +26,7 @@ struct q6dsp_clk_desc {
 };
 
 int q6dsp_clock_dev_probe(struct platform_device *pdev);
+void q6dsp_clock_dsp_down(struct device *dev);
+void q6dsp_clock_dsp_up(struct device *dev);
 
 #endif  /* __Q6DSP_AUDIO_CLOCKS_H__ */
-- 
2.43.0

