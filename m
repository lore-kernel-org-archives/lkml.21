Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383154;
	b=vRU9v/wyijwvFzKnOr7megNFQmG6KJnnyiAeNxZI754/APNtewBvDyjsNXA9uSRyBadL
	 czTmWRbUmko1ukwm1nkgpFy/FpZdZP0bbQM+mZBL6CBIZ0SYocuSjCWEWJo0a+u32IMMY
	 Fa96u3g4KPIBSP7vVYT0V787yTK7S5SAp3iUmwleOv9KWFmLMTNzpKkmwmehPq6mP0f2t
	 dg9aj+o0FVogsmiuvL+010ab/eAUVhOkK6xqkDtSURfNYESRoDGjAV3zd6OGAOYzBK9sM
	 m7HtqQapjOcTuZrwIa3soSRMLTPj7wvzsrXYfImNjUesBsUvEZ3Rh74gidRqwNK+iMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383154;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ttbBtF0s4PMcKBYjlmC82gxeNCwEAFg5NmLi84hpELw=;
	b=xM4E8FmDS6+GJrB74jAV6uwU/nM1KrCdVMS7ixI3NcTojfbt4yn2WNEj4gKr21NirDxy
	 GICh3YUovpNvgnbNAB1l8NU6uoLxTRzuNyK1+C3h1hrUgwYGpBE6pXZpNZM/T3f+rKNpw
	 tp2haSFrC1ulauSofO7ZPdQY1NWDVfIJSJGhic/PUOvtTkZOKHFKTzk5SYMKBPFgmJHLf
	 +LTcuvh+ruJ3r7B1o6tmLEd70/Zf/cY2Ar2qlNsFCB56kUMWq5kuV70J6Bwzbgy4pY4vQ
	 hz5BaYnluoj5PyFZFI26fxkptczWSAaVttFtibyGuXWJ7rBwHDx/o+9AQGOKPgOtS4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iiNlSliV;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZavDfzAk;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0278F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0278F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iiNlSliV;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZavDfzAk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796383151;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ttbBtF0s4PMcKBYjlmC82gxeNCwEAFg5NmLi84hpELw=;
	b=iiNlSliVTs8XKYtrp2bqQSio7tXGhGvZ7ywwddnmzBsNCOU+MWCgYlaxVwYyaVy6GKupe9
	TnWAfxPio4+ducCUQqViLOs9Ppg2A/SE8beRVgZoLm/16OQjNCU+1PVOeAuu+4zSgiUtPk
	EGN/fcfo7o97rKGHFQiJELMqEYGmflo=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-216-Xh_jDdTGOtq0QBB7u0ZQxQ-1; Fri, 4 Dec 2026 11:19:10 +0000
X-MC-Unique: Xh_jDdTGOtq0QBB7u0ZQxQ-1
X-Mimecast-MFC-AGG-ID: Xh_jDdTGOtq0QBB7u0ZQxQ_1796383149
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a7c864000eso638518f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796383149; x=1796987949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ttbBtF0s4PMcKBYjlmC82gxeNCwEAFg5NmLi84hpELw=;
        b=ZavDfzAkCmdpi5ZBDc27r1bEwLTwgykuk1IxTjeO5iYfBR3z0a+ozU/N0dW6dqJJQD
         i5lBXCNUYJE8E+S3vdFYONpNhQS2jddhww/nxKvbu2GZyjzrGMBcexlxzg3flGBCT9yA
         WTus9Dxos7bK2sQBOILESxfBtOXm5E2Cd3gobhwyJVznn8Z/mxQTOgLwreaZW/m/6Xrl
         HDmC7xivbVvyhqx4p3EYGAB3kEc3k/brnsuDQFHN5GluYfCvFaH2wnHaYYqZc3qtbn2f
         F64tyzBRbsGh1K1oa7HV9rmBGSJwovEUZJOEWMtY8Fy1z6sNCy4WQu3/OQaP+UkMzEKm
         HQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383149; x=1796987949;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ttbBtF0s4PMcKBYjlmC82gxeNCwEAFg5NmLi84hpELw=;
        b=A5LqOZp71GYZ4Stw1i6JluCi6BJ+g+DgU8fRX12Qq8RPp6zeu1XioHRIfrK7+Bfdco
         0iwiTiMkPgZBlJaHzbTF9xXf1HUZVFR2W1ETfaMNom18jH+qwz24XUv6PffNVPX7dywW
         g7sqOw6DMdwFTgqxWwEorNK3Nxt7vDPm9WECpOnzox/bUGTiNLLFta4E7HiR0+yMmQgg
         iGQuW+F94c7Jd2pbuf+QiQ5mmzHk09aF6UbjQmQIkrQIm5lpDsnb4YUjY1Sv61yBxIOb
         EDYhzI7JtTVGRWHNb7e37i0YtgDvHuJHQM+XlTqQg97I7dpP/+DF3SKlznMj2kq0DaQw
         k33Q==
X-Forwarded-Encrypted: i=1; AL+hErGdh+TN0Bz7cGNloIXVuKUZX054NBNhOvX3Va0ioY67Sl6EKcT08UaAPLJL7Cab4Xvh1PirMT/xEoygAfQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rYNMXJ4sknShIwafkHprZIFwWQoUyNLhpFHv/N/jB6rwwWuMr
	1QUWhz6o/HCNN/HoiWTiTqJEENHpWuhHFIC9lHfNHkwKdpzqh2r8o1a1zX+H9wqOi2m3aOFm/82
	1FXx3BJK2r5zE1kjYuwFlsSKPvtjMH93sS8k9M7AAPAxe7g5/avHplZi8uVajEpXffQ==
X-Gm-Gg: AZFdTZf4Vp8mZP2eoG17+9UeLiYlAlzpnD1TiziaPYtbdL6IPvKnS4Y3ZgsnfrcfJMf
	xjhbZbYZxlfFG5Sb/J9A7shmMSshNj4qant8nMyqUC9dGN8axNLZglDjp62pXlIv4X5ILOq4izJ
	3VJAmBCwRgKpy8QcZtRXoQZ4vXX/qYJsP1yrjgzxuPbIXoGrDqznh+Pj0wZ4qH2WXBJon4Kw5M9
	cu9Komr/3Sba/LZxmitM1gIpZ7IzihrfuiBrt4Hx+zVhYwr2rpkHeY4DOrW3a+6FiDam3BmqCd5
	CjQXlZUt5YiukT2yYft+NvN/PUJlfzBlVWNpZAk/2z2+tVX+spNmL4Mcprt5LI63srVWBwyd7nC
	Wj1Z/hjf6HyNe6ZGmylD3PltELDu9ntz4ik2ch/Q4eZ5k/W5H4tqvnZDKFPp3xGD66Di7MccyEz
	8Q2qXPf6JTqxpVI4OKuflClBn6LBHYHyqUq6k/out0BzI=
X-Received: by 2002:a05:6000:4616:b0:4a7:e4c7:2775 with SMTP id ffacd0b85a97d-4d1ea1d5ca1mr3022340f8f.45.1796383149172;
        Fri, 04 Dec 2026 03:19:09 -0800 (PST)
X-Received: by 2002:a05:6000:4616:b0:4a7:e4c7:2775 with SMTP id ffacd0b85a97d-4d1ea1d5ca1mr3022274f8f.45.1796383148651;
        Fri, 04 Dec 2026 03:19:08 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm4699434f8f.23.2026.12.04.03.19.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:19:08 -0800 (PST)
Message-ID: <31bc4b3f-5ffc-4a31-861a-48e00051a0e0@redhat.com>
Date: Fri, 4 Dec 2026 12:19:07 +0100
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
Subject: Re: [PATCH net] net/sched: sch_choke: fix skb leak on packet ring
 wrap
To: Junyoung Jang <graypanda.inzag@gmail.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Gwanhyun Lee <gwanhyunlee@gmail.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261126141137.1261866-1-graypanda.inzag@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261126141137.1261866-1-graypanda.inzag@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 15:11, Junyoung Jang wrote:
> diff --git a/net/sched/sch_choke.c b/net/sched/sch_choke.c
> index 73d3e673dc7b..92d4f29acf57 100644
> --- a/net/sched/sch_choke.c
> +++ b/net/sched/sch_choke.c
> @@ -268,7 +268,7 @@ static int choke_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>   	}
>   
>   	/* Admit new packet */
> -	if (sch->q.qlen < q->limit) {
> +	if (sch->q.qlen < q->limit && choke_len(q) < q->tab_mask) {

Sashiko noted the above causes a behavior change:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261126141137.1261866-1-graypanda.inzag@gmail.com

and I think we should avoid it.

/P
