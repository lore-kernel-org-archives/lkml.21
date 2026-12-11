Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989038;
	b=AEh3PHfHN72FY08AzsOQGh/LxAhClClDP/rbR8oUOVA273k4duHdsUA7YEoiGQiZc+Mh
	 8IR/XHSmX/hIa5pWOES7F7SmBuHdmRdCx3ybsLociGVIhhRhsk32wmEJWp9jlmGbR5e3P
	 1jDNK7hxae4hVGQna0AbxTUVXksFZIK5+/MtMB2bfLn8hCWacjxGQaibvBBkz65OoJeBT
	 1ioNcCHe7DsE3ax5j/6ZZwMmuUpbePJYO97JgB6tyf7dOaVP+H8FeAL8RlL1vVhlVVOad
	 yd6+7qArMcc3ENjs6DOkz00rCCpsYWyzkbnV858sanV5Cd/8etFtG6OZ+PfeaIMg22g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989038;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Yu7r+Ja2Zb8elknx78Fn4GUqnE1QEfGoVw3hZBKlmk8=;
	b=WUwjbnGi0LAKNhl6dl0TFU5vgaqwrOGFOlmH5d0eFsGMSX+7Y/YREkJ0Kf6EpZipfvEl
	 afLDMKotv123FMnYdEcNGLTzbPV2S9vLQzF05Nd0z9zndmMcn3nDG+L70Eo/TV2l1OpSd
	 XsmoQcC4jJ18wzlc0roUv1rXnzjwvPiyd2lwuPzTH35uJkXu4Lv0kxXFqoax+y2s0e0qF
	 g6DOk5vCvPfIitI834tpFKI0ehStr/VYAZkWFKgkXV3cpY9CSoCvrA+Ia2pY1IjWzhhn0
	 /dIIJyrtwCpymkExFNIYM8Xg+NzALHprX7MlypH5cX44elECWudVcJ5e+5pkKQd02mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T3je7Hmj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QwD217jH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA1C606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA1C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T3je7Hmj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QwD217jH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pGnd3882442
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:37:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yu7r+Ja2Zb8elknx78Fn4GUqnE1QEfGoVw3hZBKlmk8=; b=T3je7HmjQs4pq7Uz
	PxcHtg4e23Dj2qEipriRLWyXQDXb7dCbYhBjBiCgJLSX+wl+XyJOODmDp+Pmlehw
	pJ4K3nlEp8cUApToyM+cq8ypdYH9+cdnJ9fdRIeotgaEyqfi/Vwoea0jqNvVT/hH
	68AjpIlpRHOht9AaJFCK6CyazxHOT24piKO12bFhAtA3XS86AUxgRjCuoPvEnVXb
	DMzC/pIQJiLHpdUXF3FFDLM5zNuczjTKMAbPtowIrTtY+plBFx3WYRdDQFMxhbYw
	h1EbbCe3+dRmIH8xMgFCPUucOAIJ+hjOgnwqLg2lO9HjPfZQsEy5T8AGEQQ76oJC
	fbPS0g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv14he-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:37:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so2542171cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989035; x=1797593835; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yu7r+Ja2Zb8elknx78Fn4GUqnE1QEfGoVw3hZBKlmk8=;
        b=QwD217jHXLy75VeyNhAVT/9wmxcI9NhsFHjdM71FTuOvA+XCH8EDbRaivykbTlpjhK
         vgGkq8eppJUlpV/EbuG+31wJImbC0ae9xOpO4AE0M4QEAy2893/I2LuSi2xCwqJ7tydd
         CSOHsIzSFQcgtt50R9b8SaXHn/jb2NN+PMHeJEaT9MiNOP7iNJ4IhZzuwRB317THV6Ax
         g+vZz8VmVHT1nOC1zKxuZOadTrDWMjRgfL2lhh7nI60yKjT06WKZIHBxB4YzV+7BCAiu
         /MZxzkScdVzJ+7bzoPG0KtDqj3W4c+n8qn/NyOxc7fMk7ya+GC5yVkx10MfbFzmc6Z4o
         rGhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989035; x=1797593835;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yu7r+Ja2Zb8elknx78Fn4GUqnE1QEfGoVw3hZBKlmk8=;
        b=dCRgQ+Mi7hPHiDFR130oa/QLO8dOc2l0E0ZMlyJKqnKxyhIwGUsSHmPjXWCgMb2z2a
         rGRoIm35ASy3Z8Hzw1C3NsZ5IHN1hlGfkKilP1Tvb0fRPPjJ4cZmqAhwVNhkIhGj81e+
         P+k2TdSG+EKTnhbtvqyt/KrVTVW7XbwCRLxMJH8Z+uGsFMtURZyr/ZLmOhiRXiAfDKzi
         /MzATEs5PebRVLux375EmzQqBOCfKj5Hv3m56bXFZn4XzmgJLTzfT6xhGzcEugMC8U/p
         B78MFju8yt2Kw3yLE7S71SHh4nlpOP1utRtUPIDIEOOiTkNEc3wsMEzaoDTAuADXrlLC
         YFoA==
X-Forwarded-Encrypted: i=1; AL+hErFzG6hQFeSJ83axwJTvVW0KX+/7OKRPAz735lmY4k54g+69r7g+0hwpG04uARwt5ZSFYSbpP/jmj3PS5PQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QoZjFf1FH+AAhmmiEjbmT/YeX7qZpLoMQ+idybXbRRrnq6Lb/
	8E//Ux0n5SpkXq9aTVwRRxE/h7OunfyCveSq/Eikhco+sHBTHu3gC0zwOrhWXy/s/JRoq9cqLc0
	nhdPrO3YUGvFkyTH91TR2NxpEs96+354quLG9Cppz09WI3du0wLsZ7oAB3b2BPVubdD0=
X-Gm-Gg: AZFdTZc11IzbSwRfZpjHk/ImnmpRKb4SCFJP8ytqJ7fDlwsxoMSkmeo6VMWaHE+5hmU
	fYMUWZ8ywEoUhLKSto+neA4JxlHZhBAoEMg1H2uBFOBTOj6NRdw91ghygbCCwxFlTjheYqcgg7H
	uCnb9bRh/MB5S4pMIp2gOsYL0cVuZPegY55XmeAaCuvyyBWzEXzLGQ1TFVvpElzRzOMQ9des3iP
	lOm2xFccYto32H+tTdJOJY9yFcjBYI99/fVA2Cn3KIspSlNb/4eSswlDQaw0c/GhT950K8qy6jQ
	UvIYff+44pHXAsUDuRoAbrkyM1EyBU8jYwUGZ2rWkXsQujVMBpJmq7XPTcwhXjy4pGcvnWtw05f
	jSznBJ8aiaqkxaDZkNN4kfH4q1l8PAgjpyumyw2kAQ1jCyNMQ4m3tyxHmm/WMoA2BhtYkyh4=
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr14996051cf.3.1796989035485;
        Fri, 11 Dec 2026 03:37:15 -0800 (PST)
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr14995301cf.3.1796989034756;
        Fri, 11 Dec 2026 03:37:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bca720sm70413766b.78.2026.12.11.03.37.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:37:14 -0800 (PST)
Message-ID: <c06ff9d8-436e-456d-834d-dc56c5b876f3@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:37:11 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: add TSC2004 touchscreen support to DLC
 panel
To: phani.akkinepally@oss.qualcomm.com,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261211-rtp_touch_enablement-v1-1-4359f3e4dace@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-rtp_touch_enablement-v1-1-4359f3e4dace@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: KN_gey_82HwS-yQYm6f-f1K1aHMkBe9f
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1be06c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=6Oj6K70Cw7J0h_k2oAQA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfX6QhktugG1DwR
 Ob37uxaywujxW5dt7us5FRT85cpWxNq3H1IGngw4MUX4iMJOECFJ1ykZ3urWrn82rmkBGlsErgN
 nH1NZDfoXjZr8+oONqMKeCHId3oNIPtwCa1bTMwMR+QYorRpBSMMiEZfApRWzS0YE12m1IjjQTG
 9jshvitqBGaNwlgkIlWFbwwy/swSXR6/HHDMmgffNK4Gz4CbrrYN90RcB/qB2pdFIlXdT484eKm
 DXpGPtZUdqC020PO2/FlgqrCPGox/gIDyNrGcoQgcjVHF2Y3KpYSHcrJqZ3xCZc4CVzh/SU6zPk
 +G2EoLQY7tnGHWW2vJ2Rg2HSFINgy+J65bJcDHOu0AiWGO4+5sqiiOvcAsWIzjnpqLFFEV0GMya
 G3HS4H5mfOCQ3t4sn8XyD4eqtMBqUayfmGnLYCzFkGaA4zVes5PCVL9pPffI4nG8vGejSkxv9aw
 OJW7V5crA43H0+1dAng==
X-Proofpoint-ORIG-GUID: KN_gey_82HwS-yQYm6f-f1K1aHMkBe9f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfXwv4vND/HjZWi
 zU+khjJB7vWcwsVJCbBxZ/b3bj7tY8EIfMPEK8hYqrKMR9t8ayBqSdmAkkq0dvK+srS09YNGJof
 3nBVqJH6EgQ5HCX6brJYO5bGlspB6ls=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110046

On 12/11/26 11:52 AM, Phani Sahasra Akkinepally via B4 Relay wrote:
> From: Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>

The subject doesn't match the expected style (what board are you
adding that touchscreen support to?)

> Add the TI TSC2004 resistive touch controller support on the DLC
> panel overlay so touch comes up together with the display.
> It sits on i2c4 at 0x48, with its interrupt and reset on the
> TLMM and a fixed 3.3V regulator for its I/O supply.
> 
> The touchscreen min/size limits and the Y inversion are taken from
> calibration of the DLC panel's resistive touch surface.
> 
> Signed-off-by: Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>
> ---
> Add the TI TSC2004 resistive touch controller to the DLC panel overlay,
> so the panel's touch surface is brought up together with its display.
> The controller is on i2c4 at 0x48, with its interrupt and reset on the
> TLMM and a dedicated fixed 3.3V regulator for its I/O supply.
> 
> The touchscreen min/size limits and the Y inversion come from
> calibration of the DLC panel's resistive touch surface; they are parsed
> by the tsc200x driver at runtime via touchscreen_parse_properties().

This paragraph doesn't bring any value. For single patches you're not
expected to add a cover letter, since it ends up, as you see,
duplicating the commit message.

 
> This overlay applies on top of the DLC0697 panel overlay, which is
> listed as a prerequisite below.

The discussions on that series have stalled around 2 months ago and
they doesn't seem to have been restarted. What are we supposed to
do with this submission?

> Validated on sc7280.

???????????????????????

> ---
>  .../boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso    | 40 ++++++++++++++++++++++
>  1 file changed, 40 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso b/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
> index 2542abe59d34..c254af0f4e7e 100644
> --- a/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
> +++ b/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
> @@ -7,6 +7,7 @@
>  /plugin/;
>  
>  #include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
>  
>  &{/} {
>  	model = "Qualcomm Technologies, Inc. Shikra IQS EVK DLC Panel";
> @@ -16,6 +17,19 @@ backlight: backlight {
>  		gpios = <&pm8150_gpios 1 GPIO_ACTIVE_HIGH>;
>  		default-on;
>  	};
> +
> +	touch_panel_extavdd: regulator-touch-panel-extavdd {
> +		compatible = "regulator-fixed";
> +		regulator-name = "touch_panel_extavdd";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		regulator-enable-ramp-delay = <233>;
> +		gpio = <&tlmm 63 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +		regulator-boot-on;
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&touch_panel_extavdd_default>;

property-n
property-names

in this order, please


> +	};
>  };
>  
>  &hdmi_bridge {
> @@ -75,4 +89,30 @@ panel_te_pin: panel-te-pin-state {
>  		drive-strength = <2>;
>  		bias-pull-down;
>  	};
> +
> +	touch_panel_extavdd_default: touch-panel-extavdd-default-state {
> +		pins = "gpio63";
> +		function = "gpio";
> +		drive-strength = <8>;
> +		bias-disable;
> +		output-high;

Drop output-high, the regulator node takes care of that

> +	};
> +};
> +
> +&i2c4 {
> +	status = "okay";
> +
> +	touch: touchscreen@48 {

Drop unused label

Konrad
