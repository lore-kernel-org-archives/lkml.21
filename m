Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292968;
	b=B3HUhiNU74DEQYek/vzEd0YagUUoyAd6eZ15S+EjhpELzPHZfdruQm5dm68hnzQBWH5R
	 cqeTpurZCDfszub7hhBysuSNBNzWlPcCLx5MOcjNtZNh7DoQ4757ErwG1VDgdYnQ+t9E3
	 vGoCLRFSwNRq8dg53Y0XWNjxbxiCQiOk0UV1MJgkAhXXfLLohhwQKf5P1ZB2vM1NvU4na
	 b7rZRcKeG1XYAKMISxiGdNO/j+oqI7RyKow1/3So3jGqPR7hUKR0QP1KqOGCw29nTesDz
	 J6Llo70G7VfwZUO8U0ine0aFkKxYf+QRuYHl+RbaJCc/zNMdGMYZKhLZR9lyseormLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292968;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YXup39edkCZI4ymHuNMvC/6B8KSf3caiaOiEpXWV6T4=;
	b=wNlfYFWqHLHWeruqBTsycVK0IL9ef9jncvZvya1bU1KdBrZEw/uP6SG0Vyap90JtR6RS
	 Xer4wqqHjYdkCGrAhOOKzCOgWP7uCPYDOck7ZjTBNGY7oIRDLOU+Vir3eWRoH5f5FqsPl
	 +nDN/TCpzPFgxANIpzzqjVgWxJWF8L8bI9aU/R+033f8qUKoWgQViILF8REVkkPiuyu4Q
	 P5MJfxQwyu2t9pVZ61tnp1Qv6bcuLrCdm2W2zKcLZyBnGX09K1oS7MJmmNTJylh3BmT2Y
	 HzAaWNtAiAt3J9FMhiiPkQU7BtzqU8tJNjm/leMcmWEnIRrsnTPrGdpAgXpfIVpVRxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Cr/xo/UT";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bz6mKhLr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12BD606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cr/xo/UT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bz6mKhLr
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQD6ZNv3162072
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:49:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YXup39edkCZI4ymHuNMvC/6B
	8KSf3caiaOiEpXWV6T4=; b=Cr/xo/UTL+kXvvFldscwWPcYv4Co4rdBmHBcm5Ui
	zDuNWqkl2LUnh58yiKF1CO02uU4KDR8sPSBn2mfXHIRLib4t0Y83RfzNgXF5IhqW
	Kj7xJf4uI3gb1gNlife63O30JOhtkfh6McxAnE0s+NJnSLEKE/UHhajQvXmo9AZi
	z3NW2dQwA3MPdP5q17/TElsaXQ/RoIRHPc6LkxwW9R3yjYH0vuzPBcgw9f+Ti/qX
	wzFYpPCHY2njfI2NZgd/8p17+8P4sJjJ9b2E56QPiZ1hSaCjTukfMJXiD0pUeswJ
	rSNuRnUHi7zgbBFA86wMCs63agWinYvUPfCM8oo17JDPNg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55ygtm4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:49:26 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9538d0fc59aso850149385a.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798292966; x=1798897766; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YXup39edkCZI4ymHuNMvC/6B8KSf3caiaOiEpXWV6T4=;
        b=bz6mKhLrBrieIRrw3gdGejALBgAswrrs7Hx0lqVSNud5glxzSFG5yxlzCLeqmOWatk
         mFDNn9WuFCFWiD7br5NG602UMHlhcG+PQUy0R+OatsBdlyyGQpL77+UGv57PJXG/d6j1
         8v9k5QvaLLzL3GKWKnb+wgvh+5hUJBH1l17JhRvdH7upG2zboeYk+cbMY9MYrzb+PdPQ
         h1DPa5VRyF2j02gOxgNM+kqyQ/1AEozpRaVp7ePatTWgfNwJMekEm1RK0eTj64qNbMx7
         h30c6tVnBRUHcl0mYdMwD9LtZKW4A51r6r1xq5O7tE1OIIvohcXTL8UHk4hjOeqXkX3u
         rPiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798292966; x=1798897766;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YXup39edkCZI4ymHuNMvC/6B8KSf3caiaOiEpXWV6T4=;
        b=OrnOsqdplOx+sg0VyLBonuLoR+Q9c31oe1bW5+cnmKWas+bTJVEW8OqteJA3xn9SYT
         KZziv242mtt8oXO0eQfvpqRPmLvmOLi7IYWZUWw7CipQef40MZzb2CEGuOND7DBQDaj7
         MWOfgiNh5UwZJGBUUNGxN79DSCKDs9Nr7pBditLa1M9bKk2UKGn8ki+rnYfcKS/ycTjo
         ckO6OWsnPs/hnpGW3njAA2skvB4nUw9I8M4OfYikc0er4CtAJpo5+vOePsvObQIXa48t
         Yk4Dke/LeV7dkmKri4b1G8iWBu+Pz8I8xkNWxXP816U6ls2OhaJETsbD8oyomUKhV9/A
         /Kgw==
X-Forwarded-Encrypted: i=1; AL+hErHI0vRKmrCqdwTc999lEiuPlPv2TGtVvbVwRkvie0Ehn15IbJbIs6OGNB3GuBhWAGasny32sc1oJvOuj9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKr8ZDteC7IwQsxWxn56Yc9Cq6+jy4xQqN0Swm/zS+FIm/mjHd
	IS9kJ7NnhAbyLExHx6SUUmXijaVPUO1EnLmqr41xuOQsHg+xD0TKZmI+lIQ0Kggc90M7Py57GUY
	dwMlH2TRdarLxve6ddRh4Lrysm7Rgtx1vYtchq5ryUpJuGqh0uYEaNEq6JJQ6S/DxTeQ=
X-Gm-Gg: AZFdTZeCopINLsiSL2tz9lobfCsarwg5gr5qeuINYd9ZbzU9A0kFRrTMVooZOKLvN4e
	HScENAgH/TxCMjhOQZmhb7KjDJzwA8heyrd1+z2ekfG4CetOa7UTyqp/HHeoStyGQE6jMJAua2t
	InufqtqXU4/0VTxr6odoNvpUnqdCsfAn5mu/3VuwQ9tX8rJtsjeozDow6y3HS8px6iy0i2E36ob
	OyjToN8SdfQs4qeek7rPMfCbmXpAd1q9rf8VZ5fsbN2QDidYBHC13XAexI7eLTbo7sfprC9e+gz
	iOLAz0MBufGk5WI5l3BpFJO2Ud4FFUjEePYPrem4eIeLkZWZkhh1GhmemgiOhrOu4QdCu5m4vnj
	XMyB3O1C27AiHDyhLUBMarcRqYH6ltX9sr6R+3++9jz3WtuTWGZgK11llKp4dCK7qroVL/AYwbn
	kmeO9yhZfKxyxmOVZviwoTnrxS6n+MQpL6NFlzojAz1zch9S7AcXzqrhCUhfBRtcork3Cphlm6
X-Received: by 2002:a05:620a:3183:b0:94b:880:1cb3 with SMTP id af79cd13be357-9562bd1d74dmr2641397785a.46.1798292965906;
        Sat, 26 Dec 2026 05:49:25 -0800 (PST)
X-Received: by 2002:a05:620a:3183:b0:94b:880:1cb3 with SMTP id af79cd13be357-9562bd1d74dmr2641393285a.46.1798292965382;
        Sat, 26 Dec 2026 05:49:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5dd1325e0sm899120e87.53.2026.12.26.05.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:49:24 -0800 (PST)
Date: Sat, 26 Dec 2026 15:49:20 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: 26rote@gmail.com, Laurent.pinchart@ideasonboard.com, airlied@gmail.com,
        andrzej.hajda@intel.com, dri-devel@lists.freedesktop.org,
        jernej.skrabec@gmail.com, jonas@kwiboo.se,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        luca.ceresoli@bootlin.com, lumag@kernel.org,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        neil.armstrong@linaro.org, rfoss@kernel.org, simona@ffwll.ch,
        tzimmermann@suse.de, yongxing.mou@oss.qualcomm.com
Subject: Re: [PATCH] drm/bridge: aux-hpd-bridge: replay last HPD status on
 hpd_enable
Message-ID: <q6bmhl3hk6ipvshtwpahu26v3x6elpetcmxim3h47w5ruxzmcl@j7yrorftwwq6>
References: <20261129232930.353-1-26rote@gmail.com>
 <20261225235953.24982-1-gianfranco.mariotti94@gmail.com>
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
In-Reply-To: <20261225235953.24982-1-gianfranco.mariotti94@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NCBTYWx0ZWRfXwzr7REsSJg95
 d1trovJZBJ0KmU/jPrGUiXjtxErxrHlDffNrC+JZh9nZtKsJcmZ85b5/1STMbQlj2xmqC781GQd
 v9XDxBTiBsL0nPtwkMrqpMQJw23C6Gg=
X-Proofpoint-ORIG-GUID: 7IXw32XKO9ImIAn0b3BSMvGNWC6SMwI_
X-Proofpoint-GUID: 7IXw32XKO9ImIAn0b3BSMvGNWC6SMwI_
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b2fc5e6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fYkAxYkqnh1IWBWJHFkA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NCBTYWx0ZWRfX+cbipgOfk3z3
 PerSV1BqNVrsLWpNRUPLVJ6kHmJ9rRckSiOgiHGtayV58Qcsk1D+loBxVq/qzMk71XEon5OoJAL
 cECZ2eworcjRg0DRHGrwxOPgE/vgpj2W3ENRF0fgXy0Yoa70jbHg4EfGlDZSpaIFyN7/8ku1M0W
 6CsyA29sZpJCXklKtSwLNSWtD6bbyxUscdaH3jTE3QPwvasWjCwKMh5HWSrm34CZYnuNowzv8l6
 fvaKRndwAQgEjL6+kXOOk7ekgQbAXBd5X/Umz2CtGOcxhvBTD7J8yHtPpQmDClEHB26uijIpGvG
 xV20m4no2XOIXnlyJ5Zxh7I1RxRwCzsgledzmTHsD16y0id07A3ERcsT+uQHfNJ+fmTV0MEAYOJ
 E7iKEqdv/Vsprr8gVS/gwFd1uRnhp7rA5LjHlCHSlOi5sRESHoWPur483G7cPAFXIZxveUj/Mpu
 4NvA+SSfddZPo3lqSlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260054

On Sat, Dec 26, 2026 at 12:59:53AM +0100, Gianfranco Mariotti wrote:
> Hi Yongxing, Joonhoe,
> 
> We ran into the same issue on a QCS6490 board when cold-booting with a
> USB-C DisplayPort monitor already plugged in.
> 
> One thing we noticed while testing a fix locally is that caching
> last_status in struct drm_aux_hpd_bridge_data still leaves a window
> where the initial event can be lost. Because drm_aux_hpd_bridge_data is
> only allocated in drm_aux_hpd_bridge_probe(), if pmic_glink_altmode
> fires drm_aux_hpd_bridge_notify() before the aux_hpd_bridge driver
> probes, auxiliary_get_drvdata(adev) is still NULL and the notification
> is dropped on the early return.

This is a better solution and it might work, however I suppose that [1]
should be a long-term better solution. With it in place the HPD is
signalled when all the subsystems agree upon the USB-C link state and
the negotiated AltMode. Would you be able to check if that series fixes
the issue or if this patch is still necessary?

[1] https://lore.kernel.org/all/20261215-sc8180-pmic-glink-v1-0-09b35217f99d@oss.qualcomm.com/

> Putting the cached status and lock in a small wrapper around struct
> auxiliary_device (allocated in devm_drm_dp_hpd_bridge_alloc()) avoids
> that and also gives a single mutex to serialize notify against the
> replay work and hpd_disable.
> 
> Yongxing, are you still planning to send a v2? If you don't have time at
> the moment, I'd be happy to send a v2 with your Co-developed-by.

-- 
With best wishes
Dmitry
