Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796240112;
	b=LEM0P2miPXduNHtSEj8ikBW1SRLSq817pJrcDJp6W2EgyBrEpXMFAJZuvjssyWOSlMc3
	 oE7Yz8LMNgx+i6S0Ry30vMZHyHEagmXl0Fc8pgNwFw1a4tEkc9WV+h8yO1jxPRwve+DsQ
	 GlQZQMsIJH99vcLf0mfDnvphxJSxnv19wg5TRXhZYoAL0y9R+/mpIGBct6pkXLlXedeiC
	 cEprrkek/CqDInpEpZF2qceHDn2u0xvkax60F67+Y51CSq9+FpqneOwD0girrAGHYY8y4
	 oZzy/u60qnE8OUWoAfu1qw78WbsKrEZEIFuQCK+/w6GFsd5bVoSWHvBSuzv7pufkH4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240112;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
	b=fC4jShOxCksLRe5ShZDjJhWekclfwSeLS1JGm4Sks4MaOuoG0SdkVBE3s82TQ6DkxUAz
	 Mbo5N0b7CkDvQJF1UVUsobfBmsv5/lTeS4r5tIi80o/Df/2iE+u55R0Kvtn2JeRwQJ2cW
	 Eo1znQNU37AG1nODn6rZgXAGrTmDh/PxOnhp4VL+eCl7EsqcOOs8aJaJf9nt59uPRaelZ
	 Ognfm5tHdtUFP6EYTNUudTxYH4eOJywfGIZJY5wSQgqbfJ3tdxlVrDPZY5Ys4YO5Zn3eM
	 cFBlNaiQvaErkrNps6TnMy5kv4Flb27yt10AG8C3PACNC/kVLhW53DpKpQ25ZMRrkLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VoiJ4DgV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0236606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0236606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VoiJ4DgV
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Ito9Z3588811
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:35:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=Iz/LSf0foF/
	yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=; b=VoiJ4DgVV4C8D8F5pCLWS21FOtB
	e3XuQ/6ikYeiYtZ31zqnCKYOjmkjZokM/QCvy7pWWS6wgTnpl3DC+TM9BOGVZpV3
	L08fPSpReW+ky3trbMVI0pbOzY5P/8zHneBEe09uyNUUFcuhU5tgN1PliEJShkwk
	gVU7WnvkCKmrjxuGfkfzzUxgMlSzX1euqxZ4WYoAy+pohIS3oIwNSXZY9m0bnlUv
	ZbHUa0adVBe3jFLdzS9be8qMzjkvqqBujLapLekI0s/cDPv5zbyV6ntkhcSDEG+9
	zkkAHnUqNzXEflG8bycpKtgzYrXCEzZqbDVckYeS2RhrIbuQPkR1ZAoXOHA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja6527d53-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:35:11 -0800 (PST)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso11697128a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:35:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796240110; cv=none;
        d=google.com; s=arc-20260327;
        b=QtB+rlaR7d+dWP11SIdr66rx0VIGxDSeXwKc/WqQfL6e686WxVkrjEnKxPoRExqgrX
         Xb80B/eKlOHa4xX7/SbEpuEjbevZ//VJWXqZshRuEpng2CblvradFNiGFpJLFFPmURWn
         cY9dLmB3ZPfFG0zklXnyoikDMbyIe0pGvVwcsmeSSg1AzMgJGhgdbOePe3MsNRG3QGGN
         vXjGlcY1z8SNjDg+cMuSS0tOoOSjDJEvVGSr0furOQC+zPkQVvm1gKK8JYdcMzBGENun
         by9ml2GNLh6ZNowIFnBSRmX4sW4UXevYGtBS1vWViaXC0FAj+m4GmAfyCNuq+e+565IQ
         SkNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
        fh=z+3Fylkernw7vsBgGZ2YhR4esCUNXoulI7uelsueWI0=;
        b=B6AR6Si3eKAdxTfh1Vwu7b7uRv5+BW/u2F1SNEyLtcrjWPq1OrFKmmNJNLJksCgUeE
         5q/x1m92AJxiTqhtSA4juI/5waEyxq723PnorlvkcTr9in2uIWF75lc/sHgX5Wulp72L
         V4VsO87VERB3ntA+oEGnK5Bk5+bZcm4ru7WFfPpZTZdqW/zLdJJ6V4tiKj7X8P4qx80J
         /RXAov1yeyQ87mpfoyl/npXODZTREkWHq+lDZQlcusskIeaOo1tC9XVb0QfbGxXngzxK
         kdLxkKOcZPwpnEXzixteNMY+Yj4eQQEphcn2WGb1QuQ5FkPMshgSV44g11cEvudCA1MK
         TNVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240110; x=1796844910;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
        b=yL+8SQCXcEECmbff9C/11UABU5X6VArSGQoA/3gZ2+IA5cSJEf/571/xWlrSfK7z8R
         RrlHxbL5KRTIvMaMjJi2sogTdSKzaLxgBIPQ8LsLcr5A2c37uHv5w57lrhzuoFzE7fsY
         XqFMhM39H0LpzL9Aw5eSoyyNcD4tkShlmpsDUGeX8yikecxxZbRsxgkIkOQqGhIVDtd4
         lIq/N9ar0g8qVS3WWLf0+C1lrtPsyV2UrGBFzpU4bwGk78uC/4reXOuunz3v4nIn4ftN
         Qni8T693JnlGkwa20gJqkn7uK1VDi3tdYcue1idanO6bRtu7lnquFnX6+I+9youwGcm3
         xJKQ==
X-Forwarded-Encrypted: i=1; AL+hErHIxJOo8absHigZR72xcMqVPpKut426jI/sn7jGzwCRDVsvQabhGujUqIDkkbdiUi0AoMKOu1d56ZBu24g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MwwdvqE7e67qYAy/Fo2mMU2jU/YsrmbXwYuzeKwyPE2ojHpDU
	byEvJRZ8YYIVtsdxKmjhTmcTQ4F93/v7cw0fRUq8PF+o/fyI/68v8T9o9WSOWeqJhEp1eigsTWH
	hGp3KpboCewUHlBdj2bY7M44tWk2VuTosvTxSrOP8RUNXj7QdG4524enGOokyGzJoU4GRFeBXoX
	lhWk1o+JtcUeVX82HE5g/npcQZ/5FWaoaJKvS2mVQ=
X-Gm-Gg: AZFdTZesIfnnVAmBcUDWQj8pelt4IH840bjqJ0CKReyJCGjN1ifg1zbCose8LuDKNwe
	kBqCTz2xyvX6ko9ijbH8hiQTQx/49RFKEooDizHYPqMjVgxDzCudAw50kciImK5pNNtLZdBsycv
	jLy5XwJ//89UZObDX8wYVab1pRHZjfHNBPIlySTmyd2kzHxY5FkW6k8QqiXNIAcSHfbxyh+H8Lb
	Sh8tG5etVytcaDjqbJ3KBTv8WZb1/fP
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id 98e67ed59e1d1-3b5532aefe8mr16463491a91.59.1796240110363;
        Wed, 02 Dec 2026 11:35:10 -0800 (PST)
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id
 98e67ed59e1d1-3b5532aefe8mr16463469a91.59.1796240109851; Wed, 02 Dec 2026
 11:35:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
In-Reply-To: <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 11:34:58 -0800
X-Gm-Features: Aa3M54rd0AhZmIWpxdcIU-fmniBzoAc4OMCUjovqE5NinORmQzO6sxx8n4qEIwU
Message-ID: <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 00/12] psp: introduce socket-less associations
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Alexandre Cassen <acassen@corp.free.fr>, netdev@vger.kernel.org,
        "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NyBTYWx0ZWRfXyky7ZKOZEj+1
 w4t8zuG12uK+yOOUTWbGBvEUMe6A5OHV+2n+iamN6QJzZTsenW20Ra1iz8aWhN9vTWGWGpsGkih
 MAFitqVnnL2brAN08BHI/t43mJ6U+VA5K6r6qbUj9qHLr9toQuZ0uUCq24UQD0AlzMOAuol5mnw
 8TwS0yhkIocKhuXxyqhfIZMWJ1KKV0mkGjkjfxxiIYNlQPDjX4uQdqgAtLWP/EzqnN8Ni4LKRwY
 SvMBW8/tvggrIJLIoVHiqjUMUPFFdtPIGbJI9r9nbkO4yfki6l/HscoL671j6V01peiKdyYxdks
 yogLlmeEcV+5OsQwBJzQPE1r6T7U3NSVEAfLDKwX0+KUjqxkreIcvwZhlUbF4Pso2oTNH3NxDNE
 wajf7Khg5pD+jQHG29YWl5hIC67/gtMfmKc/o/bk42xfQb00RGcFl2Pn1t+Z6swrFqVpNTdJTf0
 i8u2eydGD6xt0aCk79w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NyBTYWx0ZWRfXzCTpc47UxeFe
 tHEZLDxigrgH3cAO0RmruRBMPp+fb+nkxLL9pnDgnK2eVPA2CTz0v33ktu9pFx0Vf26mfEHtpel
 zZeWI4cYfjovXpGxeVxVcoaT62Uj4xM=
X-Proofpoint-GUID: DZJ1adnGmN8KYllK49ZNreuwGgXOUf7-
X-Proofpoint-ORIG-GUID: DZJ1adnGmN8KYllK49ZNreuwGgXOUf7-
X-Authority-Analysis: v=2.4 cv=AbMkjHXG c=1 sm=1 tr=0 ts=6b1072ef cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22
 a=VwQbUJbxAAAA:8 a=p1wUJ0lWaTvTWQNEsT8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01

> FYI, this series is conflicting with the one from Alexandre:
>
> https://lore.kernel.org/netdev/20261122213200.3207385-1-acassen@corp.free.fr/
>
> Especially in include/uapi/linux/pkt_cls.h.
>
> It would be good if you could sync to avoid such conflicts: for the
> moment, the CI cannot validate both series at the same time. The same
> conflict is visible in the IPRoute2 patches.

Thanks for the heads-up. I've applied both, and the two series are
compatible, and can be applied in either order. All of the conflicts
are additive.

Is there some kind of change I can make, that allows both to be
exercised in CI? I don't think so, but please let me know if so.

> Before sending a new version, please ping me to know what to put in
> place there.

Will do. There will be a v4 of this series in the next couple of days.

-Todd
