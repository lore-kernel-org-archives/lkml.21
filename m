Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504488;
	b=T3K7WyqxesrXUUwPkYp2oxK5pl+GVLMF+rZWQVJiC5K+hvikbN7SwPfxXopr0bg7uc4n
	 hPNwpodF2QgHnrRXzD8oaMOWVqBFf7r32JU3sxMNExJK9l+sjRfCmZ2zNmUjP/EKDWUWl
	 QIurCW7YfJUtVf2omlt1YUeVwSRKWPt0F5vgg5GseUqLJlOnGY0TeL0G6juqVdyBhhHWi
	 lrVZJp5Hs/C2iOI/+TnXe+v1CKnlRtE066TStzK+1NEcE+dXcvA1qgY8MsBnAmALzfcXQ
	 12snpdJPExEBvgPTYdsXSVz2W5i42OQu/1ktG9G6HhCa7S8TQgBvRfzJlsTZ+zgyTKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yysfdIdDiR4FjPnIGnIHKsjvrbSGvvaWvq72uU9KLw0=;
	b=gQa+btfSgMETFtKWT7SC7HeAcYehZLwyUK85AolFraY5Zhc6CbWOI2adczVDpbUy4Hjt
	 q8zxXn3EClt0BfM3n+r/RmSim00sVTyXOGEIYWy4bBaicOA8TkC435L0RXzShgWK/xNsy
	 amtZlgmtC8Gx74pIQ8N3gOJmIQg9pajsyp/iRHODbvjoDCCkzoRMdQ0euHv25g0rVl8Fo
	 j8dm/QZ3bnf9t2xomFavf1YO79hJmXy097eywDBz9X2DQ3dhDVBDuLOEzNqjtamRPuRLe
	 hxUxA5rKW26nmmLYGcW4sB940LxjDsAh07redyj3BhyRRwCSfVc3dOZsYDrmnHG442A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkXX5Xeb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DA8z5s4x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9848606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9848606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkXX5Xeb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DA8z5s4x
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAH0dT238046
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:48:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yysfdIdDiR4FjPnIGnIHKsjvrbSGvvaWvq72uU9KLw0=; b=pkXX5Xebocci9NVd
	w7GacqvN1ATeCVMqOHZ5rt6ToRvTMhkuFA5deQKpvAWDls+A6GHlZ69Y3bcsvaUV
	VGECRjQEDkjFcXCMeLhGQSDKMyHQwoTZtpic+b5lfTVJrLdXJBC94jjZWBbon0lm
	9yh6l0l5z4TwizKl/Lyg3c04ThPXgDMNj3LKmgl4elJxysN/rAual2OZMqjMMuLD
	e0iJxVx9Oa0z//OYwG98RCcwV2PlmL8UBDEN1Sz+U+JgLETlf7hEsUakrmS6gLN8
	rowJl34KY65u9+6lKM/B+PN0OR2vgcDe7vEP7Osx6Z5EHjO5854XQeSQotJXMVix
	4u0jQQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunr3av-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:48:07 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b08c7a969so18220685a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504486; x=1798109286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yysfdIdDiR4FjPnIGnIHKsjvrbSGvvaWvq72uU9KLw0=;
        b=DA8z5s4xLnioDNnINTFr8FWIxS7Ir1jzQRGccOLE8c7xUeELSwC0eP4k0XQrKQ0NTX
         16wEle6j47njJznpujSxd3AG1Uzy8Elxfcsu/YxrzONgN6dKuDaT3UJUnV/gZkSzZr+A
         GhsDOEXJg93G/VIA0fp8vrJIfBGQlaxsFl/Qt9erUl4iXeO0tAmPNKD00OdeUINtBooD
         2P64kbMC0E4aYQ9oo2KmAoNbnpNpdWTBjDgEvQWFaHXkDkoa7/bbo23JqOHrKgzvPkHv
         b5RCZ4fY4LFEHkIMXEswsvi+QJuq+HyPw0JnmMI2AszerfZxYkhOXPFQbcLIgRfvAVFR
         3Rvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504486; x=1798109286;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yysfdIdDiR4FjPnIGnIHKsjvrbSGvvaWvq72uU9KLw0=;
        b=VqCJT8jCOI/Wj9ipFtTGJgYJF/RFKvPg4Vpj4Dd06kfLTl7xi6tXuXHNPzIy6ZV0dI
         TAPZW2FMnaVJWxvi78k1t7Irpa4MCbPPOOL2G9inNPLYS5XtcsjAGSSEuxwEWwZ64/5Y
         5QTTHAgE+5xJXIIdE1q9IVm/93h/fg56pBOuHIEcOaSergJAVeRhgOw4KXFgrdvR/bsf
         8WzkFTAJf/5seyiRHhi0o7cE5NniHNWtmOcLohpqIRaswrKqlZn4iRDLief6CPR6E/Eo
         HDEtNKIkL+Zn6Y/SdO5tTIiChOhlnUjFU/G30lF5fL5q9Aj9g4fMqzUj+9+2cY7lE50p
         hfrg==
X-Forwarded-Encrypted: i=1; AL+hErELA8SmZwJTCo+F6T+EbqruwmM1e0zZtq+QsSWEyFamESUd3JuGtHFt0WrDKOwS6jbkfvJwrDPL90GXgqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uECPGb2ndi87wdw0LXXzaTthyhknJTtTv2sYONPN+bTDRSkxWtv
	BS1plGEZyZOSUvUw+XCXVcEK2GX3iuXc0BFE3safpihK7TK1/c961rAZWK3+Hgx8Qh2a/6AiOi4
	g4CofAqZwjL31CU4ZH5L/xaDjYZpgnO19XMWcprpCBaZQKFhHDNHApKpiomsvdeqqW7w=
X-Gm-Gg: AZFdTZd+w8RKjpensXoMzxuMiKvR/5ojoZdmeeWegrV+mPAa5i5OCX0Dt0b3qazRzqR
	ci0pEz7AuTK96cmw5g9ninplvBW/B1AOvdz1IYeWWgFAepbDh4czsrg5sDd/GlE9D7r05mMRNbw
	0T+Hk6rudguMmJPA8fIMhg76oFbinn5LOyvN2ITj9S8sjzeDYyBlgTFN1+FyRkPPRYz/vYbyZQa
	DItNc+mE6YD5S2TTMHwKWmP9oES9l0ZGYBMZOaZ202qEiYl8sof9f9di0AcRrJwoHfyOwMRj2dZ
	mDz0rzTMKAc0M3a/vlCkhgQtl1Csbi7FOxAhN5HDtLoAH+EaVcYkw6SHX7q0sCGXUZw5SoTNXmu
	I8PYPptB0dt0cZGaqibERR0AAxArAyoEKbLhPqOy7nc91BUnuisO+Sp7Jg7z/cogD17+FOgas8m
	CV3icevw==
X-Received: by 2002:a05:620a:8fc6:b0:94b:7909:b201 with SMTP id af79cd13be357-94f123e2c95mr182039685a.4.1797504486041;
        Thu, 17 Dec 2026 02:48:06 -0800 (PST)
X-Received: by 2002:a05:620a:8fc6:b0:94b:7909:b201 with SMTP id af79cd13be357-94f123e2c95mr182036685a.4.1797504485617;
        Thu, 17 Dec 2026 02:48:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2637sm1684426e87.26.2026.12.17.02.48.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:48:03 -0800 (PST)
Message-ID: <f79a6113-7765-4c27-8910-032e9b56a3f3@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:48:00 +0100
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
Subject: Re: [PATCH v4 09/10] arm64: dts: qcom: purwa-iot-evk-camera-og0va1b:
 Add DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-9-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-9-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX9s7S/bnplVV8
 66RVJlogpEEkxKYdkFbnnxpwRibGaNi6Zl9MejiBsww70QPaSHOt6Ye3rSEhD3p1xJobvlQSe7u
 37+Vl0UU6QTBsPpP8qNfR3o/ZcZq42I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX6VHoGQgg0Rwz
 W7sHcDaJE3c8Csv93rw1NbsqPpDH2fIWCrJlK148uhJ0Pqj3lHRWZpVQh5TjxZfY6UVKZUKvh6R
 yLlA+C2gJ3czBXFvPk3w2vHmhS0W0gohjoQgkUumaYLIxGhFibGJqj2mXCi40BufrA2h4gCllHu
 lX/NxWFIKF/nVong/LduaXwAY9soHDQKAuPhV530YFYTBMM5slmSYV27rAOqeAxBUgw4Rwgp4Fs
 cb2estWhn9jalZ9w7IsuGCI8YfLr4uIQXv+YiXDs01wnbCvHj/yT3nHdRjLHylhldF3qwgEjC7n
 CIlUTQxcOPhdP2rSzanWVXZOFMjT7EXggp11AW8YBmT2EVgPDq0gzGu4diN66aDFGBBGXyAd/44
 qjDQ6BYysnKo/i4hciiPEwGglvvzvParaMJjJ98C27kO8YNO28MMw2V/N8c0gz3V0V35SQ7e0SO
 nPW+oxa0ftR1/KvCQ0g==
X-Proofpoint-GUID: pM7SMxFA6X6Lo5cxaQ3wB0P5uU8DSoSv
X-Proofpoint-ORIG-GUID: pM7SMxFA6X6Lo5cxaQ3wB0P5uU8DSoSv
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23bde7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=oUkHkm2a-HuKAs9eKCgA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> Enable the OmniVision OG0VA1B monochrome sensor via CCI on the
> Purwa IoT EVK.
> 
> The sensor is connected to CCI0 bus 0 at I2C address 0x60, and
> streams over a single D-PHY data lane on CSIPHY0. MCLK0 (GPIO96)
> provides the 19.2MHz clock and GPIO109 drives the reset line.
> AVDD and DOVDD are supplied from PM8010 L7M and L4M.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

[...]


 
>  &tlmm {
> +	cam_reset0_default: cam-reset0-default-state {
> +		pins = "gpio109";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};

Ditto

Konrad
