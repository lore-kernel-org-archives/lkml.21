Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901822;
	b=nPsvIxa+ZA3F4R+z31vGFJNoz+CQe7a1IHumqS3UtaIU9GvPh3fp6TL+RkfYHUEnOeHx
	 ffVKY/TikpK5dWQ46SjaF0lf/ExK3cUqrRDMDmy9hPl49LhNCdhOfxWTOBCarJwP4nCf5
	 jC/JmK3+ZGL9I5Uv0Ol1WzgSjOmITFdbzrowWVqNCQE7Wzit54Hsoj1ldj7crAkKy8cz+
	 OOkuKNyebnjgEAAOfZpkCmjV9FlagUInbLrlJ755p+qBnWWxKrhP8XjsS4Q9OUtOm0Or8
	 2mHWlFKnG6QGTsnADevPsDf50xmxfL8j19TowgfYvb2g6HzRfJTkTWLPZV5VbPEGCQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mzerJrxBEtAsIj1D0S0oCTBi2BwAaT0KH3W+RE035K8=;
	b=jgvPYIoaxGC23LaJnwzK6n0xxSPQSa0h1qlpsKEKj3FnFk7t4hU/psOmm0EpMGu2Pgg/
	 bDR9lrpKihFQRHexRrQA36dftGd3nZd0Pm4MaUwLB+oiFftac2M2UTSxxTe9+SjfOaVF4
	 +xut/AGCkqKm0KqwODfwlbbwmuBxsHH+X9hROnP+kUl5z7pIXRqbLWYVgA4sAGVIdYev1
	 hzvnfr+L2y1b54ef315dDlQMmw93TjzH5+Qv0HNbdDnBNqK+QxN7+o3huoINOevG5SmPp
	 uMxFBZ/qut7LQMPagQT9P8M7vQFr/2cWv02sgpcH1tPN0p6Jslrk0Rvy5nYjpXAGyIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4ch9D51;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPtAPO1a;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7416E606A334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7416E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4ch9D51;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPtAPO1a
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8iSTf008384
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:23:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mzerJrxBEtAsIj1D0S0oCTBi2BwAaT0KH3W+RE035K8=; b=i4ch9D51f41hSzfx
	78jyDRwhnrCHqvhc2bTZhbVnudreyslqQ6kVIVLQYVkqD4dEOcKSDJn5rcDjn1iz
	7gvSkDSBDIxy72qT9eCIKFRAznZEuDgRUeo9Y681V5feQpDi9krFpgFIt6wEWdM5
	co4+kfPW/Uw6LqCGV+514YxjAs/5qZ/Mcmujl0Qqp/Go0fV9UeTu8ZgzyubSOP4G
	uynvpEdGz6jSqcyEuS7Uh7cRrGLccP1ej2Dc/FRJBjo7XXQTZf29hqNNlvIGDXAu
	o1CV6/RB2QSD0xFHWLUuIIyvGLFt321A1PE3W40G1qbIF9kWmp3A60PpUu8jBrtP
	G2PXOQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg03afm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:23:41 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3ad11f50so3995421cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901821; x=1797506621; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mzerJrxBEtAsIj1D0S0oCTBi2BwAaT0KH3W+RE035K8=;
        b=HPtAPO1aYSABdzqlbltFVjoYpGJcID8YX0toTDrOx/CGA0mmujlHB+sqnTQR66trdk
         pHzbscsEmcRlXrJ+IqSkdAHkfxOXPPbTFWV4uK+TECiQ4tmOT5SOoRlejydfmRbViTLp
         7yzl606ZWqSemnK86KnGy92fvpfRiWMM0A3BUWigCdKKehiOL9/ZItLXxNU6xhXRZ14E
         F7sf/d3RH5RBVJ7jtGw3l+v8oXD54rIQEhjmTiXEcQzdHHEA83txH5CqLRMvSPmhaCOk
         hQHqlmBDJgSHjnBgQ748Av5iaL3WPwKgYLV2mRIMpwjlhgzUZ6jB4IH4VClyuMDXMXbd
         D6gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901821; x=1797506621;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzerJrxBEtAsIj1D0S0oCTBi2BwAaT0KH3W+RE035K8=;
        b=CH8ozVjtlBhFB1n4TtcVRUpYei3JF0nQLrA05nsjc/SWvSAKFkojK1k+h7iontR3TC
         dyb72POV+HYRqDiu/blq+vOsqC+Jm4z1IU3NC3qtRez5w1bqyNHvR7bmlPGz2kMcYuGG
         4Adqzr0Ob9Qwq5EQ62VcdAEErEgXGhKYw3vFruIOoa9SWeQa8ps1PXs9DpwRWFsI1bvE
         Nn/DpobLo5tPuVw2fc4ZTg+qJ2dO0zKI0fp3vWOVvb1/Xm1hk7mU4hr52cPx21XKamLH
         iHr5+xDi1MVliYyBzV8JTaxNmqY2i2grq9magPCFw87Qz/REBf9k2nX+E3hc02Slu73L
         CLOw==
X-Forwarded-Encrypted: i=1; AL+hErFTXH5MYDn6W525mwNsjRQlOfueno2pDX+O+//BJrn71zPW+RRcyOcJhtExz1h0clDJFmZIT6Muj2NiDhc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/x4VbN3+neegI1byVvihs5QRfpUjyeewPvJsvM8Ox4cs3R0dZz
	5kH4xsnvmKFXcQ5i3/Mw6i7uiO46lhuMEnJwkrKvSThfNQIOkzIOsKASLxEX3BzZD2P5mtgT/Jm
	yWA9k+UCL48Grpgj0pTV+bZsZXXfEmHuGZ27YnoRJPTiktMbFR3SCFlywDnqDfQJVj8c=
X-Gm-Gg: AZFdTZcRRlty9ac7qKJ+hmQ14PWzV8G2TXyyYFJ6mZ+2wN7FI1y+3PSn9DjymU53fLW
	0bZqsuSdoJPPvRjpYqMLnxweBPJuLJH6frgZhbZJgq4akJSmT35Hd7uwE05FMXH1N+oF33Wp43Q
	s2L2uDN+G0ZOSpzaX/aUVNrcrbu/ruqKGDLVYBMVAWM82FX+h1pf7mwKWXhVdEF5x/XazvYCDSW
	o8Ip0yXOS6P3IcC4SYstSKnA2icfSsk0r4RAWk9qZ4/iy2HNAPhpSXlL/o5JuqLU/cl4L5wemc5
	G6KyuIP0E89ezcOF39xLUu3eg/8gbp8ki2q6QdFbVSj8wsS2gb6vRj2dvZ2yAYprTl1+yoqBO0b
	ykmwAClhxtNSTLEXtJLBUGzv4KAOdsmTnqXpPCrUMbmT9laGYgie3FzBjpyESWeBFvAeLbiE=
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr62293411cf.5.1796901820885;
        Thu, 10 Dec 2026 03:23:40 -0800 (PST)
X-Received: by 2002:a05:622b:288:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e85095619mr62293091cf.5.1796901820303;
        Thu, 10 Dec 2026 03:23:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8153sm178131866b.35.2026.12.10.03.23.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:23:39 -0800 (PST)
Message-ID: <a291e06b-975d-402e-93da-6dbd8a5a432c@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:23:37 +0100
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
Subject: Re: [PATCH 5/5] arm64: dts: qcom: Add Kalambo LCD variant of the HP
 EliteBook X G2q 14 AI
To: Tobias Heider <tobias.heider@canonical.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-5-6b44d2dde1a8@canonical.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-5-6b44d2dde1a8@canonical.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: re8tTbwJrhzlwr8OSqT6uLmYMassed_-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX4G3LyqVBn7JY
 Z7qI7O2jcmQIGoQGcYKTAAujl+3rxWGFJXFtNO05jACj2C8pZ1t9rYYcVbqjuy2IOI+m65oFpdK
 D4MkL12Zb4uFTfZU683dxwYZOp+zS4+HinxdYPjDvoKIbO+7PYH8Y2/7YY/twdT+kt3XKF2B9CZ
 /0Hqh1i2KtgNc9mKCMZ128+fnPjRVuPdrm+C8VhWyRFhOJyk0xBr4fWhKqA4YtMNy+GdeMwpzOi
 OOSh80YpqEoY1pINrTIM5O/0uDVcZIXaYGYRZU/MO9QC2h1FIAAJ8KJCJBUlLTvWOdLrFpKzlob
 E68DF22MpbEu+T2z/VXBjm0Qe9eybUE4TQquynUyqOP4au0fSbH9RibEAak2eZZCkf/9NOO0BG6
 lgGRoHi2JP082wK/Ipj96YYxYHsLutoJZd1EGDI46mVe2ZGHslwXTpAxDEDBPbI2unFvE3lnO1f
 npSqs/Uzfmedukxt8PQ==
X-Proofpoint-ORIG-GUID: re8tTbwJrhzlwr8OSqT6uLmYMassed_-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX7Gpo0t8NXOPu
 8pSfYt45LSd8XhH/jZ2022Xy7VRpufQzkVfY3gb95fpJITOR+5HCAqcfxXLhbkwhVzBnTnPNAlu
 p8esro7EfwmaL4yEfO40w7S6g8DEywE=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a8bbd cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=WIAUSF1VMX8XG_AsndAA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100045

On 11/30/26 7:19 PM, Tobias Heider wrote:
> The HP EliteBook X G2q 14 AI is also available with a Kalambo
> (X2P42100) SoC and an LCD panel. Add a new device tree variant
> reusing the shared x2-hp-elitebook-x-g2q.dtsi.
> This model ships with a 1920x1200 eDP LCD (AUO 0x9db9).
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
