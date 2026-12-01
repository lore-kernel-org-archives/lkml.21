Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129558;
	b=2gifVFncgUEkkHty0KrbtMlWJCg3tyaU+/HK8kI1nMarBHmWZ8m0yRanfFAlnsvcD5sl
	 KL0GSCDk6/hUVDyAeK97KnJDxFXbkRHcO4Yvxad8XEPHxeO6X6XW4tJv3gYToHIGEWwxT
	 PLSNhYa7pFfi96IPOWShzFoiD5/zruZBOT5VcHejrJkzJ+p5nPh+lP0Hwt19ODhdz9DYL
	 c3m9ZCaXoixpY+ft2zKJaVH2r2Dd2M9CJx+Qm7uyAubG04+ImZ6AgLDByi6/5Ue06DMS7
	 ROefQVb4AN1+m2qaYT9VJM/iycanwH2sEc8WgABSNwQrQnFl++ehM6Eb0kLvbKSVhkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=;
	b=Fl+uwZTa2BREcyM2BF7S8rY2vm2kJFk3STttWyCVWmmihdiDzQQ54NfQ0Vmm3DKdZoqY
	 fjJy/qnWvGkkdJloGu/5N1huG0H9HeZtUxdpTEXwdRRL//VmLkeFbLRW32c06qDZxiIQG
	 nATqraCioDD4FWVJxIFlndGMhgblavt3WzzAiVHmpNfavdOPopKVcZHCdc1PDss0fCqkh
	 KcjLqYl3Mlqfrvs9y2eFCKzjDM2dVvu81bRFLaoVGT5/DEAyvSxHvUJA6Cg4A5cChnGe/
	 75y7LpExUo1s7c976lrkfrFfYXi7SFisZcOdGKB6BadMjee03Lmy8R80NYRlftjopmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzlcraqP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2BuEgkQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F62C606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F62C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzlcraqP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2BuEgkQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ7T03856881
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:52:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=; b=mzlcraqPhhrH/Wzw
	bhtkxVXUjnKvQLCt0TmLuB3huDdYhXftKy3KqnYc4N62K1rU5PmQthRsKqnZPuEl
	Qp+2i4Y4W4dlK7TXaY+76rqN4y+celRxLLKMs4AEHvfz5ZT26MFukbnv1ge0r7CV
	NAYg7yLaIppLU63eZsOSxgACGX0UbZOyXrhogx7SsSQcvFw9r+UchToNqTkGxOfO
	wDogWBeXBEOkAN+jmXzRGiRUPKEJHoscrX8HZxKkg8f6USuetqJZXCjGcze/F6Ua
	fFJsrSr2/qULYfuc1U/w134bYecTdCIxy6/moYfmi/SIFamZsFS/OsnBZKxFqVy1
	zalbZg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1561-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:52:37 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2cabc2086so394650137.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129556; x=1796734356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=;
        b=W2BuEgkQv0hALDxQZ2hz666710Y7F9InAmo2vOBkDpW1cXPVM7hBzoSo8vLZAfSZST
         T9GPttN6IBLI6SNyqXVoCaqWsJnH8tVFaA7qz3m/7JmmvtUoyUWIrviF8O9TbU4X/e68
         JBtMCW6gktVTJms3iypVESWAdCHThpN2Anb7ZfOu1K0yB/4+2BQ8TjGVAuyqcYFLC1xg
         Bj+je/V8bVKBcpHwFi9d5aTsqJ2QVGQqEqnsl58hqDPhD6SC37g+qpZj47SxwV0j10F6
         D72yEYkIoqI8TV8j5nupWFA5j13elyOA6tEhDdZ4iw/2Pbt9IY/Z174cpQQbNoBMhCOR
         Agrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129556; x=1796734356;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dh7NsCb+571A4Fnk0+4TlmgR18HGQMsLI9xbrfwOR34=;
        b=I01SsAKDEcJyGAncSE3gBls5ROBYGIyecF2U9oitNj1tzcHkM2fUZ2K7PYOV5A0KNc
         RtovG+aYhwDL/f5iIwD0kkmGuQKRuE+OTwC3aPvFe/QC4b+EV44FoJ7jGc5opOTZl+N7
         SxEJiSw9GmhZl1vQhPltM010xt8vC89EhzUYwdw8YMU/auu1mBwyHaiEsJUWH1p9V270
         e2uKo2KkVP20khxFdM2mUiI9ulaM8JML2WrxRqA8QPgwMryvIIETsmJkHtZoSv364n5G
         nX9XJ3jN/LNdEj2X2P8OY8zDJN8krPWNzkXDDs0K+8CAMfAfk8QzbpRDGe95/NR9HKcI
         LZgw==
X-Forwarded-Encrypted: i=1; AL+hErF5xq42wrG6ik/DRQO7YnXTPu7Lm4jCOQGaAvZwICNiZglZgLIuNm6jKUb9W5qZXgZmcE7N7r89iYxVHgk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nG7RL3LbTmANTu1dQhtMXXZMcKEjqmLFn67aiL97jZjPWhhZc
	pk7ePysICXGJJqc7R8UzUAY03nzY27T4wbc8ORtvgfEXtYhsbLJWw0iq++XROE4i8WgvNSVm4H1
	I0dl+AQg2BBJO5trOcLxM3HQ4g4R5z1AmTQSqgWLX3s4IO1Skwantt0GClZjel1rfbKM=
X-Gm-Gg: AZFdTZeLfo3+vOxghec0604UUbMQUkePGrEdYBQTSlA0fTtVi7LbT8+eaXaoCE8yhXA
	eEiixJfMU/u/PkWHGZ9j30nLkyrsenKytBmFVNVqqBjTcpGY5BCncBwCzYRIK5LdOlJyBcPZ1o4
	K1G64fx4Sfi1w472ttg3n/yVZvzNRvFQwjXT2NimsH3saU8mTIDbY5yRVIyv888fZZxtHojuZ5f
	SgVZxtguuvwFVW4uBgNqja+H5O77SfFwjhgcoIyrCGU9NnjyRoIP760LF79CvivJsEZqfJkf7Pp
	bJLmEFILibXhBoi2wf91SGIfVyYAssfCJ9GlBLfBOC/Uu2ezNU6r7IzTEs0zzKZUIAvC0e4cENz
	MNj2N/QTB6jTUjzoU+odwWweDaL4hcuHxBm/ql7jKWO5sOWP4YEscRHySeG/XtI/AtmtH3w==
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr35109503e0c.2.1796129556527;
        Tue, 01 Dec 2026 04:52:36 -0800 (PST)
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr35109486e0c.2.1796129556029;
        Tue, 01 Dec 2026 04:52:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea31e4sm1264669766b.39.2026.12.01.04.52.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:52:35 -0800 (PST)
Message-ID: <5a9f6516-fcfa-4dd0-a810-5bd0d31a20a5@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:52:33 +0100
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
Subject: Re: [PATCH 6/7] arm64: dts: qcom: glymur-asus-zenbook-a16: add
 DisplayPort audio DAI links
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-7-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-7-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: JyRi_BZ-tCYrjRd7QFYrxtAOTrkFesHF
X-Proofpoint-GUID: JyRi_BZ-tCYrjRd7QFYrxtAOTrkFesHF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX/WRpVXR8DFgP
 j5nFZJVSB0/sH+VcRbdc5Ouhj7hdjWjOQ7d+esTBLslRSTfxfiHmkQ48GKNlewSHcLrHYxfgEud
 WgtbTUGW3epEhsG+AhhsGl7hL37lSx/Pw/a4o/sgz4BxgQxcI8bStzOw6/JzIp5SXBn6go1YGiJ
 zl8/4FNcvW+cmcV6IwThXsdnA3kyV3EW2KouDSl4VkCCm5ql89TxBXpn2SWgHkfC8zCS36+NSuM
 JOPEqywGV8GAudlkTznG7KhCqXmBCgUVlPI3a25H3V6UOwmR/GWCwgG8R15s59cVM2pi52Kub6H
 PMYcvdcZVy6krXDL9F+wdsB1zd8OKWcsS9H/LtS3Gj2I2oTYPkPntN4R3PnGzuh6O45ZNBTf1yG
 ujNWhdoR4J0osd2w9L9C3UoidKh9EDUVuyFVhcmixk0u/DnvAdw3DeUQkm2SzwzCvDBw1ujnPNw
 dJF1poUU+GDa3hvkmug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXxwSU9lSiPlAL
 Jx/siCsD7tE5UM5LJL0EDUkpeGJ2HdW6Vz7Bx/Dqvgq7nm2D1bR69OMnbSbeceGRDkN7WTbLjEP
 nOrSd4uc4uiO1oqoBXHB0AJ1YvcChbg=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec315 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=aKY4WPG4Hn56_u6L_AsA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Enable DisplayPort0/1/2 playback DAIs on the ASUS Zenbook A16.  All
> three DP controllers are already enabled on this board.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  .../qcom/glymur-asus-zenbook-a16-ux3607oa.dts | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> index ca035f10dc6c..70efda9ba2b2 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> +++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
> @@ -343,6 +343,54 @@ platform {
>  				sound-dai = <&q6apm>;
>  			};
>  		};
> +
> +		displayport-0-dai-link {

Please keep the entries sorted

Konrad
