Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341572;
	b=zvQ8GGTEMS9FJw/0TWDuPDXVGREm6hzk0LNqZP7r6k0TRJzwEOinPcMcgVPVHGy3vYDp
	 iRr3GsNXv0WAfcd5sneVciIh7zkq3ZGQma3PkuhEnkdNrV3Sy6q3ZtKm6FGUTaqI36DVU
	 XQaUyb9GjBWTtkMFpa19+zCF/GvEns55qmWUZv54z84QccUlwBZsbdXvmIClzkeJZBPqx
	 N74l+QY1hDNV4uZCjyRLdMNkPdEPGnZd46ph46dKO4FgzwuBXBjksivR9I2ywmOx5INAQ
	 +PPl0a7clA3bc9K1/KfxndPvBGTNt7U2UnwNloQ+aicazGvMhMh9QcO6y7gEoABs60Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BYD1sPj8RTejayMiuCnwpAZuMESbuiRTQGXMMyWsBuc=;
	b=tzwXMxCzluVY7etmhoA3aPuop4cw+y2YspjT0/T5HmDqRQSxaKf0QG0Y8hXHEoGTXc09
	 MwL8MJZpd8dIPeNMgH8plnCJi17M7ME3A1OLJj+sJ5uoW9uqvgoBFKKistAJGawZsCDUV
	 ttfrIZSih/VhRtIqzJFP9Ayaxqm5+j9AbeiYpDBZnC4QjKoB0CAIaLwBnzLcpgHgwvNIj
	 BRdZLW6L4ZMZzLz8EV3kdo/Mbdspx1FVVjthDQXKZ0Ga57mUOQ3IBQFaQqTvhd0BV8Cys
	 rtT0poPZAqbF425pdcNM+7Iq01dDaCchYSMYpApDErcgyOMCCHlCM6x6tAq7tq8dxfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K2PvLYwi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPDdKKXZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F40606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K2PvLYwi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UPDdKKXZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1tUc3493819
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:32:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BYD1sPj8RTejayMiuCnwpAZuMESbuiRTQGXMMyWsBuc=; b=K2PvLYwit6sZsqVu
	iDY4mZ28JXiWG6h8VV9loC37GqU0+fEWXJc6G8xH+WZoGII47gJsEsVTBx4aKEgc
	Zu7sUS6GfB6dmYlqOPjKoFIRL68HqrV7ktQJa6g1cUS2hsZ0pn8NwatP4HT2GwVd
	gzOVAh4d9+Pr3D5C9i0VUc6fjLYNisjPjih/KKEFH69MhlzEfON+aErUatzKL5Wz
	Yv80dK81gZn43NPRg45AqyBQV/6p2unCBpUzNTyVT4zY80uNSi7QETJLsJA8Q6dN
	AAPfFFjYf9iNsMqJCOPfdMPNFFzpimfdfo4PGQZ9tQvHGxPaBbCdgGI0eDidkbJg
	kNYJFA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaamx0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:32:51 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so775054a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341571; x=1797946371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BYD1sPj8RTejayMiuCnwpAZuMESbuiRTQGXMMyWsBuc=;
        b=UPDdKKXZVcWH03WcLzNYAxgIOeqQsOLEleFt1SQZtsKtBJV8MiG6N47+80nBr6oNKS
         BXPv5qsQU3tHXHJQ/N2TiUFCq4IeU4iMztLbOzaZntXEHE0nWeV0ZBSH3QZAOaBfYzsI
         3usQ/U6qDsh2yWlzDv7R9Ef850shsrRwFV3kLT/Bg4/IbCMOVipNJKaUOj61Qfve5fWo
         pF5akKrRhC7qC0M2+YD5TJMGliz33P2Bko1xIu54WAk40d8icr6KHgTFF88qlzXK/UTC
         qFup6flZMuSHSUyFzpKRrG/u3l9awnmeK9XtbbA8wem8WioUqoB/i+PDpoOirlbVsjTD
         +oCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341571; x=1797946371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BYD1sPj8RTejayMiuCnwpAZuMESbuiRTQGXMMyWsBuc=;
        b=OwmykrDz4apQ80apuQhsVhMDe2mE7DPK/NNDp8MVVqU/K5L5Wgd9FZatR6Q9TlEV5R
         lcaV5yUQ63+xnUdUGCSATJv4fS7TEzCUfNeXXQv6jjz5IFNGHaZaQ+6J0muMuw/RoZ9R
         bn1UfusmgwHzZzAL/CDxQfyZ3BPTsPKIIFUvem3P7V2IMIv/aAiX+7HzSXs5OHr0llmH
         QNvtusPjOaEEHlhxsrvrINujsiM8JzbauXzkQlO8B+ZbM+GurwjDARcBvCX1iBCJsrBS
         4Qg2BUuhlDSEYkGPdakVIe8lFH1wbEJfe/6joAYLvvzIbu0Ep9MZgVxlXhN7dLLxDFbx
         H2Eg==
X-Forwarded-Encrypted: i=1; AL+hErHvX7aaxP3Lq8Se6V404vHFKiAnpWkB4E3t2YIuBKjEm4hm9I4lnKNKJANo9xbhwex/suHc43C2kejaNXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAyUauub4ANVvDurlZx4XsN2TeUgP8wDN28q6eRvbI8zt2w8AD
	/VmwxGHgF8IO0yYKgJMO+FZlVOJsxwBqzNd4IWoCjALXFkasP+S6VAPh39lzzmptz+n3b2h+90h
	bX/bCWgm+DREx0LRMDs53CX7r/d/PDi8UKfuxlk93t8ZAOPNlrdJ9+ByObT0Iob/s0mhBnULB0B
	4=
X-Gm-Gg: AZFdTZe+6SGfxod/K7tytkU6+Q1fFPT8fQPltPmrdnkm3mMTdnkl7wxQSkshjLwkfI6
	/4/B29NZRK+JAKWbUgsMW77hED0rfa7eRTKb8AaeYehVDDVMD9vrm1/7OZ8VYrQO59o6khLFYIs
	XiSBbwyodoaIPYpyBQQnz7rTvTb4DvyTxmGrpZspGF1VzJU0OXZ7pXcnCkvMjNd23vej41reWc1
	K0Unu89k/BAZW3eTGtkl9Vv+ll3W5DgFCQEu82kfiXm6AQcZDH0BIou1cbkXvT9HzD/bVe5f6VH
	4tXkg55ujk/6yuOIxTsJ2hej2Ze9xSqmSHSq62rKzTVXn8NvqP/QnLH8M0G9B8wR9mLdBSpIvwo
	HwdE/9xVY4w+p5AvCskK0hMrLsvkniubHQTVHF+ZCJTEwOXeBeIq0ynSJtjr1pcqhz3y5ZeS+tA
	==
X-Received: by 2002:a17:90b:1642:b0:3b8:23d1:bb48 with SMTP id 98e67ed59e1d1-3b8ea0309b0mr7870522a91.49.1797341571045;
        Tue, 15 Dec 2026 05:32:51 -0800 (PST)
X-Received: by 2002:a17:90b:1642:b0:3b8:23d1:bb48 with SMTP id 98e67ed59e1d1-3b8ea0309b0mr7870469a91.49.1797341570409;
        Tue, 15 Dec 2026 05:32:50 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:32:50 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:27 +0530
Subject: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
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
Message-Id: <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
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
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=3119;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=oqrXMqq67fDjSu+McYk0M6aJ8XIblv70b9D/lLFy7CE=;
 b=up7InuyRdj5rMyBoEnjGuQzY61iVtrz7xvZGNhY1j1GzLfHAOrXAhO3gX+Tuvs+a9SLIQaHTV
 eLcIy7hKK5qAHDBs3Mlaf92VFx0mWrUw8+3a/ysH4eopbQW/ewwqD6R
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX1yAnMzpcYTh5
 PPIORt0U4xxoEgyIjuJPLyoWaUBHaSDRExDP1veA217KmEC76wSby6eTjlXFkDTX2q0qYhAM8dZ
 8gdYh+KGX7HIkSumDfdLzjS61bTHqnk=
X-Proofpoint-GUID: eB6GTTV-pJ1Rob7XXR-Dso_j68hVEEsL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXyis+OZBRTsph
 ssLHoNY7e6n5/qCgKtWN/QsiB2Lj7ffoE+WyJzfKfryBAt0kcRHdnZWgqIxPtjRWREWZ5HaBguR
 uC/1THdlAF4qtlr+1aAu3JdL2xQ1n5ZPmNDrBQrSonXfO1f3h1rCWO3KR+dvQkOW+ZP4QLXB0At
 tvFwchCumjGdsYTAXRQoPChwr7PyWP85NXhe5/ukLmZUdF1QIq1GtA8snsR5jw2ZxSBv3HG7y9G
 nelmeQCNpuiN9FjRDdO9Ke7vH8T0W7JMQov2u1vwtAwyVj0VnZAyDthytpq7IvXizFVJbHrc0ap
 BLXm3as00nmvvmAdq92SL0LI9LEjzQg5IeYNmHluZsn6OOzjuaNmESGnMEhPvQLriu1fXI+R5lG
 LdWJ7LoBL6OHFl4P9uu7jERwiL5bqA==
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b214183 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Z_f-BxDyRiPexvfdoBoA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: eB6GTTV-pJ1Rob7XXR-Dso_j68hVEEsL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0 suspectscore=0
 bulkscore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

From: Taniya Das <taniya.das@oss.qualcomm.com>

Hawi GXCLKCTL has an additional GX Malu power domain at a different
register offset from the Kaanapali controller. Select the Hawi-specific
descriptor for its compatible and register both of its power domains so
consumers can control GX and GX Malu independently.

Fixes: 96352d319e81 ("clk: qcom: Add support for Hawi GPUCC")
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/clk/qcom/gxclkctl-kaanapali.c | 47 +++++++++++++++++++++++++++++++----
 1 file changed, 42 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/qcom/gxclkctl-kaanapali.c b/drivers/clk/qcom/gxclkctl-kaanapali.c
index 8b71dc66ebbd..5a66d2161ea6 100644
--- a/drivers/clk/qcom/gxclkctl-kaanapali.c
+++ b/drivers/clk/qcom/gxclkctl-kaanapali.c
@@ -44,6 +44,33 @@ static const struct regmap_config gx_clkctl_regmap_config = {
 	.fast_io = true,
 };
 
+static struct gdsc gx_clkctl_gx_malu_gdsc = {
+	.gdscr = 0x4238,
+	.en_rest_wait_val = 0x2,
+	.en_few_wait_val = 0x2,
+	.clk_dis_wait_val = 0xf,
+	.pd = {
+		.name = "gx_clkctl_gx_malu_gdsc",
+		.power_on = gdsc_gx_do_nothing_enable,
+		.power_off = gdsc_gx_disable,
+	},
+	.pwrsts = PWRSTS_OFF_ON,
+	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+};
+
+static struct gdsc *gx_hawi_clkctl_gdscs[] = {
+	[GX_CLKCTL_GX_GDSC] = &gx_clkctl_gx_gdsc,
+	[GX_CLKCTL_GX_MALU_GDSC] = &gx_clkctl_gx_malu_gdsc,
+};
+
+static const struct regmap_config gx_hawi_clkctl_regmap_config = {
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.max_register = 0x4258,
+	.fast_io = true,
+};
+
 static const struct qcom_cc_desc gx_clkctl_kaanapali_desc = {
 	.config = &gx_clkctl_regmap_config,
 	.gdscs = gx_clkctl_gdscs,
@@ -51,20 +78,30 @@ static const struct qcom_cc_desc gx_clkctl_kaanapali_desc = {
 	.use_rpm = true,
 };
 
+static const struct qcom_cc_desc gx_clkctl_hawi_desc = {
+	.config = &gx_hawi_clkctl_regmap_config,
+	.gdscs = gx_hawi_clkctl_gdscs,
+	.num_gdscs = ARRAY_SIZE(gx_hawi_clkctl_gdscs),
+	.use_rpm = true,
+};
+
 static const struct of_device_id gx_clkctl_kaanapali_match_table[] = {
-	{ .compatible = "qcom,glymur-gxclkctl" },
-	{ .compatible = "qcom,kaanapali-gxclkctl" },
-	{ .compatible = "qcom,milos-gxclkctl" },
-	{ .compatible = "qcom,sm8750-gxclkctl" },
+	{ .compatible = "qcom,glymur-gxclkctl", .data = &gx_clkctl_kaanapali_desc },
+	{ .compatible = "qcom,hawi-gxclkctl", .data = &gx_clkctl_hawi_desc },
+	{ .compatible = "qcom,kaanapali-gxclkctl", .data = &gx_clkctl_kaanapali_desc },
+	{ .compatible = "qcom,milos-gxclkctl", .data = &gx_clkctl_kaanapali_desc },
+	{ .compatible = "qcom,sm8750-gxclkctl", .data = &gx_clkctl_kaanapali_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, gx_clkctl_kaanapali_match_table);
 
 static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
 {
+	const struct qcom_cc_desc *desc;
 	int ret;
 
-	ret = qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
+	desc = of_device_get_match_data(&pdev->dev);
+	ret = qcom_cc_probe(pdev, desc);
 	if (ret)
 		return ret;
 

-- 
2.55.0

