Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998015;
	b=tDCfeP8fsXGMBcacNpAeBZClgry8h2ges8fghXJHfn1h4SxhJZhF0Dhodo6WZQvsFqsT
	 GCTRyFUS4xV8dniKrmkabmftSE69X6a29nF7ekrOqM8YFtxRPRsXjuANjfjQCVvUEe2yk
	 mZotPOwTiMIQ5yh6RZr68x3YdThfC6GkoKOi6Ltvq2aaInb6F2vpfX7dPCZ1D8y9wb9RZ
	 dNBc2cEASOFIkye5BP5KOQ5AjWkJ3vhaEGVD72qoSIsQiV4IQitKHDMjCFMwg1UhVdDml
	 dT3mlISFAgWQUlI8ebx7v5WzNHYVCS7A5lOAvLVd3drFJ9ORNXBsRvrGt4QoXvFvqSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998015;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
	b=RbPvPDVz7xjMfzS04uKA/W1xghctpYbxjZf9U2GeVdhe9p6VehLYXRJ+8CusWukY9RBe
	 U8aI708zJg4hSMpFS89oMaj3q3OFRmBjtbSR2FEQ/fOCwpUDQRQkVU7XLQm9dcbPjQGZh
	 N7zFLKP+ndJoPgcwqUOsmBVQOk/Tf4nMSlkqcbf+JoxGSsF6hxT3sQ8uvPgoycWLNnPmd
	 BAygsNAbrtET4Vwa4ud99EFXDLfus3zLoa3ZlX6puDZ8nysyjnU26ivPvSRsixuXZI8u4
	 kY49as3PoBHDGqLNiPvGHj12CcJ1flEaJG2LeqyWMYm8KN2D5k6HhLAeLHxOisRb2fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCzJ1+SE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y/M5eiIh";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B389606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B389606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCzJ1+SE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y/M5eiIh
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p336130675
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:06:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=; b=DCzJ1+SEl03VFKTJ
	xovgsMKK8HbDvqHvirHf8p609C1uQmoPcFrvcxD8gwzIw6jsHnx7YgV6b0Ly3pHA
	0+AU6ll3zDnMmiuaRLKmEtJc4mmkod6656i2qpXEMiGZNnYl0RiwxnFqYVRz4tDc
	LH4YFANV+r/XGzzOoHq8x4QIhZ6sUtcfDPGDXo+RtoB8Fqpm6V+LR6nBbZS/BsZq
	6fqAVnB7ILy8zXGp/iEo8vGPWHDmNaa1Xw0FQUWJl/PMdl4sFnu+WEy7pN9cH6yW
	IwHlmn/iXUSwNuqQZUSAiT1iX/AQwIFyIy5MFIylmFR5ye3InJgMpQUGHP4JNVTM
	2ST+Cw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hj75-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:06:53 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d3747ef323so41129137.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998012; x=1797602812; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
        b=Y/M5eiIhDwvJCdPKZ857innBH9DmUFLM1BLVRnXPxRBDKPhfosPhtsQBmwl6RuoZD8
         IgjtzNckNlRaFiwrgofz9XHnrsVH3l7S/HEiaRIBH1qSw2Ds3Vvb/c8S/spLtCQ/Vdoo
         WKWnJct4R/2sXzY3zFiXISQ5pPRnHJUTkZjBcTmPgHuGfpt9m20J/JoT1YvIpHPKo4PQ
         YSCkp9W283y8NTQxLV1lrGYejNxLHi65CZbs4cjSajK4u0iAiNyOTrwPJt/9HCJrKsx2
         UvH4PCNYZ3Hz3C8trvRm1Mpt+qT1ecZDVsdR+ASX4bRTCBuOy4CQSgdCU4Q9v4U5GXzO
         Ir9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998012; x=1797602812;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
        b=PRQhUQ2dwAEJHGVGeAFkNCTBPitlpweNcYpMYmgqYnTPQ5EhoXOB6L5poAWcGIUBC5
         t5/OCX4emGbufJZQrbAay/NMOKnKcheTjY6IKhh13anAAq2O7pwgF2aoGs8HLs3Sm613
         O0hlMek+rgTA7BVWFeqiXLVeHrWsqWGZbU34F4FAxJ/1H80avFN4z59Im4/O9rCxU9PK
         HRA/H8iFw+lrR0PBdWdNiKtBG3QJqC4jubQb0PuCkb/+l9neuftyBWCsk2hkia7GMbT7
         qg9CRkdXqFrn4qTTbWZGrXjaqEAcAmB2HqVLu8co5OwGL8BWwwVgY15gGFXxA/HjruJe
         PQ+Q==
X-Forwarded-Encrypted: i=1; AL+hErEy7hdOEXw2/OobNFi4PB4hJXIcbcoFHhiQwsG0Pilx4FJ5GeJl41zBaoMlgGrvuOws3tieznF5XcYkmv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPrBQ3OKF6MA9ASrJ2a1F8nucO7lf9rqIZoDnRIl99Mt7GxAtI
	xrjR+jS7D0S3FtfjRKX5Iz2B/0m6y9dKHzGI8ohp2HrAq8Hyc4uYbyDYPKFRF1ZNT0lXpOSHEfJ
	y6i76QrIvYoj4MQko/je1YIAW7pFENEylZCn9yEXbr0mq05bhxgtjNtfDcWXJyw9wsqw=
X-Gm-Gg: AZFdTZcb8eovLuHoVGxzx4Bqxsoh98ohIQd3/uCZeVpT2TGNSwzuOiWxGLjMcdBpTnr
	7JmK7CbfWhRCyUfCeSvyuttFjF6ilDxQqzV10JA5kLHWMD2yQFOuFMWAbmBbRvg7ae6Sh0v98/I
	uNhQL2Zl3Qk6KUZ2zEgTnuF7xx1kbBET7pvJvUg6F2GSqeU16NjV3d/UlMIfFyfRjEXExhnogIP
	vOUm2Wf13xwn1yHwAQui+iDvswJvFHYxbgWy7r0TQ2nkM7MJ4Kw/qfJf2NYz/BfUZoNegvHjMu1
	aHXwi2x57sM/uh8ysJ7249B1EEgj6OeS8pi9M2yjS0y1THhwbzFxuDdnDl4MsNFFy1/vC/VcZOz
	mw/wePzGGMWYBfNIXUawbIFhTddsHNEtJNTcJjrQXahJ9pIHocMqE3EfV7zpPA1VioASdlus=
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr2027963e0c.5.1796998012196;
        Fri, 11 Dec 2026 06:06:52 -0800 (PST)
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr2027879e0c.5.1796998011465;
        Fri, 11 Dec 2026 06:06:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae72bsm85251166b.51.2026.12.11.06.06.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:06:50 -0800 (PST)
Message-ID: <19cd05c9-f7f1-4292-8239-68e87ffa20bb@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:06:48 +0100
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
Subject: Re: [PATCH v2 08/10] arm64: dts: qcom: sm8250-lg-timelm: add SW42902
 touchscreen
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-9-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-9-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX7uAkjDUZ5Q4L
 3+OYnbwfpXio41fn/JGzkG+72rRUHPW5KGJ4ZwqoqT5oLzr794W4umZwqnxlGjEBzZBX7JMewOT
 BFYKMMXSSJgQ9quLZIIrai8NV9HXCAvSnVYMzWhpH6wqMy5EOrpOh0S637/TIPnGUYgIN+Fjqz2
 eeUIKZ8ooHFZIUrS++0RprtVIjoBSsw8mHZRKSNsw1xyjh4dcdmvffHKxIKL3SOXuiZRwxoR9N2
 pddp0O31SHR9nlfG0QigI1wD6JwOMw+SbGqiF10CDnBfIbHjVelivJWf3WdUr0GbhlVL3BTp7MO
 kWyoDKyTM1r04exffqd7VmrmjduOrY24vga+kFmlyksV/pl7AU7OI0EviMmt/yCJQd1uFyKQLAd
 BbMM1unxAWPU+/l7uZ/p5pPbp6zu2pCFd0oHn416H48ZLiS4QJ2n7BB4uB+XK6M/Y6Xu/gZM8lB
 TbptDvApQ6TFxxXYRmg==
X-Proofpoint-ORIG-GUID: VcYU3hisVkC6an-GYOTxkRnEvUn0o6MN
X-Proofpoint-GUID: VcYU3hisVkC6an-GYOTxkRnEvUn0o6MN
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c037d cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=Y8ln4-QtFXwO-0fGEvMA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX8iQyuFI6QHLC
 OsOkDhrbJFO6SDrnr/GhCz2LA3MzH8Aw5vJVlrOqg2J67g0JBs7itV716jC3yxbEGwvzNdvaTNX
 egS6vmjeWCsHPIHVJl5+4Q4zVHmoXms=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the SW42902 touchscreen on GENI I2C13 with its interrupt,
> reset, regulator supplies, pinctrl, and native 1080x2460 touch area.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

[...]

>  &apps_rsc {
> @@ -461,6 +479,29 @@ zap-shader {
>  	};
>  };
>  
> +&i2c13 {
> +	status = "okay";

Keep status last, please, with a \n before it


> +	clock-frequency = <400000>;
> +
> +	touchscreen@48 {
> +		compatible = "lg,sw42902";
> +		reg = <0x48>;
> +
> +		interrupt-parent = <&tlmm>;
> +		interrupts = <39 IRQ_TYPE_LEVEL_LOW>;

interrupts-extended = <&tlmm 39 IRQ...>

> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&ts_int_default>;

property-n
property-names

in this order, please

otherwise I think this lg

Konrad
