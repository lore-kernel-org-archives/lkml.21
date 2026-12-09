Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834611;
	b=hg1bT32lmUB0XT/lxY0JNt5F4eT4UPHgnkE2s9Dys3W2LqwSQKToQfY7LfuC675FQ4fi
	 lomz/DhqvOPm3u0NCBSRY7sdJ2tQRn6BptwPFrO1C+DkdWfyvHJRYJTQyDc8qdR9urvaR
	 zgYg44ReJKHwnJX0xbl+6hE6Dwd+rGAqA2zmCzTW3uYSE1gy4bo7nt/mU00xYkmB551na
	 R2rHmMdlBP29ZYpy2hSUFSzXO5CiaWkoqckOex+mdm0Tp61C06fKREymAgcStjSn/44gI
	 8BNkDTuPQjZX921tX6hd/G9rmN2G8Ldmlm1dJPKsGcAbuj9pyPur2EJ0b1/csEqWa0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LM2eVmU8likeioR/5GlD2kAE8eHYvR+OvftVlZFIENY=;
	b=eF9oOM1K015VzcQ8hW4MaRMZGjY3rFMUGHfzAKM92uO9f+ONeG9s8oF6/nHCe2rglukT
	 yohJFZHNLiWE9GYa91MxN2/V0sNrOVbvO8ypmHA5BIcSGSA5NSe15KM1Tt4POMP2RIJ6U
	 5pAn/0iVP8lXEdEZhyHxrCU1u6jk1qMPlu77vzrGtOXnmPu6O2TSmHStDM+bE0f+qV9+b
	 Syne5NOqd0w/YT9GZi0JuNYnZEnE/C3/uQms/MD2/KxHjGUbI7U8HzTd66KXB+BeaV4B7
	 NA4RrSTVHBjGDcCQytvMSZahhLCqWCY9YU4LeqQm/C2BzyDEg0ZH7/FPOcEXUxRRmfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UkeRYqTr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2ZU6hw7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C9960A2627
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C9960A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UkeRYqTr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2ZU6hw7
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GVsno2324233
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 16:43:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LM2eVmU8likeioR/5GlD2kAE
	8eHYvR+OvftVlZFIENY=; b=UkeRYqTrOCoN3RK0du8RWe2v5cxZz//1nYXm1kwW
	VvaWQzuCheh9shRMqkHyQVxS5IHqsg30F682eeQAHVjWvvnL+mfSi/6av5yvf5kv
	rUTuc/z/v7Zgekv2MCUm0hu/HzPeZNOoJNzZqkK4IJixhgi2nJgKatjUF68WZ6I7
	5vDqjOWihGQv4oHygUzVwGHZ58a1DDYULa5z8jNeN2gPnL00Q6zaDcYJa3lm7uHV
	xiWxz69g6slApAaOXTysZOuT3jzJd2+lEq28U8xGsn3F5dClddyVuExBBJNQ1mXh
	reMT9F+3OI48XoWapnPsb/+woW5Dl9i4Y1Jlly8bhmiImg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amjb9q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:43:29 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c950b47ffso19036571cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796834609; x=1797439409; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LM2eVmU8likeioR/5GlD2kAE8eHYvR+OvftVlZFIENY=;
        b=N2ZU6hw71Va6vEd2fE0L9fF08fRhoM51yO2SWyt6epHtw3C/LvyPxhfGBa+GDI689G
         U7/BcbW6WuCrBJcF6q6ZTDTkj0ZC+EzFRgNf1gienyFR1Y3U4rvE9yWNzHGqZcB6WVkO
         YN5EgbZ0n+cz+lCgKp4BhZdXQRFLNg4yKYELSc+al5YXh5HQmCcNtAQclfFeh6vLM5Nm
         maMJjI8cvUIEWjEHlLLwqvagnqaFDqa5cL6NifxxTNrbFuZntDfRyneTSjhLvTcUfUD6
         M6SruQx+EcOgoHWXdzfdV0t/ig1T6VdjgsRPBaJE8IUthKJvkg6u1+JvxfvRnrzMVqNJ
         zAag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834609; x=1797439409;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LM2eVmU8likeioR/5GlD2kAE8eHYvR+OvftVlZFIENY=;
        b=vHuP7KsgXhHzc3yQXxOgN8YeFmnqZ2CZz65HdBbuJitKVt0S9/MCIDPGbj3tO5cPoT
         L7SzfUNzJY/QwRS30PEoN9DAksw6nekXIgYAaB9fY7KpKaxjIrszyRP88fVxWjPraKQr
         XUXj0n5BEnJwFB3xUc5EYtex8h3DCibfrb5EJXDtcra0KBRRhYirwTiAeTKEosHuuaWL
         hobNgMmhjP3FkJ/jLuvp424iQHW2ToYCZRLCEkVMkbWodEfqTW404XzMDvEx0IQwAPlZ
         E6a89j7Y6wTu/HUUyUsgTyZRDKxh5dNyDRJJzlYh2o/aYxzpd71NnRzk32srxxnKOBlb
         jRWA==
X-Forwarded-Encrypted: i=1; AL+hErF2gedlRn1GwosNdmGeEql14tn3ZNuwrk1PlS9cn4C4lJBJefZJl00Wu2puXLX30h05kMF96klrfU4md98=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VC/XLK4rVfBnzHvfQXvyj3B63/D+q86ojCfs+y4adX43kmLeC
	44+IXV5ITdCgzofXTwQiQyWvNfxErL2zKxROyVBSZnFLRHgsMfdCzgwmmDxcx6sd5C8kapKcJzd
	dbBti+OrK6Sscy2BkgAsk3mWAt5VThsLGiercIZALJogZ+jML6L+tYKItr6tQ2d2p4/w=
X-Gm-Gg: AZFdTZd7wqUgXoGOuHtzbRJx6Am+oc1bPbI5lj9KP0Tk+qBVwRWLQgAGrvGtwCDtqRG
	lwVl8OM2Htz/E36Ipa/iUd5QxOzIMFjYZ00uv27kAYEzERZYPPjUDWrRfeS1LPTj0aRJMnxKxxz
	or+IsuK7Z+nm7I6OvK+0Cq2glKUeLNRbmkeFn/XkC17sqgFkWHiygdFxOUQUdku1oDjX9G6KNSU
	ZNJOAiCA3kYjc7aFBD3idTEvfVSddmyfYLgZgiEEqCRYjINvJxgYOZxOj7oX0aq/YYd54eM/YaZ
	6hSo+w3WE/Zy+9qdxTaXw46UUYBm5n/H+/ppxXneEKpgwpXAakfcO3rVT0ZFT4lsYpFj6MATXFR
	M6MmgGE9fHSTsaB5jXO1Ef/7frzpewr/o9Gq9MCTBHvXRY6WAWKPl6ZgEKP2nwIIdsaNu
X-Received: by 2002:a05:622a:2506:b0:54d:ac62:b7f5 with SMTP id d75a77b69052e-55e7d8ca179mr45974741cf.3.1796834608783;
        Wed, 09 Dec 2026 08:43:28 -0800 (PST)
X-Received: by 2002:a05:622a:2506:b0:54d:ac62:b7f5 with SMTP id d75a77b69052e-55e7d8ca179mr45974271cf.3.1796834608271;
        Wed, 09 Dec 2026 08:43:28 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f1e9e8bsm43349415e9.4.2026.12.09.08.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:43:27 -0800 (PST)
Date: Wed, 9 Dec 2026 17:43:25 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Stephen Boyd <swboyd@chromium.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] thermal/drivers/qcom/tsens: Do not arm a threshold
 outside the trip range
Message-ID: <axmFLZJuh9fJ64nZ@mai.linaro.org>
References: <20261206230508.629715-1-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206230508.629715-1-julius@bairaktaris.de>
X-Proofpoint-ORIG-GUID: yBmoYFCcfEmcLrWE8PoFIb8zAfJdipho
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MiBTYWx0ZWRfX7fl4Q8jwMbiN
 O0diEoBc2YnZ5Pyo5w8tbXqSCJhvMUGhxbC4iMui1parmwn70fwBirwXCsZyV+lAU/XwkzMn9AY
 PeD+4zC9yLGq46an5YCIc2VG4PaQqAnmIzUvgW1BoJGlHb8JdXU7TTpNOavwaaE0seRL+hnXoJl
 WYGD6EOzxyn7GV+vsAg6TjiW5jH71nBvzdoxN9lhfQX02ZwB9roUrQst6d+5tvGumDlW4zuKMa8
 Y/WEqdWC5iJhjacIGVV7WIlQTAWvwgRu9NdjY4GdwORaKur8LQ4euQ2FYvd2UKCPoJSzMxYa162
 EpFETiuFHisuOvCc1UTMASJtRpAPPRF+aXcxVC9Bs7DV/T0TNBc67Hcrb5LIsN509WcbIdm822k
 ijZjV6RHVqCZN2WF+llcIwIvVj7bXDVKsaMWLWkcADYnzreMht55dwG5JG8qp6PVmiNKywahU0v
 cqGFh/5FC6/kKy+JH6A==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b198531 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=lUH9N0Gdr67yKwTaVhUA:9
 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: yBmoYFCcfEmcLrWE8PoFIb8zAfJdipho
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MiBTYWx0ZWRfX6LJq4WD1apt4
 wCBzb8lm8AUcwVxBMEUvR3HiXm6eKQL/Ag4Sjm0uTTL3+yy/uaC/8E9Q6JXACVAbwYl0kFA1S7Z
 B4F3IgsO/nVpHHRTyTIFi2eWMX5ExtQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090062

On Mon, Dec 07, 2026 at 12:05:08AM +0100, Julius Bairaktaris wrote:
> tsens_set_trips() clamps both bounds of the window to trip_min_temp and
> trip_max_temp and always enables the upper and lower interrupts. With
> no trip below the temperature the thermal core passes -INT_MAX, which
> becomes trip_min_temp: 0 C on IPQ8074 and IPQ5332, -40 C on the IPs
> with ADC-coded thresholds (v0, v0.1 and v1). Once the temperature is
> below that value, the lower interrupt is asserted. The threaded handler
> calls thermal_zone_device_update(), the core computes the same window,
> thermal_zone_set_trips() returns early because nothing changed, and the
> level interrupt fires again. The same happens on the upper side, from
> trip_max_temp up to a trip above it.
> 
> On an IPQ8074 with the lower threshold of one sensor written above its
> temperature, the uplow interrupt fired 42555 times in 5 seconds, and
> the handler neither moved the threshold nor masked the interrupt.
> 
> Arm a bound only when it lies inside trip_min_temp..trip_max_temp, and
> disable the interrupt of that side otherwise. -INT_MAX and INT_MAX ask
> for no event. A trip outside the range is no longer signalled by an
> interrupt and is seen only when the zone is polled; until now it was
> reached only through the interrupt storm.
> 
> Fixes: 634e11d5b450 ("drivers: thermal: tsens: Add interrupt support")
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---

Applied, thanks
