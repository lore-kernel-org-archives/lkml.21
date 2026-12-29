Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566285;
	b=KZIQZLPKp3SaUG+HRbdeOwvfsEKroRB2EiaWOPLocTo7fIh/gsrSHIkNDfY7TMTWYm7z
	 aqNWj3LAjm3A1ojDXPzNwkmJSn3tBgahjsIfo8i2T7QqCLwc/t4YstJzIvxYaFktfMjZt
	 1qNYnT6osDESBZesFp6jpYHdnWYg2Nmf/SOBRN94QD2mRXRAqVwNID96D3yJw14KhSNYU
	 sVfL7hEuCMnI+QkNLSMrPT1l/zmZicB1L7Gy16rLXtJrTMVrQrSsLsHKPEN173HK3aU4U
	 8IYisuLgo0x2jFSh9MIEzfI/PALxcE+z9l8Ns+KHg6bLukzzYeDjCMvGWv7zUcVdwGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=;
	b=mR7JQ1z1rVLVfWOzAdN86rZfB7F3RoTyA2rynASdJKpwYQ57UHvODUkWPm0BNAh93dxc
	 PZ0bn9wgzebzeMnfSZLrH6NRM0PYUQnVbWt6YNfCMLDdoilqcAVTEsq58LFpnRfF5Hr/p
	 Vcglm1Ur2VDazaEKcjK4VSpaBWeJ5J0xp4M04z9qgL7p65BUNUBqUSAORFz5MtrB/WDS9
	 FZIcPrAv8cJ06BGeHhJwHcQ6HpQUxLZC6LjYN9YHGOHTbkqsyTm+2PmTFTKZlmNKgigD1
	 IPYgRQ4uwodneJvjo3GjSSTdNrSOqtH1XR+6BgESn+Y4t5Sc4vtm/Uq0NXfe4EVFYBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuEaq1T1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUGS1rMH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316FF606A69E
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 316FF606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuEaq1T1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUGS1rMH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBYre3781286
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:44:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=; b=UuEaq1T1FSJIGmZd
	UgOVPDpcIJcKAPZHYUzyvqC5gZ8t0j2rtBLOoHuWy6hGkyNk7iIGMEDJV98w9JUb
	kqkCK/r6fVI2EWeDfiDY217oUB242YkOLMkjYZUzoJxt8TbXHx7w9WTOs1wLzO6y
	Ye/VczPuGvzx6ZmrUJdYJdXWSAh28tn4DqDiY048EhcMN6cS/7FZUFa2ahoBaHvy
	gjPlMK9pwWtUapAd85S1dvDC2o8rgDjJCseRHmf2B8ngQRapYI0mG4fojORYT3Xp
	4tFQTZ+rMliEfAXvCB5BfzBb6TT9JtCi9rcNtVL4ORyskHGiKoeuHUbF/iVZ5xSR
	65ob/Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7ku3e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:44:43 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95370f75f10so1261583685a.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566283; x=1799171083; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=;
        b=JUGS1rMHEsg4OMlOTc6WoidacXi4vo6Fd2EG3I9oabpB8sU9jnwg9QiKUnwb7YHuhZ
         qzHwndbr+Zqyl+fACbj20P0R1nXKLm/HC+7Ug8kAgS/a6sdBZ3XSBgTjgliWl7IRYbWr
         x5lOgZk6qNDAXPfhWCp0CpxCxr04rtCF9g9ZbLZaqq7mdzAM6ipC1cNj6e5JrOma8VA/
         H+TNIGkoJ7qLIGXIyq390fnZCYHKapMDwYLFpYSk9tBgR8PMmcjnEtPvlfxTVP8qN/Gk
         M0NFoPKXin3maoef7CkKVKqAGz0Bj0edXa1wafrws9kKoZ+QxvBuR8rpg/BFB07QPsBT
         6dOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566283; x=1799171083;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=;
        b=UCLbDIwYrjSUXZ5vAaVxVBJJf9al94+xKiJSxuQMz09HQ/J5Z4fU182cq90GDQal3w
         NBkjJvZaf/c+Ef06mr7WusqDUD/4n4QbXL9dR9C1thcCw/uzVLFlgkxcf4K2sEN59iU3
         u8Z+WIEPa+c3YRqNl0tsItpghLPEStFII5xDeAEwYBsISbU9p4RnWBg4qzBrzBvSC03k
         Ee3MRmj3sEQ9RhQJ8Ik8OLn/xfYe9ErGsAgn0V53Wnn5enpHIVsxd7a44iLp3C1/AJLh
         CnCnHMZqWKlfGYRMT0rrgoU1rsO17Dzm6T/xMs/pwDhRHGbOcsWux3DX3wirNfFqctTn
         KQcQ==
X-Forwarded-Encrypted: i=1; AL+hErFKD+0o81/lWgY8FFVVEqcIu6Q2iUk0bAb3GtC9tQsq9wFmh5QEORZVxLh1xHxyr1Ejm7uY2h7iGphefng=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+YXSwRvZ926ffyaceXgPxqk5thoMg6yBqqahVIk5CVqbr7giH
	GrYn44KACGyeNgTYLUSWgj3RjgZbX87kHoAqDxnESY0THUotlQpN3tLHg/Jfr8zy+7BfSz0Jftx
	CySNlccBh06vlYQ/Vgq/2kysT+NRA0nWEuuo71X1Vr5xU/P8SFcdLdvlSvedkbo6JdaQ=
X-Gm-Gg: AZFdTZePX5dF9181OiwfaiEfMEjrxWNqh93UnyZVWvgXkXNMH0ao6sUtyeHZqjTHSTI
	6gDUWNGo3f2mVi1i8WP/oFKMdo9vycR8hMlRKEvS9TfVS5oQvtMZfrWYfaecBcnpD0ao6Mbs8Kv
	T+mh6HmM+n9dMWe1mnlpU+nUNrHwy0NyLKREDoiDGMadNZSE9f4SePeHVn9RO2i55NslLEoFzO/
	YMeUGMRN6xoRnyOBla2LdheM+P+64xgGOXooc92BkI7Ofa7FkLvVYKqVNdhLMA/jXKLVnI0xEqC
	InQybOQZLPsi/oMUM0ipJQg85q7PCjp2UoX1z3PsNd5xGXSknbMoLN7jxTtmOh1AhnyWtt3GW8y
	F1HZFZ9G3StTbkBlxfsoLuTks3NJRQkCpFkLy1Cg5oW3PP9jTXi+bRon6Yl+wbQpAY2frgiWlKv
	yQcCFkApGnp6oqTDgUoQJjRgKVlcKEg6/TMkl43S31zsgdkPABM9vp8ta/geAR5D1El5r7z8li
X-Received: by 2002:a05:620a:3725:b0:93c:5f3c:f485 with SMTP id af79cd13be357-9562cca5903mr4732483785a.53.1798566283353;
        Tue, 29 Dec 2026 09:44:43 -0800 (PST)
X-Received: by 2002:a05:620a:3725:b0:93c:5f3c:f485 with SMTP id af79cd13be357-9562cca5903mr4732478885a.53.1798566282766;
        Tue, 29 Dec 2026 09:44:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:44:19 +0200
Subject: [PATCH v3 3/6] interconnect: qcom: icc-rpm: Allow negative QoS
 offset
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
Message-Id: <20261229-msm8998-icc-v3-3-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
In-Reply-To: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1569;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RxYIAk8I5KcplH/OGbe77asZ0ABDuSRg+VfMXk4SEX0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/F9dJsA7vtpUQierU8zD0ZPyVPsO88LmQtj/
 qhqcMVGKzOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxfQAKCRCLPIo+Aiko
 1QPoCACWc3m/kwLFHR0cdg7EXG+dZIXvyqsAI4esHHsHTPfkMkPP9IRGYqI5CvJkHZmpLfKY4Pj
 /dz82gyNIyxzzEfrgvGU2rFD7YOC2v/S3PzdFp/ufcAkwAbZwJLR0ElldF1GCPWWvlfSslLXnBC
 mWEpcWA6+YjJWv1oNk+DnNhvmB9PquPyaBZrXvuyuPajh7mmdRrbn+d6zZ5lh08sfct/5ZEWnmx
 tO1HPfUA82d5WY4v/ELYad+FeuqlCcj9A6w4Ik/taGWaR8ZrMK6vPzakrr7Y+hbJu0Jx9j4cvCs
 VIwNmJ8+gSVjZ/oWN3eWYYAFvqc841JR3NlkvDiU9WxdiKQn
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX1touKHIpCN67
 orYbGMUntbHvsu3CBgGv/5q6Dk/b2gz+p7JbTIwpsqU8STZZnvk/qtdGGuLZmng2ml+kWrDobUG
 HZ1XDdkxeKr6ophzpgj1l5dNnysEQoA=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b33f18c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=elLCU9-XzFY9okJIdEAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: zwzHup3ZqWPWu_xRZqzbc8CRdGBM65KZ
X-Proofpoint-GUID: zwzHup3ZqWPWu_xRZqzbc8CRdGBM65KZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX1+GxAccbRple
 kOz/IOD6lcWjEN967deFvDxbBm0Zubwhf0Pq954GlvSPjDPYAon07wdauJfSaXXP/d6tWizsV1r
 Bl9sfjf1zvryhspXLRTPbR7LsiXfZpL+Jlc3XaOslrTWU2CM1zkXdWMDpFndLu7kWDBV1jkHF6W
 ocgU3Sbrgr3XdTYnl4csb6rUbJ9383UYqLERKruXKiB0aSI5+bko92KB7SLGqfUoWUQOtv17q2f
 FoZZHwNcle85X93p3d1GBwhzSOX0SHmnmfIcP8+3RGLHW2o3m8sMi+mDuz3OYuw8vc5ODyqwEEf
 uRj9JD4lBh9JRhmaSSOi24ofnK+4npNrQRdxsqChZHbJntolUY0gYe/m9/8XDbEcC/WsQ1m94q/
 CZIBlCwn/zZ071wwcZib07d6JEl/N1ph48tcT/ASBxK8f5B5CjrLbc7VSLU43aHflPCfh5Wb3ga
 2HlRtAAW0MymeH5e9oA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290070

From: Konrad Dybcio <konrad.dybcio@linaro.org>

In some very unfortunate cases, the correct offset of the QoS
registers will be.. negative. One such case is MSM8998, where the DDR
BWMON occupies what-would-be-the-BIMC-base which we usually
take into account with the register calculation, making the actual
BIMC node start at what-would-be-the-BIMC-base+0x300.

In order to keep the calculation code sane, the simplest - however
ugly it may be - solution is to allow the offset to be negative.

Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: make the descriptor field signed too]
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/icc-rpm.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/interconnect/qcom/icc-rpm.h b/drivers/interconnect/qcom/icc-rpm.h
index d2c5f45eeedf..1c6b77923dd3 100644
--- a/drivers/interconnect/qcom/icc-rpm.h
+++ b/drivers/interconnect/qcom/icc-rpm.h
@@ -57,7 +57,7 @@ struct qcom_icc_provider {
 	struct icc_provider provider;
 	enum qcom_icc_type type;
 	struct regmap *regmap;
-	unsigned int qos_offset;
+	int qos_offset;
 	u16 ab_coeff;
 	u16 ib_coeff;
 	u32 bus_clk_rate[QCOM_SMD_RPM_STATE_NUM];
@@ -136,7 +136,7 @@ struct qcom_icc_desc {
 	bool keep_alive;
 	enum qcom_icc_type type;
 	const struct regmap_config *regmap_cfg;
-	unsigned int qos_offset;
+	int qos_offset;
 	u16 ab_coeff;
 	u16 ib_coeff;
 	int (*get_bw)(struct icc_node *node, u32 *avg, u32 *peak);

-- 
2.47.3

