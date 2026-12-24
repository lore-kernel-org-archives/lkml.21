Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121209;
	b=4qTDe6MJ2DAqvtLc9+6oqBGeTA4K3/xk59fgOnIGoypQuPj4SsTot/vy2Y7C5b/s91Tx
	 GL2Mx6QhTaQqy7Xz4fhtX8Zo6iHJUP1ZggpnkkikHoxGDz5nUX09M5l2eR6LijlKwwF3n
	 HIiYbO6ox6Z6I2fOCHwBqR1A2Vk+kzgchmpZucAWCRzYQOpWHm5rgfA5gcpm5FxrGdI85
	 gSrR8UDMfAEO1bpClBL1Nw5y6hypNS8iqAlAEQD3Mzlais+btmZoBLr1q5x2KIbdHjSVj
	 /8obDWNg7dIqauH49khdXett5k6AJvYSYsMwUMJhctxOLb5cC3j09sBpKQfrO2gWvSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gBIcyP72NX0TO9gfeyq4znkw2lxdVNf3PvCO7zQ8efM=;
	b=exQDJmBhmiIqYNg+FJZa4oPdpLX6ng3aZLSOyBmsDoG/aE4tNwUI8xPRkkV8CeGv90uf
	 apLW6wf6rGIYBl78isEY+JxeT4AnIgHfVMoLTLcDgc0S/c2gFVOWyYqGUR33S+rTyTSwJ
	 tbQBFAP1aTPrrVS1V1H07HyjlKIqN9NH+Gg4Giz5jB3wrRwhGT2AEGHDQMiWvHEmw2RTF
	 eLfGvb61yyl1JkxIn/phAUhcSpI+yRLGi/DZ82ENdHF7emVPhgJ7I9aO2fI9jSI+I8eVw
	 HIkpWRNYc0DFE5Fx6lhNAfFZ7XHaZpiYROgB3g0MdomIJdjKnMe8CM3c/hwN2xTHXpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4Fx2a5j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MG+Rt+no;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DD1606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8DD1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4Fx2a5j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MG+Rt+no
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3flK474947
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:06:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=gBIcyP72NX0TO9gfeyq4znkw
	2lxdVNf3PvCO7zQ8efM=; b=I4Fx2a5jz7toch5/XWgXRh7Ds+u9V3kUJYXo0l0c
	G473LTgPez1i5mN4AxLcMU0QgL8XbcBpFtUMYFvWCOZeh5eJI3JbrKINDI/A5u3o
	sIwYyTpJrop5KdFqymEAsNPvnLF3Gz3ZQpJkxlIK1nEmXxiWL7gMcAs0f9DD98bs
	LnLQqI50WG4KyIGFqYZH7iDI/aA4riGt1nwIAkDAHtV7KzkFfSbl5Hc7eUoA6qV8
	6mF3sW2tg/l64imzJNNZs4iF3rRh2XNz9wRqF4pDobmDcMlbWg/HroBaYyn5ndly
	HpI3I+Pf4QEm6/hg9ZMRusfXEBiJat+XGY8FUzbRQR7+6g==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1rnghfw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:06:48 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a3705f0a17so172079241.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121207; x=1798726007; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gBIcyP72NX0TO9gfeyq4znkw2lxdVNf3PvCO7zQ8efM=;
        b=MG+Rt+nou8e+JjI9SKeCc/UBieD3HIyWZKozpIeZJexAlYxuufEfRnkTFDKAB1zRVc
         01XPHoYzTlaVF6AIml68blfDyHBO4XQlni+CDvDS1HrfI9PsPgza7f9rMoklw6DCWUf0
         yZr085wu15q5MVx5AQ30gP94pUPSNS9OkKsll4OXtoP1yeF716zEhrvreAMr9fdI3C0k
         WMxqmEZHWhL4HUr4lDaem9pP4gMmoYOLk4m5ho6o1rJVxEeDookNHhJEThKBAN4Leop5
         oLRF0GHQeuyjFKjL+fWPspwq7H9spPbT2WjQpcI/DMnq4A/iWUJkBo4nGblDBq4igN+R
         2q4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121207; x=1798726007;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBIcyP72NX0TO9gfeyq4znkw2lxdVNf3PvCO7zQ8efM=;
        b=ZCcyMmTf8GATV36uZ8FM9zp0idV/V2hghYaF6ipip6m+0sSBJ+KC7Pfc4/ODvxoLpd
         7n+6p2mkCiUqyBBLPSxOtV1JsWASEhg2UZxykqesUdwwENJ/JU1u2vKlzaprp8JOfbfa
         bCO+5qZ4dpt0osaR8uHECxXas+zGQH0NLKr2DTdNvI6oSr1RDHaM8ksOxSUAkSg/Jc/L
         qHhP3+jI0S8ilXaQZOyeD1SWdNvcbqCipoE41WfT7A4xphKaK2MSUPtX/+gM4aEbdOkj
         +bp8Ocl3vXtkpfcagmk2M+6vJf1LpA85hZ62vQT977Y9XRYJ5qHc024hbs3MzDF/AmxP
         wTSg==
X-Forwarded-Encrypted: i=1; AL+hErFjactzmJZXTxyppIKkM6uUV3/dEJptWqkcEeD7YvDmRnOqXWpPQQCJYeVSvFHIeRei3JItTsle1GLh2+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTzid8TbKoRp0nE4OMcsduFgFn/dWQUdHBqnTRcuqPI/MDRjyI
	Ih2ugez9LNhnb526k5IkhjhquiEpkRt7QgB7ulA3ruuB+bqZOdHV3caRxa7hGZImZWf7rjYAblF
	8C/MwNqrJ9CpAK36Jn7ybJm1o/I4G9QHtrRh1iyGos28BLojSckbpUSZ3SIGYu5HrdPE=
X-Gm-Gg: AZFdTZeWu1RoY2QkCWcL3F0l5bBlmvcNjRgJRDxZRCRG5eSlLdRNEF81Weq52E5dXYI
	DK4uoRcFzDikuv1mxVMSGmMV8meHgTslsnK3WwfS9ksS/jKq8p5W02S4S4c5juDvBFPYmyhvbzD
	VyZt1lluCZByAevb77Gy51a1k7xSqP4lrl22FwYE8XWftYHoFk1zuCdMimlWKGDYKCDdGq0zlal
	BOvRdqK+eWO7x60fGdFdfrKmGjxswnFh7MzfC5hlQIq2ZUMo1saQ7C6skTTOaQmL/36u47pJ7hF
	L6aIeE7StZrwFcSr8DCS3gfDQiZkk5m/Hk3JOjPyUO4SNLFDqA0oRb9ZQ+4GGXhhsf2VaFR/bHV
	w3prCQUwoBGK2aYVo4RcAO993qbvxFLTDST/ICO3wOTt8syxHW75eRoHGwql7OfCECSl+hkLsfu
	/2
X-Received: by 2002:a05:6102:3711:b0:7db:320c:8f1a with SMTP id ada2fe7eead31-7ddc0063e4emr3045744137.34.1798121206782;
        Thu, 24 Dec 2026 06:06:46 -0800 (PST)
X-Received: by 2002:a05:6102:3711:b0:7db:320c:8f1a with SMTP id ada2fe7eead31-7ddc0063e4emr3045682137.34.1798121206115;
        Thu, 24 Dec 2026 06:06:46 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm357421235e9.12.2026.12.24.06.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:06:45 -0800 (PST)
Date: Thu, 24 Dec 2026 16:06:43 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 8/9] arm64: dts: qcom: eliza: Add HDMI display with
 HDMI PHY
Message-ID: <jkfpgse4vdjt6d7h7fd4r6spfube4o5jctxwcl5ogqovp4njnl@gp6xw7qj53mn>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-8-cc003c7f5175@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-8-cc003c7f5175@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX665N267lniVd
 20kXV+6RcqGkZmYAE8FIR57RWoMPcgtRxTVP17DNRconpDqXspq/yvYZKHAYMTuWsy6rr1gC1qP
 6/F+b8EplyMfDvxovmaVW/FzZwPko3uDK3lDtwdXOfPVyB4Zbf/pGN/up3lhahMsA0vNDaObN5l
 HWbWOKtC4d4nUM2F17+nhSVqXmt6BJgr/B9ekAj63E38aO8+WSolEHx+LyBIfJ4oxYWrK67sH+O
 gYMwJgrY/FLvZ6UhHGYUItbBTAF3yekstzQH6IfkCBkK8+fNEUjFOosH7rGJxqrrvELvVFIzm2p
 quRaJvOq1Ix8Wrr2rhrts1qMPU2SZPbzpQvXz8dZUP9ft26XrIIFBFCcR8TjhbBPcQGKOT8E7jm
 Mw4ck1JLrQThBMYVYlMeNj9Dm8Ehzlmt71lWvRVRKR3ACpXRMNk0MiccFW45I545lRptvD7ifQV
 JVPvmM9SH/Kut1YF6HA==
X-Proofpoint-GUID: utYKFN3fLAn87FsdVR-jDIkWaKNf4man
X-Proofpoint-ORIG-GUID: utYKFN3fLAn87FsdVR-jDIkWaKNf4man
X-Authority-Analysis: v=2.4 cv=FPiOVOos c=1 sm=1 tr=0 ts=6b2d26f8 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=UqJ42D1saUgdTbx3S3sA:9 a=CjuIK1q_8ugA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX5OjJZjvYSLIS
 tjBu4fucDIOsWkDAboqOKecjSw8j+JbAEE64PrIVf0kn/O3ZBqL3ukmqMGUGu0srG2DyUX65JwK
 EF37tMsVDuBxVuHW6ehoeWQI1HBfUDI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 lowpriorityscore=0 phishscore=0 suspectscore=0 impostorscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240056

On 26-12-21 15:03:33, Krzysztof Kozlowski wrote:
> Add device nodes for HDMI (similar to previous one in MSM8998) and HDMI
> PHY (new Synopsys-based block).
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/eliza.dtsi | 99 ++++++++++++++++++++++++++++++++++++-
>  1 file changed, 97 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
> index 4a125ef386c0..7e3687fb6a14 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi

[...]

> @@ -3486,7 +3581,7 @@ dispcc: clock-controller@af00000 {
>  				 <0>,
>  				 <0>, /* dp3 */
>  				 <0>,
> -				 <0>; /* HDMI phy */
> +				 <&mdss_hdmi_phy>; /* HDMI phy */

You can drop the comment here. It is rather useless.

The rest looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
