Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026242;
	b=kyYARXsvmy76tjirloMTLVAVNOZ6D+W1mjvwInsNxMjDjaQSb9mxMN+/NHFy/THKstGa
	 Go42uhySjj86JB3Urz9o2mSWoR1xWXq8eLHBHOKF6TBG+OgXXkgDbO8Xj6SJp/6MtpAiX
	 +BdmPqxwXg6GcypMozig6AbboTRjb5FX0wbGSuQH8lpoAC3h0kwdeQO/xUNo0kVYrS4KO
	 znmUGG73RocooH7a8CUuyygqP+WdIO3H/vo9jm+CwV0sIyVGlMVBDkaNo0csFdi8Xgbkn
	 QfONLh6sVATLv8ntIkiOF8KQYm2knAWHh2gGYwJubnY9wML6d6OCZvCzy30ghwBdRXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026242;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=;
	b=cHCH4t6jjTx2M1qvXwzuyxizmMTFwHLaL8QAV2cl3hpswDJM+VJ3xJDxQxuSFmh0/ddy
	 XPQPvLfxO83wi82gpQmKOe+68QEasj+/Qp4UxCh7B4+PO0QAXo5EoiAh7vGdn62T8OEWT
	 K2jQXT1vaJEZOA8yFyNP9m5tALWimrkhGKiS/ygIwY1bgrDvA1MsHPYSYGioEY+x2EZPq
	 ctjrVXwvSq3cxVUin0riWVsG5P4It/dLS1x8rQVJswfjOvojZ9s+wQwfZJHMXpf4dYPDU
	 nEWvPI9PwbsXAuuFjyI4DgRDQUnZ1p4J18rohikYsvJqiu9wL/SQUje+KDLbd5VlJEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mf8IZrXo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G8cn1ojm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D56606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5D56606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mf8IZrXo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G8cn1ojm
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhS0787195
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:10:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=; b=mf8IZrXoALy/fniV
	gKr4aQResKTtHwBmZmj7Ay0Yqax7G+Of5fdMfvf7xy9Qj3I/gh69DvUS3vhBWFpx
	onsBr0Ley2MeZdQvS7QUEXp7ZUYMA0oE40thOG1gX1lFcB6W7OGgn/VIpsdbBIoX
	qz09Q+kKNveC5fCAdHrebH897hFVHK7xJJ7NAQeR/omSVY7VBoTgM72JS9UmUxXC
	GmtnFYwOvZOFqVGt9LbRKJ7bz6sCD2BCxtEV+t4LWhhVpooI18ysI+l/IyQ5jyu1
	BZiUkESbaBCT+2SfoIFNtiGF5zVlKvHRfNp7ml27B+TQPtCSdRpLK/WY5OvTICl6
	G7gNqQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89d5fy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:10:40 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b7cc3f8a4aso7210238b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026240; x=1796631040; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=;
        b=G8cn1ojm/Z3AycWG2dnCUbVWjrcGuAegfDzF0Av3Spj+YnLOYgl0PcaHARPTKqCsyM
         hF4dMjW4ZNHz3cVVDcdMVvBiZcXaVUkhmkgFDLZh7ebvBZG1OqATrobCoB5hhYvho315
         lGq8AWMaps2AhWVciCSroQ/aeDRdTIMo3WWr5eiWHFUqp40EkYGofPA8jsMe9jN3oFMn
         P7otCpj23Y9oD5Ii4hx+xavWaHCNecy/pcmj5gVhgUba1A2CCYJyw62u3y6fiP8o84TJ
         wfmm3QaV4xRrNl6DgQ6kTdpbMvRjUVy3EShS61rTg8+pdIjUeK2q368DBX9fLcDBt0tE
         l7fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026240; x=1796631040;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=;
        b=hJCInydvUs0rD3SzE7J/pF2i1hk1LaM305moy63lfK7H0IrbA9O01bcjOAtP12h6tl
         tkZW7bp5pQE6DFBy5Nmsb0Pe5L6+4vxMiec1Fcev0VarK8y7SmnQSkKmaYrEwvUAXRQ1
         ESeXxVhAE+hTbNVw/tayom4yP1r+vGBKpTkpIBNNOinIbRAt0zGxyr+rr6GTGsXqPX2L
         w76CYXUBKy7i4O+wYd7va8eEb6WAR3I47x7Q1Drbv8a1hhD6sNhh5Z6/T9HlmVSaOo2c
         VlS7Z1SzRxWWloSPLJZLQ6SsoHJTNdXh1Cyio4FAjOWN2xzGUgHEXX5jd52Hp5zljKco
         Xy+w==
X-Forwarded-Encrypted: i=1; AL+hErEPTtXO+BokwHraWzqcKrGBmXVPZepiIWdfvh1ue8mbVQn7brFEX/TKUN5kig9jd0y2X0vGEdBRol0SlVU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iJ+PpjL8srWDZy1BWpBTgSCuKvvvOZomevFSwCmHgUvvGY4V9
	ibsDWiSshCiw94LTPBWU44cGDI2uHPiaeayXdB16oPiv49VWJTt+BiOEKqEYmUO3qFBAMhFz0Ia
	UCvIlKUEcBOraauEx84p2h9g4UNJy/mdS1IpIOnzqUEa488+zSMxtpsPA6vdODqY37P8=
X-Gm-Gg: AZFdTZeLaArL196nxePygNa/EbKkqa+HC4qyHT1ioNEYIFyyyu37xp3YXL5cA5XhlEL
	mupmlYp9lxNGQjRvjEOHton7GNnkrJGoydGRJKRL6sHzZZAEOyFlEkeo/iTO7uhZQ9/rjzHLGJ6
	COAlZXXP9SwbTtnB6aK96ClLJCu1lSAJcd1UN0YIj9QUXhHFeKumoJXdzFhbY2s4o+qknbIEdl6
	IhavYk3l2PR5U9B/6bay10YEUHE5U7R4C96m4T2KWSM2HL/9K2iJtQay/v8rRKI5xWt3dJL/NVp
	YmCcM3jJ6/7tfokrX5wx4TaXZ3ANWiNWu/+vybi1a5Awi/f3te5v0ygvxQV88vQv5c5zYDqqZPD
	lSk7DEEbMyXvfcTFojAi8jo1xgmIBnqm7e1lfl0gMrNQbwr4ZaKRMgMA1dfuzv9mQCW0OCNU/mG
	2KdA==
X-Received: by 2002:a05:6a00:368d:b0:8b0:5457:9477 with SMTP id d2e1a72fcca58-8c876739fb1mr29997095b3a.0.1796026240323;
        Mon, 30 Nov 2026 00:10:40 -0800 (PST)
X-Received: by 2002:a05:6a00:368d:b0:8b0:5457:9477 with SMTP id d2e1a72fcca58-8c876739fb1mr29997070b3a.0.1796026239812;
        Mon, 30 Nov 2026 00:10:39 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c86d821637sm17631033b3a.0.2026.11.30.00.10.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:10:39 -0800 (PST)
Message-ID: <bc85a7b5-887b-43e6-b929-ea7ffafb153c@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:40:35 +0530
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
Subject: Re: [PATCH] misc: fastrpc: fix self-deadlock in
 fastrpc_notify_users()
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: QhIV_bAFx3OVPdZaMJ9FOhXU95TI4uZr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX45ARu8RREMWE
 jE8jfLfFM5UK7Fy+ObpSTyAoev2BUjbD7UvT7FCCkXv/M7OUGq1Oya0nbkQ0KAry2uPbvjeppcq
 nvYwP5+Pv2aqCBc7nMZENG26tPqcXb0=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d2f80 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=g--68duIi62PeIg6pEMA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfXyr6/koVKeSVQ
 9xSFH1XRMctKmS86aV6UKX0JzK05HLpXJyoA2ibM5Zi4HAThR4sZIgof3+BmjFE2g5ue8u9yXHf
 PiTcsIaZaLjBXDEihYc2jPlhlvPhs/MXWLSfLeVgxkIZis7hl2dbJdJUPcfj7ETgzImfyIauMhJ
 sXIc16rLuTLZqBY3NfKr1ohVPBrcNwBPg4q0CLitbidC8ONOA7OO8ncEJLW454nK8MJOT0lfXia
 5AtkwmcC3F0Y7Jk7NEr0GxCclNLg6Fxysy2HZ4XPmAhL6RbnTJdTVn0qSzk5/xVh4vtxQruepl8
 o+7BPmWKTHUSqUJsZju74FsGdHxu/92+48zVCV9sXV3q7L9E7jZNldO1ptOPw3YbMRUcTu9dM8w
 byDg07Rw6OlZTsB8k7NPdrC8o5kjx2cK82WxsZ20AaRK1pRgojYir7EyOG3Kw405uPX3jEl2jRF
 q+FT4GYqiMvUYvxwuBg==
X-Proofpoint-GUID: QhIV_bAFx3OVPdZaMJ9FOhXU95TI4uZr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300032

On 30-11-2026 09:22, Shawn Guo wrote:
> fastrpc_notify_users() holds user->lock while it walks the pending and
> interrupted lists, and calls fastrpc_context_schedule_put_work() for
> each context. That helper takes ctx->fl->lock, which is the same lock,
> so the CPU spins on a lock it already holds. Since the caller,
> fastrpc_rpmsg_remove(), also holds cctx->lock with interrupts disabled,
> the CPU is stuck with IRQs off. Any invoker woken by the preceding
> complete() then spins on fl->lock as well.
> 
> This is hit on every remoteproc stop of a DSP with an active fastrpc
> user, e.g. on Nord Ride:
> 
>   echo stop > /sys/class/remoteproc/remoteproc1/state
>   rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
>   ...
>   Call trace:
>    queued_spin_lock_slowpath+0x248/0x340 (P)
>    fastrpc_internal_invoke+0xa8c/0x13e0 [fastrpc]
>    fastrpc_device_ioctl+0x6e8/0x10c0 [fastrpc]
> 
> Add __fastrpc_context_schedule_put_work() for callers that already
> hold fl->lock, and use it in fastrpc_notify_users().
> 
> Fixes: 3f645f6884b5 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

I believe this[1] addresses the same issue, can you have a look at this?

[1]
https://lore.kernel.org/all/20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com/
