Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545981;
	b=4OjmyT54ZffHdrHhlaWJnX9U8KLGecj4EI6xga8Fm6eu1O/C19haZ7ZKzmchmQS/Fl3j
	 XeNlX9y24iCijECYxrSHH0kRgDeZpGsYanb59hYymyP+WfYTx00AxSYsKFt27mAbJovnv
	 DOaWKs8dxlWuAQ0yLlTTu9ydbIrjzFFh5hCg6ez159pa0oWb8z4iWsGt8OFEyrjnI7Hek
	 qEaPJu0dFp6Z7BO8l6pn0bdeHHFwh9Xf5J3KNicYZYrvs5yzt4oJuMQMcisEUNrDSDgCl
	 0mDFla9zk9eH52gZPYmwF/wNhn/xb5uIYLX2lcqGGopTDEKtrHY3X3zdALGubJIthTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545981;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P+7LNjH3KFHuzorXg350ySlW42WAt3RaCpsINzTZn98=;
	b=HmbZC4bnwfKUw2wMNi5ud8b1N3yZ0jHywO4n4yI6oIA1XZPx1tgZKgUj2mhAyL2JKb7V
	 qeE2ocQjVdApng62RV0G6aYnqUkLpxEBd0+SdXtFq06s7QfzrtTOX1UOfGlQz3m8tjcpU
	 bKuyp/tPNbM2QmPRM91Wwz81OMtIMNEo8VaXebj4u7x1WgUSs1+m4FFgYGM/ymi8tIcQi
	 go9hsJX29nVmaqoM66XiZ5buu8CNigeT3Gqoa9oDA4c3k4yepNB67ly/UNEu0esw+vlpf
	 PKhuzg8nQirNzr2sXOnh0KNPLIQzwbNmD3yDL3PLb/C4KLSKOUGnsvolippVnlCX63A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E227ld5d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFVe27p7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D406F606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D406F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E227ld5d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFVe27p7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHLoav43804320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:19:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=P+7LNjH3KFHuzorXg350ySlW
	42WAt3RaCpsINzTZn98=; b=E227ld5dEhyeoIiHwrHyoz+1TEGLo2jvK0hr99Pt
	ikyxF4qGMIaWw6q9o+Gd59VW/jM5iV3ps10IN1ccMn2wUb1Kvs707WkWtf9sfDz8
	PJwZqM/8gWGu0SEzg0BVr+Zzc8c7VPSD+u5evAuikOjyLE8dsQgwDmfjLoOL+5KI
	JD2dhlZp37OO6o85G7f6reeLQJjVF6QCTOJqH/wgSVDIWZMrVGlGkNTNys93xQa4
	9qzLMM95md7JeORV4DCV/AhWB+4mdRJoEqDS/oYXAzc4fHV64ypHYFg2ay4f3Idr
	s86CeBCBkKIajPze1KtnpMlEq1+4lI0PslebEWeGQQmMig==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hrnar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:19:40 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so276110685a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797545979; x=1798150779; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P+7LNjH3KFHuzorXg350ySlW42WAt3RaCpsINzTZn98=;
        b=YFVe27p78XYyeZ3ktoxYdnYKI+KTQl/xn/xeyVEuJI1OAW6uBAJl4HPg113i0EPcwG
         lUHRX7knq1LoN41IttwdXJ72gD9yZ5nJxL3rTf1aklC4Yx7ASL5hMIr2hZRh9FPIVq6M
         aTXTLzTLPokVJydH8Sq1BrW/E6mChymuB6qKKSVMwq4Cq4fbdPpQaCHNpDjksy/y3i7s
         L0F++gDzddhafkdBzBB6ENnGF6n/3vckFTe1Ol1pSU9peJa5ZWy4iNpfBaEjOWyABWuX
         nZ5r+daXHW93wMjl7udH0b7BF/2a0j5XUAYKHRyJL1loSRBnLJO/CFEYgqzgTU/2albH
         rJMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545979; x=1798150779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P+7LNjH3KFHuzorXg350ySlW42WAt3RaCpsINzTZn98=;
        b=MIT+uRuctEHAf6Juivn7sxIBhrG2nYVg6LvV0LIzTolC56AwDKwaHNrzvBN/9fx3I3
         FGW4v+5Dntn/tDEx8+3izqARssMosqMXmPXytdofte952ciOWzTRGuJUH3VcJinT5MI+
         0bIMG9Bp8kABc1wNVGsmowwLBWtrR9y6+knU+p8MeQbTfEORyDVxc6KZOxD8ka8uDOrE
         Zy5eqPXre3wkzuusnluTIPtIOXm17/8Hjwvji+kBAentUYwrarO8PgXmS/gBMrPECHMU
         jORrBGE0h6SVeDs2ugDuBNZAft90CaZ38OiHcoWYUyObHRW9dusqOwbGB0BvJGgevZ0H
         QD/w==
X-Forwarded-Encrypted: i=1; AL+hErG4+vGExA5OJrpZe8faw181Esu7Lyu/k/JTuLmk7Y4t8tMGCvlRGJUxyhAja5VW77WiepprXlPue9FRs0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uECzQW2GC33NAN7L525ybtj/XHR4y5LbvwABFoE5jZeKVhA5ZNC
	1vcR4S4pUSPrXlDP7mJ4RB2PjfWDXv52egGee/T4/KRakEyD9k90nBtUPSbTz5oaQ0rOfUY4dcH
	hs/4FOE24whkZhLPnOuKkakqJ+utydXiwC6DeATQ0GnXjwJi1hm07JMQeKgMupyDXw9E=
X-Gm-Gg: AZFdTZdjVwo4+01FJsg4RRGHP2pMsTU8aZHDEgMFNMICtzRy6YN0HOJjiXDKH1S3Gmx
	t7ySiJEe4QfJvXM1JcHjTQ60o/Mh/ur9qxqdwh0/O/mwRK5Xg7CNb7fC7jMenup1wh3J0SMQ8ZJ
	+8jS/2CbvkPQ2bzPsCkEpAibx1dmHGs9QxKe2SU4WIvJkigT7UWh8Cspvrv4C31asnwyzFXALz5
	zBLHpIKQuNRO6HwrrhrnK6q9mhbucWIaczJXbperCpfmTF5XeAB+zTH7UMeZmG1sSlowzUrlqVP
	mi6EnfLN5I3LsDz3/5Dn9+wvioSaEOWKGjhPv3W2s4l69YOOdb6hKQSxmNVvzKkAsaHFQ0qLWYY
	tsNsEZVhMngd7Ho8o7445V+uNZFuLnoyA02vRvVKMnduawuuCNvAXKHw1egkcMOODwUK3PtN5gw
	GFAdEP2zEoHoIh1VRfkUcyLg1TH3RU8PmtxbcQm6rLnypO16fwbyKPUarLXBIW4vK8l5VmI+BC
X-Received: by 2002:a05:620a:3b0d:b0:94d:ae2d:8a59 with SMTP id af79cd13be357-94f126c97f7mr433100385a.67.1797545979003;
        Thu, 17 Dec 2026 14:19:39 -0800 (PST)
X-Received: by 2002:a05:620a:3b0d:b0:94d:ae2d:8a59 with SMTP id af79cd13be357-94f126c97f7mr433096685a.67.1797545978511;
        Thu, 17 Dec 2026 14:19:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272371sm2076628e87.6.2026.12.17.14.19.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:19:37 -0800 (PST)
Date: Fri, 18 Dec 2026 00:19:35 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Niranjan H Y <niranjan.hy@ti.com>
Cc: jwboyer@kernel.org, linux-firmware@kernel.org, 13916275206@139.com,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        sandeepk@ti.com, niranjan.hy@ti.co
Subject: Re: [PATCH v1] ASoC: tac5572: Add Firmware files for tac5572
Message-ID: <srjk77ug6o55mxqdzn4tnzcct2c5ubs4ll3vkaxeil6b2todqa@jgtzwyfkq2kl>
References: <20261216105711.5618-1-niranjan.hy@ti.com>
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
In-Reply-To: <20261216105711.5618-1-niranjan.hy@ti.com>
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b245ffc cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=p0WdMEafAAAA:8
 a=sozttTNsAAAA:8 a=avWo7iuHtYDrM-lHXgMA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: L5vS_rQ_1ERbHmW1OUDD8GBI0kDRrMTK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfX6ij/uvydlF4e
 I6zDDljsp3NV3evD/AyJiqbnptojeX3plO5ucet9REYdLnCfgifQUrDF4pbGW4P1w6fcqEuToV8
 IPbgeg4UqPn/WLPZNDo1av5vCVbh8LQ02+Ua++zPGjHV9Vq55dgIgZU+3rgB4OcHA4/ZBkG8HzV
 XE+AuCTe8kZYbqp4u1KejrII9rlRH14XyrqkxDjuIsYdU3xSCV4j/QmDmKmp+AHuXJKF9N8k6vY
 5CHq2RdZQoppvp+hAiRR2wDb0mEBOvfouQiECYJwAy2biZuV3hBiZNprn6mEhAIsqOKbG8qodiR
 2sWce5PQagmx/AMzAzyyRPmh8hwwkqVQTjC9ZKTVfMd+60p0hvtnZs0+UE7GxnkTdwpaO8qACL+
 mP3/3eK0FsQYWM801y08vcqR+BXFgsmK0Pn89dFmO9qfI4xCoC0OtyBBqrFBVqEsTzMuluLt/3A
 SZoeQ1SYaAtF8FZnw5w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfXy6rQkJx3TXWY
 AL3j14jAt8s8C5exWEp0/1YlJs44yd0CBzZF6J+mynyI4ayHgn8mj7uqwUezuxwz5pz15/+e6Lh
 CT2Hbk3+FDcUx5CeTwPXaz0fgLUNKP0=
X-Proofpoint-GUID: L5vS_rQ_1ERbHmW1OUDD8GBI0kDRrMTK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170088

On Wed, Dec 16, 2026 at 04:27:10PM +0530, Niranjan H Y wrote:
> Add the firmware files for tac5572 device for Dell projects
> 
> Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
> ---

Thanks, merged and pushed out:

https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1463

-- 
With best wishes
Dmitry
