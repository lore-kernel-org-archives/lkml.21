Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801790;
	b=ut7fRuEpH7nDIOmQJmc6lUdGl3lNg5epWC5XlU+vaf6HdbG3jNSVqzyd3oz+Gf1YNsIi
	 BfaimRK/o/TO3yVn1vkSGdWBO5VQTrQr6UfwsPaRI1xOkKAD5jR97bsHwUhFFdi+4++iY
	 tHO20+/wkJSqXmL9Hk4pBwfgHdz1ftlFbT3ZjEjGoDYIY5Yc/JhS9nhoAjlC7u9/YWQyp
	 waQ8ZfhBb4VZ5guPNaUuwR08C+7NOSLZr4FqE9Od0IvPQ1NJTLQckUERCwny2NbTfk+WN
	 aURa4AgPw5Karz8P6LJ9fgXfA5c2M5yKqs1NnrHmY5wIC8luXwdEFYsKcEGmO/sO8IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801790;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=oQ5coNQ7ZS74NFQF0CKSP4HMC8xXn0Q5QgScR2tCGW8=;
	b=I9w9XfkQrCkTu+UsW3Jh7kbFFUj2dZ5u2ZGzZyBiZYOx50XmGiwx1A+VkiJtAJPikuu5
	 I3GYRmaN3lTml2cc1V6Ucew0F7cyeyWZmJWuFXZqgA4TniMH0mkBGYDQsw5dagbtfCJLm
	 NAD6zvGVQV7dUCKSxAoQq0ok7LsVddFfpOAhQR11kYXWdv340c0kkRUQQmFUOoVfE6VaY
	 ErSVy7khXU+X2JaAT2SFKZ6IUHePm69pLflnK1lh8da8h7mW4dJnNJfTPtvzaHeDSKj+c
	 jzbjA3btLEjb9/4wLVJVX8XPdE7izKsDXGFKwGwbL6UCBxRTA1URcfw3GeBeCkuCIPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=AMb+QdNO;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71969606A31D;
	Wed,  9 Dec 2026 07:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71969606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=AMb+QdNO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796801787;
	bh=oQ5coNQ7ZS74NFQF0CKSP4HMC8xXn0Q5QgScR2tCGW8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AMb+QdNOYmswTDJkjbIWn+fpYtLiHOrtBZVqausULu/we3wDlGZcaasv1I9ep+Xg5
	 pUSqeS3twoeM+WKUhphes0/k+/GtdHgurBsuK9ltN3WMKKy3XQ5ORK6vsY7uGgAL1n
	 m3l0+HTub3thFH7F8RAolkoKEfs9bArIhbZcLFUdWfPKpcDJj89oZgNZkkDFYcfPig
	 s3ePKqAloMnQmTsWCb3c6fpVVf0QEu7ZQ5H9jSHlP7TzRMz7rrOsJzYuukC4axACIo
	 ZJqXMvetSfrgr4MaN6eGb6BxAxso3i+T4Gg1tT/iXpHjXl5auO9xnrYHzO3X6TRby3
	 0GKhxbNWTFshA==
Received: from [192.168.14.220] (unknown [159.196.139.42])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id EF8DD6062B;
	Wed,  9 Dec 2026 15:36:26 +0800 (AWST)
Message-ID: <82cfaaf03f8f43f204da96a8e1702803b5f1babb.camel@codeconstruct.com.au>
Subject: Re: [PATCH net] mctp i2c: initialise read bytes when no netdev is
 selected
From: Matt Johnston <matt@codeconstruct.com.au>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>, Jeremy Kerr
	 <jk@codeconstruct.com.au>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"	
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski	
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 	linux-kernel@vger.kernel.org, Wolfram Sang <wsa@kernel.org>
Date: Wed, 09 Dec 2026 15:36:26 +0800
In-Reply-To: <20261204024210.3013397-1-ericyunlinchiang@gmail.com>
References: <20261204024210.3013397-1-ericyunlinchiang@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 10:42 +0800, Eric Yun Lin Chiang wrote:
> Commit 2a14e91b6d76 ("mctp i2c: initialise event handler read bytes")
> made reads of an mctp-i2c address return 0xff, but only once a netdev
> has been selected. Before that, mctp_i2c_slave_cb() returns early and
> leaves *val unset, so the bus driver sends whatever it holds (an
> uninitialised stack byte on i2c-aspeed and i2c-npcm7xx).
>=20
> The slave is registered before any netdev is added. Two in-tree aspeed
> device trees set mctp-controller only on mux child busses; there the
> netdevs appear only once the mux has probed, and not at all if that
> fails.
>=20
> Set *val to 0xff for read events on that path too.
>=20
> Fixes: f5b8abf9fc3d ("mctp i2c: MCTP I2C binding driver")
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>

Thanks, this looks right.
Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>

Cheers,
Matt

> ---
> I came across this while reading the January read fix. I may be
> missing a reason for the no-netdev path to stay as it is; if so, I am
> happy to drop this.
>=20
> Tested: a local KUnit test (UML, KASAN) that calls mctp_i2c_slave_cb()
> with no netdev selected and *val preset to 0xa5: without this patch both
> read events leave 0xa5, with it both return 0xff; write events are
> unchanged. I can send the test if it is useful. Also built for ARM
> (aspeed_g5_defconfig + MCTP_TRANSPORT_I2C, W=3D1 for drivers/net/mctp) an=
d
> booted on QEMU ast2600-evb with an mctp-i2c-controller node and no
> mctp-controller bus: the device binds to mctp-i2c and no netdev appears,
> which is the state this patch covers. Not tested on hardware.
>=20
> This change was prepared with the help of an AI coding assistant
> (Claude); I reviewed it and stand behind it.
>=20
>  drivers/net/mctp/mctp-i2c.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/mctp/mctp-i2c.c b/drivers/net/mctp/mctp-i2c.c
> index b02476d33..26e8ea7ff 100644
> --- a/drivers/net/mctp/mctp-i2c.c
> +++ b/drivers/net/mctp/mctp-i2c.c
> @@ -238,8 +238,12 @@ static int mctp_i2c_slave_cb(struct i2c_client *clie=
nt,
>  		dev_hold(midev->ndev);
>  	spin_unlock_irqrestore(&mcli->sel_lock, flags);
> =20
> -	if (!midev)
> +	if (!midev) {
> +		if (event =3D=3D I2C_SLAVE_READ_REQUESTED ||
> +		    event =3D=3D I2C_SLAVE_READ_PROCESSED)
> +			*val =3D 0xff;
>  		return 0;
> +	}
> =20
>  	switch (event) {
>  	case I2C_SLAVE_READ_REQUESTED:
