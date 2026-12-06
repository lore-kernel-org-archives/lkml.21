Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552725;
	b=22ofHt0TSeH5NTjMytJK+SYNA23Nd3m+PpB332LL7crXvjorv4c6IEQLAfcIIeFNnvXX
	 ZRXwxEbHSlD3mdbVq4HHei9M3AEMmodYpuE6uVHyQZASZ+4+CZEWx1Ps0dAC1crjKdCit
	 j3pRpZJGS04/1I9602yRhq4XAWimhXnd7TMZHqAo6S5T4o3IEBzEX+AqF1nPMVsuALNSq
	 ntT5O5noHuLNacnC3OGm6wHCVGFslJW1trDSVTkEYyq5Sd1ZjNEb2ndxaVhuVwqulxEKx
	 Uj0bkbisY9l/y+kqlgOe0/h+NgoXsnhVOBH8ndeUeA4ZtLbx2BRRcvzlZ6FKerW8/sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O7Tf34fw7TsOgdGgNfoHIlcpk6+RFWUpQwvCzpasv8I=;
	b=hsYqJsVO6lrzkop09LpRs/Hokl8+eX1IWI1E9M/sgHHrhcQUXnYZejZvKiPVqQNtZZuj
	 wKyXLXytOyawbFhzJKMNNY12Z4EDcqJ9HQPXSU2wm2It1ncFnMqPk1zzZww4ppejOnPxR
	 At1UlYtfEnvltVCHh7ulFMCLodXnqnMNqg2YI++FOM8FTT5jI/zR7MaREbjL9BHwlaYw/
	 Mwn6W9oMS1YROEerCSlfMOVCy9SCtWI3R/iF/G0WZg3mA87C2z5u6supZisoePuSjZWSy
	 bUt+sX7K2XtgbL56gCBIOOFhczxH5cehFSK6kqEQ7RfSZDrkVazEVd8+beWAI4kgKMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ooRYNT3v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXXDLOKD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5966B606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5966B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ooRYNT3v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXXDLOKD
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AKsnu2512452
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 10:25:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=O7Tf34fw7TsOgdGgNfoHIlcp
	k6+RFWUpQwvCzpasv8I=; b=ooRYNT3vmOmtx5mskXGPTecD4cb0iHUTX5kRm6rZ
	PkcvYMvba6hvhiLVanAD9D3QWaD5Is48ivJ+dXGTbGeFaYs7koDc4xBb5qu70dKc
	qpFzjELgK5Bfoo/6FjyFF4qEvbpbX9x/eB7XISWSrXqV0k1/xBYz5qeR48w3Q90m
	MRuYoTyWdXXLNC0WVholmPDZmz2St8dO7N2CXevBbqKHLkK+gzg+qKTFhDE+3ovH
	Izbm3sBhDlfhetf/t2v8etSinNi6oGqueyN6xIXdNiTiA59tjwHeA0ioRI8o6oAK
	8v+DDowzSdTugSMOLsrhZFLhhWaBKVtwzXqS6LQiTSEvoQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvuaxq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:25:24 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495af07676so352652285a.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796552723; x=1797157523; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O7Tf34fw7TsOgdGgNfoHIlcpk6+RFWUpQwvCzpasv8I=;
        b=PXXDLOKD76lyCKYVi4th8WgfUfMXSPjtKUIMMKeFoDoqZyRxSDyln+keYnGt28TP9Y
         8unfxtNKtw6QYihgHDNrFpiKBejP14q4OJMNut1IS9R7ddE9vj710ZH/LMJ8h+k06dxb
         VgBtyyduGP7KMKMvKmqK4Q14cILjd+UmYVQOEoF/EkdGaBQCIhx/mL7V5ALjL+Q378oD
         Xv3gnv6DIaIj6uf1+TVQ0ifgGKx9dUOp2ucJfdbSGejIcwo8v2LJrwcrYodzuT8Joc1k
         koz4CYY8+2iw5QZL3c5b/Dmxf0LcPvLJEz5Yj5n/dGzSt4x0II4rgGd0ptKME/NuFyPO
         ukKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552723; x=1797157523;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O7Tf34fw7TsOgdGgNfoHIlcpk6+RFWUpQwvCzpasv8I=;
        b=HMRGxtMMkH9K8fnrgAl3YJCfHVGJjkbzNfYkynTUiaFZ4NMyk3Dat1Fumk5HLmw1Q8
         /TPKr99FaqaI+/dmkk4YJICEv5Dtut4AOT1YETfWRTddIA3NhgxtnMsgplU5WEfvvTcL
         +ZN6j7W3bxgPUUhTs6+74ugYwan05IEZr6C/VYXS2KykEvjBBoH7c5w3KqNHwsMxcm0x
         6hBiHKzluWGhxlFA5VfUMaHHcSUC5ncXtMPMo+MzUY+WrgrZNWvICq2JJEo5Dw93nmab
         rYfWhIxim334ihyEMcYQp9kUqX6k3z9z7sTRaDArynV5qt78jk26v5QbxBdEl5jiGF1S
         KrKQ==
X-Forwarded-Encrypted: i=1; AL+hErHuA5iwGriEUm3oqXC2NgvBX8Bn5U7oRiiglzkhFv/TGtk3ySOc1QGGu8WYxyXbU5xu5DN11Mwo+dP8yQM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MlL220BmlcKa4nA/HyADvfruPG81AJctXqrCPP5aTeFolegyx
	Atw/Z74i3NzMJs5Zzj80I4qMD5h/kljJq+YM2pWu7uGiPuMs75Drss1ReGXRGXNWxsHgQltNSao
	vNt3PTpqX3zjHG/LRlBCg1Y+l0UjC9jzUz10Luu2/hS/B00UfZGKOgdXxle35YhXu1GA=
X-Gm-Gg: AZFdTZdWXJgDIdXwmXlijol7zesWw/SlPGwI2HmRFm84dDdOSjSPjMk//bVVRGSXpRR
	A/gQmSxbp+OZMn4tsX+i/MDr/3wUtzTjSbOkyv3Abs+zObjSZn5dwE9EBTaS7ZpYV3lzickPPPo
	UNonZkXaN0eP3Jzo6ulLrVKNpdwyo133yzEEOWrk5F5pbmrPp3tRoZqDfL4+nMtERfgT1Ovl3ID
	0rgsngI2jte8TCeqJwr34OsYAiXzC0dYnbf8Wbov/dovrIE+lf7QSHIUwevnfsoevApHePeEcyy
	M2rHLSc0XBDHk0NYdEyZAG6OlopeHlUylJClsAL8l/czOpfZVQ4MWOEpPCBNG/Md6sAaX0TR4cQ
	es/aCIWatNyHsbGRn/Nak9e10nNPtAXeGHAWT/mt/anz6yRksQERRkO4MEVd8T4TlRTjbYr3DZH
	EryX4x2cyl5yBT/ZJH1LH4o51E5K6mp7c5PDzvqkPPpNrItrfRlIWPG+6k2fNG
X-Received: by 2002:a05:620a:4405:b0:949:7759:7fa7 with SMTP id af79cd13be357-94a82ddad0emr1142041185a.59.1796552723409;
        Sun, 06 Dec 2026 02:25:23 -0800 (PST)
X-Received: by 2002:a05:620a:4405:b0:949:7759:7fa7 with SMTP id af79cd13be357-94a82ddad0emr1142038785a.59.1796552722955;
        Sun, 06 Dec 2026 02:25:22 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3913ab16asm1099610e87.28.2026.12.06.02.25.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:25:21 -0800 (PST)
Date: Sun, 6 Dec 2026 12:25:19 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Michael Srba <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/5] drm/msm/dsi: implement transfer_batch using
 multi-packet CMD DMA
Message-ID: <3ygu7u2zgjay2srj7o672umfa5fvrdjg4uipnfzl7clfntw3qh@ssa644f3pmhv>
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
 <20261129130026.581466-3-vlwwwwww@gmail.com>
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
In-Reply-To: <20261129130026.581466-3-vlwwwwww@gmail.com>
X-Proofpoint-GUID: lKSF8BXsWp3MZPVkPsoHWAAjKlsjpc5G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX6Z7Mk92lrDa6
 XYIjtOmUHXqMG6rycpqK0esSGR8WlqS+aMrKBIZQRpFiDSSaeV9LfV5VMCSicVVA1jKnsILJczF
 gcFigoNcI5HsQcwo/G3x5u0lxbNky7MKlnYQRKdtZ5sXevigIwz+2TJ+2t5W6ibXufI3RUp7c1S
 LlXPBbvxLWmiVj1cUALc6jgYlnCT4aSCaIIPo+ejfjxnc7U8qj4dmva8I/Ldm+yiKF2F5UvqSOV
 peAaZdwBxoVjLuEm0P9/4V1TfklGl0wdTjVQbu6ix0QdsIjq+b5esSZDYNw+qwXCIvCjTpO6NU+
 BVVeM44aG/n+MDPFMsH+liZzXkmMeF0i62KAltrYJ/itvHNz0KXGu3PjNQ/uvJNEhTxeePvC+2V
 U6RwXG0KVqiUaJTj1NyqZ/K4wgeqOJ8FlmK2Jv6dfWGan85LjAmZGuHhuDJcCB29PBXUCqjjZas
 1irbw1+WIAHfAvzUQZA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b153814 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=hD7W4M4gMzzrtrCYOTgA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: lKSF8BXsWp3MZPVkPsoHWAAjKlsjpc5G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX2TXeUSB8irIx
 TW/0NlczfU0Zx9Mjefvx8B30qt+RRhDXqcdvud8wKrzaR4sOD5ma/hLnmtf5EWch5uvll1DSdE/
 a74w0xXDTWTqevKoxPTd0k+TFIJyuO4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060034

On Sun, Nov 29, 2026 at 04:00:23PM +0300, Vladimir Bely wrote:
> The MSM DSI command DMA engine natively supports chaining multiple
> packets in a single DMA buffer by setting BIT(7) ("Last packet") only on
> the final packet of the transfer.  Previously, each mipi_dsi_msg was
> dispatched as its own DMA transfer, meaning every command in video mode
> paid a full dsi_wait4video_eng_busy() cycle (~33 ms at 60 Hz) on DSI 6G
> controllers without hardware DMA scheduling.
> 
> For panels whose brightness updates require multiple DCS commands (such
> as Samsung S6E88A0 AMOLED panels sending test-key, AOR, ELVSS, gamma,
> latch, and test-key-off = 6 commands, 80 bytes total), a single
> brightness change took ~200-230 ms (~4.5 updates/sec).
> 
> Implement struct mipi_dsi_host_ops.transfer_batch() by packing
> contiguous write-only messages that share the same LPM flag into a
> single CMD DMA buffer (splitting cleanly if a chunk exceeds the BLLP or
> TX buffer limit, and falling back to single-message transfer for reads
> or empty messages).  Tested on Samsung Galaxy A3 (SM-A300F, MSM8916,
> DSI 6G v1.3): backlight updates drop from ~200 ms to ~35 ms (~6x faster)
> with all 6 commands sent atomically in a single VBLANK.
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>  drivers/gpu/drm/msm/dsi/dsi.h         |   4 +
>  drivers/gpu/drm/msm/dsi/dsi_host.c    | 187 +++++++++++++++++++++++---
>  drivers/gpu/drm/msm/dsi/dsi_manager.c |  40 ++++++
>  3 files changed, 214 insertions(+), 17 deletions(-)
> 

Acked-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
