Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617976;
	b=F/CEw7Ia7zJhDzDSAUwkQflJwxX2Puf1ctTFx10gCxfpMU1QZ8bN0/2jk9G0Vt2h7vRa
	 gIkoS2fjFOM9Pr7F9ibe0989TRr4iQ/CVU9uRBZGjdgXClnJsLYUE+MBIIqGgMrPKLWeU
	 GRuVMu6UA8wDOpRc+undFCqCn360zFD7n+C4lLDZVJ943LphdYqivPhOChQeoGlT433Wt
	 s4p9Oj3A4BrBqJkLmpAHlxcyCO2mP16sVRbXQtbb+n8iEhIyqbJBQbVCzUjisO0+LumlT
	 P9rRrEfzjkdIslX4hCTBeLUM2pO5SucScB+yeeh1L75jq51duW4pSRdWmrbqRlBXvDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i/8ZHIm9FoETjkCww44pkFnEfaqG9uUF5x0ZzECRHGA=;
	b=HFOtdp61S5kfKo4jmKmMRyvtEab4/yNZLlUGzVyhU92S4Aazjv0fRq32AZrwujVSrdy6
	 2aD+BKnMbB4x8qAfR4KKz8Pu/jL8I5UIUfzCJ9tQTiN9722IIBbmFp8N03bRr7Vl+i4CU
	 6asOax9Bpr1fJleOS8XuO15SU/PWe8vUBbMKig09/bYjhB0G4EKyzbONnji6WI+n+rrmd
	 B3fdaj1zYIUWUuLluybAvvKJ5G4j2zr895NIRDVfvTmR879k85MuUKq0AlIL137m0R2S+
	 AnnQWOL8CMsvzB+SwqveivRp1K08CZTwB4ZTmdEoEWBWxPkQ7VwGYQBzAR6j+r4EBDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=cutsKcTV;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D8D606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D8D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=cutsKcTV
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso1130313a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796617975; x=1797222775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/8ZHIm9FoETjkCww44pkFnEfaqG9uUF5x0ZzECRHGA=;
        b=cutsKcTV6PeaicDyOWejpLGTdjMp8tr2P6VE7Svhdxji95vHmrp06RtCdPIJ0B/ZSd
         e0dOY/W7LxdGZKsR27KqmMwePVV/DTeLFsSrRFR/kVh5/nj+rb7hRFPxhAOOuPFNxqUD
         8TJM5PfkE/d1ua2Q5DJyQXNprI82XGY15St8ZPNnHWFHww69Up8NUE08OMl64lRQ8tJ4
         wp/HStP/Q+NsdDQRJyWpZde+wprAcqZC8qWT392/IAYWsHles7f2u4okduxZK/VjUNVS
         ZZOnqRjzSPxencrktNichGKpG5hqHqXi5LVZcSP7ZauLcev+vwl6HKd5sbZvgp4RsMvR
         lggQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617975; x=1797222775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/8ZHIm9FoETjkCww44pkFnEfaqG9uUF5x0ZzECRHGA=;
        b=DFbEh+kW1D1bJFOWmJkYMxAD+gCBM9gBMpeazFGaTQiTSHaMITYWE25zeQBGTg05y/
         I3X2VDA+p2rv73HcXzUU9Y/3AoIN5sVMGyYMfo1rtXhVdZ7Sopz9bBE4jWMz3ZrDOBE3
         kEA1Izgh+xNpLaqsJEkgyMS4rD+Zhc9jK/PaczG1XvSl3x15NT09ICrSFrG9Ag2ZexbO
         hdOzgGsxmyKa5zN/AFrMWOMdFV5gg7tVeHIyC+QxUx0tnsSDoLc9YlUpRXtaIYKyxvjZ
         W/jdeik5890KGmn0UGkArEn0DXHWq3Y8mBdaMSWlM8VberIToj2v08EekFZhz26KjlLx
         DZUw==
X-Forwarded-Encrypted: i=1; AL+hErGknNRw2AF0meN9nbPIqzTD7nNkh8lKlU4UzuzoYQVJq9gRs+En9Csb3mhbtZwm3bOn7aDAMZq3geSxXAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmNO1aGjya+X06wMTMxYqQm5DkqdIc2YkPA3NKA49d8Lrz2zSb
	Og1E6FQG7EXHXnLcPjwXcTFLZXmzg/qAOD8yskbhTnyB58zixKr0NQ+9YO8/eifEdf8BtorwRGo
	5TExNLe6BBnMuAhzKnU/kad/J3mH8CsodvIy6EMvviSm+b5uTkgT1
X-Gm-Gg: AZFdTZeY4u23tvPAhgMW+uX0kj90IWxHEAxD6oNVlUYMyAdyG07ayUFi3uwv+GoaktW
	y65XI76HeUTVJqXX4k4ETWtlWLGkZvJy/xbL/Fx0l16MzhjdKcGkzZI5IHN/HfSkPegvXSziKFz
	1denv46VMqvud6oNhOQ2hER3vF3it93ByWPn5MQG0RNbdbnIFxVVWqo4m2cGBr6oa8d4AtvWnTX
	AvEBfMI3HexcQyYRuOfwgsimN5wYVhYR43tyUt+J2gg2U63rd/Mz+wRbK4vWlRstaKDT3RY1kbV
	zYtbtGkRqkiKPebjFTdfhW6zRGUXrMOmWzTUyXzN0QytfIndETZT1ZjKiqVeuF8JZ6WMyxYGxtD
	FBF8CxKokq6qgAsU4zb/GJ/DXeP4=
X-Received: by 2002:a17:90b:2804:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3b5e063d909mr8929952a91.52.1796617974849;
        Sun, 06 Dec 2026 20:32:54 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b616ce05fdsm2484643a91.5.2026.12.06.20.32.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 20:32:54 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: netdev-bot+sashiko@kernel.org
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH ipsec 1/3] xfrm: iptfs: don't let the inner MTU wrap around
Date: Sun,  6 Dec 2026 21:32:54 -0700
Message-ID: <6ba19831-fe37-40f2-adf5-15b071c58025@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179601434170.3146.9884657168587090352@kernel.org>
References: <10ceac4a-a93a-4ed9-9ea5-356c931664fe@mid.andrii.net> <179601434170.3146.9884657168587090352@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Sashiko (netdev AI review) wrote:
> Only iptfs_get_inner_mtu() raises the new 0 return value to 1.
> iptfs_get_cur_pmtu() is the other caller, and it passes the raw value
> through:
[...]
> Would this put an MTU of 0 in the ICMP FRAG_NEEDED and PKT_TOOBIG
> messages and in the socket error queue? For the same SA,
> xfrm_state_mtu() reports 1.
[...]
> The packets are dropped either way, so only the reported value differs.
> Should iptfs_get_cur_pmtu() or iptfs_is_too_big() use the same "?: 1"
> floor so both paths report the same MTU?

Yes. With dont-frag and an outer MTU that leaves no room for data,
iptfs_output_collect() hands the 0 to iptfs_is_too_big(), which reports
it, while the get_inner_mtu callback gives 1 for the same SA. In v2
iptfs_is_too_big() reports the same floor. iptfs_get_cur_pmtu() has to
keep returning 0: without dont-frag, iptfs_output_queued() drops only
on the 0.

> This isn't a bug, but the kernel-doc above iptfs_get_inner_mtu() still
> says:
>
>  * Return: Correct MTU taking in to account the encap overhead.
>
> The function now also returns 1 when the outer MTU can't carry any data.

Right, v2 will say so.

Andrii Tereshchenko
