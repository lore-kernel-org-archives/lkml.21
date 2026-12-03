Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304575;
	b=3SCZna0AjfYMihFc04j6N1aQ4v00CXtch4CdyXKm9tDvficGcDICPoVahuzmLgVrzwAh
	 y4mJjAz3QOoTVeDHfUVoMLE2bhqGbwgErWLqhyZyhBMe8GYBozLlOFycboxh8zDmesLFY
	 XWXY+6dBnF4wGMsc8jqg2Onkur68pnZso+FsYb4Fos1tb/E81jsjo03fkPtFjAFSV2ZmQ
	 b2w+9DpwV3F/eVmuj7uu1scRN5G44XB3ACA1WGo8ELGxoIaNjFkSAZDtsuh5sBzuP2Uwa
	 ewXvFKmluwL0+M7cXGDyTmjCw1UYPZlflXqTDg7wWNeLtA5S1nIQv0CupHHeGtmuvlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=;
	b=TPR0eKvnK+V5ftDbBRE73THam4qwmdOinFOi+Bu0EPc8yHxNjDLbZFVW0tgm5GZ6qb0C
	 oW3h8aQPa8dcQl6Odozwsl6KWIVvCm82m1sQq79GzbOSbGGQC0b+7Vkbzz4XfY82mR4eL
	 vVraFWHR12tiEaHfTBRDYXZaOuPUr9hRMNtWw+qH6GeD0lNmrV9aT7ZOU7nSnUWlaavZq
	 7A1ok01UgvtQIdvm/WVN7qfRUUuC5hiqOxDX/jFxYdxr69Y8YM74yC5ekG4fM4sDADanN
	 50gtB9n+XZ8bOIqx696sXgxe/5LuOSwbkM+IApqClz1keGwxsDD1MKapYExcXjL/6Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7C2p5KJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFKERHCO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5E7606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D5E7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7C2p5KJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFKERHCO
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGV3v3485571
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:29:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=; b=N7C2p5KJ+1Q6FpSw
	WH07QzcqTwh2CQ4xqvzeOQysJ2C+ri7TqUzI8dj4ac/2I8mWki61VepT5U/ZC/7U
	fqtcFZDUxrgtiBS1LRt0F0twlqz2o5QA1TmAoQZsyO9dUUJ4MNdGgYkkBZXTRU48
	mjP8XQuhT88cc0+eE01qeWpUOXUpJ4TZ3t+BmQPLMr0OTCHUubS3EbshV0uumhwa
	+GwzALr/dYakO8yL2Sb2K1NgtBLTFOcCPQNeRqgsnqFVfTVszF6ZcbvZ8+jzXnWF
	bkWXA37B06O4cDbN0yxXZVvNLeeQc8MuVc4Mt5Dm6/IjhxnUMpb6n4b5GPc2T63z
	37MKqg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41ngp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:29:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a7401e7a7so20070385a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304574; x=1796909374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=;
        b=GFKERHCO8an12gRuaD94k6kvNGyDe/27ezjM3iYGIMmf0c1GglgbotWcl6NX+B5/dx
         o9/l0yGHktcTt4rzLA95kySzavl9cgjcdxwt418PC9hBBAL5x5IbquXbIb4IsjyB0A5I
         QZHQjzrmL2aPBP0nbYyknmna1igiEVzeGX/IaltmJgMHMe7PG3eVUnuJGX0lZ01+8TyS
         mAwJqN9HTo68eeBPAQ0Q06lY30zDCdMgVYNrRJKlqeuTzhkhEB9+EdkjOLS4eDDJ720Q
         rvd/67sbYvYz/kDcZlIJzohhNniSAnbarwD3LB+lIqRxvTcg6xCS1uk0JySopz74gxns
         tQJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304574; x=1796909374;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=;
        b=VSee683mzIeijZ/uK2cF7dMd3i0iwogG72E6x6TXlfHcxVcmVwGBegV5sA/2RMbpDT
         WWFjOUQUq4UVPemijYxgamNQpE7OuxLjeFJ4DnLgvfQyjJXP7svAFrvKx/WcbUlqw/B9
         Bcq0N4CjH+Lr9Nx6N8eirNMkfpQVXNcKWyzmMc3IkX7EQM9EX0QR2jZVvG3A9QKhflJ0
         K4M2SkQLKWnAxIReRR4RKtcd6DTHplD8v2tV8clZ8N1M6REYbPk+VJDYsNDmBc7eO7Kc
         y1A4sP0cnbY0Q7DuX5unKFrP0/fDwDoCCuFa/zPxRGa368l+7NbW8pPnPx6gzeQ2mAXB
         6sZw==
X-Forwarded-Encrypted: i=1; AL+hErH0yF2000/EkvyxKeaSzIWxbt+ciWDgc67sE8ZVo45IrMAapzyk0YZOV4tFedL1DlmyDwkNlMAPUqTv6fQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sZFVu1sWnoW/4AV66hOASnIxraQoEoZzoD1SQjZddhoxuzRWP
	UyJFHJwblPqJVukppo1pfSxuh+Dwt3io+os8KxAtLmykZgZsZ+PQDAx4r5dM2UC/wil3Ac58CNw
	m9lGkKYVim9hJzAYcQN8zz79iNHxhiTFSH5Q9Q8azSwFtkM9iGL1DCsYXCUsEVG+8D5U=
X-Gm-Gg: AZFdTZf4WhwbAsMPAcSJ26874HvxZUbbqYBx5UOMjdHkU4gcuFZydX+yECwn/32O4yd
	5wxhBz1vJYmjB/gJx8DmIncjk97QpQtePO4NqHrsb5+Sd0PdoBxMsQnhqX0mpsh9GHcbgBIM0Lh
	CWEV4Ub1PFJdrImuY2swctfGqccHknExsUexOg4PkmUOzQJ7lSS+8Cey8/6SGjabhIZ0TmEsr7w
	Y48+NeBqRrwWWe6o5F3KKRetWXjqRaGa+F2r8o86cE8HF2LsRHLt25c+BLkdneNLkq/lkfpjhGN
	NhQoKBPzeFvZOwr7a8vYTgH7LxHi2uyiImNaNwwt/hg7iEn4zTBwGaalUomWHgvw7ItzkKSzebp
	2MTghGik7cf5n3dDoFi35kR6AaKlFWa/KKgeUZ2G6Pk85aTP2JeXl2fAcz6wNTeBqzk0Pew==
X-Received: by 2002:a05:620a:1230:b0:939:8148:1e3d with SMTP id af79cd13be357-94a745a86b8mr286769885a.2.1796304573767;
        Thu, 03 Dec 2026 05:29:33 -0800 (PST)
X-Received: by 2002:a05:620a:1230:b0:939:8148:1e3d with SMTP id af79cd13be357-94a745a86b8mr286763385a.2.1796304573154;
        Thu, 03 Dec 2026 05:29:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:32 -0800 (PST)
Message-ID: <2d098e6f-fff8-446d-ad97-586cccddf70d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:28 +0100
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
Subject: Re: [PATCH v27 08/10] arm64: dts: qcom: Add psci reboot-modes for
 lemans boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-8-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-8-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b116ebe cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXztJYQbpoVM+9
 14RmBfjmAOLDv1mx5g+IfHpUB/RDvbMzCPoEh3ZD0rkUtM325FAD4NWNzjJJB45kI0oOLegRMR7
 vtmYU9tAgVYPcFWlpJ0cgd4bHw7yIvzA4TXfOnZMVldjfTpoAQoYiew7c1GrIcK68jUcV8jTPtZ
 3CpfG2uPohHofV/tb7DljjcoM0Vxxgf8Vn7RI9rg5ABnIFVaH72U+0hgkSbgyNhNVXYUdETopNz
 WdPADhny9n40551fBlYG834dtzCf2H+ktP0WRGxcK+zUk4dmM7a8C2cW498oGYAG4T/Wzapl7xP
 XXUX0/wio6mbuQryhVUSmMAApofhChbe6LsstsD2vsaiCPHhye2fiakajCfQDE0s0XbIcWv4SdR
 M3jDWFDEsr7M0dwSJswWHXRb6dWI47Rh3Vwe8nwYTZAK2J0z0Um3tLWSxQxtHK/k+ghWa7najyR
 6Ao/CeCUT2VwtlcLmOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX+m8gOfQZ1s02
 yn9wrPPFSwhZJXM8HJlEwkuMqk57kBuyFl+CJignUB1wO2KwmdZz6jUuVMaLA3v7E6e2Jgtc77C
 fNLcT6RL7cV3jiEIu+sssJrSoo2Ecpw=
X-Proofpoint-GUID: PNjkkDxuTvUNps2LvFdpdtGqdrsVBJx7
X-Proofpoint-ORIG-GUID: PNjkkDxuTvUNps2LvFdpdtGqdrsVBJx7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for lemans-evk and
> lemans-ride-common(sa8775p-ride, sa8775p-ride-r3, qcs9100-ride,
> qcs9100-ride-r3) for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
