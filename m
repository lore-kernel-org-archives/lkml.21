Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205671;
	b=TiBOWIaiMAYRkneJ/JKIvNvcr35pke4FWT5kf56Epgxd5wt9bcS7ids+rBAp1LrZrgD6
	 lo3FB7Z3ZwIsS1bfPRpVvY0I+WB4s3oRKfefkqsVgWn8ZrXR+U8359lGdmvFRpXK8MNQs
	 xQfkm4ZWKf3P/Ip1kcxqMkldoVJWxb5EJVFQeEcv1cUMkTWGpHDDvxJTH/04bmM5Lvmio
	 9vsX+y3n+61aSFVjjuPM9urQC9G7x6hYP6+8Urj/MWWg3EIco5pvEUO+Au1sWEjMTDxsB
	 4wBbVobFu9P763Zazs2iNrHLd/n07/ixpI1SnFoj4nOk4OBtoDPbeu9Sg4f3IbRM3rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XvelRABI2BvT2f1ph6pb1a6jTW1hL1w4CWfyNmAaEsw=;
	b=3L6jIZbiHQRul4naH65CsBJGTPInA+n8BUV8X4jmV2Uti27OO+cbt6I3qAbMicEFZQ8k
	 9qNdhvE25q7z9K6Mxxg8+4nksMUcFKju94N10ZM2QNNKtGzJLsbSI7Ezs22vQZ3Ccbqnq
	 wXxCUAY13Glx6IUrarOg1vUiqn1tSgkEI+QmkrUJZgP/lKitGvo3cb9McQB2UO5cg3MkI
	 NHzHlsfYdmmzYf8rCq8krevfIbPmrb7+zBwolJLc5qDA5938NFlZTThrchUt+52yAcblC
	 fyHjshji5fbMGk33Ypn+YNmG0jV6u2IpaKyBCMP8vsGhyOKldy74eEywjt1GyQnJQ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FrSKayJU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ibHFJwE5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B188606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B188606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FrSKayJU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ibHFJwE5
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8Hn3684751
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:01:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XvelRABI2BvT2f1ph6pb1a6jTW1hL1w4CWfyNmAaEsw=; b=FrSKayJUZDp3dPlU
	Z0YYekx8LxewOJfzRLWxyMHt6wwxbd4HqgFj2BhCo5MvLpjNV9OoQ7M8+251HX5H
	rZ1wvKJTw82fiE89c0allZrJLsRvlm+ngCqyZ8cMw9KZKD9c9Reh0TRrXF+45siR
	RSNyajtnNHD4FrJjq6hadMGNXsiXycmFetkWsBaA6oBFqK6CAzS76ZeMBlLN4p7G
	Zdk3zzM8WrmbHVvI5a2gWjBjrW1iPD+ZkxEGS0tiOxrCX0+6qhBVkKgwjLsMiZhX
	TU0iTqEN1SUpbc3b8p5m/2BgnttfWhGE8h3vgEnj5b/XCREqMQaeciVs1AcCTpkM
	fZSIOQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1b0ab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:01:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94964828890so134209085a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205668; x=1796810468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XvelRABI2BvT2f1ph6pb1a6jTW1hL1w4CWfyNmAaEsw=;
        b=ibHFJwE5f4w4mlMfkB97yfPaRJ7+yAP4pwttokOIUS3OIlmu0bf1HvXvRsxdc6vJq9
         0UdzJlBRlerv+0j55ExrxbTiwSFgGsJa+BY8U5sdBDDL6leecSeBJkmYcAmt90njCR9Z
         PVTdVsj2mK4oRL+hc9s9YbnlL6MRmhJaIObzi5sHXAA+b4u8DJrom8C3N4T0zcFMxzf+
         arbxhssrSpaSfw+GZvLZc18AlhUQe0EKUvvT+qGbmwWSQPIJ6MqiuUIiHymZ/VD1UxsO
         rdhquLx4ZpIXT54DRFQ1njd/5PK8UnffutMZHA/nVMxg/ylzRMfsfa8bIX2MnV7/s2IR
         Ze/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205668; x=1796810468;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XvelRABI2BvT2f1ph6pb1a6jTW1hL1w4CWfyNmAaEsw=;
        b=h3o1hAFJbMGI6PmSc32v0n3OFmfCwLr5rNhJMVYH4ZJ5nMC21soS9v+p4X7xTzToLy
         yfV1/IQnQSbh97M67Sa1wm8ke+aLq/13rNE6ekzcju4Py5CG0fsjDeXq49t5/mc7x2S4
         n+mS0BIwUUTp68C1wuG6IwiSUoBCP1STzIV+Ym8ITfMMuIwqfLBqQgtIDhAtGywBVRek
         HUluWGKjDQU2uabKSHDXvbAAZ8lxIL2OeCN2FUym7BFpbdUbno3sAvpd8gYiUUvcRYy4
         T1VqjIoxwMax51XEz5fxFIRnjUQkB/840AWVrIn5UlrhQ/LkKn1emDa3ifqsYng6bZkR
         sYPw==
X-Forwarded-Encrypted: i=1; AL+hErE5ieKS8m5xW52xT51RXOnADbs3GXJDW/m581GccTOH9OlvaRcGpzJJqkZgyLknrHFnp/EWOhAGxn947po=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mVBc7OL4GNG5sUL+6UI0A5jKhCMnazVmi6WD3c78PawW7Dvjv
	R93fTUZGAbh5PGAjXDKM6Wiyhnx3wQ/fnNyeJmF6X7YI4pOflXsct7W26lM8oq2MBenywVjP9Fz
	eeWiHR92EQ/pS6OiB3Yuv+FLUBb0bYYECOG4rupLebauxVpJnabdRDlMkIjuWtEVuPQ8=
X-Gm-Gg: AZFdTZc7LN3DJeqhReAj3FzaSbHGZHjAt/dJ3wVsGyL2JTibGNCTos76nSl69lUp7pG
	ln3krvPiRSGOucw86bA7JyIq8FR9kWuifGXNfBTiK+ynp7LGAsz1qsLrpOZMSqZp50V+WorivbG
	j1K0T+IG8zJ0j17XWpqzl169r+O8dUVl3vY4/HFyBF3JHx1E+/0N/U/C/omEBcqSnpSo5MGUQ2u
	jXPYOspLF95WkTObPKza9R4GVgcYjAHNCjDURTgCdiLSUAdrLUoc5L11GaAP2ranGFPVkuwhDMr
	4OUhI/yOc6w77Vco6a23cpFCaU148DDAgT+v4c/dWXyVwyMZDIl7UXu0AdbRnUeqvMS9zJwSCap
	yhw0bVWvFo5N9Yl0tKzkZrDNUA1TYUd0+otINgbF1D12V5e93HAy9vGjgL7RTDkyv3PmyTw==
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr853738285a.0.1796205667937;
        Wed, 02 Dec 2026 02:01:07 -0800 (PST)
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr853734085a.0.1796205667481;
        Wed, 02 Dec 2026 02:01:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm15613532a12.3.2026.12.02.02.01.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:01:06 -0800 (PST)
Message-ID: <c5fda292-b297-40a2-b601-565b18fd1cf1@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:01:03 +0100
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
 <20261201-hamoa_evk-v3-2-d3dba76b3267@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa_evk-v3-2-d3dba76b3267@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 9THBDxhuFKiaacpkMglwhANvQTFNnyDn
X-Proofpoint-ORIG-GUID: 9THBDxhuFKiaacpkMglwhANvQTFNnyDn
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fec64 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=LXIqEMSSS5GdpMzRHhgA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXyzPCmD5Mmbwz
 Gdi0MkuCLwP67NNmBbFxlCxnZDAfeNI5AZVkjZO7bk2vYsfqgcFQ1PSXtxJSYJm6USXJnVPzQV/
 28Zh0x6uEJyAL/lgjHWGnKegucIUI/aTMLacXS2asuB5L+BdE5foQ3wBLB08ePO8sUlXDg9ZlrT
 q0HYVMrfmKYJfNoLIdZ6E7suP47tJT6pB7p0VHgsGkynREayHG1C1ttw2A1wCu2EYAHheRZ2sTX
 m+TE0fnwOaRuZZolUIDPX5iV4Wg1GRJSzkrohILPIzjasCcgMy58oKzC7ifNrTFk9+fBWucz9Dp
 9ZSetKXQm4EYaFOoVFo4OYjLbGdAxFznRBODV5+16X8rtRzi5/Xw+wPIpLnH+nQp+ZtEOY21Zhk
 UOr9aBrRNZ0gVBP0ZTr0pfuAmH9scLKiCtg5kATXnNHndLunxgrsAy5ThMUgdRi0qkUUuc1VFiA
 QqTXi7s7ZDb2Ks3Osfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX5OV7ILq5dDhH
 iv2EGCcHW+FzIbkd2id7eIoxawqr2mpQynOxmD3tVz7v+XaUhowSABKW4RqbEjY4M0T+nV1odPH
 6shZj1bowccFbhW0EO4iAK8vr/4rwwg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

On 12/1/26 4:26 AM, Wenmeng Liu wrote:
> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
> pin state, and add the CAM1 MCLK and reset pin states, so that camera
> module overlays can reference them.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

[...]

> @@ -1249,6 +1264,29 @@ right_tweeter: speaker@0,1 {
>  };
>  
>  &tlmm {
> +	cam1_default: cam1-default-state {
> +		mclk-pins {
> +			pins = "gpio97";
> +			function = "cam_mclk";
> +			drive-strength = <16>;
> +			bias-disable;
> +		};

This definition belongs in the SoC DTSI, vide 

fd3850cde71f ("arm64: dts: qcom: talos: Add camera MCLK pinctrl")

And please keep the entries sorted by the pin idx

Konrad
