Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635232;
	b=vl+onSuFh7ou+y3DlK7gaGlymughJugsBZ2Ql7xugA3RQln0cgKVsZKxCU9/YdSqM5hJ
	 YOto+t8QJmOrXKpNb8MJW+yCVxiVcKPbkOM/7/7nMz9XFrQM+PQPcd0BvxIwOUXe8lBNX
	 lyRu0Jsvy4ZY3IJHk0fS+CenFokC/kF0OcSq6BeZjmnyl/PKvNUs8AVdG/b7RvhmmpfzR
	 +lVvXno6qhCaJNJQbaDVly+NzGThRinsAUx/9C0t9w9n1Fgt4OQPjwfgA+pcKWBtBIvrT
	 FTyEtSkV4UPfdiDJeX643NG5MWz4O0vPumxdKX6a+BfFlxJGB23Xz0nVPE1aCjAgWIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=;
	b=4GEz7YT3C/k/uk9njR5Ngkah6moBdIHNdBXkZn6nci12wRYsDastUfnuYMBHP7C6gvEV
	 pubZqdgCEnUvA8ht3vKn77+RY3Tz6s90rXl8mQDLlLtEPJaDRoiQxpeVb7J8Ex6xD3MVa
	 O4h22IM8F7B8dbLj7SkaGI0X0N/bXHaPlQrHEFwsE0Ra/2rOGDUljoqecopoupck+CgqB
	 U8QeFin696udkrFm5sENjwuH+NfJvUpa+HpGHhpDUIRorVxlOxYKGVOfeAXexkYLQMbbR
	 DoXz/QA0QPItotCHDJxDj9FM7vZJIxY2BLYlIlldHbhUcGfKdSKd1/nqAJ835EB4kpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bk8iq1Sx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B0X7ZRBW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F0D606A682
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24F0D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bk8iq1Sx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B0X7ZRBW
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJR2Ym2145122
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=; b=bk8iq1SxKTXWOviP
	0abtZSxQUC/MB2BcMkIlVPS3y+YcxLf0dpgtLAbg9Xy3oquSgt5Pg51ZG+3cUrSb
	iH+2qXkj6s3lOris8N7HFeybhYgYhSVUy5L4ovX7kBVUjvgwXMUGQ0dP/gBK4ftN
	X3FM0ZjDaYvSHWLBHVNo3k+NunWcRISlbbmVFcMd44J/TBYYAQeWDAD5cGV4h9x0
	+Ed23c5+QfsKxFyi4AL8R4MJm0MU/wB+uDNCS2EX4EkQHplBkIq33PM51MAiJ7fD
	ay2ORr663+HaV1h1GqQcVQyiUrlN6vF0rfat/3iWXAQyO/670AkZbUwx2I3lMoyr
	ksW15g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1euy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:09 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso222093885a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635229; x=1798240029; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=;
        b=B0X7ZRBW8+DZ0ICP1S348wPBInlPt6p/CrLC0NqUdO1c43DONz+gZ5oNMmUi8ExNz4
         /t81j2NUXhlHbeP2poFhKMmnF8rA0Sr9kUluubBE7D45kZ6Uy/prPwxaXIGtyKJVwO44
         WbcL0WaG/qgFldvC/nS6DZ3raSSiW2douGFiSiBKFI4OV5A/VcmdDft/9iNA7OBcnHbv
         t7UIhgXzNpyUXfEImvP9yG3KNlrbyI4zu5FQUp7z1H14F6Ysvi1uStC0XyASG6oSCxK4
         CxArXdRy4K1zbSY51kRmooiGCBbNau1eZURxxK5iOudd51VZ+8vPz8o6LWWYEyqf3YH5
         jsIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635229; x=1798240029;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0n5ICwPrV1b9krFKitCs8lagTGd9p6WuHzzYG++ovsE=;
        b=El3m73pa/0OGr+cYER9KVt4l/or+iX8qW6difbR31+U0J/u9NUQwwTqOP6sqNTLMNe
         AWc2xKpL5POPCKgbo+P151Jwtb48rkdR+zg205jblyqbOkHszl4Jye+jpZPt3KXVrkAU
         vaIlcsI0Jskxz19q7XDgtRbRX8LlmrcIxQ6NNOTtMClz8qO4PMsPCQa0O8rrYRVbgCkD
         pvCikQJx03DlXRmK0pmg/aEDGWkjn6swqJ3JyjAccruVd+Pyp761KIjg1SZWmQTi1mvR
         A/hChs78hVG1VXqzyxdORBPbXeCSdN3FyBSwK4GrhbUaIADfxB/a1a25DH4fT3PvaEEd
         J6BA==
X-Forwarded-Encrypted: i=1; AL+hErG4l98Be9auDnA7dQ8Yw8cVkA4NPCtPu/+61bidtcC1F2oUUILtsYwY8n/j2AD0HknUBqhN7+DiQGu6E34=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLhZF87DUyj5J+Rol8ljqjKkSHOaf24XrKly+EsivgwRzJiT5q
	ekSDvaZEQ3hOtj8beXRrnXn5qTthz04hbFjweYK5Sx8ZIPYLpiveOmwxRzsDsdwGjSEIJCF+wAB
	wIGJhVkb7kkNGtviXvaecIzAEc5pXCNJTX0+HMmeWPXCW17zI8yno22jq1je9wBIyUtY=
X-Gm-Gg: AZFdTZejDnfPKxnhxKWjOfgjnhWY1nVIRfB7LvYUwvk/eTIxk/bMlylJz7JUsl6qG6h
	geIcEaDWL5JLbOG13B6wtlup6Wtr/ExnL/XwZI99I71Ep3/+vSUmWGTtf3F3ZO729YcbUjVe64T
	+aE8a6A03W06tgKPrR5bic3n/F5hRgApp+V5HBY/+mULty1YaOGoweiTdfBn/5FMza7ou44+Pr1
	tSYJUK67S3tLs1oyv1aUL2jODfA0EMhf+5mwYejFkHA1od3pCC4bRS5uuGwGiVJqw7ZCBz+jULJ
	RFLUB5gO0Gm3yqNjbqJ6NCxqSi15BXFp1/u3GeV7+HIk6mpSWtYYeYsZqVTbKgnxgYM58u36KI8
	xZBijW+eFgTpv/npwRWyLny/EjajNYTuRZDXRLw6IW+oe8GKZe708jnfrmjsB9w35SdoogfcCC4
	HH6qdEufU3y1ROuzoGZW0sL85dEGQApRqXprCpNzHixeTZkD3xPoFJ8rJoKEUMnqFxSkRs+TvX
X-Received: by 2002:a05:620a:4709:b0:946:1dc:a276 with SMTP id af79cd13be357-9515c439b63mr290266885a.18.1797635228453;
        Fri, 18 Dec 2026 15:07:08 -0800 (PST)
X-Received: by 2002:a05:620a:4709:b0:946:1dc:a276 with SMTP id af79cd13be357-9515c439b63mr290255385a.18.1797635227907;
        Fri, 18 Dec 2026 15:07:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:09 +0200
Subject: [PATCH v16 25/70] pmdomain: qcom: cpr-common: read quotient
 offsets split across two cells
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
Message-Id: <20261219-cpr3-gfx-v16-25-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3340;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=K78PJjFo319OU6K/YZcSi4BWGkmKbS+PBk1WFibsanU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwrw+/fYQTR7cQtdTWQB7qQ74j6+Q2Jqvfx+
 wwZ98KbFk2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KwAKCRCLPIo+Aiko
 1SrGB/4xWBaH1pX8PYjGHIBsFP2KPC3NXmWj1sy7q7AUqPJAK0ZTQ2Hah5QxoqGqrwdF17FmBsr
 M7jAgY4QARSlIR7P43E8ZC7+vqxQAdjwbETwOWGQ12ebLH0cL3pkxXs+rGBcWGnkLyqYdLVIAUj
 yXjw4iXonRWxAabetXjAUdFWQRs8hzIsJPzrxS3nsQ8D7KqabaVk3JYAlHW7aVBGye6zXKKwTBB
 6/H7csDWr+JnnTzHaCmPrSdGKgtbQ1esiuQxVvHIvi1iqC1H/IgySxxALGWiRhBikvtwimriyHh
 GULSAy+abGJ4J3wvk8h/NY+YxPtEZObcGLMxugq40o3t2mWj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bc9d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=eeCay0s4678IO-sIm3IA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: QrMymqbreOHQreZ7AvVcDa34-ajEWakv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX5NnymFWuw7MQ
 7KbueyPsLKjREIlNrG3M9M+QwfVI2AQjrGTbSYeLcLg/UDkrYtGdXPoLt9Vzn0+lliTQF0ME8ob
 /J8XhIjfuh0CiJbM1XJi5xpQdXfvLdcS3/zmMquIsmkmBOAuJkHBzOFpXrgm+qHO8FBJKM7tzN+
 /xwGPfBDtqn+lIh1twUTVLWlYNlrwZzBe64pzCFw6cZWmyrjBKRzL/jtHlUbd2ooAZARgy04jYj
 YdkT2qHafnFLOtCeZiEX7ZM5r0FrePLHFyVbWKa1HVIbaWRbLEJ0Sv2Rb9vn3ui5htzshd2IIiA
 gh9/DYZapWVjH4/73aVkzahI+dBETpPHfSLNhSL4K14AePHeSzlmAGmd9DSqd6xGg2IbY2dslf+
 xM+7yVK0VLn5DvyFob5SOp82PGMWiyj45az0UytEqcE1gvPEMEWMS2BZkvSRvVcBLq70WfxUfXq
 IfVB+uCRK5FSDE3990g==
X-Proofpoint-ORIG-GUID: QrMymqbreOHQreZ7AvVcDa34-ajEWakv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXx3QKrhSt5C8x
 dsaAjsEXBkfEW93Pd902oPPVH0+mq5Epv0JlArAeTteU+87oA8s/Sj8eq7TLxiyD33vo/lHFbEa
 Exz9T1kKGGlomJnywawwnumhT941fBQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

On MSM8998 the first quotient offset fuse of the performance cluster is
made of two bit fields of the same fuse row, bits 13-15 and 21-24, with
other fuses in between. A single nvmem cell can't describe that.

Read such offsets from a "<name>" and a "<name>_msb" cell, combined by
the number of bits the first one holds, and export the helper for
drivers that need the scaled offset itself.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 37 +++++++++++++++++++++++++++++++++----
 drivers/pmdomain/qcom/cpr-common.h |  4 ++++
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index af8d15355ece..59831c56abaf 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -279,6 +279,38 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 }
 EXPORT_SYMBOL_GPL(cpr_get_opp_hz_for_req);
 
+int cpr_read_quot_offset(struct device *dev, const char *quot_offset,
+			 const struct fuse_corner_data *fdata, u32 *offset)
+{
+	u32 val;
+	int ret;
+
+	ret = nvmem_cell_read_variable_le_u32(dev, quot_offset, &val);
+	if (ret)
+		return ret;
+
+	if (fdata->quot_offset_lsb_bits) {
+		char *msb_name;
+		u32 msb;
+
+		msb_name = kasprintf(GFP_KERNEL, "%s_msb", quot_offset);
+		if (!msb_name)
+			return -ENOMEM;
+
+		ret = nvmem_cell_read_variable_le_u32(dev, msb_name, &msb);
+		kfree(msb_name);
+		if (ret)
+			return ret;
+
+		val |= msb << fdata->quot_offset_lsb_bits;
+	}
+
+	*offset = val * fdata->quot_offset_scale + fdata->quot_offset_adjust;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(cpr_read_quot_offset);
+
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
 			  const struct fuse_corner_data *fdata,
@@ -294,12 +326,9 @@ int cpr_calculate_scaling(struct device *dev,
 	prev_fuse = fuse - 1;
 
 	if (quot_offset) {
-		ret = nvmem_cell_read_variable_le_u32(dev, quot_offset, &quot_diff);
+		ret = cpr_read_quot_offset(dev, quot_offset, fdata, &quot_diff);
 		if (ret)
 			return ret;
-
-		quot_diff *= fdata->quot_offset_scale;
-		quot_diff += fdata->quot_offset_adjust;
 	} else {
 		quot_diff = fuse->quot - prev_fuse->quot;
 	}
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 6919e7802483..c512ec4aacee 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -35,6 +35,8 @@ struct fuse_corner_data {
 	/* fuse quot_offset */
 	int quot_offset_scale;
 	int quot_offset_adjust;
+	/* bits of a split quot_offset fuse in its cell, the rest is in "_msb" */
+	int quot_offset_lsb_bits;
 };
 
 struct fuse_corner {
@@ -97,6 +99,8 @@ struct corner *cpr_find_initial_corner(struct device *dev, struct clk *cpu_clk,
 				       struct corner *corners, int num_corners);
 u32 cpr_get_fuse_corner(struct dev_pm_opp *opp, u32 tid);
 u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref, struct device *cpu_dev);
+int cpr_read_quot_offset(struct device *dev, const char *quot_offset,
+			 const struct fuse_corner_data *fdata, u32 *offset);
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
 			  const struct fuse_corner_data *fdata,

-- 
2.47.3

