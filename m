Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337378;
	b=f4NzcKHLXzXd97NQbOEA0yxSOY8wyZj7s8WiQpjAkMJ/L0omLHfeBint/26uxaV3Ngsk
	 r5fnDdzseCLP6SS315goe1iBp1GbfZm006S5SIxsCJcKNBbORdao4JR10GdNW+BtV42If
	 xHuCcZJITjy2x0aswtRkZVu31nUiRpppyEe71krVhaqkECLURjQPJKf1/cYJgWHtBwU3H
	 BKd6siHJuLTlkJiwUv7sj+c5QbujLyDIJFuKBNLOZ6UV6ScAZb/H0vcRIVtVqxb0aW8QI
	 4ywDAo66qnbBbCKb2dL86IauBpnEzHuU2AuVeibitLO9LC6Xo+q166neOqKCFH/fW3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337378;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6z5O8xI3q91pYnfZZEse3ZIJe41Evw7eEHG+k4oZ+nU=;
	b=LQ3Be1b0DBE0rGi5vro2VyxzkehGyANb90cMZF634Dy2DWZf6QRzhXcEZ9iL3i7Y4waQ
	 Py+GI0Ar1i8db+hjdoFcZKRnN03jDIF7dJSDC4yKNbyY/2Dcq1vf73SlEqbTQB6P1Gxer
	 T9UcUVmfvcAYdDFr8HvKHB4Qa39Ph0gw7nIw0tR6IbM4hGiRcKe4hWz8snfYf2DUl4u9c
	 CC+yK1En4OfKP1pH9AjcPoZ3bMf2JWC3U2l8JTHIvET0pwgAWjvHaIVmj16inmxhTyTE6
	 smtzT6AnxdQQLKN6QRb4fVpmrfy7LGPc6gIaUgjoVConVBYTYBmJ34OCYM4cIAT0yQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YMfHeVfn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cGSD3lY0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59078606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59078606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YMfHeVfn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cGSD3lY0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cmwm3917498
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:22:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6z5O8xI3q91pYnfZZEse3ZIJe41Evw7eEHG+k4oZ+nU=; b=YMfHeVfnqsHZc71a
	RDCeO9eiROL9wL4nSM8VPV8TLfVsorW/AyNTnHz6JaQg41vQkAhIwIShJ3If0XKZ
	qBNVlop/ul/mXWuawBT6tpPxlUNh+Jp5ZKzvLbfginQPmicV6UI+oDLcalkbyPkb
	y75h5t7Y3zn5fjJcqf/xtl22u+bnI92riaLYivf4RQCKIfUCb1MdGCB1kxyioFo7
	fmHTTjKqHVm06fY4thxpY4maS6UUtDLGHJzDRN8oyvVW+M+BgZfI//KVrrFBQ997
	0mRQbjAtTikCTKXtQeYT/iYinVdgeZup2VzpfN5Jx13dcAotNhlOOeFbXtkff+4I
	nCqhkA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgsb96-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:22:56 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so21595e0c.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337376; x=1797942176; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6z5O8xI3q91pYnfZZEse3ZIJe41Evw7eEHG+k4oZ+nU=;
        b=cGSD3lY0HkxKXwGVc5XKqYA3LbvDNORKvq9PeqH1KsmQv86ytLu69sCe9VeRrJx+oO
         JhHFCsX+uI6F2cARYQNkvm6PsMw8LnlMMzaar8pGavnWIwTVCISG0Tp2ylwm+jpmZxsR
         FSoZKIf2fo9Fd2AWb37t7vp8uWq+vCcwpMmRWn0E/WO/BipoNUW5DXT3ZNRtOUavWy22
         bCgrhHu0eqtOcRT14qi7yGP1i7/E4XX2CSpLVYrDsWyu69qYSxr+qWKi6kxTOQC0+EsL
         BCUrMgrsccXw33+wdRdKDz+GpsUJ3BUt3F2QMdWd6M2Zvst0br7FQy1sIYxNqljSz93G
         I0ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337376; x=1797942176;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6z5O8xI3q91pYnfZZEse3ZIJe41Evw7eEHG+k4oZ+nU=;
        b=GRgoEjMCiaKIo1qjBQNuajvhW/1eYe5OdT27sfL3zNDKCZDmGFCB5XyXHfRp716w28
         53fafwbjQgnSzfhF7Yu+Y4boaaXdqcy8iJTkQHtvoKCC4tMb8r99bxMxiK3zidflsydE
         RP8BfI8uXPyZK5bLlVJB5C2LYQWQcGgxdsIT7f7lva3EqAOgAOGQRmU4fDDfmmgwaf62
         Fi/H/lrKm7wEIx8XQxkvLJzqRgqvRVzTZgpCOHHTWx44DzEhNup1oveg/hZ470TaZD40
         aQqBFLW1hHnyLHep1b3dZcGbNUEeQytBu5w1yfYnOzZ10ov4ragpbfJpNPZpkte3dfZL
         G3pA==
X-Forwarded-Encrypted: i=1; AL+hErGsoqKpONB3rpi4QpEec2bEu28C0/JaQUCcgy8fjoXRqqVFo6oUivvL8JUrZMMKa9r4Tm5e2xEKOpGgp0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxyDtMgWlSmrXHZdnQXUzzY4n/lyxXrqkEg/mT/eyGzY5MAcBq
	GBFs70i+fj3ojEVsZyR/stKfjN2138kqJP3I9CxU4fdOTlzCUJwb+yqADhbMA0KeplZ3OSxs+vP
	WXgsp8hiD0ykSj/kbFZN0jeJjelmj2QRLHy8Bj0wnvZ7AYYcSY1wz6T4QcDGbIqPZB6o=
X-Gm-Gg: AZFdTZd1FowyVRSmxrN6SXCRgq5llKmZGFudv8SntSsMB11Avcio4DRa5jWxhuQ6x/2
	Tm+8gKGENMLr/f5o2aEM/m+QBRYVALe1kWA7bmNUbosCGx7339T1GYayjeTHqUWqG5xrEQ26Jiw
	ZELWHDvg5O3Kq9BfdgoLh1Z/Ydz1oWyAx2TXZaaoonARFVG/RM5qPLdcs4O2X12ZAc8wWE1RyWE
	4COLZRhp+6sqzJzf//tuYQap3e/LCK8hLp3F5FDF4kZEMaSAVXdDVPqgJgIcQaxXsACns1xQB2R
	iZVkU12CzLrKrm4QMmOGPy+QOPmF7BVeWcKHAt7ZkrG+kD50ZIPVGYCXpwH8iZ0uUwwHuLdpPzq
	kdcUQfRCB1a9KKL15lVmWm3L+vxFCAeuvdE2oiaYzP+w5HEElAgHmrXGNBgMCVILQiREnfKQ=
X-Received: by 2002:a05:6122:4a52:10b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5f1a16bf2ebmr569627e0c.1.1797337375653;
        Tue, 15 Dec 2026 04:22:55 -0800 (PST)
X-Received: by 2002:a05:6122:4a52:10b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5f1a16bf2ebmr569606e0c.1.1797337375120;
        Tue, 15 Dec 2026 04:22:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d47b1sm52969666b.75.2026.12.15.04.22.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:22:54 -0800 (PST)
Message-ID: <4aa62555-cc45-4d64-a494-f8dd8053fc2f@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:22:52 +0100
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
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: nord-rrd: Enable USB ports
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Sridhar Kovuri <skovuri@qti.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, brgl@kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
References: <20261013-nord-usb-dwc-dts-v3-0-bcaaf3faae24@oss.qualcomm.com>
 <20261013-nord-usb-dwc-dts-v3-3-bcaaf3faae24@oss.qualcomm.com>
 <ayEwQDyMEHBOSlkZ@QCOM-aGQu4IUr3Y>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <ayEwQDyMEHBOSlkZ@QCOM-aGQu4IUr3Y>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: xCMcVNPJ8gWzcMTp4hYcdUB1RbEr38gn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX4vy/QYXM6rOg
 MKHGhNAbTzNWWZJpP0nqyl1WJzhaUujVDqchJGn/PoZrVHqx2PpnOzb67pNG7tVi7jwFotmOrb0
 AIYjRZ4FXbgBjJzHwoIOhL1H6MM2G+I=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b213120 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=3WeoG2Pn_Lq2k6gmZusA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXxLBfvCI7+ce2
 tDv8+sTqZRcTbFGfYK16xke3zgn9RooAamcbaVi9ARL0o1gXNhmRcyhoXAFIBP5XPX0cucZ6C2U
 H0V+NsX1HxfJPaFxULZIbmtphATOj1m103PyZGqXaI/PxKo4HmOHbOXrE8ez3olouNYVG65GXb1
 bfPzk3Ms2z81NdVauyEDrOx8UtjKTN/ECtRfGIC+OVl+2Rs4tLhkbLQXfx6Riqo55cY17hYowqp
 9LJ85Pix/CVr2lguGp/KhKzCQmGke+EpH4MGdNzaLLJ6DJ3Potzd0WGbXY7oWZxr7q7x+6kzLYy
 2+wKqnED8bwxvJ0X9CbErv56VLNKntI0QFKsY9NufcWlbqX8SjJSgFuvTS5YwOUdWBBQY1/Z9IY
 MYwDSBDfBDCjnW9OTqc+7A1+4P0qjtmzb+g0KLNW/jrlAWuRhlw9mIbKwMigJfUp15D4Pzu2RAY
 mp3FHPkwoj29KKF8wVw==
X-Proofpoint-ORIG-GUID: xCMcVNPJ8gWzcMTp4hYcdUB1RbEr38gn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 12/15/26 1:19 PM, Shawn Guo wrote:
> + Sridhar
> 
> On Tue, Oct 13, 2026 at 01:34:48PM +0200, Bartosz Golaszewski wrote:
>> From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
>>
>> Describe the RRD USB topology. Enable i2c9 and add the two NXP PTN3222
>> eUSB2 repeaters for USB_0 and USB_1, supplied from vreg_l3l_1p8 and a new
>> fixed 3.3 V pre-regulator, and reset through pmau0102_i GPIOs 9 and 10.
>>
>> Add the onsemi FUSB15201 Type-C controller at 0x50 with its interrupt and
>> pinctrl state on pmau0102_i gpio8. Unlike RIDE, only port A of
>> the controller is wired on this board, to USB_0, so a single
>> usb-c-connector is described and port B is left out. USB_0 is configured
>> for OTG with usb-role-switch and its HS and SS endpoints are linked to
>> the dwc3 HS endpoint and the QMP combo PHY SS output.
>>
>> USB_1 is a fixed host port feeding an on-board Genesys Logic GL3590 USB
>> 3.1 hub. Add the HS and SS hub pair as children of USB_1, linked with
>> peer-hub, with the HS half reset via TLMM GPIO 170 and the SS half
>> additionally supplied by a fixed 1.2 V rail.
>>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
>> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> 
> Hi Bartosz,
> 
> We found that only USB-C port 0 works on the new RRD board (v1.1), and
> all other 3 ports behind GL3590 Hub are broken. Sridhar identified a fix
> that is to drive GL3590 VBUS detect pin (GPIO 169) high explicitly.
> 
> 	usb1-hub-vbus-det-hog {
> 		gpio-hog;
> 		gpios = <169 GPIO_ACTIVE_HIGH>;
> 		output-high;
> 		line-name = "usb1-hub-vbus-det";
> 	};
> 
> Could you fold the fix into v4?

Make the driver request the GPIO instead, please

Konrad
