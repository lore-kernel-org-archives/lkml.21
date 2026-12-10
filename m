Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917178;
	b=e76IpAWAhL1rKOtQHZ6couPE76ucLUPcSh6av6mEB/PL66CdJGiIENcwkoFR06tdgExl
	 dRXnXRXHc3kKCDk1en8nUtyBz1Gvhi9Y0WHpRf2VmJkhXATcsrcvwdp7pxE/SN7MgTUYB
	 OhaKDFdMlZJsmKg6o80sUIGCNibSzHn0Iqka0P5gxjrqPOw0KnTUx22Bj3Z4VIpr/vQIF
	 6Mq55MVzpicY6xw1YCfEv/bZbIcfFKiUNOcLu/yUVDdnk918yxdfqgn+ud9n8b/6dpJES
	 thKyvzYWiOao/BSDfdKgY3jEjPBIRbXBUNEb2JNfZoHUa+J0/nhLJzSgLW5rpgimPXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=G25si8qPGwQjEWNo2OQdhtVyAPBcY3QC/doM7ngFgzc=;
	b=FSeAAR0I9skjZIF32HsgE6XYjOhWYcR5T4xVZ+QYSllV/97aafXvsoPxtAn6ViRFSzx3
	 WPbpfznqbtXFkhg8q5NrLFY1lwGcSgad9BbdYIkmfKBhp62nEM9x9PLVtYim4dk9pZOrz
	 sefwdegccTw65TumyhgYzn7MeW7noDPk9wPJBGHvUaUEhVYjdKINZR1MOkWLfSi9hRBZM
	 z4c6RaQwvAuRtbgodzN2BIXpMnjt1d8tdr2P8yc/jexzSxX9cs9xFOFyomhpINOvXzBJq
	 FLbpm6kykyW7b/c8s94T2fGdZppfvjy0AgwdhP9Jnq7SDbhNLBHNTRUIo9XawzkQSKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=WLQalt2g;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47C4606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47C4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=WLQalt2g
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1545670f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796917176; x=1797521976; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G25si8qPGwQjEWNo2OQdhtVyAPBcY3QC/doM7ngFgzc=;
        b=WLQalt2gfDPbyKxhW2AMs+eZ/Z0zP1TuIhlIxSflBemFnEoCkMi2yaSQiN93buH4L5
         TNbNYy+BRwz7Ok92L0mn+IrzpacSnKH6hHAaiCvjTOKLneqsqk1HQfJE/Zy0YPmOY4Xu
         PCnM+7aWl7JCcSCsoNpWsTwhJtfZYKV2QRePaTZzAFhyNGhu8ecNpY0kp7djHC9oQIyr
         MfXw4Zr4fZukHlWNe8cOcUQb7fBEXoPy8iPEGdeZP0yoqrux01RYjQ9kU9OgxsqVzkVd
         +LvHBMxPRjVF+GxyNZg0viB2dSjszPpeINUXQTUIsd9qa97k0YRpNyEOzewxI7T+tBaf
         ldQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917176; x=1797521976;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G25si8qPGwQjEWNo2OQdhtVyAPBcY3QC/doM7ngFgzc=;
        b=1CJAiLYMsFOwidPNgk1q+DBNdc3BxKpYEI3fcAjLPWlA6JCBJJj0y8Gz91/+aKX9q4
         o/yXzOD7Kg8XQ6LFF5qTwdEo7fgDfgp2EPG4GGbGwEwVK54rTd3SRFB4z3SudbVOiSYp
         yLxII8RAQpWoPX+zeRYauww2GQ66SfCuYIPM4dVIDetv8dpNfYfTg+rpcWHBqBbpwFEF
         em9fAQGKlmLo3MG5agYkNoYrG5BHVMVZUQ4oemEgWsR3H+oyZugaVAocfrMJg6tI084A
         YVub4zXOefXfqqViVoQQtHWbUFo1lakvtQWGXUHjJHil6k5X5dqxL8xji4ZcB3071qgv
         KSGA==
X-Forwarded-Encrypted: i=1; AL+hErGAlhhzingHz9p61YAWL+bao9Idu9WS+y8/Y77MuogTG9KbHuSubnXFFeBOCZzW62SSmmlbWnSLJpNy9f8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNOmMzHSO07M6tdmMgu2XnuMsQeVDLuTEqzaf2rNrQC0ILWCXp
	cNBePI0mhrs9jHj8X3GDFWrkIcVWGiYV4kBg3EXS80cvBOJ4A0yj1eruaKISWEnLI0U=
X-Gm-Gg: AZFdTZeYIcah0RkN+f69XyrSxbdE9bELk6M2xaTIUSFbJ5eRb7464BW0DHAyrTdesw0
	NA+1i7Pc60doMgYogUbeHTiZDILag7O5h4LvS0U1SstELe6tHwY2WA5rKaRJHZAofdKqEdv/kS3
	fRPi9Jt9IBSJVL+y9svArJFx3O+HKcKM1ia8OxRhUYpY8ct3N1blBUwBd0taUYVsdKIB5qYcTUU
	ooIVY2vKwROy7JnF+3ds+oF/PQAGeq90iFvsSCAcYs5xo+XA5kiHBI0xQzT/IMa242qBpglGw3e
	lRFlAPt4asUQCu9Mo02a6arqf30ix0arTwjkXK4AVc3aw4QB8DLGAFurSCealotB8UNc9VtWnEZ
	4PHeTkRmNvPPOTuMmcUXoHY97c9wrfPQcQW45FjyF+DQf4nvE6XcwOIh2xBHrzL+hBQctkI9NfM
	mAQG1YVsEiYpyhtitEp7AxTPFbOpdWGSoL7FMl7gHQHzqCPRZko7w9Qmy3CacXp+EY/8ILww8ZU
	UUjUiJtlpxxI6pi/pzQrh51afvJTiZV6P12eFBudh5AVqUieY8ATRuT7wOJauOgnmwqTtrX96wA
	F8iHQOHHQqHKna03CIFb5O60050drZsmtZ73l3bh6hBlS0SRbMESPZdbCA==
X-Received: by 2002:a05:6000:4556:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4e04d62501amr7466804f8f.49.1796917175769;
        Thu, 10 Dec 2026 07:39:35 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm13449665f8f.48.2026.12.10.07.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:39:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:39:34 +0100
Message-Id: <DNH5Z5YAAJI4.1N1SI4K0NKDHR@linbit.com>
Cc: <drbd-dev@lists.linbit.com>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <co+4618907cccdeffa@bugs.sh>, "Xiang Mei"
 <xmei5@asu.edu>, <stable@vger.kernel.org>
Subject: Re: [PATCH] drbd: keep discarded packet size unsigned
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "Jens Axboe" <axboe@kernel.dk>, =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>, "Weiming Shi" <bestswngs@gmail.com>,
 "Philipp Reisner" <philipp.reisner@linbit.com>, "Lars Ellenberg"
 <lars.ellenberg@linbit.com>
X-Mailer: aerc 0.22.0
References: <20260927142033.297349-2-bestswngs@gmail.com>
 <DNH56771HJG4.YXR5FS827LTF@linbit.com>
 <a662917a-e566-46b8-bb5b-33a6ceab3d43@kernel.dk>
In-Reply-To: <a662917a-e566-46b8-bb5b-33a6ceab3d43@kernel.dk>

On Thu Dec 10, 2026 at 4:36 PM CET, Jens Axboe wrote:
> On 12/10/26 8:01 AM, Christoph B=C3=B6hmwalder wrote:
>> On Sun Sep 27, 2026 at 4:20 PM CEST, Weiming Shi wrote:
>>> Packet lengths are decoded into an unsigned int, but
>>> ignore_remaining_packet() stores pi->size in an int.  Values above
>>> INT_MAX therefore become negative; min_t(int, ...) preserves the negati=
ve
>>> value and drbd_recv() converts it to size_t, allowing the receive to
>>> overrun the 4 KiB rbuf.
>>>
>>> Keep the remaining size unsigned and clamp it as an unsigned value so t=
hat
>>> each receive is bounded by DRBD_SOCKET_BUFFER_SIZE.
>>>
>>> A KASAN reproducer reported:
>>>
>>>   BUG: KASAN: slab-out-of-bounds in _copy_to_iter
>>>   Write of size 32672 at addr ffff888027129000 by task drbd_r_r0/5002
>>>   Call Trace:
>>>    _copy_to_iter lib/iov_iter.c:197
>>>    simple_copy_to_iter net/core/datagram.c:521
>>>    __skb_datagram_iter net/core/datagram.c:435
>>>    skb_copy_datagram_iter net/core/datagram.c:537
>>>    tcp_recvmsg_locked net/ipv4/tcp.c:2846
>>>    tcp_recvmsg net/ipv4/tcp.c:2949
>>>    inet_recvmsg net/ipv4/af_inet.c:896
>>>    sock_recvmsg net/socket.c:1159
>>>    drbd_recv_short drivers/block/drbd/drbd_receiver.c:322
>>>    drbd_recv drivers/block/drbd/drbd_receiver.c:331
>>>    config_unknown_volume drivers/block/drbd/drbd_receiver.c:3624
>>>    receive_SyncParam drivers/block/drbd/drbd_receiver.c:3671
>>>    drbd_receiver drivers/block/drbd/drbd_receiver.c:5366
>>>
>>> Fixes: 4a76b1612f35 ("drbd: Map from (connection, volume number) to dev=
ice in the receive handlers")
>>> Cc: stable@vger.kernel.org
>>> Reported-by: <co+4618907cccdeffa@bugs.sh>
>>> Assisted-by: LLM
>>> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
>>> ---
>>=20
>> Looks correct, thanks.
>>=20
>> Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com=
>
>
> For this and others, I suggest you just pick them up and send them
> to me. As it stands, we're throwing conflicts with changes headed
> to 7.5 and the for-7.5/drbd branch.

Sure, we can also do that. Just following up on some old patches that
slipped through the cracks here, so some conflicts are expected.

I'll send them all to you in a single batch.

Thanks,
Christoph
