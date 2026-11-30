Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038620;
	b=AJfJUmY7RRC0f6iQ3KaTU5d4gxtOyRQ4yyXaY5roVt0LKbjmol4wMWTzBzHZwO3Fv7qT
	 efZLwd6tRuwPIK5MjEIw4GstS9v/YECxveIE8Sx9QbYEBLNIXA+GtSdpipoA/dO+/+444
	 aHtoVm1Xwuh2uDcj+wVTs3mDIO+7l9jLwKt7TwSfas+JQ71enir432jV8arrl4ySbVnV+
	 9SpLjILq0PnHWUid+ZwB/o0dZJiFjlQ06j352rEIMTYE2/QCLP3sBpwX9ngnJdAmbkS6b
	 FKTDvTLWpRQHGBLjcR3dMj/tTCTjlm05lIdGgsvFYL22GX1m+HYas6j7GtyVUPLRJqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VDdMKWdOVMvbxWXpvGR+CB8QB4zxEcrDU4P2NfVaTwU=;
	b=JVW5wsIRfIrMqoI19kBG1m+Lt8V/McmyuvAMqCRrVK4uA0ea8CYEsf9tEAi1FSpV8AvZ
	 QnVu8r46r3MAEZmpERoJqAIya/sviw4B4bLtf0cdvbGSJEN9r3g4t0rkeowYjIx6AJZ5q
	 GljFMExWWQEPQqU2Tn9/iC8qd0vzrrlogYrFK4owKcYYLuWMep4kQxmzbLh0d7gc+MgFl
	 uVEnWHORq+j+09FUEzTn9bBEL+U5ubkoy8rAIiKOaF1aJVx65qnczhSFUbDT0UVY1ZJxg
	 /tTLa56xxczetVRMkOfmAxFTL9iknGmuT3UfWrxgPlAtP89GUh8Yu2cgaVHNVveZZSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKIKjD3M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gl0GpRb8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E557B606A684
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E557B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKIKjD3M;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gl0GpRb8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UqHP2375740
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:36:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VDdMKWdOVMvbxWXpvGR+CB8QB4zxEcrDU4P2NfVaTwU=; b=YKIKjD3MkjLu4pDT
	CoQ8fNMDIBP/bVwhmLaYKdkiJp7kRjx7hznXpR5tH/+zlfFch1q8W3PvNaoiX/6b
	DwMHnufemkbLrpzBz35iDKIS+SwnZf2bgyWtA8LFq6dxBec9058pmEuNQwAYl+4D
	LI2zkz6L2enGs1rfTeidqyYHTLl3P5KqR7iGbYnDr4Usw9B5fnRAg+6vWp/lwHq2
	AUC79EIYJFCw6OPz1Rht955nbHP8tkND7Lk7HIo2M1LrF4DuP0lYyEYh7fENPTe5
	S2MPBZzEPeA7EDgqhCHbD9n/twTPOuW2h9+GePMeeoKgLPWBvdwW4PNs0NJt7HFf
	rswjqg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rjq1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:36:58 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92134a35ec9so10710486d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796038618; x=1796643418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDdMKWdOVMvbxWXpvGR+CB8QB4zxEcrDU4P2NfVaTwU=;
        b=gl0GpRb85oFDcgRFWRAFkQs16JByksuGWfnEIe0NiC31Y/y+ML/qHx4/KVIKAdWUMY
         CMJpVb5lyF6QtzigubEDjFlMgWfV0j018qF2Zi/QsUWfp33nc2ebX1F0/jBzj7p5fu/6
         LX6vQRFHBJ1Mqci8Ckfn4uxy8tZRrbA3XJT+k8PMYdD4yBxvzlths32gc2uxSHciYVN+
         bcGlTakVu6R8ZQ2y5DxXy6/0Ps9VFB3KjleA76+iJB2yKA7B/8Wgw8VlWnETEjLX+UEg
         mH8EQgiSZgiCSkSZJaZziLMqB8QUmzzlTIQDvp1oK7U1hKmSHvYXUiCbuYfclz7CxQIp
         NmVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038618; x=1796643418;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDdMKWdOVMvbxWXpvGR+CB8QB4zxEcrDU4P2NfVaTwU=;
        b=PK2kTOe5TDgGuyxpGhA08FcIvGPiHc+MKG8cGXCR20J6ObdWHko7iU2VWlvsKV6Z39
         9h2rA53/e7XbKagmtfPaw59+EtNI++cZVylIxTQQilyWEfkvbYzAgT0Z1yJa4Z/URucN
         g42D3/jUBYuyUSm8rx7KpZac04VnH/izdZXosdubw3AiqfNuJwIhEDoWLdJkVY2asxeV
         LM3s4pOjCMLQWxaSjI03PNcIc0INQJ9YehCV0Htz61KUIL6FDQ9j4uTek9m9kjPO+f4a
         tC8H53ano/aIZpz52Gex/bKYyTbsRczVsgA0XMYuKlaKIwBp7NlewvV/BX87iurXziN9
         KZZA==
X-Forwarded-Encrypted: i=1; AL+hErE2LbuRDNPAsUXlB78yGD/QWQjSp01LJAGfC8kZtipbOdJEshyRolyqGQ0tFELeyc2X8ulJtLHLdpbL3qU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VQLiRaapucEP4ix732hfVWXoUVWBpmwTA4ntrV0n0RkdLDpJP
	GO6nj1J0ignLA+QKl/3YAtaT0ma1fzj7ui9J5j0qIJkbXPG36n/FPNysCK0AlpjKnEjwUMphF4w
	iL9rvRMc5praQos1n8GrjZtor/wEcT+qZh29IFFcsRYKlzI70IIb/dszMdzVSbbLYdD6s52Xn4k
	k=
X-Gm-Gg: AZFdTZf3eGmYwbN9ONE560DBoMqTflrsrTd2kZ+J6cDyD5YG1iOR5GRk5A+laReXrxO
	QU+jMSFSr3tYwsQvlIfcMDe/GTW2FJ2c5ffhTrg0+vf/Rcialy8Yo2d7H0eX0arg0LuY6Ix9ff/
	jSVq4D68LuPqm1Vfh7CvHZ2YsFHeuDniaSpc4rKewGY8uWl/NkjD+o+alcI7EhZngjJ/7VvBtEW
	bsHXRhlW1eV5yztvRWW3EXtg0zQW5IGQHMHYhLGTVlszTyrZ5ZH9jnh8lCh9R0puh6wFdOwXvRt
	lIV1tseUXBO+TSMiqqQ4/aolq9+cpaXzUk/T5MuSCplYrpx61n1VtubOM/R41O+Yx2yvJiqV8hh
	XQDUyiBQdVHT55Q3ksXDD5cmGUGCTBHvc9+AiU8bOfLRXkS4thlclcRLigcM2N8Yk0vgp01g=
X-Received: by 2002:a05:620a:864c:20b0:949:728b:51f with SMTP id af79cd13be357-949bab797a6mr5580342185a.6.1796038618229;
        Mon, 30 Nov 2026 03:36:58 -0800 (PST)
X-Received: by 2002:a05:620a:864c:20b0:949:728b:51f with SMTP id af79cd13be357-949bab797a6mr5580338885a.6.1796038617800;
        Mon, 30 Nov 2026 03:36:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1151066366b.73.2026.11.30.03.36.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:36:57 -0800 (PST)
Message-ID: <0741693b-10fb-48b5-ae0f-8df45b66019b@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:36:54 +0100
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: lemans: Add LeMans Draco EVK
 board
To: Gopikishan Thawre <gopikishan.thawre@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Anuj Tripathi <anuj.tripathi@oss.qualcomm.com>,
        Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>,
        Karthik S <karthik.s@oss.qualcomm.com>
References: <20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com>
 <20261123-lemans-draco-final-changes-bringup-v4-3-dbfc15cd0883@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-lemans-draco-final-changes-bringup-v4-3-dbfc15cd0883@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: yp36Z7j05f9k9eaAUnseGlkv3DIlhwEX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX2pjzz4a6aAgu
 UEnuxXLuTHUZj6n28xxII07dsgoGDSf1ejvu0tFlWHdbWsyNOSk9zoipXaw6wVWVti7b/ifU4cA
 qGg0eVR+S+Y2ttwA5OtejnOvR6CwAig=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d5fda cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=b-ZlFl6x7f7n35tazmcA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX6cTvMPOZaYJh
 lKoVMpaCwWRh1hMJtNftEGWokiAN4r5ihr2a/035DbNgXwAP9rCt7bSYQjyyEyPZkAFFMgDVPOi
 js1P9BuGxaqiB0b1POkWDK41MTFPrUR/3/smjbwIhzPV7JDrIXM9aYRVdW0+7ptitAtAaue11/A
 uG06KytiBgdQjdTtJwKPmBxrjsimmfaWRVROo0bdwnuSLozObAMjRyw10UhKe7aFdQl+kr+OTCX
 sPx0Q/JttMiwBvt9FIAg6C/7ulRnrGdV/46wJGJ9kPwQhYriv1eINTxZOCTkIzBGGqWsj1FDgab
 u4l0V+c0B/gLxmhwbtM15O4+TnFn6sCmMZYPylJeBuygi+3+/NiHENh189acQH+O5fjRmHqP0qx
 //QKpb2n0uK9FkN6Hv7MVNoJy8xm2KkManypLf4fon2JbxyyVYEMqzvM83W8rncrhQKYIfZqFJ7
 s/uNVw1e6BnwecoTY2g==
X-Proofpoint-ORIG-GUID: yp36Z7j05f9k9eaAUnseGlkv3DIlhwEX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300046

On 11/23/26 11:53 AM, Gopikishan Thawre wrote:
> Add the device tree for the LeMans Draco EVK platform which combines
> the LeMans Draco EVK SoM and Draco carrier board.
> 
> This device tree adds board-specific peripheral configuration on top
> of the SoM, including:
> 
> - I2C GPIO expanders (TCA6416/PCA9534) on i2c2 and i2c18
> - EEPROM with MAC address nvmem layout on i2c18
> - Native DisplayPort output (DP0-DP3)
> - Dual Ethernet (ethernet0/ethernet1) with HSGMII PHY over SerDes
> - ST33HTPM TPM over SPI16
> - AMC6821 fan controller on i2c4
> - PCIe0 (connects to NTN3 switch) and PCIe1 (routable to x4 slot
>   or M.2 M-key depending on dip switch configuration)
> - M.2 E-key connectivity slot with always-on 3.3V supply, PCIe and
>   UART graph connections for Wi-Fi/BT via pwrseq-pcie-m2
> - Audio playback and capture via max98091 codec (Tertiary MI2S) and
>   VA macro for DMIC capture

Sashiko has a number of valid concerns

https://sashiko.dev/#/patchset/20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883%40oss.qualcomm.com

On top of  that:

[...]

> +&tlmm {
> +
> +	dp2_hot_plug_det: dp2-hot-plug-det-state {

nit: stray line above

> +		pins = "gpio104";
> +		function = "edp2_hot";
> +		bias-disable;
> +	};
> +
> +	dp3_hot_plug_det: dp3-hot-plug-det-state {
> +		pins = "gpio103";

Please re-sort the TLMM subnodes by their pin index

Konrad
