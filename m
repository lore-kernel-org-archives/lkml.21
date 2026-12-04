Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382303;
	b=XSrNCjval/sM0ouLKzM3wSTQJ//BQeBsjUyESuLt9erx7DgfK08HpM/IeBxmynm6+rkr
	 W10hviC3N0TP/cYwy2opJISppV/fcOAhbRZGHAMm5jkjFFojXKtNnlxulnvsSf5dIcHeX
	 nLXrj7SMfblk2VqvKZhpco9TsCVKfOcP8iIBekIAxr2l9+SzSzubc+BpXn25rlvhiCCO2
	 ZjmByDcn+J3mZE45JH4COL7ZiYw09+2An4uBUhcYrIxKf6cHjnf+rAI6bmq2rrHYqD3kM
	 4njhgffl6TDB0myw2g9TjxddVJCWck84XisEX97ZOeHhoPQtTRc7JLqmJDUawGAyguw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382303;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=dtpZ0GsJkS/zWdwMrrASsyVeK+urAwjzDc/Wk+fqaKs=;
	b=NiR+W5+FKQnsP9XGGonepQh5u8h4wWSN/PBsF+atDZHRsC9AYQsdlp5aMxHpgygDf9V/
	 UJhlZngemMjipA/MGfkimQN4KgJLXV5Uy5JgsM+pnFh4Hg8B26OFbZy2fVCjHJVSwqfGw
	 vJ//ZIkvNmIK/xA7pOvNDYPOdA2Y4MlbfTGavjSggyxKqwz1vgDoRXPI62VKZ6SU0wy1O
	 Y0+8ffTVGJiMbS5SGQrXgK8rLC2QvjOzqL+pgPnYhS32VLBepnbLPb5m1z3NcWSirvFVx
	 h+aIEeEsLkFvmw0ZuiFQwUkilmggA1Wbzqm8/GS9pYsuTCQT+K5vLj/WMmcaaWGLtmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b="Kg4/gJlZ";
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94D1606A322;
	Fri,  4 Dec 2026 11:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C94D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Kg4/gJlZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796382300;
	bh=dtpZ0GsJkS/zWdwMrrASsyVeK+urAwjzDc/Wk+fqaKs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Kg4/gJlZEFzzF2PzoxBzloXUA8Hn1haF0xvzx10jUW4cTTBaIG1FbgK9tvV1XO+WB
	 xGdjDba+1X0FkzGUsASurEe+ECg+KRq1xlSUCayTrYeSkoZ+BwTR/Tnjtg34HdRx+d
	 Q+CzXZgwLzEmvHXdUMHtJ6kCTY9keiVOaJbSJfbP34ytmKXMjYRpMTLazFGI848HtB
	 sOvBXoWHfIheRrKvHgl0uvQ+5ZAK5waPkFOEzUOmoyTs+ETdPV+f14Pye5+42yxfcg
	 OpkXXkCq99P/WZK6WjeGdG1b0JmBYwa848A46pevrQfACigKi8LAVvlFA7nMvBb2ay
	 5gsfTQ3tte6rQ==
Received: from pecola.lan (unknown [159.196.93.152])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id B81A360284;
	Fri,  4 Dec 2026 19:05:00 +0800 (AWST)
Message-ID: <9985892b00754b12f1e43eb676970aa6723f027b.camel@codeconstruct.com.au>
Subject: Re: [PATCH net] net: mctp: don't hold a zero-refcount socket in
 mctp_key_alloc()
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: Andrew Stellman <bugs@stellman-greene.com>, Matt Johnston
	 <matt@codeconstruct.com.au>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>,  Jakub Kicinski	 <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman	 <horms@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 19:05:00 +0800
In-Reply-To: <20261202164958.49945-1-bugs@stellman-greene.com>
References: <20261202164958.49945-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Andrew,

> From: Andrew Stellman <astellman@stellman-greene.com>
>=20
> mctp_dst_input() finds the bound socket with mctp_lookup_bind() under
> RCU only, without holding a reference. If a concurrent close drops
> the last reference after that lookup, mctp_key_alloc() calls
> sock_hold() on a zero refcount, which saturates it and warns, and
> mctp_key_unref() later underflows it.
>=20
> Take the reference with refcount_inc_not_zero() and fail the key
> allocation if the socket is already at zero.

Looks good, thanks.

Reviewed-by: Jeremy Kerr <jk@codeconstruct.com.au>

> Tested on net-next 19c484e12ed2 (7.4.0-rc4) in arm64 QEMU with a
> private KUnit case

Can we have that too?

Cheers,


Jeremy
