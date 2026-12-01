Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110265;
	b=PCXkji1jCx3f5DjsBA2NjXPwx6IhDvElgKeBpaJ+p4NnYYZQ+CCzUlbcSNHrYPraeRxw
	 9vALEi/GrmSKwnzL/l/FpWeieQoFHvXMD77jhBb0HBulEGPb8SPKsVAQvOnpwYuFYB1n+
	 J48rVU54yrg4oEZmb9Z6M5SS19a1Qrh7PsytGSofa6pM9YK0pkwajwRlCBoRj016G4TNq
	 SkVCjl5zSbWq/7yB8VWtzEXG38Zf5HJ0W7i2L0aAHZ1/+ZINrw0HFiONIkmzBk5/KlJYB
	 wwE8hVDTrE54J5O+vH6kPZvPvQXNibbnvt5G1gmLi7z2oXkOXOhDBEFx3ki+0MimRQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110265;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=j0wU87mkVXu9I4a5KIHrkQsrSp4ebymNM1ZmvnP1BIY=;
	b=jGegFM53AWTGx+918t3dXo8HwhOZQSmtfVDPZapm1045h/+OAuVaQQL2ae2zdWd1YnGA
	 3KLAqY2wVA7ueTcTQIhc/9oY5zTsTldLFie50a4yqaNcyG3wSq8hXGOYRap3Z3YrbFtwn
	 3meo5tP1Fi3Ay3v1JwRly3OCyajr5uAcEsshBenSCFkA9zf7Vlwz4Ms4AsORpcXJGf1tu
	 YgU3l5fO2QTQaK4U32x+pgy0EqJCdKBEpGoG2q+ct+XuHvnAVjIetEwa5JmYovmoYHBg/
	 LUCQs7XG3v0PQ9BSpGfWNIGIj2Tzl4L6qvn9Ay5wTeoPTQ32iiUmslWAfvzSphAQiSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="BPsodIh/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=U9oP6VC3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659C5606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 659C5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BPsodIh/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=U9oP6VC3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796110264;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=j0wU87mkVXu9I4a5KIHrkQsrSp4ebymNM1ZmvnP1BIY=;
	b=BPsodIh/R66OuA8p2AuI9ucIQFMRnoWmB6ovvVQu6BUr3VpHP85BvO3NE3U2YP0bbix3K2
	oUP50jC+dke4hp4qZsCZGbFTImHpKC3xTWBqQicZeSHy6ULoXpT3J4h/wlwWB37Rt9Zy7a
	jXjdDWl6SYo7AlRoAORwvTYVlNskogk=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-610-lxoMmCx5NnCw0v_VZyNacw-1; Tue, 1 Dec 2026 07:31:01 +0000
X-MC-Unique: lxoMmCx5NnCw0v_VZyNacw-1
X-Mimecast-MFC-AGG-ID: lxoMmCx5NnCw0v_VZyNacw_1796110260
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48fbcf023dcso1904021f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:31:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796110260; x=1796715060; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j0wU87mkVXu9I4a5KIHrkQsrSp4ebymNM1ZmvnP1BIY=;
        b=U9oP6VC3oenOZln0mxglPjw5BJqLKQQI5lHHytu2TSxNS2iMysUGkPPao0zzlT2+mG
         ManZzRRUuS1bvwMPr31rY2IoatY5GG/um9RlQ9yu+O4FP67s7qP2HtxskW/eaukDcliQ
         wWynJk3ADK/zLUc5zrU99Awg4Bmk4OyktjJuLNH1URaNhGCjEZHSSTXKOGLsWsp0wPOb
         +bM9+Ts9TFcoYfw7bRBEIhnVuJzPkSOb7ERbv0EUSJh8Du7jZqJKwjSIo6TEGNLd/GLD
         Gsm3HAtGECpOWvKb2hDkttHPowGPWv8Yr01hoGxtExdINy0LtegpHjtEcwwXmgxWLBTv
         I9Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110260; x=1796715060;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0wU87mkVXu9I4a5KIHrkQsrSp4ebymNM1ZmvnP1BIY=;
        b=H+SZx5tkBkAbQv4380lBG1yRkfo3UF17iTogJItMMi3aTWbHyYA/3v+L2O1tnSva/r
         SHOfxzf0AssUEDKjRGC3CAMnJ1RMRCH9A2JIGKrMH+5yvBfeO7WLHaY8lToX0HGuBU2K
         mUQLF37B4VxBRI9k91TVGw6lVteKUBkAhBtbUvM/RxBGFk5PKZeP2KT1Txv/sVieAxgQ
         k4nrETZKu/hjJrryMUDFpZwaTAgk69nD+HCyTqSCxQTu7aSn9s14xqFhgCD21uPYxBeo
         xEXNuNfsrbDdiDRqoJHtTpDg5+h45+Mcffq7V2xQYZpnYiIJWa6V5dFCYE3JQg3IIYed
         /glA==
X-Forwarded-Encrypted: i=1; AL+hErG/IKDl35HjELgVqghw6Qxy6rfelcrPDlft2YF/T/XZVlmBsiOVtq+rB53dKlLIdzCfuVC4MuSHKdFI06k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8b6ADsgfytkePry8IIlc0OZB9KQz7qV+ZZj+JIYsl9Kmkp/GJm
	O+CbsDmL5r7/M6NHxyFrnSrvU2aNmxa3KS/CBpoF0pJQX+nbpRwpcW19K4GhEI10SPzxrhnjgHz
	t6bOjZIX43vkJ+aRzQGKuqBO8WR0da7J/Uyiv47CSa+oHz3WJni6pj+dw2G8GdcJyLA==
X-Gm-Gg: AZFdTZfZCfb5r1e/c256E2gwdtUEqMW5Dgn16fwn1s1rUqtcXUWCT72BeILrrC4Bfpy
	ckGEC3m3W4g6j/p0up6KFsmZaxktuJis8RpGpbkBqdu5xHeUB3g1MrBI4U3Km9lltjGNlUmJ9Jn
	GhRUuRLiOEZroIs9ZGRifIJGi1v7FK8UovWqo6INCrDV0JysZKNiykMbF+LtmaLZ9hTjWfVsl2+
	G9eJQYkRk3dSKT9oIGM3Y5ANf2+vHIYiTg4z6eirsTKZQxavUMSI0UanSXkVpVFHnjmfJNAKlTT
	xjQHvMRcNU0ICxhoCDkQrQb4bdrjUGriiDx0Be4ARqSuaHLkzYUlPa5Fq8QS4hSQkVeZVtHJQ4M
	iC8cV4sxaD4DOfmyLVl7yi47RHukMcrjz65rpUaMeQzBvLfFew4HvsgKZn7pO5yHKWiPDbMCxP3
	czV5yEoGT8k6/ng3AeTRh7xgJiLrjyQ12qVIp7492lUls=
X-Received: by 2002:a05:6000:4382:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4aca77265d4mr70425045f8f.31.1796110260363;
        Mon, 30 Nov 2026 23:31:00 -0800 (PST)
X-Received: by 2002:a05:6000:4382:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4aca77265d4mr70424991f8f.31.1796110259965;
        Mon, 30 Nov 2026 23:30:59 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d60sm69908883f8f.3.2026.11.30.23.30.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 23:30:59 -0800 (PST)
Message-ID: <73634d96-8114-46f4-88fb-b4afdf2f17fa@redhat.com>
Date: Tue, 1 Dec 2026 08:30:57 +0100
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
Subject: Re: [PATCH net v6 0/5] bnxt_en: Make RING FREE more robust
To: Michael Chan <michael.chan@broadcom.com>, Joe Damato <joe@dama.to>,
 netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, horms@kernel.org,
 pavan.chebbi@broadcom.com, selvin.xavier@broadcom.com,
 kalesh-anakkur.purayil@broadcom.com, linux-kernel@vger.kernel.org
References: <20261120152830.699712-1-joe@dama.to>
 <awTL1hW4kH+lo8Vl@devvm20253.cco0.facebook.com>
 <CACKFLik4WFi669cajW7e5d0rkLGEEZm404LVuN=6aAR_uH26oA@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CACKFLik4WFi669cajW7e5d0rkLGEEZm404LVuN=6aAR_uH26oA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/30/26 19:11, Michael Chan wrote:
> On Mon, Nov 23, 2026 at 3:27 PM Joe Damato <joe@dama.to> wrote:
> 
>> Sashiko's review of v6 raised a few questions that depend on how the firmware
>> behaves.
>>
>> 1. Patch 2: firmware ordering for RING_FREE
>>
>>     When the firmware writes the RING_FREE response (valid byte set),
>>     has it already stopped all DMA for that TX/RX/AGG ring? Is the
>>     only thing still in flight the completions?
> 
> Yes, DMA has stopped from the associated TX/RX/AGG rings.
> 
>>
>>     Also, once the firmware answers RING_FREE for a completion ring, has
>>     it stopped writing to that ring?
> 
> Yes, the HWRM_DONE completion has been written to the completion ring
> and should be the last entry.  The only thing is that NAPI may not be
> synchronized and may not have seen the HWRM_DONE yet if we only rely
> on the polling of the RING_FREE response.  But in this case, I think
> the interrupt is likely broken and we've waited for the entire FW
> timeout already, so we proceed ahead.
>>
>>     If the response can be written before the ring is quiesced, patch 2
>>     is wrong and I'll change it.
>>
>> 2. Patch 3: abandoned waits because of FW health
>>
>>     hwrm_wait_must_abort() gives up when the health register reports
>>     not-healthy, and patch 3 counts that RING_FREE as stuck.
> 
> I think counting it as stuck is correct.  When FW is not healthy, it
> may not have processed the RING_FREE at all.
> 
>>
>>     I am going to guess no, but is there a health status that guarantees the
>>     firmware has discarded its ring state? If so, we could skip stopping
>>     DMA in that case.
>>
>>     Sashiko suggests that an ifdown overlapping with a firmware reset would
>>     need a rebind. That might be extremely rare and fine as-is, though.
>>
>> 3. Patch 5: Drop ?
>>
>>     Sashiko found a deadlock and RDMA restart races. I don't know what the
>>     simplest fix to all of this would be.
>>
>>     Maybe it's better to drop patch 5 and let bnxt_re handle this in a
>>     separate series?
> 
> I was hoping we could stop RDMA before disabling the device, but if it
> is too complicated we can defer that.
> 
>>
>> It would be really great to get the ring free failure path fixed so that FW
>> isn't TX-ing memory the driver has released.
>>
>> If there's any guidance on the above that Broadcom can provide to help get
>> this applied that would be very helpful.
>>
> 
> Sorry for the late response.  I was on PTO last week.  Thanks.

@Joe: your series is out of suie history, a repost is needed.

/P
