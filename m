Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856168;
	b=ucdH2bJWZauDVf1m2R/+dx4JUoScAHDeqXy4B3ZShDD2ob32Ybndog5BuzmZS2kJQxXT
	 IYtMh6nLyUkE7yKeaXWvA2c5I7L9hyO7iDdh1ZyyH4G9uNFUZPOphMpig26D9irkAUOUK
	 YL7Oh4zk1TNnym51SLEnbaNHJht1Bpft0uXLKsoRs7IlDPBJZ3iEfKko4K0w+cjn7TqxG
	 q95oNKFYXHL95CdPVT442wV1HiqRjtAJVfK8Yo11YZEkBEaHVTydMc7A0SDAYEcDimKmv
	 r+LtPQYuafxCK41ZmXyULOcOV4BHE6SdfYNIwhpbdAeMBwb8o/hHSyLNV9W3uLrWxbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
	b=kTTgzQBbEFBKPXm9xvwT2NR8dcqQGvk8MxTA0eVccpN/IxYrNoez5AEopDjFU9uXxcyK
	 CKGA+ZgSY4rhEqjCm6DWvPMgAfGONHMi2qGsDVFTNc7FqvUJMd5qR3u7kL1S0ejuOWncj
	 DL7FW8uQTGJurCqRBkDL3KQJpyc5SgtRtFYJz3Nu9+9fiJMQ/po8pgX95H3ksyaiPC/eM
	 e/zSsjT13+tE0VWjtUfR92fYmtdxBFAYPIsj6xJK8tdt35QevrYUA+1w+uJIKYD9hGIwk
	 sbw3WJmsRIiHGIkWC5EBg861kCw0H4g0FmtiS6I5SrbQcIDu/q5SBf7PDaysM9NuQpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncr31r5a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BgiXVKTs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22297606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22297606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncr31r5a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BgiXVKTs
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBhtAm435778
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=; b=ncr31r5aHr9GJDcd
	tePof219fmyyKfZl+S2IoeppNDYszEvFmr4sR+DQUl23D6DQ8LWSBzsCpdiedkqs
	r+421mRypjUmMAASU6OEvGJq5ZQ73y0lVisB6i/Ji1fA4uSVyGZGPF+KP/LEwi9u
	w5ojYXV6klFmPojfddxkkhUgkuWkhm/1u+6yFNcgzHrdXnqV414mnbLwZyUTp7jI
	onS51LWkDIvQzMwQDJB6uehvoTSaw4HFBP4f2croOAP14JJV7BAr2eLaZhPieqAC
	H0nwlScRB3oSz0zCLyT5rkMMeEAE2XSp6raQcA4v262RIyieP9igtqBg5BzSWubc
	sZoZAA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge84g7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:29:26 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd741db23cso119880137.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856166; x=1798460966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
        b=BgiXVKTsEt/6QCxo2mgLFVgjhsEDpu1K713RZsSpr3s2/DhhRw8zITjA/JUTWPuEYg
         Hqz8GR/NwhfnrG57IwsrHS+wxZ5VUyaQIHc+V6dCn0iFbAegEFPSSlBMSBCx8itADrIG
         RSY9xW7yN8GJFt41CBxunPLxxM2Muwk+RAJ4lwOmbndDDzs3motWMRRJoYtN9rYxK9Jh
         /rX1BqbC/99lRlBC3p5SueJmePa+SeeSPVG6IZ05rwKGIEV/K0zqA1n5z3S2UwYiU5t0
         2oJI5m67J+VERP31iv8sWn8vqzV+3kY7zTAK1I/RfiboW7z33BmQ8/F/Csjop4ZyaEka
         9Keg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856166; x=1798460966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
        b=PBSm3xXSE+/h1r4VYcGDmnXEHrs+Dw4tBIHOewC9bd++7qN4/GyQs4KsbtDdrdg4uU
         KeOht/xlOv+epiiNoXdCXXdEzNbr0EVqUb6fD3Y8jq5Tz4DHJsqtJJZP9kxl+ST7GdFQ
         LMhdLrnSpftOwzzXtq+ZZ6T7dFwJa9wdPr8Ao36BBakIi5Z0NlfDjqLvidg/Q48AjxgE
         X15J0l9J/BjpALz4PK1qw0cvpRaahCcMGYfg+2r/9or/DLX7T52tUO9ShV8yRzPU8CaW
         was0Ergd2pPBBHQjdSMUg0fpd2wbq0UleT/t3uxrAMgbfXatfGCYx2uxJiiZ4FEL/6SE
         U3Pw==
X-Forwarded-Encrypted: i=1; AL+hErE6cm1Er5gyOXBW5f0KtSIXGklkHIIBn/WhM+VX1s9ZiG67BSikS+/sIYkescE+q89gW00GxeOREYiPRoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE1dZQbyblRU+ujMXgurK0vR844RdCN1B2FO8BvpxHGL6iZ+o9
	+pd7/M5/UhO/+M3EZqbPwn3D3F2cW5/gpzkyi0n5w4sBvgQDqgKRK+esXXCuYKMbqKUdP0i02Xg
	h4GifMOS6m0RB1n1V/tvzMY4g/Ha5hZqrJSDqCeNF8Od1QUqmHAOGP+4LYVpNl7VtQoI=
X-Gm-Gg: AZFdTZdtj1PAo1GqWd+0D/dGrsqmYyGKH4gvO9W9ieSeuA3Joiecfok3Zh0xq3JJSiP
	FNqrtMTTHixdVHFhe9fDDKjcnUeVIs8L9fDLWehdRk/tTqewn6QHTwsv1/+o/2RilrXiHdFQxvE
	RUgAJUzOaarTfSJv6D88P7YHL9HvHOaRf+s9qnHu8Qcn3iSjchxtMtZSCFqkjibW/emVcgz4Xgw
	wkxwyIc3J5/1g9yk65dPRoExoaulgdN2BLa2Cu9gtP9JGgotXtfsDLyvuR7R1sXXJKnuswkpVMP
	C882Odjd6aQ6780U4Pfobpkz8dpv0KagHor3Mbd2XKgI+QkJmPgA69cp5zSU/GzJqHHJOCXDw0y
	UjCzzZMMEFN9fh9kG43t5GafLDyvkI6hEJ3fNmPc7nLu1uSUwBPyc+NP35YsjaXvcMnpmfFvndT
	Pbyg3LIw==
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr1880581137.0.1797856166196;
        Mon, 21 Dec 2026 04:29:26 -0800 (PST)
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr1880558137.0.1797856165741;
        Mon, 21 Dec 2026 04:29:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca76bsm166756366b.19.2026.12.21.04.29.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:29:24 -0800 (PST)
Message-ID: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:29:21 +0100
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
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: Luca Weiss <luca.weiss@fairphone.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: eRCYXv3cnmLQE6TOGnjZ-XIIvwPA6Sqs
X-Proofpoint-GUID: eRCYXv3cnmLQE6TOGnjZ-XIIvwPA6Sqs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX6l6AraOYh1BW
 Qg8k2elVLNliaZg9v5tDB8iRKQOZ/rLiWKeXABAYbHPxfK8J2wdcRRl/HwolkHbR5MtlWwCEXw0
 mbk49gKoZ9GBSxmdlIpvu0fQZnJdm4dfpXekNXGGUCf6kWfPSIs6tDPM/Me+51YuRunvvwG73En
 cC7KmYmwDRNsNqFHkX98jXzPsS0UW+AFrH/7MPj1c1O08dH8bsUhZJ5sT9yc25wIP6YICKZpAu8
 U5+ItNPG2+FGg3DsYmfiN61HCHpXBbPsRqEqMHKKp0i77nbHyVCESe0V5q8TGb53MSQxFInf6iu
 5FiT0rnli8la4EEPBlU/i+0YNm0qTkjodpdLellT56MgwE09sswYd8D5NOik5LdrmrHDe+LSLle
 ucVPSnm+N+VT0gdOh8LvolTFGlXQgfzM5TrZ9cyWM+WlhK9URvscL+EXFbw3W2sELALKoew1fDw
 Gd340h4dpIpk/gObZ6Q==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b291ba7 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=6H0WHjuAAAAA:8 a=PxcQtNsWjO9aFy6V7pUA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX/HBtutDOG8Dv
 K0OVKTLhXyuLJAy69L8cKjMIJZ6fcnHi2wLLsiQxA8A3NmkjId7SsYRnFN4gEBtYBIltPaH5IAy
 6sQLL1OhQ/36Eu4UzeJdAisEZrU5dwI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/18/26 5:39 PM, Luca Weiss wrote:
> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
> function 2).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> index 565752af2204..b846af3f5ec3 100644
> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>  			status = "disabled";
>  		};
>  
> +		pmk8350_clkdiv1: clock-controller@5e00 {
> +			compatible = "qcom,spmi-clkdiv";
> +			reg = <0x5e00>;
> +			#clock-cells = <1>;
> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
> +			clock-names = "xo";

I think we can skip the -names here in bindings

> +			qcom,num-clkdivs = <1>;

This should be a hardware fact (# of instances of this block)

Konrad
