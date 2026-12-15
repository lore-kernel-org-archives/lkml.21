Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307536;
	b=IBQe9XG2+RZDmhT6Sy+ctwsL61eMha5qIvTGZdQrf240NDIY/8j8X4Qbatbq1M1rhW1a
	 S3LyxJF5Kuf8vO35VeY7Pc9xBXpB5NiRo4HQpDRCU1VMls1jMF9NmD9D4yMenNhg7R+d6
	 qrX00qY8g8ubU5DIJLL0Ppn/TzWaZNY5VsqunC94BTVDL1//RhqLPYPaYSmHbXba4kPZJ
	 NyOyj4Dr6habY5MlGlpAFbjRsd6jt30M8kianjlWRZrcG13232pkrpQN7EkIL6Bu0A9wd
	 06GG3LQPHvI//7lAiTO6x0E54WtPeksjzjfq8leC4kojwrv0BaQ+3V3EdRu4Zgt8Ihw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307536;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KSka9gfzloziQHj1EfSCJ3lCK5cFrQoHMYrco72lTv8=;
	b=DPooVJubNxkq8IU4qkisq9xFqD4ZG2wc0ZdF0R8bTVjIUfwS1o6th7LQ7UDszR+ICHGf
	 C0mQ7+4m/s9dnXuICGt3oxcYVwvFrfEu750vXqUEik6akEvyGmu46VIhrX8+Ax1zLjJQv
	 Fn49qakO2lNPFrl+us4+7tJjGagytWN2xT1oqxj7eubTd1f2sdZf4vK7DhpqBcQH/OgvY
	 zswWQmf282SZNPz7iDNin6izAhE3SYJoMJZMWmAGoYhME53gz/MjaYvxqo/5NxkAUw4T2
	 1TxOrTKi9nEi1bAo0zAyxTgTfF/zwFBcDPW1duu5fiqBdpdPFmSw1TdbPqonNmD986A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pa5Z1IxD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kbrEJJmU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D47606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D47606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pa5Z1IxD;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kbrEJJmU
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GTA03215821
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:05:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KSka9gfzloziQHj1EfSCJ3lCK5cFrQoHMYr
	co72lTv8=; b=Pa5Z1IxDbA9evDSqi23DCqRMPUw68AtmLKY+HUifKazOEpRIltB
	GpD+fdxqIt1HWVG1ubLBmTSVNKk5p6TkFKtpCpnc7B2cFQNXrDUITxhpBEsdW1iv
	bTSvXQSayq1TmhIeHOqeIsXiLaefEgdwmMkSwayjwVK7hyl4R7iZF3oKvSluickw
	pDNeZh6BEWWUTqOUWkmVG1wTouoGACbQCSZr7XvHKbpalxRrCHzWnEIarKPaGaQD
	gUeZdYZoWmHIrlQS1/zWNtNPdsrT0YPypJOUL0fRV26/sVShODlYl6Q2yB+7HIvE
	oEq5YC8N96psJi1S9QYvC9exNOqg904qYGg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gs8kr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:05:34 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c78aa0dbso342994eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797307534; x=1797912334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KSka9gfzloziQHj1EfSCJ3lCK5cFrQoHMYrco72lTv8=;
        b=kbrEJJmUdUwU5NIzHLhGAI/kJjZ0lqYnRrTcTjPbwVYdearAUm5/QFGrpLupP6D4gA
         6ZJGpEhICgafm6+Oh5tu/rwyuLn/sP1WhcW39HKSD4qvdTz7/VUMqiejZ+tBIyOGGq8s
         3CjbAy/8qJP5rPw9Fg2bIF3rqtIcsLQ6x/5oaKuSX+O3U2xdG6qwJ8tKbF3SjVWf6VDl
         LoBwhImtFrR06lxJukljPgS7Rt+BYoE/KWrJuZxQie9s9X5EgKVy2LE1kNDK7BSDobpO
         2QWN+iJShbD/Y1stkq791Q4+eRgN9cw5sVGq7GoQqrpbBkFST+8PgDzHrls5htR/GJnO
         xzhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307534; x=1797912334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSka9gfzloziQHj1EfSCJ3lCK5cFrQoHMYrco72lTv8=;
        b=webqJw8+/4ffSGtaw+WphfYWLEyWFwd2lZBn1Dsak8bUjWFaLWqc8L3QfcJtEdqBVm
         9AcHCyeZl78EFR1ACGcc/MMDkTW2ipvgRC9ailpejErB4UZCJ1f3AwgUqOpHsg1TSPH8
         xL85Ll3lVOnU6cJDZ8SMMzJfe3SOTRYdx4Lv7eZw3SjVaKyRhSNltuXyo07SYz/v1T8i
         qEmhasMkJquN+hwSKMMTOB+3m0+G+3AatjqdejtoxFuQzRiqh7KM4ZNGjLzkV9VbNfQr
         r18yCZP76xTTV/kEIZlTXA4rCenFYnfHexX9sWKkg0JtSBnma5rcRrFb+H5u4EE0ep0h
         4Kjg==
X-Forwarded-Encrypted: i=1; AL+hErGdVN2IVQJxIs2Q77sKMZleLvy7DFyE3Zh7oEnQTWOqsMvnDbzb6iFWpN7dPD98JkLLU9HO4VWRE70+ZdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxyW2ddkmcBH/3F5fpSdFuNYkjRGlX0gHBF40v1YYhsitZmOH2
	I0julpY4BpSxug1TCsnBlEKXI9fHhpOoCs1BIKeEHZzcL+Nnr7omq9g0zue1i8L120uwn4vG9RE
	Y1hfkrwIyIQ/X6Cc0QjCkbTj7nJC+Zej+hpUgmts/zF0dMDVZX1ce0lOkUrE1IKKrMlE=
X-Gm-Gg: AZFdTZdZ+Y93SaRaCB2tlI8fp2mvOILhJ+z73KycPJbj50fPAp43uXOK/zffsObuPnr
	mG7d1HgHdlhY4aSPN+dbP5H4Rk3PtLUPpnbFYjj2aIbKvUpaPF7tbiesQlVc6JE1vuMhLXEZ9Zx
	XrIngIhHY4d/WzXsx+1r/RNcR+VMSIS7tSCptRqE3NAAO05pYWPBoH3+DOTx8JcnXLd2aswHiNc
	oBXqpzVcBuaUgA2LDCBqflgLB+yfgj/L64pBAUP1qoqB2vhC5oIL7yURj/gTvdtXv7otlGLmD9d
	rMozTATnjUMmTN9I8ssmqLJbr5yzkQ/WpVEIMjeOM+abyIHSYFw01QAeESFxx3DnsmJMCLvYH2L
	aLO/R2g7ck5iMa1pbZyM9ErMWLBQd6agp46Bc29D1jlRLYLPrEn9ZF6XeyFSdM54UbzcFht97bQ
	l4+eC4woVoF4ruOYfUNN4PqCan1vq+2AwZ1ptif4jqoUw=
X-Received: by 2002:a05:7301:9c95:b0:386:a3fe:44de with SMTP id 5a478bee46e88-389fc963a0bmr8760192eec.28.1797307534014;
        Mon, 14 Dec 2026 20:05:34 -0800 (PST)
X-Received: by 2002:a05:7301:9c95:b0:386:a3fe:44de with SMTP id 5a478bee46e88-389fc963a0bmr8760158eec.28.1797307533411;
        Mon, 14 Dec 2026 20:05:33 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm1588710eec.20.2026.12.14.20.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:33 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] arm64: defconfig: Enable Intel I225/I226 Ethernet driver
Date: Tue, 15 Dec 2026 12:05:26 +0800
Message-ID: <20261215040526.176846-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxNSBTYWx0ZWRfXyBCf3ooAj8qt
 T7mk4P08GeNffGQyHxum7ADG/qnPdc8U8qE9lbEFUyVmLZ/qHQpmNXHMrZ84lwuPI4v/pw0W4Lx
 TJLEHZjBnEGQMHd6c17SSjlqeK0sMS4=
X-Proofpoint-ORIG-GUID: kUslrlXUDELvhozM-az6cjMJI0gVjlYT
X-Proofpoint-GUID: kUslrlXUDELvhozM-az6cjMJI0gVjlYT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxNSBTYWx0ZWRfX8ZKDwf9/vbm0
 EHPj0fDC2ZZYATLrgscj+qOooUTCAWql+kK/jM/SjuRLrfgoz81e4nKFkU1/2guGjJHXEiwMd/h
 645H73Tn56YgNsotT/y8keKKoLTVf99VA6EHTOnJhwhuEKLlsdS6vQepLBUryDgHLuZInPXkKyw
 JwvIFAfr9MNahPAX2B6BquXEuazqrk2o6NQbRAVckhMzgyAeU243DdLhrn/X3CdMtvz3S6ofvqf
 WP1yDFVFO66DIq2e4DP9pCMiARuXa2x8Iww/fQpZpao+VD6aCrgIPYtIxL3SCz1TICtbotq6RBr
 FK8AU0qgb44vXhAjJ/fnxSqvpGL20o0bZLzBiOMUCW6sZxfb/+xJ+kv6cDIgAci3fCYr99CVqxT
 D/k7AZwp3WQGz7S0yRz3/awgSSlAa2e09c7fFxNUYDu2f6FcFXM9FbE0fhTm6tG1yehtDA4WaHk
 cQrfX5KBu1z1XEpTVlQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20bc8e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=TKyGCkN3Lb8AbB-rrlwA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150015

The Qualcomm Nord RRD board has four Intel I226-IT Ethernet controllers
sitting behind an ASMedia ASM2806I PCIe switch. Enable the igc driver
as a module to support them.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..60df8b03b41b 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -405,6 +405,7 @@ CONFIG_E1000=m
 CONFIG_E1000E=m
 CONFIG_IGB=m
 CONFIG_IGBVF=m
+CONFIG_IGC=m
 # CONFIG_NET_VENDOR_ADI is not set
 # CONFIG_NET_VENDOR_LITEX is not set
 CONFIG_MVNETA=m
-- 
2.43.0

