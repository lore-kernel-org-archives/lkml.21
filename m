Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216594;
	b=VNWxthYSXlJ/Me06vTTsYKMX94dgGec1ufnXIoj0Rl7NsXo77dEPnn70BB0ueiiY2dPZ
	 g8x5Fv1rJCjJoV579ZfXBKDh2SK0/qyiItcSKaHHFXCXLNJD/0gSizGLef2RhI6aS03Ha
	 mjehwrh8mOzLagCkn+k5sVoW06eRM4JaApQ1pO7oJ8SaDFxMAuoDm1WdjS7kAAXDRxfAh
	 N++GuLC+6DrfGbrVS5Elo/4L6GhaccClZfSqG27PSob2sRkQJ9sJY2EydZFR64Kon16O6
	 ZZ1b0d2+rweY/suCceQT/tXT2ZjSXzDG+1gkTWq6F8nihT3NWTjDWhDUmfvl3OofudA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216594;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=QsydqbDdz36bq/IuTVfB2ggW0FZ5xpB6l7+f1RlXJi4=;
	b=rR8UrkJgl6gzlQa4nyDMrDOCG06ZXAewWJz5LVfByush4QX3fZRGFMK3mOgKnN8VVHO+
	 HRDsmlkp9DVdcYPgWaHRoEra/F2Yc0EKa/oWJAQ7k5EN+lz38omXZtP0hyTPf4KsIad5X
	 5vfrPsHzSUfh/7f3rm2P4SMijpDCLqHo4s/UmoIYxDm7DcFcBbYub74x3JvelhYp5LeND
	 YZNebnCj/nqFC+XqB42tUOrshOmbj92pNLjgrtli4UdAzCk0ulHfDUJ1pdtZ5PQOecbTQ
	 OIrmJkUOn5DDOs5DeYIGw5Hdob1qv0p4i4/+xv0Wfl4Xcq5/56kXsm3+Y4A7P3L5L7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b="D/guBOMo";
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9986A606A31D;
	Mon, 14 Dec 2026 02:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9986A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=D/guBOMo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797216591;
	bh=QsydqbDdz36bq/IuTVfB2ggW0FZ5xpB6l7+f1RlXJi4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=D/guBOMo0w3CZ0EyiN3qoOTP0PyXuJzAKd3HEmsx3oWpQF+/FFtVHcLiRa9XwErSq
	 mwqYIwVpjbohKURiedVkyw7oEvE+E1CgyFOF93jxA6dtz5n0rGon9H6tYaZNvZ6gRU
	 rVT4z3tDzZOofwIqqZoLHCenhOXd9Xy3z1V87JbIDe62sgaohZxXTIAspbV/I+BY2M
	 JM4P3sFgUED6FCTscDA7RJOQsgno3oBQ9AXy3DFLbkXMP7U+TWcK5kuhNyZzi18jb7
	 MStwFUYwh6fbqGjNxExCFeOgQu/DFSYbDHEsGQjEPfjG0Hb60H8WS5KYTOy1FaN5tT
	 7nZXX/g/iVXeg==
Received: from [192.168.72.161] (210-10-213-150.per.static-ipl.aapt.com.au [210.10.213.150])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 48FB0604F4;
	Mon, 14 Dec 2026 10:49:51 +0800 (AWST)
Message-ID: <0b01c1ce176da2be4d204ec87c3f5b5ab759208f.camel@codeconstruct.com.au>
Subject: Re: [PATCH net-next v2 1/2] net: mctp: clean up mctp_dev when
 register_netdevice() fails
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: felixmarti@microsoft.com, Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Andrew Stellman <bugs@stellman-greene.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 10:49:51 +0800
In-Reply-To: <20261213-net-mctp-core-v2-1-227981335444@microsoft.com>
References: <20261213-net-mctp-core-v2-0-227981335444@microsoft.com>
	 <20261213-net-mctp-core-v2-1-227981335444@microsoft.com>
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

Hi Felix,

> From: Felix Marti <felixmarti@microsoft.com>
>=20
> mctp_register_netdevice() calls mctp_add_dev() before
> register_netdevice(). mctp_add_dev() allocates the struct mctp_dev,
> takes a reference on the netdev and publishes dev->mctp_ptr. That state
> is normally released by mctp_unregister() from the NETDEV_UNREGISTER
> notifier.
>=20
> register_netdevice() only sends NETDEV_UNREGISTER on failure when a
> NETDEV_REGISTER notifier fails. Earlier failures, such as -EEXIST from
> dev_get_valid_name(), return without it. The caller then frees the
> netdev, leaking the mctp_dev and its netdev reference.
>=20
> The I2C, I3C and serial drivers pass a fixed name: the I2C and I3C
> drivers format it from the adapter or bus number, and the serial driver
> from an allocated index. Registration therefore fails with -EEXIST when
> another netdev already has that name, for example after a rename.
>=20
> Call mctp_unregister() when register_netdevice() fails. It does
> nothing if the notifier path has already cleared dev->mctp_ptr.

Reviewed-by: Jeremy Kerr <jk@codeconstruct.com.au>

Thanks!


Jeremy
