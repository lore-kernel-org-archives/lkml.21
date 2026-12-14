Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216475;
	b=IreWA4iYYL0BwSUVRleTN6uRCTjHI0KVnpypKy6Xt9JRo/+gc2S9pikJQx/FcaOLeJxQ
	 s4RmK66e2aYhg+pDD8meI20irQ1b9N1KvIV9TroWRMM1KVdyA46qtFqQzLfHOcSgyeUCZ
	 rWrbfSCNrW4ejDUcPr1416jLbppnBF172FKiR5JEW69bp7CixBaFO6GwFywNK3QRrm6fp
	 3H7mvMtT2MkS15EO0RW0nWJmhRkszQ1klplFClunzDUZjZ8xOmOouCfhge90icWZ9TPNV
	 pvetCCIVA1wMz5WJoDS+KyRbhVgspSH5XeOr7IALJmIJfmvga0aZG0oOxfKAQfwWgvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216475;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=Pl9upKU7cgXu+1HiHIvXLuTI+sz9h8UqvoxR8aQy0L4=;
	b=TXaPTJw8GEnN185A4WybT3Mv/0FU6dcme5asuVBwIv7gtOa/+5SuzO2hgBxMGoHBr+Od
	 59UgpZSwAN0y8e2loJSuHloXUk3vLOApI6rAs51DzOH3Fpvz+XwsuZLSZCDraVFuXm9sr
	 jfYhbKQeP51IpzCT4Ca46XFQ2UqNqJTj32kfhToM4mIMpeFPnIEv14J5FCIlJH8rNhxy0
	 CxMO3FEWOAA1QRinR3QrvGxQ0An8oD0OvsSlP2pbx3ksTk6dP3NAx4ZI7xYHlZ3I0lVDL
	 AmOgXo426q5t07jKdLQxpUE1pS/93JXIGL2lnoKc2JMyZ3Bd5Zl6RHS/kWVDMjZsZHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=UHqw88mr;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107EE606A31D;
	Mon, 14 Dec 2026 02:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 107EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=UHqw88mr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797216467;
	bh=Pl9upKU7cgXu+1HiHIvXLuTI+sz9h8UqvoxR8aQy0L4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UHqw88mrVJwpXcQqHD3qHy17y9BwtyCGzFgGU4sVEcc37X/sRtRiHARIgdaM/Uozd
	 Yv1pfM5WdZpOwdfnuO889ke9/gw7nqpmq+0cifm0CrdpqzyF0D4sPGMF2OI7fN5IlH
	 4mwTfPzOEJSp6vh5JUo6GeBaeZO0oLlXWv9GhKyPVLTPKbPNVx/62ZlzT1A/2pURdm
	 18Se/AzKw/za88uAE1TYL8rH2vtLHjii+RRld4LcqQN0FSrwHiIr3/MuFlthA4Zgxt
	 XfYGHatO7kCxXO2HOatpZpGubaPUZN7sHRwZTdD/T15Io+hPAtAx1zr5UVj9b+tzoW
	 6PAd0mi0ZoKBg==
Received: from [192.168.72.161] (210-10-213-150.per.static-ipl.aapt.com.au [210.10.213.150])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id B78B2604F4;
	Mon, 14 Dec 2026 10:47:45 +0800 (AWST)
Message-ID: <4167d70466bd361bdd7a462d3df0f25e320d4a2f.camel@codeconstruct.com.au>
Subject: Re: [PATCH net-next v2 2/2] net: mctp: test: add KUnit test for
 mctp_register_netdevice() rollback
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: felixmarti@microsoft.com, Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Andrew Stellman <bugs@stellman-greene.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 10:47:45 +0800
In-Reply-To: <20261213-net-mctp-core-v2-2-227981335444@microsoft.com>
References: <20261213-net-mctp-core-v2-0-227981335444@microsoft.com>
	 <20261213-net-mctp-core-v2-2-227981335444@microsoft.com>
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

Thanks for the contribution, just a note on the fixup though:

> Add an mctp-device KUnit suite, built into device.c in the same way as
> the route and socket tests, so that it can call
> mctp_register_netdevice() and mctp_unregister() directly.
>=20
> The test gives a new MCTP netdev the name of the init_net loopback
> device. register_netdevice() then fails with -EEXIST before the
> NETDEV_REGISTER notifiers run, and the test checks that dev->mctp_ptr
> has been cleared and that the netdev reference taken by mctp_add_dev()
> has been dropped. RTNL is held from copying the name through to
> registration, so the name cannot change in between, and loopback
> cannot move to another namespace.
>=20
> After the checks the test calls mctp_unregister(). That does nothing if
> the rollback worked; otherwise it releases the leftover state so that
> free_netdev() is safe. If registration unexpectedly succeeds, the test
> unregisters the device before freeing it.

[...]

> +/* Registering a duplicate name fails in register_netdevice() before the
> + * NETDEV_REGISTER notifiers run, so mctp_register_netdevice() has to un=
do
> + * mctp_add_dev() itself.
> + */
> +static void mctp_test_register_dup_name(struct kunit *test)
> +{
> +	struct net_device *dup;
> +	int init_refs, rc;
> +
> +	dup =3D alloc_netdev(0, "mctpdup", NET_NAME_PREDICTABLE,
> +			=C2=A0=C2=A0 mctp_test_dup_setup);
> +	KUNIT_ASSERT_NOT_NULL(test, dup);
> +	init_refs =3D netdev_refcnt_read(dup);
> +
> +	/* RTNL stops a rename, and loopback cannot leave init_net */
> +	rtnl_lock();
> +	netdev_copy_name(init_net.loopback_dev, dup->name);
> +	rc =3D mctp_register_netdevice(dup, NULL, MCTP_PHYS_BINDING_SMBUS);
> +	KUNIT_EXPECT_EQ(test, rc, -EEXIST);
> +	if (rc) {
> +		KUNIT_EXPECT_NULL(test, rcu_access_pointer(dup->mctp_ptr));
> +		KUNIT_EXPECT_EQ(test, netdev_refcnt_read(dup), init_refs);
> +		/* Releases anything left behind if the rollback is missing */
> +		mctp_unregister(dup);

This is a bit odd; we're attempting to mitigate a specific failure path
here (that we know has now been fixed!). The test failure itself should
be sufficient, it's not really the test's responsibility to clean up
external code.

Other than that, the test case looks good.

Cheers,


Jeremy
