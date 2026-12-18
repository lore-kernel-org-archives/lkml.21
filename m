Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635198;
	b=vPVU34vUno58+d9Nl//EKxBjOlDRhWlsvSgPH5X2E8FzprEf7ZTtO1WE7rveUeglfm3T
	 P1MmLmG3SQIhWxg2l0NdvP3HIVUMfDJFILyFcEg2UiofF5IVDqTs87yORoDJW1PID9Ph3
	 +g5v9HcacKCb4y37e/cofn9D6g66sGyMJ6mob7C8uzaTkNrgvNuoMehpVI4v+mdq1ClDi
	 DSCi6fdn7Z6kb9tuZB/pzywA9Ish2kkxdPXiRKY/xa9cqinAgHtTuzAwEvWfqqDsR3846
	 t4HV8RDSMhJi9Fgmd+rGb7et6nhjpBIkyJ0d4ak35SpVh0V2zK6irGpmQcy07SllInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2ixvlPuddkfa9EUYF10YTA3wC2kpRQTUSWC8u5vSwI8=;
	b=ycugvdPD3bzJU9Jl3f/wBR0IR4ZXN5kIFH+JTOmjwsgHjZvNtIj79Phe0UFkLx3X8Pw8
	 fI9w7VtHOTrA3+csB9fBGSjKUeyZ5tTl/ykoMrBKS769xgRpIJ+skbeIFk4UwtT55TXnJ
	 notsWY5IjHiVluIfuGOZ07S7Nzx+c86aOjZDveMMLbe37zacKQGo24Nh82Lh1qsvKgc9f
	 fW7DzggxBXy56xmwAnTrXx1erM3mu3nyaDrZzsE2f851EKIx+XItAGgiLAMSz0mXbTPXX
	 ElU6z9KgVRgmt8opmobWip421OdXFg77O/GwCKaLNuAKWL+BRqFv9UXMxIjavq2DIxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HaCtU6Iy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fFPTjtOX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09ED3606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09ED3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HaCtU6Iy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fFPTjtOX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQVN93678708
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2ixvlPuddkfa9EUYF10YTA3wC2kpRQTUSWC8u5vSwI8=; b=HaCtU6IyAWtYHCbM
	dVomdRGCdjh+mM+uvfmgU7n2zQIk9RiWB9wvvXQc9gxOFGG22nmpwLVmwTnymsZi
	yNk8kkgRXIxLE5dMRPYRhqxYQtkcDvWhse/wnoUBPho4ZxlQWUD+STfALKHM7ZCz
	qlWxro5dwzcGO5JlVIh5l+mEfHakHzrDUS4dRjZP7HjE6MklBnZJNpqDN4uMmulo
	HxZRWEe7XX3XBAysYtLgsv4Zc3W/Ui7hGSTpyssLDyQ2uZqK69v3SFkq8Wpzq46w
	Jcf4+KXDxYgqNp0VhCC21YKocxOn96g+C1s8rt3dujJ2BpWJSFJO5vgmy7doQ7ir
	4EX6rg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf181k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:06:35 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-947a607ec40so255059185a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635195; x=1798239995; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ixvlPuddkfa9EUYF10YTA3wC2kpRQTUSWC8u5vSwI8=;
        b=fFPTjtOXI4YYfQNizfVUA3etJOaUM9/SSaGxYqHpllfUEJmiRE7X5xsAa2kBFO0X1l
         aa6eh7gfbBrw6LC39PbDKhNejL6IWmq0D0Phsnct/AsOSpg8zrFUT0kbKigVtvnr5BHy
         lNNb3kfUUV4dsIA20ZENz1YFfPxoXxgApDtLm6nvQUK8Nvrae3rnkPwbpGd8XAkBG9zx
         FOyj3kUETOnNwhUc32POiWFl1fplGpLoNI2/g+9Zw35MU/s9L3KiK7r5/Iy+7TP4GqY/
         CmdEF2HF8nQgsPU54y5XbY3cDO0DFrz4jV9GeBuYToKHxvramUuax9oZQUPH+IW8XsCj
         zqCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635195; x=1798239995;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ixvlPuddkfa9EUYF10YTA3wC2kpRQTUSWC8u5vSwI8=;
        b=ZiGp83C80osNWHxCkFUN50Fh8wmPp6gc1oeNVfA+50z2IKmbPxSMxBQQQOBUPr2/LU
         +OJRcSXcPjc1oSBd70b8L8zjriMKGVx/DKLO05zFfQuXZcZ1H1M/UrQDcpYq5w5Zdloq
         wXIZQH4nD40Voz5FzkdGLmqM7dRbqdGu+evztO8nQPspFE4BYTGX+DbccwP0MQgjgu2N
         TuL9Oz706BjsnIVwX6WbIOWrwPrAiXIajt7mxAcAnOIB26GyKZHzQWe48brUoeucaurU
         O6pChMAu7/3VmjfwKoto70VkA/PgW6coWKDCaZWBMccB1+2SH2saVtEpNT/5bxM3lcxC
         bj+g==
X-Forwarded-Encrypted: i=1; AL+hErHfu6VOn5808TouVj5JpbTal/yXdqGqVIoXWbeOJscsnIHt+HpGM+nbeGcBqqgpcLJT7FKqMQZ83Im8WN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqwKBc5K+XmDYK0cIfHBPtBGsLBPrLHrzl/mtx0CLG/55l+4yv
	RH/8cT6vUA3E/f2N6nYuPojoYfePJUpexPUQDJZX/GvSQgyot3FORj1V8Bj6C+wGZBXHLux31ga
	P9JuuknsaB6St9bQkVloaJs8/mfUBelDMA5pXmA2zQyQYdhxVJ/0cVSAtNCuHJcNSl40=
X-Gm-Gg: AZFdTZfNNWCtHaZQVc2HUGSARujDZUfmNUKFkd1YEa0ToFV39tEVkpW52QPM/CO983l
	ffR/Aw4DEMkfXzc5S5dLs2tP9cdJ74o3BUvJADPrYSOyp2pYIcPw0HsGgWyjw+MEvBcliIuN148
	aWlXWMLuBgmLK29spu7CJ/Ys317RiR9H1IHuhYXx0fKdf8ZRLKh2EMhYP11dM4yxbRHtMsxvOLE
	JnYhCy6fjBGNGMevbRbWbA2Btwy+U3fO5/UIuJaV39mlJrYfHom5+JfSeLv/5zFr9iVjmosNmUd
	EjxDovdSvo+kNM3dwL4VS2EVroYW3SrgqnSJ2uqIz7igc1ZkOzYEdhpzGdQ2B0BbNzMb9cpTxeh
	ICbjdpt+bA0ejJoaOWFVEToIqeszLUcegwqpNGEC85brlK2cYbPjPHaoKqOBtj0JSQbBiyqer8I
	x3xzHqkqytRhtVVjitiOauIXIaO8t/Y9B73efmGJEWzaiCO/19qYFDLNge3sP7PgrNrfh6gT+m
X-Received: by 2002:a05:620a:a992:20b0:94a:ea8e:5379 with SMTP id af79cd13be357-951de3721bcmr6197385a.81.1797635194950;
        Fri, 18 Dec 2026 15:06:34 -0800 (PST)
X-Received: by 2002:a05:620a:a992:20b0:94a:ea8e:5379 with SMTP id af79cd13be357-951de3721bcmr6188085a.81.1797635194268;
        Fri, 18 Dec 2026 15:06:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:57 +0200
Subject: [PATCH v16 13/70] clk: qcom: clk-cbf-8996: vote the CPU rail level
 of the fabric rate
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
Message-Id: <20261219-cpr3-gfx-v16-13-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4804;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ajRsRfmnqDX9mPgUV8veKpSZ4q9gtQQt1qsyfaiTCWA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwkRwlBtxJ6Xt3Xd0wB37xjDCwDN/nkmbv2Z
 NgE2y7I4NSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JAAKCRCLPIo+Aiko
 1SuCB/4xxgyYXV92ybUWUDGi+EfhWN17vnMqhLjLD2A5yt6h9U5TLpngelpGIaDa8MivI2TXRRQ
 sircYVSFOxce4kgjfP4gQlTR07fDrurnkCoFyjC4DAQ4n5BHMOKQeHAHKxiPF6FmZvsH5cmTQyS
 OKApX9CUK2vK7ExojjzzqHQlSjOPWMqyHboSOAzy4lLE8DpWtpDxwYmcUB0vKLdvKNCeAILgbLA
 we7VBee4TUEipK14PnUicfHkseh6gnfzJEhIs9X+G/dA/XS+7bxaqc3Ypw8MohgG3dkFuDl+iSF
 4YANNXwddFjdy3VuWGNRlb3IxOwz/z4Bpol/Zp3jUePOMriy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25bc7b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=YXTNFESgstmks8s8:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=upCFvEzc0AvS-2L3x8kA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX5MyIuBF1zfwI
 V5qwhkzlJWI3a2XkiCQhFCxCjYEtcJNFGQm0/mAohxolwtvAxFKCnzzpUu3arcYF7QrYn/7TWcq
 m8DCkiLsk66qU9K/HzSq20rXF4Y/4XI=
X-Proofpoint-ORIG-GUID: ZdvLgaSpF_qnfDSLx5ugpfZgM8331p12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8CPSBQ/8wSUa
 LgedMNg03YIwwvcjwBRLiIC/WM7mPjm9yUjq8rqac5UoBEhVIL1EyPw0iwPAa8vzQUKf3/0Jx08
 V9vyPbMOtnz1SJZpu4lnBz3ea2SGiWW6in6TjxQJ1hYOursyLSyWVwqTkOs+7ESY2R8JYznG8lG
 +VFsqwtBTL89HntK1tomoAk9F99QIpmmtNLmJyX1N8yMOU3KBYK4qPgWe8SgK6pnfmTU6sMytB3
 UxPgTzm8Iql4CfVtOnhzCLvCkhiA8ZYJyiJrDVWqyrQDuOwNGDtd7CHVMR3UT7YEQto2FsimpR2
 0WsC1qSQ2MZS/lpj/j+GXXe50uhIE7fmPQRUZDKiMRr3jn7+Jo7urW0EKAXDGxr998tpGwhcAlM
 QDEHBce1F1cNMbu2+aKBPn+5f/L7zuo6kliuG7ddFkabnIcn5FQmSwxfEm08KvqjRS9SkfXDl4m
 fV1Y5R8ewqmFhJxUXEQ==
X-Proofpoint-GUID: ZdvLgaSpF_qnfDSLx5ugpfZgM8331p12
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The CPU bus fabric runs from the CPU rail, but nothing tells the CPU CPR
which level the fabric rate needs, so the rail can drop below what the
fabric runs at.

When the CBF has a power domain, vote the level of the OPP of its rate at
probe and around every rate change: before going faster and after going
slower.

Not every part runs the fabric at the same rates: speed bins 1 and 2 of
MSM8996 stop at 1305.6 MHz, below the rate the PLL is started at. Filter
the OPP table with the speed bin fuse and cap the clock at its highest
rate. All MSM8996Pro speed bins share one table, which is not filtered.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-cbf-8996.c | 127 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 127 insertions(+)

diff --git a/drivers/clk/qcom/clk-cbf-8996.c b/drivers/clk/qcom/clk-cbf-8996.c
index 1bedd14aa3b0..3a4de1d8efdc 100644
--- a/drivers/clk/qcom/clk-cbf-8996.c
+++ b/drivers/clk/qcom/clk-cbf-8996.c
@@ -9,7 +9,10 @@
 #include <linux/interconnect-provider.h>
 #include <linux/of.h>
 #include <linux/module.h>
+#include <linux/nvmem-consumer.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
 #include <linux/regmap.h>
 
 #include <dt-bindings/interconnect/qcom,msm8996-cbf.h>
@@ -207,6 +210,126 @@ static struct clk_regmap *cbf_msm8996_clks[] = {
 	&cbf_mux.clkr,
 };
 
+struct cbf_msm8996_vote {
+	struct device *dev;
+	struct notifier_block nb;
+};
+
+/* A rate above the table keeps the highest level */
+static int cbf_msm8996_vote_rate(struct device *dev, unsigned long rate)
+{
+	struct dev_pm_opp *opp;
+	unsigned int pstate;
+
+	opp = dev_pm_opp_find_freq_ceil(dev, &rate);
+	if (IS_ERR(opp)) {
+		rate = ULONG_MAX;
+		opp = dev_pm_opp_find_freq_floor(dev, &rate);
+	}
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+
+	pstate = dev_pm_opp_get_required_pstate(opp, 0);
+	dev_pm_opp_put(opp);
+
+	return dev_pm_genpd_set_performance_state(dev, pstate);
+}
+
+/* Raise the rail before going faster, lower it once slower */
+static int cbf_vote_notifier_cb(struct notifier_block *nb, unsigned long event,
+				void *data)
+{
+	struct cbf_msm8996_vote *vote = container_of(nb, struct cbf_msm8996_vote, nb);
+	struct clk_notifier_data *cnd = data;
+	unsigned long rate;
+
+	switch (event) {
+	case PRE_RATE_CHANGE:
+		if (cnd->new_rate <= cnd->old_rate)
+			return NOTIFY_DONE;
+		rate = cnd->new_rate;
+		break;
+	case POST_RATE_CHANGE:
+		if (cnd->new_rate >= cnd->old_rate)
+			return NOTIFY_DONE;
+		rate = cnd->new_rate;
+		break;
+	case ABORT_RATE_CHANGE:
+		if (cnd->new_rate <= cnd->old_rate)
+			return NOTIFY_DONE;
+		rate = cnd->old_rate;
+		break;
+	default:
+		return NOTIFY_DONE;
+	}
+
+	return notifier_from_errno(cbf_msm8996_vote_rate(vote->dev, rate));
+}
+
+static int cbf_msm8996_set_speed_bin(struct device *dev)
+{
+	u32 supported_hw, speedbin;
+	int ret;
+
+	/* All MSM8996Pro speed bins run the fabric at the same rates */
+	if (of_device_is_compatible(dev->of_node, "qcom,msm8996pro-cbf"))
+		return 0;
+
+	ret = nvmem_cell_read_variable_le_u32(dev, NULL, &speedbin);
+	if (ret == -ENOENT)
+		return 0;
+	if (ret)
+		return ret;
+
+	if (speedbin >= BITS_PER_TYPE(supported_hw))
+		return -EINVAL;
+
+	supported_hw = BIT(speedbin);
+
+	return devm_pm_opp_set_supported_hw(dev, &supported_hw, 1);
+}
+
+static int cbf_msm8996_vote_init(struct device *dev, struct clk *clk)
+{
+	struct cbf_msm8996_vote *vote;
+	struct dev_pm_opp *opp;
+	unsigned long max_rate = ULONG_MAX;
+	int ret;
+
+	if (!dev->pm_domain)
+		return 0;
+
+	ret = cbf_msm8996_set_speed_bin(dev);
+	if (ret)
+		return ret;
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret)
+		return ret;
+
+	opp = dev_pm_opp_find_freq_floor(dev, &max_rate);
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+	dev_pm_opp_put(opp);
+
+	ret = clk_set_max_rate(clk, max_rate);
+	if (ret)
+		return ret;
+
+	ret = cbf_msm8996_vote_rate(dev, clk_get_rate(clk));
+	if (ret)
+		return ret;
+
+	vote = devm_kzalloc(dev, sizeof(*vote), GFP_KERNEL);
+	if (!vote)
+		return -ENOMEM;
+
+	vote->dev = dev;
+	vote->nb.notifier_call = cbf_vote_notifier_cb;
+
+	return devm_clk_notifier_register(dev, clk, &vote->nb);
+}
+
 static const struct regmap_config cbf_msm8996_regmap_config = {
 	.reg_bits		= 32,
 	.reg_stride		= 4,
@@ -324,6 +447,10 @@ static int qcom_msm8996_cbf_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = cbf_msm8996_vote_init(dev, cbf_mux.clkr.hw.clk);
+	if (ret)
+		return ret;
+
 	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &cbf_mux.clkr.hw);
 	if (ret)
 		return ret;

-- 
2.47.3

