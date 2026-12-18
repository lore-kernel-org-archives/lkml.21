Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635231;
	b=1XCwlE/awHjOU2J34ENahUcJeJ0d4ZxqzJ8C1q5LIL9NvGXu3A+u/1SMsbtzxfPP++B4
	 RIpwKUb1twVB1+KjzSWmSUT0p3P6QkJBuDBORnt33ky0GM9GqbObgS281/QMMX6qO3f+0
	 qp1pXP+GzqJDBmVyzxM2vAhk0D1SFGSRC9uSuZuFkoPxU199k34mSDpJ/abB5bCeaGF1V
	 L8Umq8GwVWcHDlnrYB2kTGhWp1sg5cgtpVFLlUbg2/AkUbFChG/6kvm+6RCRpCBUFXAsr
	 4y/KiDDBOp1PtivAJVM2mt6Q/pJDxfbdLClFff2rGFEFtzh/GuxaosZ360J8zVdVkBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=;
	b=v3UtUTIJafRYrrT8KorwSzuiTFZCEDUzr97w6fQzKgGuWz5NTmiQfv9ZzMcrpTtsOxCC
	 73JEqsFShiHU/suNRJvT3/20s4k0sRrd9P8VWE7byCw9Tdm5eCwa0y5yAjRHtodlYsC+7
	 erhWEnyYnQgs4wU7ppXofe2ZB2Dn4DSQ6p+kr5enX/b/uS+0g8hhAiq6PBDJ8jxxhfPNB
	 8conMNwSbrf5XEB9Y+xKHtSXVAXvQ2tuMhI3mB94q0nJnhiwfvN9+DsKlKz4otztERDxq
	 tOCvkHh3kk3FJQm8SbhKtiJ7OEhMCEl1fwq+GBYHej40Cq8AimXbc7uX6sguAaGRqRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jLLu3Ord;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SajCp2Ca;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8EE606A680
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8EE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jLLu3Ord;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SajCp2Ca
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJa5Eb1557840
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=; b=jLLu3OrdzOBfN9Z2
	mcE9c8iHAvdjXH+oiMHaRrFtXt7jw4URxIffzK2to+TOEodk9Vmyvtw8zVliOO9g
	Fz51mg2caIFPKpAF6Y9BIS9q6bSqlAconP9bRJdwsTwe1W7bBBMhUGEgj+CvEYJp
	yk/zTs+deIYQz/1QLWxadTg6bHDu/GIqn96aROlzCtjnX1MsZI+htsvH9e1OT0WI
	sGQlGuwLamh8SLa/9wlAtdWOdKP4PQd4aJH2pqcxO3ipxvfTIgYID7zsoZ71mo3y
	iMZAQXD0pZwBkbpDzouWUNCs8DZ8ACiPEe3FaHbyaHwKNi6DBSFaNMmdnhvq55xi
	FUOTeA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0kq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:07:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37d7so584225085a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635223; x=1798240023; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=;
        b=SajCp2CahsOb90HSBcxDTsw3WT6ecx1xY+PN5f8DsM7+D7bIkLiB9ySYgn5Ja1M5XV
         NJ+AfpDS3qDoomFFF/ssgMX35sewjE9EOhAncnFcTnsUgMGPmW5owmC/i/AvBtcWQV5I
         8y0WF+JYMClxIxRcTzCjnKy9JPbNQmUqtKMnjQomcMnSm8JbpH3FXaYk4CXmbz/shS74
         StsaYgoJyS/GHmLJixgDiOoZctEeG4ODL4fJ9hDYdBXjHzvvfOj7giKzZ2LYyvHnH7HK
         naO5EwE5PNiG9jp/S3nW+9i2yclgheHjwdUErxt3kf4GLS5FCMN/X4yH+EBa6eV2K5Gj
         cHpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635223; x=1798240023;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=;
        b=fXa6l9bB1Lqgvg9KrfsKYRmdsxbsZY3hd0XGdBoivqW6jwbC6zl7aOlEAf0CGXFt3L
         dPWlFyUNMB5i737hRlRowNbp6r+irH0v0sNKzOhBaP1P2X3MQkBKeoUO5/SyuWgMDHdx
         /f5azm2ihWhrwmgkKtyfjrUKcMxM1btAjreWjs0FJif76xrb0y+Kdw2MpthDNGSLmjz4
         oOt1Zy6YB4BJv0jAiiz3MHB5cJwTxUS/7ltnCqsKJm9r7O/qLmkLtXQh3IlJVEH4LG8A
         t96ytVhZ2CGtsYburSOa1hnaBMq2eCUqfHVf9Qy68YZkpuNax++INxFfVYNGkygg3oVH
         NCWw==
X-Forwarded-Encrypted: i=1; AL+hErF4Q03f1asnJA7aYrK3MqH1MnuhI5P8QG6QmdC7+8R8WfNXoxu1otMBcqfYlk+/SKrsVTEaYN5QsJZZP5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiDdFS6oNz1N6QruZIIvnFOuqo8lzIkD9IJIBIWHhBbAZtd6TX
	R7DwnZExuEz9bxI420TPaMLjPAMyNIoPBAVT6Jci4DfKM8m0bXAcclaLcEWS8zXgvoOgWSTxblf
	laViOUXiExxFFjgZs2kIxfsCIIWHLtwPLVassnO45mbcefFowWf271nNqbVVTGTglwUg=
X-Gm-Gg: AZFdTZfiadKNg1l9+0MOEOs4vuqnxSE6hZOimWIxMoWbdC8gIPLAA1dp1YoHM2f4vzr
	K6WdIIBUy2MvKd3f7ZlPd5OUaWkvjvdsyVZVP0OZtoor2sjqFay1/R8yC+y8AgL5g9/QyYZ5q3M
	hzIAAuV61SemXM3cAPDLdMpu9BmimjxOwcjzYAbTb1ri9FI92q/Sz1yWVAAQ6LXismRoOAN92oS
	WRdQ8DLs10fzU5NS+36+LtYlHGHvHbWkSQRG+zi3eOI5TZ4eyGTiUkUIRplTcFlpzDX9dTxOSgI
	uMM38KqlqKTD+mrzdJVd/j2OJI/1ZaS86Pj4DeNMYO5pXtjLbPMi8QuRgHRuuHJv0b6TyVSCo53
	eMelGSZ4MnWev4Duhr7AoE08skeCYz7xccF4tPQqAB6w2e5nYyX/OHKLhSOm6f0oFOd9kz1/EIk
	GNNioCVEfoSgzf201ODe9XaaYx2r+OJuVS3B914u87CjSTiZYA4GgQ2X2IA7fL/mGqhEKptmQ8
X-Received: by 2002:a05:620a:2309:20b0:949:ba11:9612 with SMTP id af79cd13be357-951ddf94b57mr6736185a.69.1797635223190;
        Fri, 18 Dec 2026 15:07:03 -0800 (PST)
X-Received: by 2002:a05:620a:2309:20b0:949:ba11:9612 with SMTP id af79cd13be357-951ddf94b57mr6730885a.69.1797635222718;
        Fri, 18 Dec 2026 15:07:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:07 +0200
Subject: [PATCH v16 23/70] pmdomain: qcom: cpr-common: Make the quotient
 fuse optional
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
Message-Id: <20261219-cpr3-gfx-v16-23-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1439;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5Tjk4bgRhm1fEU1XqZtkHhEiBKhgTbEk4i3DxqdrF6c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwqv/InYi8Zfu3vk12M9moGmPQf7fdMAoeQp
 cdNF1lGZaGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KgAKCRCLPIo+Aiko
 1YkzB/9ZZgDBqDXYRJGMdY48N10cDNJ4msyIF9nqDhWAYH/vjp1Kb0Wde6KFMKGz3hhsWkBqiJN
 H8uDeKzC9jHNcKAngkgUjnwu1NESbxt/ASNCx7UkMIlNXktJRdN5U/CvrSq5lj/Fem8zWkg9/Aj
 SI5thUPzHXMnyk2zmj/jABgmuAylyN919vWe6Py4HAjE+56KaQJQQiaLvWcU3rnVcRNqPyjX5EH
 9zzPll8SGDWpocfPw6VdpQF2Fxcct0XV+IlTMnUDVCb7asqkCwwiOMpXDYgr10K+eo/9Dnit7mF
 vUWG1hNPHBbRRvPYNUAzYZ2D/kpTUFuHnQyGzjfslPi6XN+c
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX/F6jNXgJpopk
 HCEkQprrPfY/+WcaLRzhs+0aKglvY68As+g2WQwjxUQOjq/Ao0FvBxemFJN/+krVmuk2zZKjyyn
 45jnC60kBNzmPvuhR2sqXQn+Mwl1rOo=
X-Proofpoint-GUID: _f8JAbApoSrC9VUnnL7AaUaunWjyIy7B
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25bc98 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=1dpQuRqhQTZw_i8E5dYA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX23s3udJpDE/4
 ekMP8CMbs0IJOfNkUOpBqwaguyqhOqsZTG3eIecTmy7qqXgizMxHOiheFcyKIaRmpJ3mUN/CXmR
 Edf4uB95T55pn+/t+Ex+aUbypvknXxDJZNZfvSZuwNjn7pYrEuHrgsexApLg4A8jsOXJdUWv+qU
 NazpZBqHr0eaHpQy4ffSFy9/W229FChpTiE6iuDQu4zWtQGq1DuMFoMALwGb382ev80HrACDniG
 wKCF89jcKwwWJuHcr1KwSt+K8cvRhVRC9aOMpz8zXLctcmktN+iQ3OLMLYT/UDq+H3AFC1WaAj9
 MTNjxsErAK4570LUnF0QxJtBIuXK06uEewfxp3uQuxkquUZtSoSGDMH9V2fD5yAqGI/5ZST9e76
 MweFT4w78XG2hOG2lskZ70jOtpVXv7+KiiyhxbzILkTGrRmTbytk20AvBuBjwnUWv8/TfnpC4zt
 4EorEu4vinQ0mx4reDg==
X-Proofpoint-ORIG-GUID: _f8JAbApoSrC9VUnnL7AaUaunWjyIy7B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

Not every CPR rail fuses target quotients: the MSM8996 GFX rail only
fuses its open-loop voltages. Skip reading the quotient when the caller
gives no cell name for it, so such rails can use
cpr_populate_fuse_common() without declaring nonexistent nvmem cells.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 658c4ab38c51..35724815147f 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -147,13 +147,16 @@ int cpr_populate_fuse_common(struct device *dev,
 	fuse_corner->uV = clamp(uV, fuse_corner->min_uV, fuse_corner->max_uV);
 
 	/* Populate target quotient by scaling */
-	ret = nvmem_cell_read_variable_le_u32(dev, cpr_fuse->quotient, &fuse_corner->quot);
-	if (ret)
-		return ret;
+	if (cpr_fuse->quotient) {
+		ret = nvmem_cell_read_variable_le_u32(dev, cpr_fuse->quotient,
+						      &fuse_corner->quot);
+		if (ret)
+			return ret;
 
-	fuse_corner->quot *= fdata->quot_scale;
-	fuse_corner->quot += fdata->quot_offset;
-	fuse_corner->quot += fdata->quot_adjust;
+		fuse_corner->quot *= fdata->quot_scale;
+		fuse_corner->quot += fdata->quot_offset;
+		fuse_corner->quot += fdata->quot_adjust;
+	}
 
 	return 0;
 }

-- 
2.47.3

