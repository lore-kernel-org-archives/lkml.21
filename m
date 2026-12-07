Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644711;
	b=bCd9F6qZoHYZW9bJxNTFP+e7TZLEzId/CldCh8W3WdlsrO0AZCeIfiDnsA3SXujQ7dBg
	 FOCWy4zDf+/p6aIRI9O4skWMZRE6E133FXTiKoA6X9paUmmLgX+X6KY4XE/EKgWe7OCpc
	 bh4aD7yCRtu7OMpSd7wCmb39wO1lp05N2sbg5rcNwHcjBDNbfhOPzKIEtyab7H1jj1w+i
	 yh+4Jk0d4tOKbRnYAKtN5QkVhpdQPoFbm/vYSDx67Fp98Dg8FN5NOTz2n2vkBHdvIbh7H
	 PIoP/eD5BuuS+vK929G7fLsbgBK3KMwNDNGSCJMVkSJD8sG/817zLxt10q8hQ8m3Urg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CItouOWh+qOMemCoF5jripb9r2oAsqaY3s1+b0QiaOg=;
	b=gUROHc4ep3Y0p8ENGHoKBgsyiWySLWCezRnVsOI9obezOEVQ5KY1AVlcgY6bE+ytdPjP
	 wgvTv+Dp0pNb6xLoOw1K1p7gkJ2umhVI00oXRS4Qc/fNKh2dPmRqryJrNI3IkDfQ8amDo
	 DEXgexeM8w5jyFQyh4EfQh/o8B4qjdgbUyGhBlR3NtjwYsEXV3+cbFn2r0rMzemc7bX/1
	 JbRlEhJn9Azf0NLaI+NeIVgH70S9MEiq/rBQuPOkw8QW6QDsOoLdyXgDxyWfo/3UrDW0g
	 Rof01g2IJX1aQP4pJhI5RsDpKtKvspV5OsvCIQZ16bdovyjAKoQDIcPGIzxUbDu0h0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SUIaB54U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kH6Y3/YQ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27033606C641
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27033606C641
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SUIaB54U;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kH6Y3/YQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7B7qVg3530191
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 11:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CItouOWh+qOMemCoF5jripb9r2oAsqaY3s1+b0QiaOg=; b=SUIaB54Uf6YBZ8GM
	Fdaf0eN+Quc9H+7I3fln3oiDot9CU9J0aQnpZgQXL8UhV0uWwDmwzxQx/XYi+4jP
	tysvYgOk4l7QoL50RAePr7TseR49fhT+s5BOV0CfRgeIxvIdivO9AHyHed/lOv7L
	/O4MBKRlIivhVarTigCU5VUUBqJHdcc8WvDt1gZqpDJfC7X+ocqhCooVaq/4lwjs
	FoEhc4oQoMlA9muHE2ikTgbjzBybVr/h7N4+8ILbv841HCahpCvr6/zl/pQoGlTy
	dyvzrFBEQrdW3zyZwNQIAUya90gpFEXZg3P7amzye+Sx44fsHz4XRAnU07feaZ8y
	IzNp7A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh062a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:58:29 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d3ad11f50so6062991cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796644709; x=1797249509; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CItouOWh+qOMemCoF5jripb9r2oAsqaY3s1+b0QiaOg=;
        b=kH6Y3/YQg4X+GAJdbVYVPd2KR4YoKJX+V+Ljd+msx7Vt8XLKK2G4Feio9HxqSgfQ9X
         2RSqo3ijSvcTcgrYnh7P8IkvygBNu1kBcVKR2+qsghcS/LgBYzmtPMRbC765NQjLhLnl
         jkuYa6mPFuYE34pgwUsklyT+q3fyOg/FMnLZ930YjvckrIGTBXgsO1B2VW/FjwWfWwKX
         Q3poGAeQm0yI3lwRZXp+JfmDOo0DvpFOLVqNHmDwYGFG40jgKT/o85nYQgjDuFr82gHg
         F8nyyUysn7k2njbKRcovVa4bc2j1Ca0HEY8pLIWUUS5hlZs6/uZ/XZneHjVXRJ+ai/bI
         LmfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644709; x=1797249509;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CItouOWh+qOMemCoF5jripb9r2oAsqaY3s1+b0QiaOg=;
        b=E8AsOhOzI+2uFsFJon4ieDg+ZFe/DrTN+xXo3Ys3RXaPmqJVUGbrt3mN4H8g1t6PCb
         dEmrPNQipTx/GZ8jlHx/hus1alrI9QrbR9KoievhlrAfBIBUfKzWcBMn4ZZv/H21t6dd
         GBMHXDM4it5v3u0kcHLp6ZQKu8uu3nPe0KF22FRkvIzipwccqart/pku14Atbths0SuW
         2NTUCWgS9wpQ6/HxwWHG1xqMoOVrYs6hicqFOGyTt68IYCMYZAMYEoVDg4Jxp0abQv//
         jh5aSHNLePtOBohyPnq1V+B3DzZ0RJ6sJiEtObj+FWDP49C3oahXMdITUcYbM6xFOXoA
         nP7g==
X-Forwarded-Encrypted: i=1; AL+hErGB4DcXdAS57jzjkAnleXQXY6vjBwqSoNjHLFyupqtxIVQZGKG3txc4gFJa3S2UZySOD6UMZ8jTUOjS4Lk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+bcjOsrdOVcx+iEWRdp2x3zjUdgsWBCDGDWTFCOWxn/Y5KRjI
	W1P6DtG+d+hgFZVRKZmVsuYskn31cp02ZaZD5CxaAVU/UlRTHKVmjRTnqtkpdtz3EeOHf8XKeyd
	Vs92L3GLa2HwtQJ8ujJBEityCgLfYjkYPcC/OGMIApcVLiJKuqH8qyZDSfxQOd92sVl8=
X-Gm-Gg: AZFdTZd67aQ7CtyQPur0fiQmefsQCa2IR9KvphFDTxNgT3miMj8vCTDOdgEnfN3rIOa
	41SBeMDYwE79Nnska93qgg4e/EQNBIXmcJkuGJlVXa8//pM5RvqzHeoc9UpxInG3PqRXVtAu7i4
	T03rva2vvq9PrbjP4DflIpWrwiLSNuYOeTM5XrtILTsHWkCDhdCCJZvGVnKOe319Iwkb36M+NNv
	a7FuhblW0idwf6sAp+FO0bI/X6huV2nQf0MCTWaUXS/JcxeQub/QenWX1PWa+4qb2Umff3G4z+8
	volMZWkmOZA1IGawny7JqVN0Rl2oZ9MLswI+VZ1iK26XTcCQ4zd6JYGjylyBMgq8H992VG45n7Y
	E5S5kvWp3XgHRB3zcqDWLWr6pEWmqCWQASWrdCJM9CnshfYDqTHNmZ+M+EIKYxDU6geE6gg==
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr121214971cf.0.1796644709302;
        Mon, 07 Dec 2026 03:58:29 -0800 (PST)
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr121214701cf.0.1796644708834;
        Mon, 07 Dec 2026 03:58:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe4570sm3101565a12.20.2026.12.07.03.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:58:27 -0800 (PST)
Message-ID: <3bd9d837-8648-4b0a-be11-9e5e36327e7e@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:58:23 +0100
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
Subject: Re: [PATCH v6 0/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
To: Jeff Roach <jeff.roach0@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261203192550.1426401-1-jeff.roach0@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203192550.1426401-1-jeff.roach0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: lrJiAGkdguzUBEtQP9I6hkKChs-Pwy91
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX5342yINv16PS
 0yYvlUAiU1fHmOR7oVtfFXhheMqGPt7fNrOkfO0+Xg5XW2jQuE9LJ25VjGfeyUMM+qGCDaSZbWx
 iaiJK+dTsgll8R0trx892RFrmzyKZmQ=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b169f65 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=IppSGYRw90OrKKQOemgA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfXxaQksTxB5bbM
 xID7LE8IInqgWjv1MDpAwp6n2bwoXPz4nlnmIx/DWRNoNgkMU7RnbwfG+87JCiWGkIFj9YjRy0W
 5xwVhHdjHEHv3b0d1quBZAGbFobFAkgoTvsHLr2TneNTylSENhQbMacHKSgK5C53l4VVYMQlvGJ
 rdPFox45YFRVJfkfJqJ1B9s5YsuZofqfcss4ZP042GSjMnPu7LBd62Ozk070VW6y4+PrCMmodYR
 B5QrqO+G0ZdXqhkJrOuTww8pLmPPk6CSX/LqQL2LcNz93D+Rbm8En98EcLXXR6gAhiVfYaB48UN
 mqrVhH5hcrW7ieozZiGDvXUcN927uM6iTwmiRZOX9aWBV15+CzPGbzZ47piFS6e7+t2iI4kaOWe
 g8S/gT65GKp/Pfy+8Bsmeo3C8HgtNhoHA/34suMWQnfo/27bZe/GLgYh463mULwZStAw3cT4EnR
 fTXWJt88Fi0X0NXhZAQ==
X-Proofpoint-ORIG-GUID: lrJiAGkdguzUBEtQP9I6hkKChs-Pwy91
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070037

On 12/3/26 8:25 PM, Jeff Roach wrote:
> This adds a device tree for the HP OmniBook X 16-cp1 (board 8F46), a 16"
> laptop with the 12-core Snapdragon X2 Elite (Mahua).
> 
> Tested with Ubuntu's 7.3-based linux-qcom-x1e
> kernel. Everything listed in patch 2 works there, including suspend
> (s2idle).
> 
> Notes:
> - DisplayPort at HBR2 needs "phy: qualcomm: qmp-combo: update DP PHY PLL
>   programming on Glymur" v6 [1] (tested with v5). Without it the stream
>   runs at half rate and the monitor shows no picture. With it, about 1 in
>   4 plug-ins still gives no picture; replugging fixes it.
> - The GPU is enabled as in mahua.dtsi. Tested with the msm driver
>   patch from "drm/msm: Mahua GPU support" [2].
> - Audio needs a topology and UCM config for the "HP-OmniBook-X16" model,
>   which are not upstream yet. The headphone jack (SDCA) is not described.
> 
> This series was written with the help of an AI coding assistant
> (Claude): the device tree started from glymur-hp-elitebook-x-g2q.dts and
> the laptop's ACPI tables. I went through the regulators against the
> ACPI power votes for v3. I reviewed it and tested it on the laptop.
> 
> Earlier bring-up report: [3]
> 
> Changes in v6:
> - Drop the data-lanes override and the mode-switch/orientation-switch
>   deletes from usb_2_qmpphy, plain status = "okay" is enough. Tested:
>   USB-A still runs at 5 Gbps, also after replug and suspend (Konrad)
> - Keep dr_mode = "host" on &usb_2, nothing sets a USB role on the USB-A
>   port (not tested without it)

Could you please test it given the line above you mentioned you have
a way to do so?

Konrad
