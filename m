Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365364;
	b=upf4fl7k0dtKou6RlFS/cq0zuu4PVgt6qEM6MFx5AXO3x/gdgzZUEcV9KL1RwddqXldl
	 J7j0krBnFD9mPcsyfTz6xk8KLvmee/FJ5FBYWrfQzjaYPTzd1H5vTqUA4bU0XoRCQAjkw
	 tCLYcqPaXbBeaZgVPWdC+0BlbF5fJ5ydydceiYja26zkpvhBNTQZxewRcJCfJdpi3n1me
	 /P92wXdnYzJYX3+oDRmLikJoXK/P6+cF92vN+TIjiqgyMzkNW6bI6YtJNSS1UL0QuwM4i
	 g06x+5xEXTMu5rKbQeX6NMV4XDorGxf65n407CgMlWgmOFxvvSS8In9RKsXAXdP+cKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CUJdIzLVfqyTfE78znVUmvrEpaYj2NWMV/zsmSLIuS4=;
	b=dxgs3cN+2eBv2zKcs1xxL94kzy/kJfhkQwL+3TJ5swmVfwGJWTuvvr5KKAwVRc0iTDVQ
	 GKu3RlbtQNWjNvkJ5puLldxgCmr/YjVOmsIebq9VaBZtaSQaSY6hONNSKODIOHq8ESUFE
	 AqUDp49JqsSJRuk6ohxwNgzBFznAvLVRjfL8tJa0shXsCMT5iH3GWnlwQiR7nSbvIPXDa
	 f49zOrMkIGGe0FtrcTqYDE/c9/Quqc0XfuJ4b2PzaJPpoDzKDX5OIQSgHvUqZ2yj2UNnO
	 3G8d7AM1S8n8E5vfKFUUCugMM0X7Vqkprh2hOdarUkpJ2qBzXYRpa+Z3yPxxd75U9Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q23Ytzch;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AfaSJtCr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10843606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10843606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q23Ytzch;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AfaSJtCr
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GxFV1685918
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 06:22:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CUJdIzLVfqyTfE78znVUmvrEpaYj2NWMV/zsmSLIuS4=; b=Q23YtzchIGLcMmYv
	268WtVf2WLk+uK0slgyQBk3X9s/TkL+3Xckuti64AZzFwwQIgzOWBDxatEeDH7Cy
	ovarLXpti8MtyXC0umYNBWInFzf1M4gmZoONeIwj9qDNZqXmsQ4vLcbnFl/v1eJX
	kb7l19hyz8/YzlyGWSkIbCRn/Leh30YIRG+kFba1JvMUIiC3GMyIiRo7aA2AquYY
	7e0FJ3+qDuVYb+enVj4t++dW4quoeLv9xijtQhijpcijYYRKSiabNv/Lo3TkdeUO
	PDYq1n6MvYb++FY9QJ1JyebxdZQVQsKQU8JT+MQJ+z9sN3xIOzgiJjc+pAK8nbSq
	LqMIEw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xr6gx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:22:42 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-89fb6a45c48so515097b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796365362; x=1796970162; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CUJdIzLVfqyTfE78znVUmvrEpaYj2NWMV/zsmSLIuS4=;
        b=AfaSJtCryhi76hmbRctns174XPLDXLQvskpSk3zr7MvpjnB9Wb+xYm9z8HIBBrFCOb
         6h2QaDabm1Y9NSuNbtHoXfQLTPxRAzHlxe3FoMI3xD4t1rgiD+1vSTYoupNMCitFJ6Sb
         vCn+/cS7xS4yoZ8gm1ZlZLz+EJVWynkxZysRfYnsW1YGpbrdvyPZuClZlcnZDbInM74h
         StxU3Ieuxdt/g5orBinySswDwxkJNDxgZLm1NJDLQba2pWO6d1lNzvLHzJXDj7PNgPgu
         UCUgbqC2g+ec18Nw8X/wA4H4fuYZvfBnL8WfEimelvQ+lukftMdubqcpDuDUGvoY0WqO
         nNVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365362; x=1796970162;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CUJdIzLVfqyTfE78znVUmvrEpaYj2NWMV/zsmSLIuS4=;
        b=jOOq5XAXF+iOAYAWqG2IyARu5bq1Rixn+LDQOOQxevOlHKP5JYYhOCgOWxNtg04ORy
         LdfRD6xxW7mjGDOG5eQDOXy1dcEn1A7zcTsD0uTRAHM8Iy8Z3kvS6FJMf2fzzY7wF+EW
         n1m0DeuB4keJ02zTynndZfhV+kGEPivz3/ByeyIa7+h3atke1cC+JgGSiASgssABHrX7
         oXOyNQD2ql6ncqBGRRgAyBWHsl1PrFLTktgATVd7puJCG+gqHnL2BPshWUm2YiQfzuf5
         8sUXiksOcuej9uI/Z8ywIppErR+erSoCPnPRD6NYDrXQOiNu+fobqUC/thNRWBgnBQfk
         0QTQ==
X-Forwarded-Encrypted: i=1; AL+hErGGUj3YyrfI8HxRiizf2QeoRmLuMWpMbqhnlOQuUgP8QQVmSevdOkEKgigFLyJKxGVFa5IrFpA0fAvoDuQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BJtiZPDxRgaTJ4rscABzBxx/2NXxLDBL6nRfTE51TLaGLOsUC
	hdOw4yYfW+dViECkAOCwMc2C3pyXMalMRedWS5BY92hSwb3nNohPF9qB/Z1p/cHzqa9cPApY0Zw
	qlIAIaZGcR0mmjkusDwklbnCp+iHu8eiR2MKwVFSsVdqDRRctDm1gWw8B+NUwkZ+ukIY=
X-Gm-Gg: AZFdTZdD/WUen1Ovq7bKTwHq6XTiri07TGPZDeDmwVut6Zp/aqhJqIOrtyO8aYudD75
	KQ+OlqzcTwH9GbJdZTWHxI0h0xfB6ewxMdaknvpamEEUhgTiWudT9Wprgs4pQN8+rWYhtUAT4fb
	0tTJiBjcFxoZjUWzjT5plyw9fAPYp61xKRWoJg9HH4efJ7g/r6MW3Rq8nFt0LviLrleVk2jXczv
	YdfrHpsge+bIKtxNXgQ8PRwNfu7GSriUCkfiPhXDLk7aVuSOeOTbK38y1jPNbZC87lZzK2tz5rQ
	lPnjEDmLkI3KJ8KjJHgul6IAGgGmLDVGg1Nqg4piFBMlKXk3KwAoINS9rd8egAN6/1Ue1PFEk6X
	KBmbqcT8GcKq0poxWZbGDjRC2OXT/MIqd8pHiWIO2/47/k7nsBnFaH/emEgGCyT251woTUMT6Ca
	siVc9HChzZi4Bz+/zebwxu6/Uk2Q7UOGZM
X-Received: by 2002:a05:6a00:3014:b0:899:74d0:8a72 with SMTP id d2e1a72fcca58-8de2eea85fcmr1157190b3a.59.1796365361863;
        Thu, 03 Dec 2026 22:22:41 -0800 (PST)
X-Received: by 2002:a05:6a00:3014:b0:899:74d0:8a72 with SMTP id d2e1a72fcca58-8de2eea85fcmr1157169b3a.59.1796365361417;
        Thu, 03 Dec 2026 22:22:41 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1397d865sm806197b3a.56.2026.12.03.22.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:22:41 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 14:22:28 +0800
Subject: [PATCH v5 4/5] arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC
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
Message-Id: <20261204-nvmem-byte-mask-for-split-macaddr-v5-4-13c12a99383f@oss.qualcomm.com>
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
In-Reply-To: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796365347; l=689;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=Q/cJ57FkExjzhIyTzcpxib2+laUqEOz5+y++DWfBwUA=;
 b=Giu3RRT0lR3ZUmiu7Bovq5+qfqWZ/o4FGejcJBQBVyNNw64rLKgd7ooKqoeU130i6Mhy6prHI
 dp3NJ5Du0a8BK4Dgz3tYCTd0/Kx8mht++ZgR9g3GV8lWPnj/5btjJ3Y
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b125c32 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=_cjplTEOFRalOk0HfywA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: f0ke7U-lreAbhyq2yEp4dBD-H34MxC9h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfXyhOHk8n81kqJ
 cx4RXlgoXM+SIZs9QG/Tx+BalmlDd8UJQovb06jEPgBk5lb3ATOxin93ZK17A0ho+ywuHsjYD6L
 i7XZSOYc7yLJ9iMExAYKwffr60Uz2aMTTX36j7PDDHy57ZtWt8mpAKButJKio5Z2ulYBJnLKKkP
 FLyJxE6R8VKjUhNz+rjVDVa+mGkCTHPD2cRe81B/V5H1GnL414XStC2e7o2uHQXF5PJEvjzqGJL
 K8PX2rlp14rRLMOh7zxv+CVLOPqnm7zsEaGOBOcCxL/cqK+YJo4OqjjK2Dv5mDVv9alz8D1CqXp
 yQbqBGNTbWGQyD1WwrMDW4fy9/UOEqjFTiYha98VQ9Raomo2ELOCkz0nCiVeb0joREiWIoOw8lY
 JLfQfby4BBmbyXByXPgh3VchLWoRrpf28llqBX3ItIejBgtn7MtAO/PJGJh2pnfzqufj1kLTltP
 Pd0VcJ/geUA3BGwCPLg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfXx9gfOXMVxR4H
 VgPAq5Aif9yM3kUDZtQgteNGl+KPoIsgpyEC1973pFnsPQDh7mNrJGK5M8p02txBh5NmjtcYUBr
 c/ms0ukfzU+4HtcOxpmdcLqJXraprNY=
X-Proofpoint-GUID: f0ke7U-lreAbhyq2yEp4dBD-H34MxC9h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040025

Enable the Qualcomm eFuse Ethernet MAC address NVMEM layout driver for
arm64 builds.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21..f7355450f22e 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1728,6 +1728,7 @@ CONFIG_NVMEM_IMX_OCOTP=y
 CONFIG_NVMEM_IMX_OCOTP_ELE=m
 CONFIG_NVMEM_IMX_OCOTP_SCU=y
 CONFIG_NVMEM_LAYERSCAPE_SFP=m
+CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC=y
 CONFIG_NVMEM_MESON_EFUSE=m
 CONFIG_NVMEM_MTK_EFUSE=y
 CONFIG_NVMEM_QCOM_QFPROM=y

-- 
2.34.1

