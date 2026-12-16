Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436608;
	b=OGVDrqp5PJfV9H+O+hssDOgSe7yvKomhlfqpv+UrGICXBiB2nTZh0pTkNWYIdHEjFUqT
	 2ID0zfBd6GLcMHz3Y7rObxdv7WxhiUVWvm2YmNM1pep6ReWIkpMRa0gu5SjYZtWsi5j+O
	 akc7ts3jpudLph8qasHycXKxvHZ06NdyZ2kMby3FlCbR489M5E8cyfApgd30+CUpxjWJl
	 ROyNEcqkdq2VB9rUthLYGQ6bXJcR83UPHimAmMaBOAwOyQBLEEEuAq0TNsEIfgixDDcl3
	 owwBFoN1Vap9ZlqrRnJW8GwJKGYPrWOBlQ7d9p2VSm/8yabUE3/bfWvq4mbOcl71Ifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436608;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cxq5PJIS/g9KpzqRc+BHVBiTG0onwbLJtmXtcufUzik=;
	b=mjB35cyEZkQRVkhVQGPwgeCl1CEEB+28PDrpsma9aRPEf6AGAqXypoGzaFNF2NJPKjRO
	 Vhlhz/3tJulpKYGtldyyL56QP0HmzA+DUFiGdvdNl3wJG8AiSvPrvWrG1RrxKlmf9u+yU
	 BOvi3hAW47QU9ogrolV3X2Q8bYMDXu9kWTEXSPMzklO+/vpYxzOhS8pR6R7UUvxgrasJ7
	 bKHbHyIR5KhpPRuwabOU8JOGEQMrcPMXMJ0SeaQg6TJ3SL+diafNfuoczhlHiuDmTYgGj
	 KgE7iec2XeEyEP0WMCH134tpl/crqwv11ItpnOPsKK/n9+QhMbYlo6IxLTBixymzO4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBe3GISG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF95606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBe3GISG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E12A91F01562
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436607;
	bh=cxq5PJIS/g9KpzqRc+BHVBiTG0onwbLJtmXtcufUzik=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HBe3GISGtvFptSvLq9flgEWqfqUayJP+DqLCV2hSYYmjrhd2+YsxufvjzsjZHfP5a
	 Ho/P8pkSbB18j/f6FuJXcqq7Zd//DKXmnGtCSyISr1kByvkl73LUWCspj58R/4oCqD
	 Zmjo3U+ttPgsBp+kgxh3YSQuJltsECD7rAKUPSZp/QhnNfrYHzsPJvXmAbdSJdh7BP
	 FiIZbpX/aEq6G9A40Zz/xDQpJElq8Q4ZDCTtqiB8aADB08cSphgXkvjcdIR13bPyj5
	 pXZFHS/YXWURmf+yQPcmJGBTQ8IhNVhl6vHgSu7yWjslu2n3rmvf2Sd9a/Il00q6Rf
	 SkyoUxc3JxGmg==
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so1082968eaf.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:56:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEPL3isEYr7GCmRDytpclWXDhnw2kw5wLlZDBZNsgpiy0Y5hNmL+p6sgPP0H82KTi83sCIvTDuDer2xD3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsp5EGTTUnqrenBzsTtcj3gHYfFBxtv1JwT1op9yiA6ts2TksA
	uvAkgLKoOrx694towuGwMEEP7iSqUpVHQEapJLkrvvsco91zWflvgvimwV9mnmVzOJ1GgwRPXHF
	Tiaf4z6+6DQ1MOo5ctWSgo0uMG1c578Q=
X-Received: by 2002:a05:6820:4401:b0:71a:ee76:d7cf with SMTP id
 006d021491bc7-71f65c59b77mr1962611eaf.20.1797436607233; Wed, 16 Dec 2026
 07:56:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210075201.78370-1-juanagusnicco@gmail.com>
In-Reply-To: <20261210075201.78370-1-juanagusnicco@gmail.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 16:56:35 +0100
X-Gmail-Original-Message-ID: <CAL4WiipHRi8Og7Y+Du0N7G6q-KJJ4h9vyAp5sjqgd04hFxHr4w@mail.gmail.com>
X-Gm-Features: Aa3M54r4n23GGqi7yYQvPXnH93UASLAu67SKG4Vqi4zWKNnpzm-jDvEf23BWtSc
Message-ID: <CAL4WiipHRi8Og7Y+Du0N7G6q-KJJ4h9vyAp5sjqgd04hFxHr4w@mail.gmail.com>
Subject: Re: [PATCH net v4] tcp_metrics: use SipHash to fix remote infoleak of
 client addresses
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Cc: ncardwell@google.com, kuniyu@google.com, davem@davemloft.net, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 10 d=C3=A9c. 2026 =C3=A0 08:52, Juan Agustin Niccolini
<juanagusnicco@gmail.com> a =C3=A9crit :
>
> The tcp_metrics bucket is derived from a fold of the peer address.
> For IPv4 the fold is ipv4_addr_hash(), which returns the address
> unchanged. For IPv6 it is ipv6_addr_hash(), which XORs the four
> 32-bit words of the address. net_hash_mix() is only XORed in after
> that fold, so two addresses of either family with the same fold share
> a bucket in every netns.
>
> A remote attacker with an IPv6 /64 can thus compute, without knowing
> net_hash_mix(), addresses that collide with a chosen IPv4 or IPv6 address=
:
>
>   w3 =3D w2 ^ p0 ^ p1 ^ target    /* p0, p1: prefix, w2: free */
>
> A bucket holds six entries and the seventh insert replaces the oldest.
> tcp_init_metrics() seeds the initial RTO from the cached RTT, so the
> attacker can tell whether an entry it planted was evicted.
>
> This primitive can observe whether two folds share a bucket. Each answer
> rules out values of net_hash_mix(), the only unknown, and since XOR and
> multiply is not a PRF a few hundred answers recover it. The attacker can
> then fill every bucket and observe evictions, each leaking 14 bits of
> the client's address. Intersecting multiple observations from 3-5 hosts
> recovers the full addresses.
>
> Remote net_hash_mix() recovery followed by remote bucket eviction
> observation was tested under different levels of legitimate traffic and
> with the attacker machine and victim server being in different
> continents:
>
>  legit      attacker    evictions         false or
>  conn/s     conn/s      detected          misclassified
>  -----      ------      ---------         -------------
>  1          944         214 / 214         0
>  10         927         2146 / 2165       0
>  100        864         22356 / 23576     0
>  999        1239        167213 / 286754   0
>  2974       1412        118665 / 809618   0
>
> Note that while the attacker must send about 10 times as many
> connections to capture all evictions, these cause negligible load on the
> victim server. Observing connections made by a specific address does not
> need net_hash_mix() recovery and costs about 1 conn/s.
>
> Fix this by hashing the address with SipHash and a random key, as commit
> 2ee66e948717 ("inetpeer: randomize RB-tree node comparison using SipHash"=
)
> did for inet_peer. net_hash_mix() is fed into the SipHash input, as
> inet_ehashfn() feeds it into its seed, so each netns gets its own bucket
> map. hash_32() is kept to reduce the result to the table size.
>
> Fixes: 51c5d0c4b169 ("tcp: Maintain dynamic metrics in local cache.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>

Reviewed-by: Eric Dumazet <edumazet@kernel.org>

> ---
> v4:
>     - update subject, shorten and reword changelog.
> v3: https://lore.kernel.org/all/20261120211711.75786-1-juanagusnicco@gmai=
l.com/
>     - add testing numbers to changelog (Eric)
>     - fix patch formatting issues (Eric)
>     - feed net_hash_mix() into the SipHash input instead of XORing it
>       in afterwards to protect from potential local attacks (Sashiko)
> v2: https://lore.kernel.org/netdev/20261117041029.80543-1-juanagusnicco@g=
mail.com/
>     - use siphash_1u32() for IPv4, a4.vif is always zero in tcp_metrics
>       (Kuniyuki)
>     - call tcpm_addr_hash() once after the address family branches
>     - changelog: explain more clearly why net_hash_mix() and addresses
>       are recoverable
> v1: https://lore.kernel.org/netdev/20261112064624.15245-1-juanagusnicco@g=
mail.com/
>
> Reproducer: github.com/agusnicco/tcp-side-channel
>
> I was asked not to share reproducers in public. The one linked above is
> the same that was already on v3. I have a version that can push to 10k
> conn/s, is more effective, is invisible to HTTP level logs, and keeps
> the 0% false positive rate (flagging evictions that never happened or
> flagging evictions caused by itself as foreign). I can share that one on
> request.
>
> The patch was tested on a QEMU guest. Addresses built to share a
> fold no longer share a bucket, in either netns. Entries are still
> found when a peer reconnects and by "ip tcp_metrics show/delete".
>
> The patch cherry-picks cleanly to all stable branches.

I am not sure about this claim.

The 'net =3D sock_net(...)' context lines only exist since commit
504bdcb8c156 ("tcp: tcp_metrics: use the socket netns, not the dst
device netns"), and siphash_aligned_key_t was added in v5.17.

You will probably have to send backports for the older trees
when stable maintainers ask for them.

>
> I discovered this bug during an LLM-based code review.
>

Thanks.
