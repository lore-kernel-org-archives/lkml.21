Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635241;
	b=uXZhT1upWOT4U6D012FkNZomPUwtOx1Lhci5rZPRJUPwPkSJn86szLSSn4c0+tqMtMXU
	 iXnUt3SynT2GycyTx4DKqLoG6KqWYFJAytWsBRhg1581RZrDwnczImlrhxL9UoELgrBPn
	 /fewEsb4kTvfpuzC87nYrkTho2WeB+ejDtERpYJ8icH1TCuzCRjGE5ipqME23hr2FGUid
	 DEbIXdj2GIXi1kGDEfyi4IccGtvvLRCRXFMuAJnb/l9hWbwwzQQwZz0PRSb7tDnAi06kw
	 0DuydcTea4zIDtv9Sd+liyS5F3akkKn6LcyUukLNcr3m3D34SBxgPAeoHxZxQCDMGog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635241;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zG5neR1rKPlrsrEZx/wpILqAmaJlEDeo2+9bD3bCRWY=;
	b=AsXN6ZhhREpwbjZD+U+VSmq+iBZrqCmlKAOxeI7WwojyRzBGw+XOuXSnJktB/BA5VlqO
	 PGn68oemzHLPlxi7vX+CBSi++v6QvTP8pYngbWUoOmyWL0GNIjnjo0la2f5Y3/dVcwA0q
	 mkD1z0q329BXf1LhrXVTk0kA0rNFXk8IIQyiUvsoFLIYPgGmxOBQz5GHD3QP8OVxAV++U
	 BtyIrB9S/bZNSaWJcT0VDR87ao9cY/FxbO3H7fywISJ+smRTN5YvTwvtUZJrU4qejNPBN
	 bfZ6riZXjIYEZN+gG6nswVsWjaTYalixV0I1VEdO4BoxTXmgtAnodtF1d64jAqKok4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3mS1Acu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+HGmoRa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2245B606A6B2
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2245B606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3mS1Acu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+HGmoRa
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQUoZ2588405
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zG5neR1rKPlrsrEZx/wpILqAmaJlEDeo2+9bD3bCRWY=; b=b3mS1Acu43Rya8os
	CVQhhxtRPB3GMT7LjOydIFlCeY2w0Vl3rx0S3LskIER+GMvGh+dVjbVGl4+OOOl/
	z/LRti86h0GlZXcZ96lxDpGRsXih8IkbMgcGTspJ7GJs7qiexlIkLd2diUfY/CBe
	2Kwc9SHkuE+QVPFT8SWPOtgaPkiN+qHiEAXyGCLCSkGWaCLQ+FpGbu9JyNAzJcOw
	czINiPqTSr+eZ3Wjz0milMesP8BTNLXCxd18Cg5rYjprRkizyUrhS+AbHAW8phOn
	sg8P6+ezyEDCACqtxASp6rhbHhbM0o7icsqhU72WhNTFnLHNGZ4peIJjlVMcLtyK
	o17yeQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3t8vy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:19 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so566149285a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635238; x=1798240038; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zG5neR1rKPlrsrEZx/wpILqAmaJlEDeo2+9bD3bCRWY=;
        b=A+HGmoRaSTvhAir7+R1SINkxe1isU/qgl8N1D6usJj4H9n+tDreXtgGk4Mz5MstORY
         QMe2/nVQMK7Flr/7R1VRfdtWkuB6Nm/T6tMJcNdpmwdxeBC9jHCyM8DLNRH95EXguxGo
         Yc9qk3HqMShg7tzUI8kEOMvbDv4YFF3BaBFPNPgjUev8tOpD8FZDN0VgmrsOKoWdaaVr
         yQmgSVN9QoMtfGUnnLHylhxcu5+6ueR8CCKRgzLB3VSnO3FLD06t7Eov88smjHaw2j3U
         vc3scHQSHbxTOLZn3AYCgua2hG+h4EZe9zJ+mc4Iru8z5Y7CKsLDiD1WpNffxbCJyX9W
         3SnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635238; x=1798240038;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zG5neR1rKPlrsrEZx/wpILqAmaJlEDeo2+9bD3bCRWY=;
        b=EKQUuURYjpyTtEmifammZhvp8fd8N4eRuQL4F9wBw1wUNz72UcIRbayeGihgAj2hTO
         CSsfL6isyI+aJ0v2nFeKYd8In3sW8sU7fDWEpdiw3XOeSwPlw6tnKT5JxuR7qFUJkJYY
         r7eO3EFBz0K7DOyRjb/gDkD8B43UcxirwMhS/lVE7tSfhoFZ+RRrIJwtbZ/yhy4m/Wlb
         H32GG9vASJmwhoqQtc6rQQW6ZFs4F9/S6qvaGaIryYeQhahT8+rSyzJUc8+c9OUj3A2N
         xmwkFM9D1YBbfbDeMJ/YXuQPrRaThTG3SneOdqNVXh5srtjbDfdJxGqzKL9O10WdtyEj
         KIVA==
X-Forwarded-Encrypted: i=1; AL+hErFmhUuvLZrwtN5PsPCHTTzQJl1uLENY39Y+nzVUmC/K74LoBDhrZ8AxC1u6DPWq8dJKK9GWn2Sf6/Ozmv4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHghaYp/uO3K+KHq5y/GZAFPzrO4FTOxavp75y2bqauyAXcjy4N
	C8H0yFnPwAXpX8JHErJrJyZ0BMvncuY/oe0HPyNgQ7csJQpweudWFbOQmF03Bi99IGN1mYVtJ6t
	IK8c1iyN8a2rTV5EGCDzLIaEAfNKHFVoeiV8+hKMOmDw0l/csY2Tztkq7yx86KZvUPms=
X-Gm-Gg: AZFdTZdnwh4yyUPB8z0+gaqHes1cdpFx3/jqmsFbl+ON9wl8uv9yJMu/2hpixR1//fl
	GSFG8RlrQJht0yWnX8FzkxsVD+yciH0oL/SGsLalvqjqZrXFgedLQm5SDLE8+TKd9VOC+vIAKaO
	t0Em5wJtmKUAr8JGQTEXj6bD2xota8z5WNJAq/FjYx853YxjUh0fRQ2uziG1nYRagltnv6A6Z6T
	HAovKUlGdofJ3qr21LUUFg3Gu3z7SWTPVLtM2s/NNU4LjU2QBKYrkrU/ADdu6ch4R9CxPrIaI0y
	jlRGOSgMz+0kCLJu5fkZLqqu4krkuSOe4CDn7/6OyD71KyFsQ1fNWetIU8IPcZMVh7RTeezowro
	TnOWKKWaPzAKrtq8NSYswP/Brim9nDoy9GjvgGTG0Vg9aJJnZRJY6Jit5ODWfa/bpVscRUC5/rq
	M+dgCnaPQ61ula5pHvxkwsxxZXZ069sZf5rYVSbXD4JZzQxhC8ww9FoyrEaC5rssjh1Sowvdsn
X-Received: by 2002:a05:620a:28cc:b0:949:78c0:e186 with SMTP id af79cd13be357-951df8ffc26mr6989785a.25.1797635238430;
        Fri, 18 Dec 2026 15:07:18 -0800 (PST)
X-Received: by 2002:a05:620a:28cc:b0:949:78c0:e186 with SMTP id af79cd13be357-951df8ffc26mr6981785a.25.1797635237754;
        Fri, 18 Dec 2026 15:07:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:12 +0200
Subject: [PATCH v16 28/70] pmdomain: qcom: cpr-common: add the corner
 arithmetic helpers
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
Message-Id: <20261219-cpr3-gfx-v16-28-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3326;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=zticVpQGdJzst9ob275a3FywiSUhkFo+/vwFYmI/iJo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwsK7eIXSmn0sUVqBq5GWQS0yYIdF5/TJGVN
 zFHfmbjBA6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8LAAKCRCLPIo+Aiko
 1Vd3B/9o8dOYqdFgfhyctaRCUxbMHcuq0hH/Heye6eGbZhI6Rd/Wf0Hm27OcSsahxueqaz6Bfvl
 s7uvQAX8imPHY++G5oY3lL+eUxp6T7nXSbW4s0gw14kfb7OOaAQF5LE53PPYPemj1SdrhRD7Ebr
 Rgu2n0cSaD0siG/wmBEnu9kBinxhhYdZDfW2+z7sW/LY1nCn7vEd6bdRblNQKputF+aXb0tNQwS
 ZOd5gDQBieHO1YA8KfHtyF5F7qOj9IUUJoAWSkREgjkWjIwLxu23up6m6kxAdkKqGCnLboLQ09T
 kEVwHQ8XKsmDLsWbuDhZ4tF6vKyBfSnb9LhYeL0yUnJ8tqH1
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: P0eIVJM_FK_Cy9glUyu_N6LGqdMt-soa
X-Proofpoint-GUID: P0eIVJM_FK_Cy9glUyu_N6LGqdMt-soa
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25bca7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=yo6mcdM96ceB36MrDvgA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxJdJ39nW2HMo
 NVUUBJkigRK82y5sH2NhHEl2ICFm/u2DaGvQgA14ZmmvKpTScwCy8IhdU1MaLl6Y2FlA9ze0IIk
 d+dFNiz0R8BdKDQ9bAyPL+qofkuOoJ7PW3ZXQPEF9LBiuyimdk006MhUDrQKHJiMOHCZmkI92kY
 t1M9cTQcG2zy10cRUGei0JV2lFYu9xc/5/AkE67nMTLEm9rJsj3FruFKd9ZCzI0zrUk7KgV/enM
 xXWvPJRa6luGu+ah8QETOrQTWQIn1g4IaTlMZ3FDsZ185rHWp9iFFOeyX9EdufJhB8IqWQM+Xxo
 gp+9CbD0p9q47+/pRAZ7wKIhWruy96mV2+petYtc1h+qRJuLMzerGyYZlyBuOpU3pfUg5VwWXdM
 yKVM18BcSc/LCdbVYAeDGK/tnZ1qjzh9CKNgIra0TDwGFpeUtsQRVLtEIhh3Ypzp6yUz0yNJYxv
 uvDWHjK84X2apouCddg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX//B4I5dUuz20
 q0hLXd/cHwo19SNCreEMRuj971lTnFdGOhL/B0Cja5Ktp8RwJ/uXzeBWGj4PYa5P/DvAPfW5CJf
 /8tyn04HPrk5tLh/Z5VxbBm6ww2YbSo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The CPRh, GFX CPR3 and CPU CPR3 drivers that follow all interpolate
linearly between fuse corners the way the vendor drivers do, adjust the
target quotients for a voltage change and decode the sign-magnitude
fused voltages, which cpr_read_fuse_uV() so far did inline.

Add these as inline helpers to the common header, and decode the fused
voltage in cpr_read_fuse_uV() with the helper.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 10 +---------
 drivers/pmdomain/qcom/cpr-common.h | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 9 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index ab29aec1b1e1..7bb5457683dc 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -52,7 +52,6 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 			    int adj, const char *init_v_efuse,
 			    struct device *dev)
 {
-	int steps, uV;
 	u32 bits = 0;
 	int ret;
 
@@ -60,15 +59,8 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 	if (ret)
 		return ret;
 
-	steps = bits & ~BIT(init_v_width - 1);
-	/* Not two's complement.. instead highest bit is sign bit */
-	if (bits & BIT(init_v_width - 1))
-		steps = -steps;
-
-	uV = ref_uV + steps * step_size_uV;
-
 	/* Apply open-loop fixed adjustments to fused values */
-	return uV + adj;
+	return cpr_fused_uV(bits, init_v_width, step_size_uV, ref_uV) + adj;
 }
 
 const struct cpr_fuse *cpr_get_fuses(struct device *dev, int tid,
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 1f4268b8baf6..575d4409e89e 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -1,6 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 
+#include <linux/bits.h>
 #include <linux/clk.h>
+#include <linux/math64.h>
 #include <linux/platform_device.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
@@ -111,3 +113,34 @@ int cpr_interpolate(const struct corner *corner, int step_volt,
 		    const struct fuse_corner_data *fdata);
 int cpr_check_vreg_constraints(struct device *dev, struct regulator *vreg,
 			       struct fuse_corner *f);
+
+/*
+ * Voltage of a fuse holding a sign-magnitude number of steps from the
+ * reference voltage: the highest of its @width bits is the sign.
+ */
+static inline int cpr_fused_uV(u32 fuse, int width, int step_uV, int ref_uV)
+{
+	int steps = fuse & (BIT(width - 1) - 1);
+
+	if (fuse & BIT(width - 1))
+		steps = -steps;
+
+	return ref_uV + steps * step_uV;
+}
+
+/* Interpolate at @f between two set points, like the vendor drivers do */
+static inline int cpr_interpolate_linear(u64 f_low, int y_low, u64 f_high,
+					 int y_high, u64 f)
+{
+	if (f_low >= f_high || y_low > y_high || f < f_low || f > f_high)
+		return y_high;
+
+	return y_high - (int)div64_u64((u64)(y_high - y_low) * (f_high - f),
+				       f_high - f_low);
+}
+
+/* Quotient change resulting from @uV with an RO scaling @ro_scale per V */
+static inline int cpr_quot_adjustment(int ro_scale, int uV)
+{
+	return div_s64((s64)ro_scale * uV, 1000000);
+}

-- 
2.47.3

