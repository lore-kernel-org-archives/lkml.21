Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028349;
	b=0zAkpD/CixRQrIMXHDA+LN1SDlNVtl+0x6K8i//TuKz91HjSMcZ1f4EvPbJ0STRU7MnR
	 hU2Fxx4Y2kR/Um+l5wYCIbQx87+a8sLFH1vAsMtVIEqSMhIQqn/W9VjZPmFEAyZ/o/dY6
	 YZBFOI2k6bAPaMAe2LiHhTA86BsfDOVE0pHAccYySc/W447gTKUsIdlr2PJsBM4r1EQmc
	 qKYdVLx25c2oVshkdian8SpSWNlGIf9SwOuiZNvYexiCpl50wOF0znT9t4UZ23lGhnT1i
	 fqWFxZ3M4D+NFKqLAGMCy6Wnhnmsb7X9nmcvyk9M9F3HVhxfChBpfLhcixbx1qU7oYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=whX/D8Fl2I8hmj3AwmS+fbTecIFicF/cpwYbJuMtDvo=;
	b=o51JLZyqER+fFix/MnmEZIBTYRbpgcLQsNQWRYUq9IoLroICoNRrMKv1gF1JEdA5byB8
	 1/QaX1w8qmBqiE/xecmw5KG3DT3QXDHrMNibwU5CO8u+DPdaK7YvufsocxwZ1RMzfJYla
	 MfCXKVzldoyTkYf6uIVrPjnmXa0Sstgzac2xLqwlEN4IpI4oQER7pxtzTUbpXtPzMDMOo
	 wfp/zBsAUs3A3h2PO+x4P6zhqbizqoz3/MQNWrC+khT87RWmMWV7bB30FLX0+MhUO9v9v
	 xTspW8JE7IKSvWqCoSLhXa6XTggZpaV2WJNSq4D3Y8lNDUVgEl2iF3ajruhT5pZbFsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JogoTNMR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MVibf5Gp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2784606A336
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2784606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JogoTNMR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MVibf5Gp
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GLDX3992132
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	whX/D8Fl2I8hmj3AwmS+fbTecIFicF/cpwYbJuMtDvo=; b=JogoTNMRjcBSSnue
	lYsZEmJ6z89sxUYklY3kVXc4nNoPyVOJpJ3s2C/I/yEeCPFCWD4EFgFA0jgC279H
	87xx6aGP/4teAGyVFmX4TiwB+bQ6WWHQdl+8Vj9kA/peGjwdoyXbH6HRn30dnfLE
	3RpSjvfCwR3jPRWIwgibS3STAtBF0eyY11NRQjb9wWRkanHXnPsgdJERlSqilMw5
	8A7VOk2LZS3eVS7O5J+xEMN22Ow6QfzZ+iaCix9fI55fzVBGkNOX9f7C7UJ4QSPV
	3uVfXVogXrR4bKLwQPccpFrEl037ZlUS1AxLdFXuwMeQUDaEF/zLt+T7Ec/pxa4W
	j4zVsw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1s6h6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:47 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a05a4396d2so8102246b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028347; x=1796633147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=whX/D8Fl2I8hmj3AwmS+fbTecIFicF/cpwYbJuMtDvo=;
        b=MVibf5GpuWCU+lQMgVMmSPfU9h1TXiQH4eVK/eQReWTWFkyb9zJSRr0sPewsaeHYW6
         B1PNFQKOSHxdo4s7mmP+2bR4KU+36vcR+ndJca4MBB79QNWcgmTOhQfqmUyfTCL20ekF
         tBWmuDdOjLlV5OMaaAvrsj+MYpqgUiQoQ4xIYMCyZIVZ4PrRQrFO4hDvXqjVo/uEZdRa
         S10Qf1sDCCh1faOrG/z8BofJeixMAJ7MuAAH2TwfTflQ5OJIs6Ty64QmLy7b4nIHJI/U
         Qqcv2NClDQ+iYGHtDypfTUJ+5zT7P8/XhQ73os7kOlQY9qaX4TsFQxcXWeCzhgcez69r
         WMww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028347; x=1796633147;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=whX/D8Fl2I8hmj3AwmS+fbTecIFicF/cpwYbJuMtDvo=;
        b=pfTvhHddIH69EyL4EttfpYJJRMqtgUTS1G1/YMBONdFpPIHkAdfvpsYSJdu5b65r+w
         ZktZvOJ5SSNdLwpg4RwZ+5cRGyeNL+hE78ko8JyDiydCA6gIhTgfmYlHHRnwxk9CdxCK
         lf/o3V/cR8HngTsM2Q1SPUf/aD516XZhvQPTo1W0H2dp69f0m05S2gmFZstDTpHK/gfU
         Ub6QjREDGWj0giVWo1i0d9Gui5UiiCTHusyrHNCdkFXCdo3kXFEN9VKFxOXvXIo/uDLR
         cF8gFDIRtpjsnIqd24Hxy5jEtmNapYKhvDPnQIT1mlQv98M0KKql+uOH0Y35uxmTW8z6
         8Ctw==
X-Forwarded-Encrypted: i=1; AL+hErFl/O0QMwXcMRj8Cr6W+fqz3wYWkKvip02x2d8fxFE/ylNjL+jGIKAGGzzi26UMBCHYE7h550O3s7qGK+E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8dNO4vNp/Qi5UOsVtjJdY42El2H19XBFwD8Mg11YvI3E0rlMk
	g2sqo0b7/k6t/8LPcdZzvXOLTK9qoxRsM0v25xCiMhbsbQjpO0NmxOmrzOUO8rX2pjBACcdzdzP
	fvdsUCttu+WIpZlvlzxiQKimB+nl8M4pu482UHdpQVbx0zo+3tRY06g5GPDZ+r+6jfZU=
X-Gm-Gg: AZFdTZesh+atEfvZA0k1Zh4+sRkSVaWvPwWO6Bquoxr6GqrCtqPvb/geWCXAudSJNUi
	BkrxQIHem1EK311PGv2/hUmkw/YFgvgr2/20lusdBcmmjHklgev4n7Urq5NEPiAXgFu4yVulhMt
	agPdTfFl8jKtrJYZ+1PJWJlo06Az+bhkwp72R9zgnG/xo2q0pwv4ezN2ll4F27w38+wa+gLsYaj
	xbLtDCBgXhDa4tHHQk+kA1K8J2YhTR7YFKHOlmfw5kdV4yt+BMrWWT/tgGBYaUnh9heo1PBp8WJ
	MZ8aYq8io4cVumhZSLZnbJCOf3ItMb1Llx1tnJQ51qRQJxqXyrqyHZ9BHxp/xGXmJRVNbJB5e5M
	irxYwpPyKiGkqLNYkVCQqKI1qc0LOzhvgJQrNEjrFXRBm1ihqUBrkSBBpy0kgQHz3Oh/PQaVMmM
	xik87JHYY=
X-Received: by 2002:a05:6a21:7786:b0:40a:55ea:7fe with SMTP id adf61e73a8af0-40a55ea0da1mr13039762637.35.1796028346612;
        Mon, 30 Nov 2026 00:45:46 -0800 (PST)
X-Received: by 2002:a05:6a21:7786:b0:40a:55ea:7fe with SMTP id adf61e73a8af0-40a55ea0da1mr13039736637.35.1796028346124;
        Mon, 30 Nov 2026 00:45:46 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea748csm16932017a12.4.2026.11.30.00.45.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:45:45 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <e5ea5e13-2737-4e30-9a95-bbfdf02e9410@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:15:39 +0530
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
Subject: Re: [PATCH v2 1/2] dt-bindings: display: panel: Add Novatek NT37802
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jayant Shekhar <jshekhar@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261109-jshekhar-nt37802-v2-0-a8e9efdcabd7@oss.qualcomm.com>
 <20261109-jshekhar-nt37802-v2-1-a8e9efdcabd7@oss.qualcomm.com>
 <9b05fd08-7bfc-462b-81b8-a560350f4235@kernel.org>
 <c19f662d-8d04-47c9-a458-838e46521f2d@oss.qualcomm.com>
 <6f256993-24e5-457e-bcba-7bad2defc9ee@kernel.org>
 <1e6971ec-41a1-4195-a46c-d267e1ced071@oss.qualcomm.com>
 <e288a359-8d00-49bd-99ac-eacea104f856@kernel.org>
Content-Language: en-US
In-Reply-To: <e288a359-8d00-49bd-99ac-eacea104f856@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d37bb cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=5p1MMOlcA_6k3GXvl18A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: tolYCOIelW6JFBldV_4WpXV4bU40a4Qv
X-Proofpoint-GUID: tolYCOIelW6JFBldV_4WpXV4bU40a4Qv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXx9RI3zsOdjnu
 O6RlYJ3UU5N4gkcOCZ60qonqPXcSdlMHY5afzpcE/elGBERvJcKQGq/69yGLP7R9jx8cldwCqg8
 dWQObqLXQexOz+2SK/mWcwcWHEAxymVb3zA4sqU1AVv0seRWARbsVkNgSKSZggJUFr7/326CGLL
 YLaSTjMabnue3JDgItEoZJHlOoAYsU0xzjLd6fcUp0IJxkbVLI9/xHZLA35GQCjKZQwUYOBaRVY
 CRwqM3NeAWWQfilm/aE+KRcSkMuWaYLfPddDjiWkqu1LQIdhCqd+Va761ZS58zXNB1PgyRllyV3
 QSssKBt/DfrwZ36A17uyCMgBHZyJnY7cdhIItmTkJHaGLkk6u7X8ZRz7lbGYjs4kVv4fwA/Qv9t
 +EaEvqaRGuOWjJ4nu5v1p18p3Q2Uz8Rxj2zfgPi1mdrWthZikzLWlJSrkrAcYDRzbY3Bc7RBuuR
 fJbtfJDrK8U4vsIMnDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX2Hx9ZnCOHTxZ
 OCJGENconRgLgz2qtaBit4S6be0AISrXEWyJbtop8M91zNH8lTigyU1220RxxUyCM1Levvrq2Nr
 lfS0GwURQDoedZ8PT4vpplc4lo4x4nY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300034


On 29-11-2026 13:53, Krzysztof Kozlowski wrote:
> On 27/11/2026 05:58, Jayant Shekhar wrote:
>> On 13-11-2026 13:19, Krzysztof Kozlowski wrote:
>>> On 12/11/2026 10:37, Jayant Shekhar wrote:
>>>> On 09-11-2026 18:48, Krzysztof Kozlowski wrote:
>>>>> On 09/11/2026 07:27, Jayant Shekhar wrote:
>>>>>> Document the Novatek NT37802 AMOLED DSI command-mode panel.
>>>>>>
>>>>>> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>>> ---
>>>>>>     .../bindings/display/panel/novatek,nt37801.yaml    | 49 ++++++++++++++++++++--
>>>>>>     1 file changed, 45 insertions(+), 4 deletions(-)
>>>>>>
>>>>>> diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
>>>>>> index 1b38c1d0af68..be318cc84d52 100644
>>>>>> --- a/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
>>>>>> +++ b/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
>>>>>> @@ -4,26 +4,30 @@
>>>>>>     $id: http://devicetree.org/schemas/display/panel/novatek,nt37801.yaml#
>>>>>>     $schema: http://devicetree.org/meta-schemas/core.yaml#
>>>>>>     
>>>>>> -title: Novatek NT37801 AMOLED DSI Panel
>>>>>> +title: Novatek NT37801 and NT37802 AMOLED DSI Panels
>>>>>>     
>>>>>>     maintainers:
>>>>>>       - Krzysztof Kozlowski <krzk@kernel.org>
>>>>>>     
>>>>>>     description:
>>>>>> -  Naming is inconclusive and different sources claim this is either Novatek
>>>>>> -  NT37801 or NT37810 AMOLED DSI Panel.
>>>>>> +  Naming is inconclusive and different sources claim the NT37801 panel is
>>>>>> +  either Novatek NT37801 or NT37810. The NT37802 panel uses the same common
>>>>>> +  DSI interface and regulator supplies, and additionally requires EXVDD.
>>>>> What is EXVDD supply? The example DTS suggests it is something fake.
>>>> Its not fake, it would be something like below:
>>> OK, how is the pin named on NT37802 side?
>>>
>>>>        display_panel_vdd: regulator-display-panel-vdd {
>>>>            compatible = "regulator-fixed";
>>>>            regulator-name = "display-panel-vdd";
>>>>            regulator-min-microvolt = <1100000>;
>>>>            regulator-max-microvolt = <1100000>;
>>>>            startup-delay-us = <233>;
>>>>            gpio = <&pmd8028_e1_gpios 2 GPIO_ACTIVE_HIGH>;
>>>>            enable-active-high;
>>>>            regulator-boot-on;
>>>>            pinctrl-0 = <&sde_disp0_vdd_active>;
>>>>            pinctrl-names = "default";
>>> Looks like something for backlight honestly.
>>
>>    This is a panel power connection, not a backlight supply.
>>
>>    Its purpose is to let the panel use a system-provided DVDD rail.
> VDD is already in the binding, so that's why this looks suspicious.


|EXT_DVDD| selects the source for DVDD. Setting the pin low (|0|) 
enables the internal DVDD regulator (LDO), while setting the pin high 
(|1|) selects an external DVDD supply.

>
> Best regards,
> Krzysztof
