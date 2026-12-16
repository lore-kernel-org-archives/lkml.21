Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432235;
	b=xJ/KgYoxuiHFNoFBNmfYR6gphuA0n1TKppFfmABSlwt1oJcCP5Y7Sd04M9gD2k67VQIJ
	 vHeS9EBGdwYkE/EEzNnKaMD0hADW7OcNFwIO0aQYZMu9sD/IMjbI9N9BlSGOBKd0Nb4Ub
	 s/+IAqJKGXxcnDtqPoj1aW1DYbHY6puLZ3xG5A1c3ULH0MVQEowwtjR5we0DylqfSYFWP
	 GPRDM91S32o11kSQRBETgaf9tsh2OAVLkBHclvOUlN4geZsCwbzogcvQE2XB9e8RTIi/R
	 buHsbZL3iDC/zVrzreB74tPx0uiZJ0E6/IvyqjnlSTF/t2lTUmh3sq+L54WlcCvZXbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AiSlxPMexY3aK8wbLNeneWYdQ+yvUziZveDxvH5/Jfs=;
	b=yZHgEHHEGt8V/PEtmeizSt/TSDgtp/25OPX9aSGZ2GWB7bj6bD61EMFME8+uQhBHxoSv
	 uUPvCDH2BDYbZqbZJINrSVz+NKu8585M7n9cctjfLeyBHdG05df7aeF9Rgqey1hiN5hOC
	 HQUeYPMKK4yCEJg/J3d5GdN2QmbHugb09Q2HSXDeHs0T8GrPBcHXaJal5W5qhAJNoSsWU
	 dRDSvee3gLjJVeCdL9E8iL/vGlxJAvF9gSGW/3vAcvnKMEGpJ7JsRJGd0jyQXOhzFwCz0
	 8fPN3LRObnbNU/1dosQlN6lAWFsB0ku6d3x1WpbJPDcK0jwuSPTvp2LKm+biYtMcvbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UMoyH4tA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KWzYAd76;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E59F606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E59F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UMoyH4tA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KWzYAd76
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbe8A259670
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:43:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AiSlxPMexY3aK8wbLNeneWYdQ+yvUziZveDxvH5/Jfs=; b=UMoyH4tAC8DajK0y
	zDutlMyGP1V0F2CnYJdEh1Eb51dB+vZIor7FMnm81GhdyvOoRbWmWCOkGjxS/lpX
	xM7emHrL9dOLYPaxM1EfxsVQ1j1Spe/uUm4klykuSKLvbfYyd6aQQ0x9DglCaYIH
	gmlSvi7Jhq70fLy22uYhW8wHs4FGc9ud4rTtHnMEHErM6cPOrwh+aCbOMh18bNvG
	uWcCGJdcP+7z6TsU+ew/MDNqpEYl6ALHKrikIzPJ5lB5+e6Opz5cM1Fy3/DWZrF2
	9mI0wrPy904oWMCWx2TY1kRPwj3WWEtRW+MGFTZGx6SNqfm2hZsr4M49zyJxacnU
	WpiBcg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0h812-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:43:54 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so125246e0c.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797432233; x=1798037033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AiSlxPMexY3aK8wbLNeneWYdQ+yvUziZveDxvH5/Jfs=;
        b=KWzYAd768NnlDPHzUPjdRRTFU0HwC6Dtx6fajz9/aTq9Jj+GbRRRh+TfPeMD1Rcica
         PIfPIQzhSzWGYae+cI+wtpgY0Oy0cRAWXJYnUgM1+gk10x+2LqWpTCq6wToYy+bO9acD
         R7aX5YxMRPoX7WUNlEYw1Y0t3jFs+DVXMHHmJ8hgFPfhNhU6/kJtB2wzolN/6LjXAbWP
         Jm9yQ2BEAnZIJ3nyYXPQ8gZKYBlc/YwhZXA8QQ1xHIp/NOP2BnjboD/3AbeoXymHIdSn
         +XJRSogo7KKrvvXD1BDcWp8VZjtM+WBu8rSIaRCtHHtrR593QGholYow5YcxZ7x7m+v6
         Kr2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432233; x=1798037033;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AiSlxPMexY3aK8wbLNeneWYdQ+yvUziZveDxvH5/Jfs=;
        b=lwVaxEcTSLTX7l30qioOsUQWcW4ZeJC208pmgjQNmu3HO1sHJjNXg39EoZyA3ft8oO
         LHiLRMiwvP6ojLxTIZuFHTOcwEC+m7m7H3FT+bq2gdtxqwSQ9RiAMyaC6041BPxkt8mR
         3dIKaUsMDvI7xFw9jt2jPYTOaGBuXMy1ZDzk1xCT4uP4l02EQbUrFVIwyfr7/75Mh7ur
         xB3gHFkZtIGHIeMGbxWiomq37pnte8UVw8M7MPDrCR4dTDsUm2N6jUnEa2QEYBkVm7SF
         RN+nIkHoj0jBEi7H2i9Y1pxuhJ4WInEVT5TOUdLxUxQfmQRVxWhbwpkUh06krYxHYUJK
         wQRw==
X-Forwarded-Encrypted: i=1; AL+hErGJPYHpdBmsUJLcOXwHW3ylobwg4YzJFSdNcGRS9r0Kpuj37Yc5iTm+hq8ibYiC95R0kp+sRI+g3PnCf3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmVG4PsEI6dv4tDXR1wXw+KuwMkDV3biew61G7/QdZ6PxjTONz
	JV869RQzom+3HhCVPUS4Y9WeZcZisZBiPTDkOVN7lbI3uzknvJxf7eW4Poi4JCFerOSQIAEyhiX
	TjIEWR62BeWcUV+L22PDKZahBqyO+MHkgCd2TINZhwZT+rLeAESE1I+upN5k4d8HIs/I=
X-Gm-Gg: AZFdTZd8V7Mfk0iDcW2Xig+0uqb+UIXGBfWNyBbo18EIj8OBeL6bJfBimD09wsTp+V3
	d9tMhqSy2aTUh1FFEHnSYenvyHyKq9ok82tRisSns8ccJqnpybqIMGcLuC1QMy6ldhczlEXVrNB
	8vqHYanWEbAEYlExQiD40xJ4JEhIh3GyQAYVKPtPlHCqSxFmGBQKNDjosG399rSBppOqBMDvjVo
	hMYuq+QN4y8lhl3mAfhSLuRajuZz2cvI7dVWpOVsRQrPBShFbKYgSYFD/AkRO9ILI7e7Z4q71ax
	/nnqL2Zm0E+x2gCcKbhtbROmHyCb5Ew+WHnBupGt2/W3P/WJwPIAYLKREO+/OBgdNarqwcHVJwr
	NScWIKU0AFNeP16Un6YwqOBYzaX9bIbINQeN9PaIvXjjpGNpNI1Y3+P6UwjqdBNyYw5JjiWQi4c
	bH2gwmlA==
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1805167e0c.5.1797432233340;
        Wed, 16 Dec 2026 06:43:53 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1805161e0c.5.1797432232930;
        Wed, 16 Dec 2026 06:43:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90741sm86383466b.29.2026.12.16.06.43.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:43:52 -0800 (PST)
Message-ID: <b36e498a-2f2e-4add-8c8a-d8f0ad8bd55b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:43:50 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: Add OnePlus Pad 3
To: gollusciolorenzo@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-0-e905e28a1857@gmail.com>
 <20261207-arm64-dts-sm8750-oneplus-erhai-v2-2-e905e28a1857@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-2-e905e28a1857@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 3M1hFUii1T7Y76iN6u6bMOc8pAyQRJ_w
X-Proofpoint-GUID: 3M1hFUii1T7Y76iN6u6bMOc8pAyQRJ_w
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22a3aa cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=aND_8AOnDNulRheZ-esA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX79KdHpvDhiUb
 zNg9CpPp63lWPo3vjFm5gvUwsRVH82tDwTc5BsdZsxPAjEgOPaQ0CYnmu/76OofhjGMtb/I5BIa
 Uh8nFgvnrm815kp4atMtG/vxGjuIAXA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX+AGJTfe/7iGt
 OF0d1EeY5CIj1qMM6SUyJGfqoUJxqFeCB5FcSX2KdYvEqXe6Ui7qRBaavtgDlmIZzFAqaV6tdnl
 ztB9pul9Hd5VvsujU5oU+k5uXkoANEQA7WziUITYnc4iengmU8ApcJplkRK70e4dLF2HJsevN1F
 cdxec4x9CPxU5RFtnItCYhXaMFlK/GcHjm+JrKM8NI7CSrnmengtoGkoXXLTJ2nuTyVzpDLGP65
 RVbi9exy03h3fQ8656QiJZNCXzmLaHnihE5tui5ig4G20DAy8cYJzXLeqM/IZSDgD9XuO1hSX7t
 6Nzyp2xnUOPl94HCihIzIHWcQdX+sWj60p8avZmMjCMNeM0vweNwW7c7PJtMnzMw7kEkxKIQDJ0
 YCtzPBla3bSypsQtlOaGx0eHfpqgZbnKIpO9zGW8YZtCKRbzhkEA6dOnRg43AMD/mJE/GOmlDZq
 MaUOz6sNflnCN4EvuKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160058

On 12/7/26 12:07 AM, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> Add initial Devicetree support for the OnePlus Pad 3 (codename erhai),
> a tablet based on the Qualcomm Snapdragon 8 Elite (SM8750) SoC.

[...]

> +&tlmm {
> +	gpio-reserved-ranges = <36 4>, <74 1>;

Do we know what they correspond do? It's commongly NFC eSE, FP
scanner etc. If you do, please add a comment like the one in
glymur-crd.dtsi

Otherwise this looks good in general

Konrad
