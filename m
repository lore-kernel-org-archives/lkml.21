Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030446;
	b=bGZvJe7slxw6rE2JvEH58RkFihg26wBzDOMcdAKw1bpwbqdWJ0X3nte/89m3jHAUPD1y
	 Qr3FM3wFgusjrwLNx+LEm3fCkvnaFMLY56d0MxgHvotQeDcohaH8VbU5g+3gyucWZchPu
	 /C2V9m3X2muXihS4WZRVz1YsuAUbS53Fx5j0WgdHeRHI+t4ryuLY7yZG5bZ5wPERaEnSK
	 /HCfEMIJz6oQKo3HsGZGWMMrmUzQLnD5IsCMNfMoBBq5/u9+C5i8cPWCOrITH1bveXl2b
	 U3n4y7lQBeVeZMtcW/u00lucL5rKCyd6OpqR/5btOQdAAey0A2k63PIlHzoI78m0RgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/Ah8ZD5yVMT2FitRySW7TmU3Diab7hKDZC06ddZoC0c=;
	b=SZudQDzYfdGDBYQkt992ytEwp66ix/Ss+1Es0NNps8DW7FYshqLZBsmlNqaIjRlBgu/Z
	 Im9xYT/6XUHpNcq2MCmXrngDRESeDmtnejase3DdEc1Tln5hMoOkANd5Cm2rdmfQ7Mev8
	 OZo7TjvXG7syb/hLnvbR12GSLAIhL/CgZ+Ue/saZHQCiyIgk8LJlgqWtDP3C1sULTh/1e
	 YKnN5ekjx6iUiCk0o1nTMLbHEnahkzluWDPreBXltIVqNoWncvc87yYHTZdJsHxRUDXTz
	 b3VT20C+2VefCGoaAgH1gzwOZ+ouYkMviqjkhJOiC/A80qgyv2kFH+BJbkh68qHymoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eX4TOrc9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BWGdQTTf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81FB606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eX4TOrc9;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BWGdQTTf
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaXf63688885
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:54:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Ah8ZD5yVMT2FitRySW7TmU3Diab7hKDZC06ddZoC0c=; b=eX4TOrc9sZzpl4S0
	Qv4SG0jtN7oC67uwIMbYw4pFcNu+jSO0UFhrWiruH6ZZa+9Q0laUFOLINWMyWMwk
	QolkG5UzNYRpkrOP3ymV/1t6YyCUJbkNV+0Hj8sgGJpMeVtDkg2nQlUNd4w4irzl
	bHf2Ic9R9kdSISd+LqfTBIwjtwzpA2Xi92bCon8myUTVGP551iluvZC1iGPJ0n1L
	LsYdXU18UeriaZ2CMYIH6JDnfUI7c4Tqd7fWLWJ0f0xeaGeSjU5u0yanEkdhKQAf
	kzaxH1H3T63ppxevIOqaOb4QWCqwBQtIrdA+qr9+vFEoQ26t8Q4XddvyAs1KwJ6O
	ItVzFA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yrunt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:54:05 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bba05c1250so2544237a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798030444; x=1798635244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Ah8ZD5yVMT2FitRySW7TmU3Diab7hKDZC06ddZoC0c=;
        b=BWGdQTTfIdMs3wmHkoRqmXE4FniAPlHjjq3JmVPk7Zk+ciPf2p1OsrW/wK2q/4nc42
         +xKRlFO5mFp7YOFGmFWXNEXe92+qu8OEH/QcFmKcNVN1Nsufo5KvllyqAmkas9mhRieJ
         ThzU2CwKolU942GRRIEzmtksJ7/YwpmBD+5M0CUjcEGX7/95y7GeMBqyLkYCHk2gmQns
         APhZJD3r4xxC6+9D99ip+8gr8JFsqgLxBUeDFqQO8f8lfEz+74UWQqJChC+izSX7GwsY
         nelDFbWqCgzAWSXnzOV7D7Q1o6jNHagS+knsNEOK1kFFZyuNvPrveqfovgv57J/ZuE/d
         yusQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030444; x=1798635244;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Ah8ZD5yVMT2FitRySW7TmU3Diab7hKDZC06ddZoC0c=;
        b=ixTDsXS9kU4cYeLXSnIZ8z54Tes0KicX9b0uOmoKB+Sfmu7u29SkLHtVmG3UtcZr0J
         y1KzLdsbUABM2v2xrJ5rlPnBLxvVuk/tZlKjMIE69lFV5eAeSIl9rnlAsCRPzTG8Hs5L
         kpEg2BswJWIUcDoP5LPF8uBFvkdxqSmJD0w3dxmpS6ROEPrK0rug/td5Nn0GNwr92GRP
         0+0fHlrjT4mc5gnceq/uIowGXlAEreZzOrbp0i3kMJFkXEtqFBLs2Rv4pcyNt5WVPZ8D
         Tye5K/jLmB+vstdG2QEH2iqpdkYLwZ2/FAHJKzmHC+Db0v2sc4P5vL7x3XLCQMrTjwlM
         dxjg==
X-Forwarded-Encrypted: i=1; AL+hErEoSkA6HtQ6joQ03SZRJ8nFQkQFglq3xLAouk4MyTvonfVir+i13K+9FQI9dgjKpR9xATPz/Myhz+Q2nFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uESqX+abdorcTyrWvt0Io2RPEtj5j3FtA1UvTDOu2d0DvDX5oTX
	FSgwcbbXjYOlJdJufH8cqHq626nUCizzilxRIg53MgJDvh9xQpCbSdh5K1bqqfRTV6Yv/b3t6LT
	ZOEK780dV2b5+wiOEFUE3LUBm9kCZhtGn/G5/I/IfTfgoN3YZQtJUr2y19CwdmqZfNd0=
X-Gm-Gg: AZFdTZcZoKBTRz+scydzjsfnEz1WppVeFWisUdz4DEFgZlye3moWCgs+AataYoe54ci
	/zVf670nctFJQyNjw9jIIPy1COJ0VjJTNQ7ogeaTiqOIaFZA1jyfz5NAJvIF2OYaleSN2yI/uwt
	OruQ9tKCNi5nCofm1qn5EoIBivhbRCquei4wQG5UE2phnD6ReS6AM93APmZPa/IZHks7JZmmKgW
	BNQPeF2DAnzi+rMiC+b+po7h3xez32t5saT6tOUriUbWiRKyuwPHBue/vPno+QYJ7VrfUbyJslr
	e5mu3DoD1ssM/uP9F88982vftTbKNSdbwOSM45yToWuOcUoZMdkptQYZmIEqMbGRQ/b/iCxRbyC
	teQCrVYNsyRMFUrEZBcdCHu5CJM6JjPp+8Q6aWBQWp4gwPKXqtR5RuYEVDzQjOmF6LNZrCNNA6O
	7wv40qyzl1iUgzGJTCMQ==
X-Received: by 2002:a17:90b:5748:b0:3b9:9380:7b81 with SMTP id 98e67ed59e1d1-3bbbb48d65bmr5016855a91.10.1798030444197;
        Wed, 23 Dec 2026 04:54:04 -0800 (PST)
X-Received: by 2002:a17:90b:5748:b0:3b9:9380:7b81 with SMTP id 98e67ed59e1d1-3bbbb48d65bmr5016835a91.10.1798030443694;
        Wed, 23 Dec 2026 04:54:03 -0800 (PST)
Received: from [10.219.2.40] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd248besm22100969a91.2.2026.12.23.04.54.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:54:03 -0800 (PST)
Message-ID: <c33c329c-df6e-48e3-bc32-08224731c066@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 18:23:58 +0530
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
From: Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>
Subject: Re: [PATCH] arm64: dts: qcom: add TSC2004 touchscreen support to DLC
 panel
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261211-rtp_touch_enablement-v1-1-4359f3e4dace@oss.qualcomm.com>
 <c06ff9d8-436e-456d-834d-dc56c5b876f3@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <c06ff9d8-436e-456d-834d-dc56c5b876f3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: S70BzBlL02DXzPISsjFrK1kphp1VPg54
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0OSBTYWx0ZWRfX6/OqimI5Xcwg
 h5TiFDoEntCRn/KQ5XCu4tJkeqhmcsVxs+91N4yxFRVBrWVbyrhZ/tjjw345y1CA7VoBidz4jUo
 2H0Jl3vKJkogl+UPNIuix/C9dnpicM4FzlLBmNeM0+y9pQwYSmpXL4JivV4WwBIQCfarFRSKNJa
 qoWLYBBTUUup4gpXhkA9l1tT1l2p8MWIZD7JeUMroBixf00QNGPj2tRBIQZXwsroglttElAM78v
 VaNJdWezh57OslCYtynN+j2LFzTdPVryT/zvqwe5ezEpVyPE9h2pg/kZ5cYj8XjiVB9XSDoI1ue
 ktQekYCX+F0EWS9JZaSf+zfB4YB/Ow/XZ88fADHquvBcWizNzteaQwfEsdWIvpAzeuW8S0tQdJS
 WlW8MwdnSqU3ADtLY90ko5dFDC3qYxyazYPSSvN6Lsw1prdHVOmHCZzZmMslLz7O/mCdGPS8l3e
 +773qe6ZS/YYz3lI4Yg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0OSBTYWx0ZWRfX4YjN5ycDJlWf
 G7WnYxmvWwGLWN7oj1RqHnC3Q7wCwuz2gI2vr6BheD676103oM+9SlSv4+QFk1NF7LYR+rwCutX
 50HsCOD2+ztvt1FIkWL+lac0wfF2ueg=
X-Proofpoint-ORIG-GUID: S70BzBlL02DXzPISsjFrK1kphp1VPg54
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2bc46d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r1yAk5_sCiAG5-hSgHEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1011 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230049


On 12/11/2026 5:07 PM, Konrad Dybcio wrote:
> On 12/11/26 11:52 AM, Phani Sahasra Akkinepally via B4 Relay wrote:
>> From: Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>
> The subject doesn't match the expected style (what board are you
> adding that touchscreen support to?)
Thanks for pointing it out, I will address it in the next revision.
>
>> Add the TI TSC2004 resistive touch controller support on the DLC
>> panel overlay so touch comes up together with the display.
>> It sits on i2c4 at 0x48, with its interrupt and reset on the
>> TLMM and a fixed 3.3V regulator for its I/O supply.
>>
>> The touchscreen min/size limits and the Y inversion are taken from
>> calibration of the DLC panel's resistive touch surface.
>>
>> Signed-off-by: Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>
>> ---
>> Add the TI TSC2004 resistive touch controller to the DLC panel overlay,
>> so the panel's touch surface is brought up together with its display.
>> The controller is on i2c4 at 0x48, with its interrupt and reset on the
>> TLMM and a dedicated fixed 3.3V regulator for its I/O supply.
>>
>> The touchscreen min/size limits and the Y inversion come from
>> calibration of the DLC panel's resistive touch surface; they are parsed
>> by the tsc200x driver at runtime via touchscreen_parse_properties().
> This paragraph doesn't bring any value. For single patches you're not
> expected to add a cover letter, since it ends up, as you see,
> duplicating the commit message.
I will remove the cover letter in the next revision.
>
>   
>> This overlay applies on top of the DLC0697 panel overlay, which is
>> listed as a prerequisite below.
> The discussions on that series have stalled around 2 months ago and
> they doesn't seem to have been restarted. What are we supposed to
> do with this submission?

This touchscreen patch depends on the DLC panel Device Tree overlay 
series, which in turn depends on the DSI/HDMI (LT9611C) driver series 
currently under review:
https://lore.kernel.org/all/20261201-lt9611c-v7-v20-0-fbe0e5581b4f@oss.qualcomm.com/
The dependency chain is therefore still pending the acceptance of the 
driver series. Once the dependencies are resolved, we will submit the 
next revision of this patch.

>
>> Validated on sc7280.
> ???????????????????????
This has been validated on shikra device. i will make sure to rectify 
this in the next revision.
>
>> ---
>>   .../boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso    | 40 ++++++++++++++++++++++
>>   1 file changed, 40 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso b/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
>> index 2542abe59d34..c254af0f4e7e 100644
>> --- a/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
>> +++ b/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
>> @@ -7,6 +7,7 @@
>>   /plugin/;
>>   
>>   #include <dt-bindings/gpio/gpio.h>
>> +#include <dt-bindings/interrupt-controller/irq.h>
>>   
>>   &{/} {
>>   	model = "Qualcomm Technologies, Inc. Shikra IQS EVK DLC Panel";
>> @@ -16,6 +17,19 @@ backlight: backlight {
>>   		gpios = <&pm8150_gpios 1 GPIO_ACTIVE_HIGH>;
>>   		default-on;
>>   	};
>> +
>> +	touch_panel_extavdd: regulator-touch-panel-extavdd {
>> +		compatible = "regulator-fixed";
>> +		regulator-name = "touch_panel_extavdd";
>> +		regulator-min-microvolt = <3300000>;
>> +		regulator-max-microvolt = <3300000>;
>> +		regulator-enable-ramp-delay = <233>;
>> +		gpio = <&tlmm 63 GPIO_ACTIVE_HIGH>;
>> +		enable-active-high;
>> +		regulator-boot-on;
>> +		pinctrl-names = "default";
>> +		pinctrl-0 = <&touch_panel_extavdd_default>;
> property-n
> property-names
>
> in this order, please
Thanks for pointing it out, I will address it in the next revision.
>
>
>> +	};
>>   };
>>   
>>   &hdmi_bridge {
>> @@ -75,4 +89,30 @@ panel_te_pin: panel-te-pin-state {
>>   		drive-strength = <2>;
>>   		bias-pull-down;
>>   	};
>> +
>> +	touch_panel_extavdd_default: touch-panel-extavdd-default-state {
>> +		pins = "gpio63";
>> +		function = "gpio";
>> +		drive-strength = <8>;
>> +		bias-disable;
>> +		output-high;
> Drop output-high, the regulator node takes care of that
I'll address this in the next revision.
>
>> +	};
>> +};
>> +
>> +&i2c4 {
>> +	status = "okay";
>> +
>> +	touch: touchscreen@48 {
> Drop unused label
>
> Konrad

Thanks for catching this. I'll remove the unused label in the next revision.

Phani Sahasra

