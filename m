Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756178;
	b=pG0iwZGPLW+E/PtG2tHqPvpUDV30l06kyeIpjzUR06CPsYimxokh6gJNlwzOEl8+qy7R
	 +wnWW95jwjg/I3f4ur6AxsT+HwIjcvwWJjKdOHoNwh4ZDFoKNxXx28HR9l5ohz+z0iF7d
	 0gHuQrqd61k+LkXxOZjlJZF3tiFg/s2RoWp6VLS65vbc3nviuuxAuoDe2AF+Qw0E38WK0
	 BG76U/lWCfPcLrdG8Vp7o1tVHuP8hc6DkTKf+WVeXbcAfB7qdv2/bZpvWFmENgk5qA0Hk
	 Bp/DDrs+pMtXfcBR+t5tXJG5Y/e/kooEF0M+cQ897PdWztb7F9BmER9QDmQv45lz46w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=lA1sv+8FQCNbXKad7lLCsJrNWakvLft3VeItkFeTMjg=;
	b=FS4fl+XObQ4O0KxLmkrsWpWZIqswlSumLHZRM5LCa7F10I67mP4u81DVZrA0mgIFFM84
	 0KvqDDyBQJzLlF0LgdoqbUi1ahtE/XY6YQbnBdLT3Ba2Hiwl34ArgaU0v+6PRhTI9sXeQ
	 fqY7FSlQ08g3LdPl5W26TjP6wp6Jyc3YbmDdhHaUO0S1wA2Tb2kxDzJyofnJsBiXzQUVN
	 3JQCPtgvYmT8FpG29deBD3M5AVMHic5Mt1jyR9NdLI4YApiXP0KVDdbrxJa8nB19De2qI
	 EOyHshWCz/hfwB5Sg2lzjAfszum853XABvP0NPPzobav9Bd6Y+HFbzPbmO5PFKPRKGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tu3pqibw;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C09606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C09606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tu3pqibw
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921e7e4b493so2087876d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756177; x=1797360977; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lA1sv+8FQCNbXKad7lLCsJrNWakvLft3VeItkFeTMjg=;
        b=tu3pqibwGXgBJTfPx9RnsRyBxzWTF5LTgzeHXusxzX/6KqpGjHpqI2OG+1RwbQa0cB
         wBKXyP87jD9fbxTkJV1D1MHEPK4mz6GbTHchmZwbyDzDQx2oZAd8M26yAwWRd/JQ3imj
         K5wZna+6nT7PKm/SvcUAogFAdevbOv0h+72JXjKBhNd5AbRpK/TnIkHgrzwXxGXTwQsg
         3neGdXeI+ibn1T3HBG38Raub5DMfMSVbJddYWWyadmITo4MpgMCIcAbTDIruE/ZILS++
         /N2kBENGXSpe4gQCOfktRVXOVjVHk27Kp+vn5l/UOlymMsGsE98E06Gd+LjLZiOXjSzu
         J1yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756177; x=1797360977;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lA1sv+8FQCNbXKad7lLCsJrNWakvLft3VeItkFeTMjg=;
        b=lPktkSQgKdpYbeSqVVLEpV7a5p3rqsW3dVFGC1DW3gBGEktQI3wOVLdUjaMZrp3RzQ
         3dNZtgp1or2DSR0Rg6UUCHKn6WyNXKZFGbgUD1DcKAnOIa5BN6hSTIKf5Ts+NAwGeGCF
         TmMB7IjljgNOZGxZ0unLeZgFSzBGgciZCsJkIbUl7d2icceq24njOEC6xQR0IxYkfNGr
         OcMvIfx6HWYaiLwmfDjTBz4unFVND4R9GhgsowcsLmrek5dfQ6a/8IDjHEQ7UtW31g6O
         EoQjiHmwcdeK3QgXiHzYXk2Z2y+sUn8XfJEx7OWhVrMcrH4XW/EJvEVe2rz6Fdvy3v0H
         raWg==
X-Forwarded-Encrypted: i=1; AL+hErH5/wYSF5ZHCkesemeTLQROzNkBhPEKWBaST3gf7GtEkgzeBcLQavSVAhygnlPsBZvrQvc1v7gSzuv+N4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtyqPVQhh5czWOJKcdSa3DwFwRvUsTLJTKy9e15k6cxotSk3X9
	WKO90zoLqCxMf7QjkP4jfWe7Hn+fpU0xCVhQKAoJaIq/vgQ5lTgEEiki
X-Gm-Gg: AZFdTZdjTKDjsTfR5RFYcGsPC+okFxUrS/FkNHBuMSnRgoaT8HVfMzbvaB5/PnPmytr
	cOoi+LbXJ7gjey0HsUdl1k+n0U5UFKP8A2GDMrP9CAQX2uM+pwXxpFXWb1lVa/7aVR4MM4XiU4v
	RJ+ZU/T+vWLlNp0Tw20D3IOsrZkb5FIFiAyC0Nt5v/EG/Yt6V/ZrVKFoJYgoB5n7xeyfOKbkjwG
	ynb/fMVshcZ6cEWyXB4e5BFWkcoah0CjpB7mnBYH/TVlO3HYPf7vvA5DszlCbLMLZHLcnNI6DjJ
	Y+kxps2Ukz+X5YwACRoY+eiw3mwS4I390Zqx8FZ9+2EoIqrn0A94BMcb3oZajzQ6R1nbsiqM26z
	qC6XsU0eODEyz1hGCRLqHLNYweLqBGg/m3eAbsdJ66CCcjCZcU3WoYJwnDegyMlfhJxPHQKOYfz
	pF6YUircI7bRhzCOErOI+9S7K+0GQCGIocfgFPhiogxMJFLjEgvs22FOLWpxIJyopyET8okWoKH
	3KDjSDSqC0q7Ywbn+M3H7Z0DVr1axp7gmri5KxZnxoDl/mKFs8Ht0a3MjXgJ6pry12nLO/iWwTV
	o7DWntJzXjdBe/I0Kw==
X-Received: by 2002:a05:6214:3102:b0:921:23fa:2c05 with SMTP id 6a1803df08f44-923c3710a57mr143256d6.46.1796756176681;
        Tue, 08 Dec 2026 10:56:16 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:a36a])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318bc62sm1451936d6.40.2026.12.08.10.56.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 10:56:16 -0800 (PST)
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
Date: Tue, 08 Dec 2026 13:56:15 -0500
Message-Id: <DNFKWNVUALC1.3EI4SK8S4ODWK@gmail.com>
Cc: <patchwork-bot+netdevbpf@kernel.org>, <netdev@vger.kernel.org>,
 <davem@davemloft.net>, <andrew+netdev@lunn.ch>, <bjorn@kernel.org>,
 <borisp@nvidia.com>, <cratiu@nvidia.com>, <dsahern@kernel.org>,
 <dtatulea@nvidia.com>, <edumazet@kernel.org>, <idosch@nvidia.com>,
 <kuba@kernel.org>, <john.fastabend@gmail.com>, <leon@kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-rdma@vger.kernel.org>, <mbloch@nvidia.com>, <pabeni@redhat.com>,
 <raeds@nvidia.com>, <rrameshbabu@nvidia.com>, <sd@queasysnail.net>,
 <saeedm@nvidia.com>, <shuah@kernel.org>, <horms@kernel.org>,
 <tariqt@nvidia.com>, <weiwan@google.com>, <willemdebruijn.kernel@gmail.com>
Subject: Re: [PATCH net v7 0/9] psp, tls: don't send offloaded contents in
 cleartext
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Todd Bert Freed" <toddfreed@meta.com>, "Daniel Zahka"
 <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261124010601.3995693-1-toddfreed@meta.com>
 <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>
 <DNFEMH96QA20.K1JGIG413420@gmail.com>
 <CADh2yMwgZwed8FCHKJJyf-w=zpu-JYbXkvUtD+gu=Damh1t0kQ@mail.gmail.com>
In-Reply-To: <CADh2yMwgZwed8FCHKJJyf-w=zpu-JYbXkvUtD+gu=Damh1t0kQ@mail.gmail.com>

On Tue Dec 8, 2026 at 12:32 PM EST, Todd Bert Freed wrote:
>> I fell behind on keeping up with later revisions of this series. How did
>> we end up with ip6 extension headers should be dropped at the sender for
>> all transport mode traffic?
>>
>> The commit message says that psp_dev_encapsulate() doesn't correctly
>> walk the header chain, but says nothing about whether or not these
>> headers would make sense on the wire or with the rest of the protocol
>> implementation.
>
> ip6 packets with extension headers don't work with transport mode psp
> sockets was already the behavior. In other words, nothing that was
> working before stops working. It's just that such packets are dropped at
> the sender instead of being transmitted malformed / unencrypted.
>
> Initially, I thought to fix the cleartext leak by making extension header=
s
> actually work. v2 and v3 went that route. But it quickly became clear tha=
t
> this would require a bunch more work, probably not suited for a net Fix.
>
> We had some discussion about it on v3,
> https://lore.kernel.org/netdev/CADh2yMyGdz8XR263w9PbMf+pM1MvNh015CUX69NdY=
CMfjFnv1Q@mail.gmail.com
>
> The drop isn't intended as uAPI. ip6 extension headers support can

My interpretation of the selftest patch is that it is asserting this as
part of the uapi now.

> still be added in net-next. The selftest(s) would be changed to check
> sent-encrypted instead of not-sent.
>
> -Todd

