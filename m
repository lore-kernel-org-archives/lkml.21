Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038727;
	b=Xc76vMlpZE/jfZLGDm5mQzxN6jyqxroL4LngH++N1/UKMPo6eTFmA8cO5IG4wOr2Ur56
	 PUC90DIsipCYVO7HZGFxYdXCFhLV8dNhEsgXGoFxo9sqmZ3/ajWdGDc+JmDlYvMygDEn3
	 2BCT5+MUEX99zvFbXmKWKrQPpP84CMl0rdXWcYJxJ9IpUQbmcvJem0W8EdXkkJ1Jl0m66
	 RyJSqOv+23SpU3UaUax0n2MqsuZz3TEu0/ajn6X3z9jzVv7CFY4T4vyjxQiUh/q7cXP9R
	 a7cp6PT4novE2WYo1osoTFKtgHsF9IVZIB5Ex/VuIP/UCEr/HVqHPJc9spc6mITBsjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qJCzfVTmEXlEVCx/RCB/PbGYekgcw9MzhJMBqbEpZtg=;
	b=5EwfDpC16Czuv4JugLn9KMExRWRq/8cubvamx4CXeS/pFfl7d3h7MTPI+cA/nZEZWUA5
	 PPMgdbxFWuWi6ATZKdruV6vpy6dDTUjrfga8uBQgHfkm2JcDpzdEcm5No2I4OSy1plLWP
	 AwLNIV4EINGcM9ZFWq4uDP5Hb86fpYnyWIpdogC0Q2llhKjyrgJABPBurfLN2vI7NdoJZ
	 /dRX/6FH+mFF5KyEfxlMDdi75PmoAs5LNEe9Yo2ifNjfPdcCMHmorwEMAZ0b2xhbhFjzP
	 ARPebuEY0Dj5wBOECTgC0fWmtPj7DoS7EHwk0H7qv5JDQjPboG1hQQZw0JPX/wYGXRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QQkps/TV";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BOdJO7k/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9539E606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9539E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQkps/TV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BOdJO7k/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UoQu2283343
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:38:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qJCzfVTmEXlEVCx/RCB/PbGYekgcw9MzhJMBqbEpZtg=; b=QQkps/TVnWD9LsRN
	Lk1E4REb46sW/f4Y8oLckkhgmtXcSfQnS4KzeLJUYUGn17Uo5G2k7zoSNeFiEPcA
	fSPLPBoBrLVAZkAba9/MBPFOZhDlDwx0QvHVLUhxWEwp69CkCISo+5BD1yCYvSbS
	bU/m26dJ1D4bBsincxopP+o5UART4CwdC4ObahvtRj0WhH/KeEWRG0IcvT9AkZeI
	hRR9D15rPE4ZzZWI0uwvNCdTpHo9CIx+NzS3YRxbCwzH3eNsGgMCshJnSNbsO3on
	8Igpxo6pGZtkXKa2lZI2V865/BUlBcGVSfJBjzi5IP/EAVqdIBI6sC3O649T939t
	Yh6JsQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrsma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:38:45 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5360b8cf8f5so22597711cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796038725; x=1796643525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJCzfVTmEXlEVCx/RCB/PbGYekgcw9MzhJMBqbEpZtg=;
        b=BOdJO7k/yELmJkyN1bPrXnJn7YJouv1R38Rk95pLWIU70CvVC5Y0owqScmqf3b6RNZ
         qIoga528JahtwdVzNcUKei6Ki4vGHjSqPbY5L7xotqK9LNlcv2WoAdJyG7DC4dXcdDG9
         ldq+f8MPoj+qI9r/DJ1RV7j0qSVD+hzo70g8SzYKG7Ml+QBe5m9LYmE+oU+ZsWIIds4b
         s5AGnFz9uzMIAIyFTXyL4sVTdKc29/cPAYu3z1yDTbJDCPSUDpoyl0UjANmuEmIK6f/X
         OSn6MVYiT+6f290OtLAevrDBPYjX0P/1fxExR6BhcoeJZwr2GyI4T0Gc85/zoTUedngp
         7TTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038725; x=1796643525;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJCzfVTmEXlEVCx/RCB/PbGYekgcw9MzhJMBqbEpZtg=;
        b=f+yq7ELKFBp3nRYFgOWKiFMVSnQMEO26lfnAdS+cjDz+g7vLGigaF/eEiloHC9Yc1c
         j+pkHHe1POoC9Yg+Pfqiqx8r4mMR07xYJQNmaXI986E2QftmFLkRJPD8nhgFqvAopmi2
         I2UPrQoR4TYvw0yE62S/zBkLH/7u9o3C3Z63v5v0NUCP0N9xb3CvSogC+DI/DrJTdqzX
         u6ko0i8pmPb/IJryDLl1UGLssurSFUJdCXbnQ/h4Xm/Hed+u2bBt2jvtBqGNM/rfO0cX
         pRSdOoG20wCq0nfpybtYttlj+j09edvQS5ZyT9JRDyYqLPA5EdnmJ2J+INZRvTvX1vNx
         jd+g==
X-Forwarded-Encrypted: i=1; AL+hErGaSmdR+MwL6xYPnke1jVya613TONDwEXFqgiLwdeCdnaPH9b4CFOQI5QREzN/s4dRhwRG1p4McvcFv+ew=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yT2uAxqxrqYWIGyGYXtNr1O+qyloyRn6W87+lJUrARH7eP41s
	p/BXKVMIDrzEDvURP2dvkaBWBRvmYxEvaC3TZpO9TgCAMM3pl2Ok60tTtf/aVNVoycjha/H+mxE
	asFUWoZtlD4BWeFg9ZHOvFWOREorD1Rf6KS8gB19LzD+fIaw0fXmCJHkVu3n2KX25OgE=
X-Gm-Gg: AZFdTZcFPAcE7YqGidtYPRR7iBGzmHQGzZMlPyk0uKqa5bNJ4CvMXuj6FLwjsT5/PKL
	LmZ/jD+LsRU0AFxGpkQ4h2gOpQLZXElYuv6SpqywyVh3BJsusuOiU1jv+GSmRQnIAxFcdEc8e0p
	SImReViDzT/SVX1gZ6j338Qwz4mvErsQuIN1znsyqdJSftTdz+DJvBytsX//5vANB+pm1HLlqCO
	VNK/RwiBRy33D72DQ1XqizwEAZTSIUiO/UWP3y4/Aj8C9eufSmiEJbTntUNdOT0BNmQIoeMeLn/
	KMcd1eyKluWS5BUKw3y8vMKpCBx0QHOM9T0u7AsTIjSedL3kFxwBqDSgoBXRwSrWrcKtN30taYX
	/ZqsXgo+bHUFbAbYbvnhdR8oXvpvx0227OtGe+UlyDvXilKK2Ap8bnhm+N0JkROWyegyC1uA=
X-Received: by 2002:a05:622a:22ca:20b0:55d:3123:cc62 with SMTP id d75a77b69052e-55d768889bdmr551503621cf.1.1796038724807;
        Mon, 30 Nov 2026 03:38:44 -0800 (PST)
X-Received: by 2002:a05:622a:22ca:20b0:55d:3123:cc62 with SMTP id d75a77b69052e-55d768889bdmr551503171cf.1.1796038724342;
        Mon, 30 Nov 2026 03:38:44 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b003eacsm1131136266b.81.2026.11.30.03.38.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:38:43 -0800 (PST)
Message-ID: <a9e9895e-0f70-4371-a4cc-09013ce5b6c0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:38:41 +0100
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
Subject: Re: [PATCH v3 0/7] arm64: dts: qcom: lemans-draco-evk: Add display
 panel overlays
To: Mohit Dsor <mohit.dsor@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Anand Tiwari <anand.tiwari@oss.qualcomm.com>
References: <20261126-draco-evk-display-v3-0-6864d09e916f@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-draco-evk-display-v3-0-6864d09e916f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d6045 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vUCnnoZqDB26peMukKcA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 3cCSv_n9t763oCRpXczIIGdd_fG9p2W4
X-Proofpoint-ORIG-GUID: 3cCSv_n9t763oCRpXczIIGdd_fG9p2W4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfXwDY1hHPp7hKL
 jcfnf9Thex7AqkJCgo5+BsYpQl9vzIy3sWoDtt8ALJQID/rEn0L1/gdoUMzCudfR86AynLOUWY4
 Vvoy9rG5estezULrbzU9LELdUraViCs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX3T90ZspWnfXt
 eMvYinJXxKEBxda2T1Z1Y1o5KNLnQSGaSlnQmzxvvbUcFbrW4F7+PAvzQG5L5rb06dE0B9Mwach
 cgb48+JsZeVbqvgMmiEKT7+xPVmv4sEGnoBkjZtL4FltUjwAHimM0XDEgNYZQwvsHV8kO4cwYgr
 WB4VRCo5161u7zUJfCCSqsL+RYtQKc1L8PXZJg64H8URg6ZViyPvlBCtltiBoQ29B+3ZAnOncHe
 7fNccTNOeTIf8qy9vkh+PWUmnNSZvzcLjBc4Z/9qcLFNbh7HsvzPZ7uWBmSUFnsCREjm9iDc8SH
 dfxCfQUXKlpb+GvoEU2fT1r80FZMVzjT56VJ67xFHHqhdXt7pSWYb4HhCW+1ffrOh6ZoHPfqWqv
 9oyPd2l69MEZLVH52gQfXIEEBN4OydlF1QkA0VR+iEQPqwGwntmwteeGLG2jz+lfqrCs2oTrcK4
 gR/0XPp1ZxbfF/Ql7XQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300046

On 11/26/26 9:32 AM, Mohit Dsor wrote:
> The Qualcomm SA8775P/QCS9100 (LeMans) SoC card is mounted on the
> Draco EVK carrier card. The DSI0 interface from the SoC card is
> routed to either the 22-pin DSI connector on the carrier card named
> JDISP1 DSI0 or to the DSI0_B2B connector, through a MUX which can
> be selected by a hardware DIP switch. There are multiple daughter
> cards designed that can be connected to this B2B connector.
> 
> The below B2B display interface is enabled by default in the base DTB:
>   - DSI-to-HDMI using the LT9611UXD daughter card
> 
> The following overlay DTs are added for additional display
> configurations:
>   - lemans-draco-evk-dlc0697-dsi: DLC DLC0697 DSI panel with DLC
>     daughter card
>   - lemans-draco-evk-raspberrypi-dsi-7inch: Raspberry Pi 7-inch DSI
>     panel with touch via the 22-pin DSI connector
>   - lemans-draco-evk-waveshare-dsi-8inch: Waveshare 8-inch DSI panel
>     with touch via the 22-pin DSI connector
>   - lemans-draco-evk-lvds-auo,g133han01: AUO G133HAN01 LVDS panel
>     with LVDS daughter card
> 
> These overlays are applied on top of the lemans-draco-evk base DTB.
> 
> Changes in v3:
> - Fix node sequence order in lemans-draco-evk.dts: sort i2c1 alias
>   alphabetically, place HDMI connector and bridge regulator nodes in
>   correct order, and move &mdss0_dsi0/out/phy nodes to their
>   alphabetical position (after &mdss0_dp1_phy)
> - Link to v2: https://lore.kernel.org/all/20261126-draco-evk-display-v2-0-95395c5ee387@oss.qualcomm.com/

Please hold off resending this until the base DT for this board is
merged. We can't really do anything beforehand.

Help your colleagues by reviewing their changes and/or leaving
tested-by changes on their patches

Konrad
