Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148557;
	b=SUT0RfFHTWmFER1n2nTQUe2dUgWGhwwug6B/3PCTk8xhFCXw1trRfdeaGL1agJjRkvTP
	 SUZOvp3tOA74L+wiOh9h9gEpIaIa8UCB9bRZJGKlwdoWU9s2cEnuQNnJm9EPqI8bUVOBw
	 zSYOLEXme+uzbSCzzevUmIC961PlR02zHgZZsWpYUF5xKZwsRHgLlJf9gid92mf4lXBUb
	 spuABiqWvt3431W0otoMPJZkjJUUaSaqG7HlzlngO++Hnn7Lcmyc3vCTrpnt1VXctYiah
	 OyHb1iCSFc4TReDsGnM0ZvwKCgPWRphWBUQ04Eux5qQ8OlQHYfuXiKhvuDJXWFNXakw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BHyqbrI3VyxjA4ds69kTEgMIV/c8d4IZx+ca5cg/eBc=;
	b=2sZsTX6lq/LrfgnON6KWMaW+gdLzUeR1yaYbB9wbtCPWfnqIkoqIvBNnY4N+Cr9VaYwG
	 uD9Cf/Z6d+aVASmlbfKG/uJ3e6HzzMioiMRGT31hrpbuvNAcMK6IEEuCqPHVy8L+FPxex
	 ZmreoZluBvPzYeRaAtkfNw1ovET+HbiAPyC4U143uKDg/t7G7ZUOS3aiUxWTEND4kmnfR
	 XnkxEsgjG16IVN5xKDbJNlME0C31vewEukenvzZxUzgOWIKGPOEPoo8K8n24thGm5518q
	 yWsOqO6v/KmOorGFU/xCEEC3thq85cWMnCPZfbNEs5V8F+ZGb8SWYZ/4VJDuAybI59Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8IXtZWX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X/omOx0p";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189DF606A680
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 189DF606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8IXtZWX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X/omOx0p
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaI6C3693214
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=BHyqbrI3Vyx
	jA4ds69kTEgMIV/c8d4IZx+ca5cg/eBc=; b=i8IXtZWX5/S6cJ9yQyqZQTN9h3g
	W4FJEWEqSxGKPXywU3kJOasKVorwyOS6SyCUc96CZN0XwFJSKmxmt0clqa3Bj1tw
	X4PJkuuP8wLtAWF09WsPVk3d0A8BDTN+W7YkZLZxF9Gtfc2Cq8xvRmN6Yxl6vtjv
	pIJiRNqUg2u717HT4RttDNvRsMB/lkY3KGZEeJmyoX2XaDLidVJSSjRbhRGh7dnG
	B9qMYbaG+FHM6bl0JtLdPy9OgxQCKFCPWcxrjxR/pWnlWK4XgBYT9fiYdNFXui7s
	Ix5U1N2VO6gRhD/aOcjYd1evzdN/8Nzsnwrkk1bEKwfO7MvSTg5XTvzApfg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygtaa1c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:56 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so7291977eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148555; x=1797753355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHyqbrI3VyxjA4ds69kTEgMIV/c8d4IZx+ca5cg/eBc=;
        b=X/omOx0pvZYTPMW5SbMJb2lWRi3C6z4EEQdhvtfkyp1d52CT30P/6nuFohvFTLx8w8
         YW++LNRP/GAztVDgKlBMXeKHSYHreTLxzVVJjBLAQZsCAeWl9OLkNm7zebHUZczUJvhC
         2cGsk8mBs/GPXEGOgDe4/jW1OTf0p7APw8f80oP8DEJZiI0MmLnGyUaOmub2/ivZDo/k
         NJytboIiKa0k6+NJIGVTFt/OVvEWTnNJjJZ+qQHs/I6IuPCsw7+jUzu1JfDNZZ0mg9Kg
         QpCOmuZ+3asKUwSi0lqO/wfNh+TjVuLx0AwP+JXAn4d1SfM7HipLjjnSN80onYhmNXep
         3/mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148555; x=1797753355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHyqbrI3VyxjA4ds69kTEgMIV/c8d4IZx+ca5cg/eBc=;
        b=fzoCxz4wk7dgUvuWKTK/HJC+2MBUjKYTYaGgorYQqT1IupQ4GMNRsTkBvXCBczFsKD
         uA0+GQGK8AD3gQd+A8rABEI7zfeOXmtI5BO6i17dpBDC5VZ7yZJaDzifPwOYDVLzCaf4
         mGw5SvZURDw2fWGMou7Ytvkw6JuQQho9WjW0zorlSjVIgKVS0+0brxYNtTB9nTysk4fN
         4nDEQGSpWaDPcnYDVgSefH9MuOcojV3CbR0zAQikaA2qMY5DB46gvsmLKknXUw4q7F5s
         3bUPyB3UC165x7ZQfwun+BHGwNWdmZB85dWo0yvO+oJlkfXSqLcUbr7/uGojecUSW0+L
         j6mA==
X-Forwarded-Encrypted: i=1; AL+hErFTvb81C/k9g0nCWUm256SN7fOQS/Ir73jRcK9X9YtVCCb1o3ZE0wKP0cpUkU0v90geu2WL89dBUMGt8c4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf2S3bZ9yw9EmLGQUUuhm/Y0M2c9CN0t/YFwLmefdel+ZS5K6y
	kCp/S+hYWtxk0nOQUXqWkM+lQ354TeusSNxWm6ke9hNBJep/P3/p5Umz5t0qmqsJSMSRCY8O4NI
	OaKc1K5BVLQ0f2mY0nMUnETHuGFzVexeEAfWfeWDbQ4rppgpoAHtmge9310Wy78n9AFs=
X-Gm-Gg: AZFdTZewGnrFHmeqnjEQvOQ2UEWsjnrSFinNJGwFWCtS8AB+AiqzsamnmlJGhRbePL5
	rnPBQw+0h7ynC6UPyZl/kvI/mcWMtx9xnE+Hqaq5zgFP1h6RmTYjJpvs1SF9krdZ/qpFKqq+0y6
	cXyJHjjN0V/PERdx3RhoVO3IKzRN+PlTL4GD60WDLrFB5ACCiBLPDnAjOV29LpP3UiekbEoydQt
	rjawh3OB+Zs45FV0pq94p8GPd5+jCEzy4pKZShaK/Nwn5eRalA763Z8ncP4qu3DP22TpM6vEgJ5
	QUDW61fw6Af4K9ENXSb4QfOKGuV+6CbIObiExxFf0ChU4NAEWSnXhf4zvPT3QEqYNLQWNOhgW4V
	AaZQZ9bu9zIhEUEEm6O3RbBQbi2xD6XOW0ESPS/y1Vs35ztmd9PBHESvm9g2NH9sXKqQ/yJ9nCI
	AdQFYt+yYJg6QBzJxKUYFBxnTmShAmgIXs1VqHCyI6zK0=
X-Received: by 2002:a05:7300:6d23:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-389fc938912mr3862682eec.21.1797148554831;
        Sat, 12 Dec 2026 23:55:54 -0800 (PST)
X-Received: by 2002:a05:7300:6d23:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-389fc938912mr3862646eec.21.1797148554296;
        Sat, 12 Dec 2026 23:55:54 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:54 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 14/14] arm64: dts: qcom: monaco: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:41 +0800
Message-ID: <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1e4f8c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=srA_BRTXu-QO9EJC2HwA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXzuQtwAEXsXrB
 1u3D5MP9o4gBUldUbhHj28TiREDS53scjNrGjKs+ELMoHb2bHEWQGFQgElLAilK5LQnU2UEWeXK
 2JJWOTULp8x2Uvo1xl7tKSlTI0bvXFkmZPrFmZianTwtUV/l7AN9AHJF00n79mt9u4A99bAOxwO
 8jvpNIbJBFkv+o+WS3f/j+n+ZRmthpkwQ7JPBzHWsXz94UMkHvE/5yzu4/VqeEOJjiMQod2OHh4
 mEciB8ApTFYCkuBB6xOAlioHTR2WKrNW0RNPAVfX8QQO1NhGBdyYJdkJv8HRfzFHGqAmVVTlBSo
 FlWTD5mCt/s8zzSsAJtL4lA2K4/0BxKgNhAa3FLBtSwsJvWpOGpoynEMHGbVO9aFKxkKYFWvvd6
 /LKYQccJbtD21NpCxP9/9hX1uaRHQSPsbounWJZ9Z3eqTsl1USLeK/XE+KWXuy358upYmJ8toKq
 lLRT4Ap4R+0LTiRQE0A==
X-Proofpoint-ORIG-GUID: V1qimwBhH6sUqoff8ATHLbzU0X26MikI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXy83dkaYA7gqR
 vWS/v4EFgPIxtNsLYc26eCg4EPa937HbtPKG7QntM4hSc+K9Kht8U0xkigKA4UQYi5+QVKwmhOX
 goZ8Ze9tD3bjder+6/o7Nc1pjdGva/k=
X-Proofpoint-GUID: V1qimwBhH6sUqoff8ATHLbzU0X26MikI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the CDSP fastrpc node
names context banks 0xb and 0xc compute-cb@11 and compute-cb@12, which
doesn't match their reg values.

Use hex unit addresses for these nodes. The reg values are unchanged,
so there is no functional change.

Fixes: af0d19ea5a31 ("arm64: dts: monaco: extend fastrpc compute cb")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..f3a2ecf4ef7a 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -7901,14 +7901,14 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
 						reg = <0xb>;
 						iommus = <&apps_smmu 0x19cb 0x0400>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
 						reg = <0xc>;
 						iommus = <&apps_smmu 0x19cc 0x000>;
-- 
2.43.0

