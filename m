Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209781;
	b=w3NX5XRQ7UAEvRgxg+E5UrfO43TIkna3OJ00gO6phCEx8qz/9sQERZSRkJwODxXRU6F7
	 tS5QU/39fpowdRKhYJj1cgBiO7bDT+MQKXgkdMI1agM5GqUmU0t4wkiz2AhKTXJqOyxhz
	 +cBTqhBpUwQ2gqKZ2ebLsCVofRMKZZZPYhSlmtsHSfXgYnEwW1GsLW1VPmtH//vxQVyTF
	 67iZ6/CFMUhw0mSZxrudXrMDCgVNE2ImCEhjrCjH3AHrtr5LlHYOyvHiFD7wWrf85GlWA
	 4Vlse0RAPeKYT7i94Ui9A9HPQ/7U8mkpCQVIhSyur3N5s7yoDW7hZ5xyMGlKKw6BbHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209781;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TTSqAIlDeQ9nS5CDmJ5WoGJ0tVx9+R1LpWGxYu/S5CM=;
	b=QWJ/stzHhuKnx5pqB4H9ecK14t3+YVIZlqhRwLtz2/qJXOWLfE/9cbEU8gpZ12INJsN/
	 +IK48Ae5+PbEixTw6tt+Ozph5KstgwBScXYv69eyg5k7eWaIEmcEapYk8Re5BoELKw8dD
	 sOjDBFCfDMc8mV46rrJbLd90f4d0EllhiNvS/0yO0s0EwsElzm4d0/Ub15RpmypDFDRkU
	 Tbd7l+ifMKshoMwzX4IeA9Sfv8XgNs/DaZNr6/KPrwLKftCSr2AR5ZdxeuALryWEJqKGN
	 qXCR6R0x9KSotVDBVJzJyi826Ijc8WVznzirxWl464zloWMcBD3jIlBl2Va3k0jq2XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYTRC8fl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=anOJ2dml;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA4B606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA4B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYTRC8fl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=anOJ2dml
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5B2M2144150
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:09:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TTSqAIlDeQ9nS5CDmJ5WoGJ0tVx9+R1LpWGxYu/S5CM=; b=BYTRC8flkP0nm/Wr
	NjKYd+E7zrfq7UJgCC7Tf4NeJUO0yUYlH07zHSmL3sMG5fxtXM45kgygHUCJIzgO
	on9IWwsdIaYy9sZmZ9TNQNRIoZmeKSUooUD/udtsE3KWKX3RXRdeYJNfYxMI60lh
	4RvpyMKlKWKTMkNQ2RSXv/LxUmxI49+XcB8h+xgEd9m/lLfnzVNfhC8wjXrkJTmH
	7dAsQydrRbR1XHQkoNUAWlLfSVqmB6nh4K+bYW7yWztFw715s2yNCez9AayWuMZr
	8JiV96cPQmVhfOCtUnIr+WUdZ9kLb8hQ3lWLymX1pJUv3O6lPsL7RbDAg4di89KK
	NQOV5g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56g0he-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:09:39 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b0a13ae043so13960725a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209779; x=1796814579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TTSqAIlDeQ9nS5CDmJ5WoGJ0tVx9+R1LpWGxYu/S5CM=;
        b=anOJ2dmlyPw/HBhxkdZ9TObhGdqkODx2ecjsWu53QOh95NgXjSn/iqLwSVO2hZ/DYZ
         M1s57ZaUmtttxht3AyAcW4xmJmX8xY+Rp5JVQ4EmSYY1LFL1RF4mtUGxlsvjekphNJPe
         f2vtbsKhboXMTYKfJGY8hAze/isiNwYStqFWFfblVvwAOK+R8dKKzEd70wxgBnO+UrG1
         a68ZyYRz4QfFXiXy9bokQHj6yEXVqfNz/Nrd/OJB3TOtXqSsGWGsFTOfqlm7R8EkdEBX
         +Fal4cMePGY2I2LOIwtT1UN2UT91OIk+YgVzRPLGVdGsBXB6zUpNtB8uk4gIwcORDMBW
         /Zvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209779; x=1796814579;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TTSqAIlDeQ9nS5CDmJ5WoGJ0tVx9+R1LpWGxYu/S5CM=;
        b=F+J/A5u08fK0JvEpSvjEqRBr6XED6AqAkSx+qOlMEp71YYY1DR4NSvBXgBFWOCr3l/
         zUCGYRusEvQ/80CtZXT8FK1iM919mKPcn4uyw052iMdxEhWT54vrq9EGhpeq7NEDPUT5
         ZDX0q4ycV0Ecci+mwYBAE33y1toBfu7B6zpCQmkmHfmTcYKaPPtUdzYQD30/PfiI5eTf
         HW8GbJsoNUuAz9qmP642VxomjNIcwOJdOlGrjFaEphK5U/wW1aWq2W5TJmF9PgB3pN9C
         K7jVJH+kHBGaW1MYlbeLbW/yPbwf744Z+DKxi4YUneag6oBiaV86qLP/7zGCiSqQPWCm
         McnA==
X-Gm-Message-State: APuU4Z+QEjUbUV1jrHNeinV15Ts+IcqlsPtUfaDsloyDCLCbJBMgq5LO
	kGHoajabkCOSvTIYqKZ9Sp6SpjXEEa/qG+ZQ1ZKlW+IwZG101JW9XReXSymlqrmHJqk5dM2ewN3
	ye+dmzJjG1T4QEwJ/3fqCRW0HZYTn6O6LhSt5H2tagJCU9kTQo6+v0HumL0UUKa6KNGA=
X-Gm-Gg: AZFdTZfMYcdpesCFuEE8DqwCJds140MqV+ZiNZ9Ng+0RtNdhIVoMyo6Kvq5mAw5DDFD
	MSTPLuoIf3A4CCeOZlHlJ8ESuvVLkTVy1DKBbLwWF9L2Wt0ZXkJDmn18TKuhgosn2PVr2poUsw9
	RNCcnKzCnZZERhRAu4oiwelHPFnIBi6oOf6JniV9SAQVAVKSdvtGdzF3eHAwL7ZeKLm6VteIp8N
	eOOp63ypU8yUPnoPFOeRZ1tZzMBLbRPxQgesgT4Zx/zAO+KtD5xUym6V6A/REwFCoT2v8zSwhth
	ca8m6XwbeU4X2QJcn1Ero4jaHeD0nd8rnUR8koEATojjSJeSTeBFfIcx3KQGruNXASdhKHDkRel
	9kNoZR6EsOYfZYCgA5MSBCezO6I0kCpv69nFfPWXAFYAAukgoS9iMc7ux0kPfp87PRzb1KaH5fM
	XB5IuG3+UXRzQub7E7eVt3dfVxdP1G3eXUndVN9FqTb/h/
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id 98e67ed59e1d1-3b41c7e0d55mr36939558a91.6.1796209778811;
        Wed, 02 Dec 2026 03:09:38 -0800 (PST)
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id 98e67ed59e1d1-3b41c7e0d55mr36939536a91.6.1796209778366;
        Wed, 02 Dec 2026 03:09:38 -0800 (PST)
Received: from ?IPV6:2403:6200:8872:d30d:549f:f7e8:96c0:3605? ([2403:6200:8872:d30d:549f:f7e8:96c0:3605])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4efb59622sm18981031a91.4.2026.12.02.03.09.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:09:37 -0800 (PST)
Message-ID: <cb6212b0-e2fa-4cbf-a487-77a6f3826722@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:09:32 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: eliza-evk: Add DSI2HDMI bridge and HDMI
 output
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
References: <20261201081953.140894-2-krzysztof.kozlowski@oss.qualcomm.com>
 <de6d5c02-7bfe-4e87-8ab6-5354272e4148@oss.qualcomm.com>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <de6d5c02-7bfe-4e87-8ab6-5354272e4148@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MyBTYWx0ZWRfX3QtiRpusXB9j
 Xz7kiQbnbh3MhNehEN3VyGxD5xKfJw1kK/pFYPlVe9cZ8+SWDi8em/aC/o6YiUCnUflT0cX5dp3
 cyyECH10iJ8mZNI0mQhl7em4MH2dUsibHOOmKqLwh5NDcjD0KwC6tSnW3sE1HLjuDNnB8Vizff8
 Qth4wwG2bYCJpWA+R54Lam3BULtNvApDkcKvA5wTtAKsuEwAHgiqHOsh3F/3DNn4CYBFGKc+WY5
 A9EiQYbkPL4yBJ+8VyzH/dpjfKDy1wJbNC/Jq6jIxmJKE22g0u/IXCt4R77ku5ptin7gSXmpfDH
 6qX1NBukNina/A6wiLIYL3mUKP/kcKo+xWNhGTkc0kwv50zVt4U1WmSBS24PGoIdB2DT2BiSwO3
 PnbwwevEvCdYS3zhObfA4CqLOhCAHpzDCLUQenW0XlrzZ74f3tYwTDrlOiaxvc2IoUtZjcJXuI0
 JGPN2sY2tB+Lqzcofzg==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b0ffc73 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Mom_v4Tc7fsMEQkI6EgA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: -Li8OWR1UYlpaOShg-JEBajmab0wotZ6
X-Proofpoint-ORIG-GUID: -Li8OWR1UYlpaOShg-JEBajmab0wotZ6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MyBTYWx0ZWRfXwaL+EFY8vM1N
 c9dcIHtEmGtC+I3Son9JSdVnpPlB3ml7xJ8dZ1dAWgdpEFcKTLwIGZS2jNxo6EN5tRXxVHMJQ23
 E9aqQ62wdZ+Iw8/1Fj/nhDRVgmQrLJc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020043

On 01/12/2026 14:33, Konrad Dybcio wrote:
> On 12/1/26 9:19 AM, Krzysztof Kozlowski wrote:
>> Add the DSI2HDMI bridge and HDMI output for Eliza EVK board. Note that
>> DSI2HDMI is an hat, which could be missing in some setups, and it also
>> requires matching TZ firmware (meta) configuring the GENIQUP8 to I2C
>> mode.
> 
> Should this be a mezzanine dtbo?

Honestly, don't know. The board has addons, so in-theory yes, but in
practice I could not find any documentation showing some choices of
different variants.

I propose to have it as in DTS till the first need of mezzanine appears.

> 
>> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>>
>> ---
> 
> [...]
> 
> 
>> +	hdmi-0-connector {
> 
> Is there more than one?

Yes, there is native HDMI, which I sent some time ago as RFC. I will
respin it, but I hope to get some confirmation of testing platform first.

> 
> [...]
> 
>> +&mdss_dsi0_phy {
>> +	vdds-supply = <&vreg_l2b>;
>> +
>> +	status = "okay";
>> +};
>> +
>> +
>>  &lpass_vamacro {
> 
> Stray \n

ack

> 
> 
>>  	pinctrl-0 = <&dmic01_default>, <&dmic23_default>,
>>  		    <&dmic45_default>, <&dmic67_default>;
>> @@ -323,6 +409,21 @@ right_spkr: speaker@0,1 {
>>  };
>>  
>>  &tlmm {
>> +	lt9611_default: lt9611-state {
>> +		irq-pins {
>> +			pins = "gpio13";
>> +			function = "gpio";
>> +			bias-disable;
>> +		};
>> +
>> +		rst-pins {
>> +			pins = "gpio16";
>> +			function = "gpio";
>> +
>> +			output-high;
> 
> Stray \n above, but I'd rather you drop output-high since it's probably
> unnecessary anyway

ack

> 
> 
>> +		};
>> +	};
>> +
>>  	sd_cd: sd-cd-state {
>>  		pins = "gpio58";
>>  		function = "gpio";
>> @@ -342,6 +443,32 @@ spkr_2_sd_n_active: spkr-2-sd-n-active-state {
>>  		drive-strength = <16>;
>>  		bias-disable;
>>  	};
>> +
>> +	usb_dp_sw_active: usb-dp-sw-active-state {
>> +		pins = "gpio177", "gpio178";
>> +		function = "gpio";
>> +		drive-strength = <8>;
>> +		bias-disable;
>> +		output-high;
> 
> And likewise this this and the below hardcoded outputs
> 
> Konrad


Best regards,
Krzysztof
