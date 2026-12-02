Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222569;
	b=dIgJKCGfi9yRnr3DGZdIrjAEr9E5R7+RzfdWAhri0BIeLSeqp5VjIn4Pl1+TFbZMRFCx
	 363GACytyrMTzEzkqKFuI/GKgYD+nmrZC6XaAdomEvRNMNAVPELzVAO4U0hPX448PrKMF
	 78cTU1n5cnt6MPRAauPu7uf/k5PvWt1ghzUiT2lXIsrCk45WkV68AB9oEuoq5zF2IZNWe
	 enKoJUBSts0ox2Ef6410KELIxZ43URKU4WxC60sAov7AO2yU80XR/BkTV2Z4fm8bLhY1g
	 MEmjPCrvPYCOhceCx8+a2k8V+ybMi8jGoTUAfqQZPBBbLzImHWAJlE3Y/FMWa+ZOHMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yrhTuSN9L0ikJneYCmvFXKHaqgEdal4U/VlX61pTLDE=;
	b=at0qJT4DY3iuGLKFyBiR2kRVNwvGG6XxMCmy/Jq+No2b+5790WEdsZqmTcyQM2mOtMKA
	 jlNZKnApFeFHCup6mVa1CYhLr6udUcxbfcsHPimYSBwV0XGwWtsiL0mB+F7ev/i7r3q+2
	 3jbsBlHG6OURa3yiZKGP+ifS/WPWAfFoaL4ii91vYUptBSdXrYF+jH1DnSCn1EQ0JkO+x
	 08A/UZEOfwG+l4227BAGuDG00IgSF9AeGclPmo+6wY+IfdWgR26fpRV2hZgfYerCK3LUr
	 CDs9f33tLBXappRvZF+tvGdfluJRJqeOeb/AWJwtbueFTsCnTYt+11jr+bUxRKr8Gtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TZFtzOeM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWqzrWGw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCDB606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCDB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TZFtzOeM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWqzrWGw
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQMrE418688
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 14:42:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yrhTuSN9L0ikJneYCmvFXKHaqgEdal4U/VlX61pTLDE=; b=TZFtzOeMlTcTrySt
	bvnfZlUxQR9Nyo9MFND45ipx7hz0IEz8lJcC8pUkapQlXgXMIaSQpvPU4LnvNdoR
	Wn1prDCWiVNP6+GVftJd4uO5Lwbqo8EEBwm27FchTBKNCt5qA+p6/EO4WPVygrAZ
	oGFJn5cQwc09mwIu03tMjZ8VH36qP/vIN2gP+FguUYjCmRuuOC0kh3YCC0nk4tLX
	oN9hrhuFNuSPz67JYPFjE48sXJvgL2kXMBJKyvJW9EO7VhmQMbxrUPXWCo2JXgMh
	mAUenLU6t+MPAJI/BTsuMvGFmb67hYWU4ujZbRINPKNd4PzymeWM1wC7p2QSACeC
	NWaoRw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a0ugf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:42:47 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5edfa7703ffso726418e0c.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222567; x=1796827367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yrhTuSN9L0ikJneYCmvFXKHaqgEdal4U/VlX61pTLDE=;
        b=WWqzrWGwc8EYcS9frgdM4N6ujurNpSzZLspmVRdvNyASrbFvIZNlwzmko1aa7wwTVK
         lgtjRcVea2dHeVrmy2ks6L5qiV+yrRttL0W1VD1SnUsSUUunxrb9KtDXrAh+FkdrdFYj
         rszEaRDOq3fhrfJTRFaHnNIKxSqDwqB3k9q95fNd/yAg+3Plqwfz5ifru9XSQZi0OoJG
         zfdb3CWwBnPdX9eN1IsDauRqScCQuVJjKtncmiwCTr+s58Y5CP7CV0MaE72baX4TW9rE
         DM5EEjOUaZrSxA9862F/uYV4y/2L4JYIV5QZeTplT1+93dzKKx3qq+CoMY4s/lmTkUH5
         Hkrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222567; x=1796827367;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yrhTuSN9L0ikJneYCmvFXKHaqgEdal4U/VlX61pTLDE=;
        b=HbV16Y0zBjOKutjLVFWlKMTIvwdsFC9hkWa5NN60FJaCtJn4izjoGxDKlazpQkxGId
         4SwwAPRWJvNk47GOVSdvgRnO+w3D2r3OergiM77zubg1FEvbOv8VZXV7ArQNsrtoIwDB
         wCwtTciy3Xkx5eIz6+uJl+NcjqqnX8MfNgB2unxPDeFA2FiFwT/ZZAjjiMGzoGwjp6kK
         EkCB7J0XGyzFyfBilb7dDM1YP8SOOcclU4L3m+j1zoJCH7Dx1/q+jLNjELQBxUJgoQeN
         6EXOAS7OW69wbuqkvCyDBzZPD+gqSfy8TWiaa59VBnruMvg2JAAe7lJzVoRohO71wuUc
         M7TQ==
X-Forwarded-Encrypted: i=1; AL+hErFJTdtDzTG4YXHR4lW5H3fpXGKwZSCp9aEwSxshOAXghzXEax2J6nog92NX7GqdCZ2My+Yl61zf854VfOA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gXKG3M1GxWVYOEkt5T6dbgKsbV12emtS/UpZTTOF4Bcojo0Xk
	Qg9rwPLkIKOkbBQRwdCsY/fy7sZ/Y6jLnbnzuZ2jSQEHCmpVKoeLumaWI9qxHgzMTkFCYGCxM9/
	Qh5nTl7RKoLnkcqnMFTWtf7ZVuJhufiT1hPIxjdIZ6eltUBK4Z0USpVp047uU9/hLH6U=
X-Gm-Gg: AZFdTZegL8jgZCZFbVJIMVR17zZIyoLyk9xiy7m0JzpJqr8KH65SdpAcxM2mIzktpqR
	qtKgGtr3dIw9kYBlPIwUVRe0CxMImNpt73dRCHAZCExy1Ps9xF9xERAwQV9tpW2aM+P7H51cyqB
	ZAVGjUTDnIQ989zsBpOVUsfC7C9XPqMMAZ+8hLB52HSqLhubvJB/WumJtpnYgZiuEPRkxNXJcbq
	S+/7sZXNBLeAUZpWMEcfb6wCZ6qF5zaxYuZKde4QbLFqyqn/W2DqBUiEBHNvVav+eXhJn1941t0
	xriJiUxEYTRfg6NWjy5WjfcUASC4nmt1W8wpbcWRNbvhXbpc3iZwi9TXf5d2iCDAodM+bLd787E
	aGKqjDREeG7BL5vhzT9d6xh6AP7b7ZIa+HgkAkEJh0J9JKT+jn+qPa37lHy8m3ub+3dDXqQ==
X-Received: by 2002:a05:6122:501b:20b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f0098fbad8mr505781e0c.1.1796222566794;
        Wed, 02 Dec 2026 06:42:46 -0800 (PST)
X-Received: by 2002:a05:6122:501b:20b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f0098fbad8mr505751e0c.1.1796222566208;
        Wed, 02 Dec 2026 06:42:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010bcsm1406617366b.1.2026.12.02.06.42.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:42:45 -0800 (PST)
Message-ID: <70090f74-bf3e-472d-9dfc-031d0feabe99@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:42:43 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] arm64: dts: qcom: Introduce Seca SoC
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: uY5eupijG7xk41D_XBZlpAP-Gv26vzrI
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b102e67 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=y6ohNTB4ITQ3M9P_CM0A:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX1Yf08LewNfmB
 Pdgp/64n+IbA3owAVSj7cR5Y9C+4B30k8AIGWPKY9OugvxP5scnNbMFqjgan821p7OWmexfWDQP
 bejj1JRZ136jVWX1G03ZKU+facTKra5DqSQxPiCrxLSS8g/Bm/Q1wD/xvdJPJr9esBDGEXzsyRd
 4uFhOCRoKzNwI+sg+gzHkFobexAaZAmUm2BBrJlCbHBKbPlMwXSw6oE6CSG3s8zlSvSwDM8z7rw
 Orc5Q9Jq0XAeuIdh152cmd+uX4rW3gOplvJgab4GS5umPDo/TcnVRjEZe9iFjNXVsr+jIZU4zMK
 PjqJUwhV7vNx6V4cd4+QbxcLuBnFQN7XjHjj8wV0cl9OsFLaqWOYswHgY2/0yq5DxBYovBG88ny
 ooPtHJ5dwJ3UnWCo5m1q/9DxTJDEqwgKylNj7ZgQpGmeef7JoYqQ0Fr6wqNYbwDPA2KjpG76HiR
 q7OV7y8u5LwcJqqNWNQ==
X-Proofpoint-GUID: uY5eupijG7xk41D_XBZlpAP-Gv26vzrI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXwOpKVQKcqjqZ
 JMHBdaYz0R3pE4ztJmuWN88IududZ3mHXHAQA0y227UAGBtgEEYSXuBeRO9+ucQ9SUXicRGfTIY
 ZQz4vlp/lOeXfoZO+bzMxqT3yMWFRn4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

On 11/24/26 11:55 AM, Yadu M G wrote:
> Add base device tree include (seca.dtsi) for the Qualcomm Seca
> automotive SoC describing the core hardware components:
> 
>  - 12 Oryon (qcom,oryon-1-5) cores in two clusters, with PSCI-based
>    power management and CPU/cluster idle states
>  - ARM GICv3 interrupt controller with ITS, and PDC
>  - TLMM GPIO/pinctrl controller
>  - 6 TSENS thermal sensors with thermal zones
>  - 3 APPS SMMU-500 instances and a PCIe SMMUv3
>  - 4 QUPv3 GENI SE QUP blocks
>  - IPCC and CPUCP mailboxes
>  - PDP SCMI channel and mailbox for CPU performance scaling
>  - UFS host controller
>  - Watchdog, TRNG and TCSR mutex
>  - Reserved memory, SMEM, CMD-DB and firmware SCM
>  - PSCI, PMU and architected timers
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---


> +	memory@80000000 {
> +		device_type = "memory";
> +		reg = <0x0 0x80000000 0x0 0x80000000>;

We shouldn't be hardcoding a size here

Konrad
