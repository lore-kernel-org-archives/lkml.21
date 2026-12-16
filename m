Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430864;
	b=DuhABLxtl6dnjfhvrwuawq1lQluGdzQhXEMFEoChhre42m9mqtm/4lQ+5HwnRtzRCdtr
	 KrNZT4swmShSqVGvxq4n19dIWGEOCMVMJ1KrZo2091VAxh73bhLiBb1t9rlIa+/mWk6mU
	 N5eTvt54G4jgP2OnR2K7d62tPSu0H4w93VWneBQ9q5v7QSY9fZ2utorUu8sJM3BG5zU+g
	 RhcvsNZR5jafEbW77mkHkHHDJNvoQhH1chOOIcFJsJWkdTJRsFj06XWNanoMP/Sq2Ih16
	 yW0ZacicQDrgHJ5ETxx9KPepi3vVHfkQBy34ruoVNKgxZJsWaVjpfRmRqtd78j0B2iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZS5yrHVEQsOqi1+x8ysWBNKZ1RTdNsWwVzQIHG0UUbM=;
	b=szTM81pfxJblku3JmZiau/pERyyMJF5jlyMG54jEyHbG/lyT9b/VaKmB8bFJqGu890L8
	 6GiJn0mfE4tMjhAaQnHHfvb3A8Wa9D6vj8+T9CuUTliEJRi41P87VfcrSE91+pqoGTr0M
	 MuK5+XiEcYcaNkpzReBbay3QvMguUG0D0K2XLcUJ/dGXtt0/p6JJj7869wbwk/vDWOHwW
	 Xay5i92cDyLU6WEOxu0mYIAyZ6sxnWBV3XEvKpoHnu7gF9nuVrM7lgJv5A2JKIfKMaSDr
	 UxZo/q3o9Ul7s/qnF57vOTDku+D2pNoGSTPQnQtMDwlHt2Rxls9dQOEooA13gVU0eZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OegcquEQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXLMYR8m;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 266E5606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 266E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OegcquEQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXLMYR8m
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbPR52030957
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:21:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ZS5yrHVEQsOqi1+x8ysWBNKZ
	1RTdNsWwVzQIHG0UUbM=; b=OegcquEQaNTh4agdRt5bx7bgui8PBjUbnCQsqA1B
	2qVbZKxrjD8GJD7tfDusC5iFgKAFfBg6t1gfqU8sxo5iMyrpd1PyjzElWCYADNtb
	vvQSvStj17oIWuFK2T08d3XxCg1LNoZm8BjwW9WPRqXDkwssQRuLa2i5T1q9T5wv
	j9h4hUqrwZiG6Dv/yUpM3jyoDWsvXmBTl9PwRHBMwMu/9vM3bLtWQr2KQRxw/whE
	9fkXcmzsbhvt4Xkg5HIE4OGV8RGOzUQLb+Rx/WWAPmigCnR6kgHFcDOPEYc2eaDR
	QrL6dyruatiVQFTT3o5oGGxnSMTa+WS7TbGvK5Nbd809wQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjurx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:21:02 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eac9b7e31so26378741cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797430861; x=1798035661; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZS5yrHVEQsOqi1+x8ysWBNKZ1RTdNsWwVzQIHG0UUbM=;
        b=VXLMYR8m/g7u4e5yBZQrlbFkk7pX+ytemCTD/ODte5R3yfASVP7Z+vdFS37CAmtmrr
         6JPOsF2hCuk5Um6kus1QcSxlZWVHUUVlFwB8v5+MO6ST/MDQckIPzsoTyEc33k+8DSoz
         EYdz1aAQ6lRde9Rxb4iCDgMUai/7dDYT1b/MkEalx7J1HH5xVABV+R8GQs+V5+pWQkf1
         LnfCqqoHdyaXeJrESmWup9k8ydzYiYZ1R/NA8FONCcqbv+Lh39qYE3330iNXXiCc+BLY
         F4XSy4R5QsU5e77KsCDqisXqJJ/IId46h/6e0UN5D7yeEscIvFfZNw9+61nxd+bCM+84
         XEyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430861; x=1798035661;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZS5yrHVEQsOqi1+x8ysWBNKZ1RTdNsWwVzQIHG0UUbM=;
        b=U2Q43IerjM6ZblSJ5Kano3fv9fmsDtG917EcJMCV/fWCzWAeD+RTCoGf2dQ+OYnp46
         y1fuMh1pRRAZwinveJJc0r5RwPV4p+KU7jrAZ2J5HUYMg6sXVI/tv1M9fv3LX6z78+1T
         Wk2DbrxsyisQoqRkltjU9lp5mban3jB6A+tz9P+8k9wGGZIU5YhAzWhZkpG7NQdtm7xE
         mVDVapk/E96C7+5cXVVt9nIasjHJrOu/H4a43nW6be1I9dEAYXcn0Lya1FngRmo54fQr
         vEEKN3dptOn9qKxvnnVPkAm2B0xhQFGNm5TH+UJhGed6sEuRLTrhy42Y4Ppud2CRw07u
         nHZw==
X-Forwarded-Encrypted: i=1; AL+hErHFzIvpX2s5nfCVVZMI07fGAlz0VyVa333JkFcXePq6av+19M1xzN9mwyXrSETkrEyXbhKEKnli3kRvzFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHngKN98LoaOYbKxel3MvVZUjj+QznYFm7yqj6pwluwE9xQ00B
	4IAybuGcYo7bTZDf80T4IwOhm7djlA0xAivbgewIii+lSDt/ZohlbU7S7Qp2dbUFlEXO7H1sKyO
	F9Tcbs9iUY3E/zCJisM5q+mlVXfZf0sQxVuInfG+PdFE9Fa6stQHCDRGLaO0ZvzpPt1I=
X-Gm-Gg: AZFdTZfv782qJhMooFyitk5sBa+fc3geG0H5eoYGOuB3obW4KzGloYDCt6MIHJBHlS/
	UR0zSvJbp9WfW5yZ2AyjqSJajnDraHsQI4CFIC7ZEyugOpJvqabClRuXH5dbZOX85cyKyzQqrMt
	BRqxyVcXjPrCaxW9p3dmfYT1O27gzn78DrJmwHg/8CKPJJgS6t+aOT/nPbqBLwBMzrnvCyothpl
	Nis1qIKUaxnOAjAbWHur8R8MmUpc9ebxQ6Crq8qI4TU9uy8ppHKLufx+Uf5OFlyxYOnX4RLDiGm
	Be3yUnEcbbT7DsyXiODwCsvTMDv324gn8HO0pHu5T8Hu1gXDbBUcdOvn5Lh+3VRfGq/xJCFJQGR
	Pb3ko0qw6r5WisAn4ouRHyqqoavMapWCbTUs6fA55cW2HNYrbLc6m/oIt0CXWxyjgsC2ioW0Eh9
	E8qdkEeYzAeYGZtM0WMib8d5v0gTtkG5EM/oRTxa0Hb58epT/xRr2eQAgnnVMXgXnIDOOKQGYO
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id d75a77b69052e-5603dceb503mr46913391cf.25.1797430861068;
        Wed, 16 Dec 2026 06:21:01 -0800 (PST)
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id d75a77b69052e-5603dceb503mr46913001cf.25.1797430860553;
        Wed, 16 Dec 2026 06:21:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de99526csm6833351fa.27.2026.12.16.06.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:20:59 -0800 (PST)
Date: Wed, 16 Dec 2026 16:20:57 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Maxime Ripard <mripard@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] drm/sun4i: dsi: set the connector orientation from the
 panel node
Message-ID: <2cvgwo74v2wnrfei7ndicl5of2aexvcrq5hmwwxu5jo2tz6ntm@puxt3ndl27tu>
References: <20261101203406.1360656-1-romain.tisserand@gmail.com>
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
In-Reply-To: <20261101203406.1360656-1-romain.tisserand@gmail.com>
X-Proofpoint-GUID: xNo0gVYbtavJ5mlhxedsMhkbQ4MYkq96
X-Proofpoint-ORIG-GUID: xNo0gVYbtavJ5mlhxedsMhkbQ4MYkq96
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX2oZ8+SFteaSE
 fACpymwiX+VkfF6Hs8nLysxfY7V5aULiI+Br06JFhumfme8g/Z6Tn7IVn2hsjQtLwbmJAuJ5ddh
 KBTm8vpGVPJTrHyeS6mdOFrEy5IiPUs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX/1joGbfx2aNR
 Vv7hIGhHgkfrvVL7rf2kCc5//3kj+roqE6UK7d5P9Q8cIhcaX8uLSb7aVZK9tKZ6MqEpNU9Swqi
 URyai8UnWvcf+W1wHt/zTfnyps3JOhkAKWn433UtsrnIxaoiCvHEvuCh0b021E1P7IWCMnC96t3
 uBokLqVRTdTZDG2T8hdw+70xnGUYOjRysbX0QbUAVpyGTgoGt2oiFXt7LMhY5TeysNGiMJM69Vz
 OMRwSKfd5Lf1KZuqhLWz44i4964CxNWP7765SHPF6Yol7KEnjF2NjLIxczphCRyq4R+TKEG3UdO
 1SRsAwLl+X+ODFRa5zaVJ7CpPJPpSF5bh8VgfNTROeGAn44WHb93bOsZWiyvWBfExOMycwJXatX
 XGNnG34U+5tcgOKuZY0QcN3U1HhPJEOfMp3VV81JrJy5aR/zyOc1Q7UIokuxeKdl65dfW6wJ01z
 PymL0rBtqswqWMHQJMg==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b229e4e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=pGLkceISAAAA:8
 a=vi0JG3hCgOGJNKvf3Z4A:9 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

On Sun, Nov 01, 2026 at 09:34:06PM +0100, Romain TISSERAND wrote:
> sun6i_dsi_attach() only accepts the panel once the DRM device is
> registered, and returns -EPROBE_DEFER until then. By that time the
> connector can no longer get a "panel orientation" property: it has to be
> attached before registration. The fbdev emulation is also set up from the
> hotplug event of the attach, so it gets no rotation hint either.
> 
> As a result the rotation property of a DSI panel on these SoCs is ignored:
> on the PocketGo S30 (A33, 320x480 panel mounted for landscape use,
> rotation = <270>) the console and the boot splash stay in portrait.

I think, the sun6i DSI driver is susceptible to a binding order issue.
There is no guarantee about the time when the panel driver is actually
probed (and thus the panel is available). As you have the hardware,
could you possibly rework the way sun6i handles the DSI panels?

The issue (please correct me if I'm wrong)
- sun6i registers a DSI host
- it proceeds to bind all components,
- once all components are bound, the DRM device is created.
- If the sun4i is loaded way before the panel driver, the kernel might
  attempt modesetting, making the panel not in sync with the kernel
  assumptions.

Suggested fix:
- Move binding of the DSI component to the attach callback of the DSI
  Host (and unbinding to the detach). This way, the panel is always
  probed before the DRM device is created, the atomic callbacks always
  can access the panel and handle preparing/unpreparing/etc.

- Check that we don't have sunXi upstream devices where the DSI host is
  enabled, but there is no panel/bridge underneath. If they exist, you
  need to handle that (e.g. by omitting the DSI component or by forcebly
  binding it from probe).

> 
> The panel is a child node of the DSI host, so read its orientation from
> the device tree when binding, before the device is registered, and set it
> on the connector then.

This works, but it makes it hard to add support for DSI bridges (or stop
using the DSI panels directly).

> 
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>

-- 
With best wishes
Dmitry
