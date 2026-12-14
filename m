Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228661;
	b=Nm11VjHu0qLc9wfVOP6qgNsVRkAPvyawIttnijvCwdh7pIie4T3QMX+S6s0urKvuFM5P
	 I6qFDxByd84ND9lB8S1Qp0iUY3X37Bg9ialoNtWf7JWbTyIggleVicqOJGSLJLo8l5cLS
	 9C736FvEwtzBp3doE7gtmkMQk6QQY2dwn4JwGHInBEjy3oealAT2EPcw1I6jARcF4uD7A
	 vTwSBxIo84v7uwdyltN6pxPguRcrOMRGugVO8dwMtoVV3PWssEgoQWugqGjJw1mJFXB+c
	 ySnh1jQiNL7oHkYH21k0VALsWwGTdPnl7xMgOgbV6MrnSndFcDD1AILiCJogk+KnP/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228661;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=ienE5ZWUhr1y5DkwLCm6GrlkiafzG74v/QnbZA5sr3M=;
	b=JKxn3VhhC83f+1MI1G1ltiiWJzo5emKmqIvRljahc7kiZEXgEdk/49C3AQL/bVjMRiX9
	 tSkl3jcwL2wg6+5vNYQhIE/wn3WxUgQFgWXvhlX35o4dK8s82+8miSi+7qy5M3Zxwp3OR
	 Vwp4CFJJ9RyJSU5Z9933s5wAaAtfESWRCAY43JI+DTToN7bT7Hmg6dDTlPuCSBDUV4qoi
	 9fHnkt1MTG0UFrkrfcecCjmgpi45I/jmSzeYb/VnRHP33NdRMxFnL27nThbUgAb5UjryN
	 xVSHHb08jyoc5RtMfQOWFnc7JDmAa0jEcKBNLQFNi6Dva7ORxJcP37oBXcjSB4ypoTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=eIi7488W;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF839606A31D;
	Mon, 14 Dec 2026 06:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF839606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=eIi7488W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797228657;
	bh=ienE5ZWUhr1y5DkwLCm6GrlkiafzG74v/QnbZA5sr3M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eIi7488WaFw6/g8Er/dsxCqrDVAgzGjim+uezcri6XFkCjlPtLqqVnJ1debYnPr2w
	 npghXzxmEdIA6kynsLLuWdMkl3SC4v8MjBVNZvwPKrChw9oqjN5qwY/jqh89Sx+HGb
	 3Fn2XMm0cJrVzc0gAZo4oDVZSx0pGgdA1hAaheo9LMxt+Nrm7SsyvrQIVdlXMebnx6
	 H9IJNrFmKz0kIES2SwdKe5Z+ywpX94eQCYKdY7RTuC8pntXYgr3v68rLuUydAgrcez
	 sEQ/iKNvJktMM3MwLcv4qacYuu0TP/yJvTOWDaGh0Sq74pLO4gnLPYUpMxWa77NVc/
	 ptRhTwdi1CsGA==
Received: from [192.168.12.105] (unknown [159.196.139.42])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 00BF161A53;
	Mon, 14 Dec 2026 14:10:56 +0800 (AWST)
Message-ID: <b71721a6f2df05c4e99b7812dff091c58426d9a1.camel@codeconstruct.com.au>
Subject: Re: [PATCH net-next v2 3/3] net: mctp: i3c: don't free mi while the
 TX thread is still unlocking it
From: Matt Johnston <matt@codeconstruct.com.au>
To: felixmarti@microsoft.com, Jeremy Kerr <jk@codeconstruct.com.au>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet	 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni	 <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, Sam Agazaryan
 <samagazaryan@google.com>,  Frank Li <Frank.Li@nxp.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, 	linux-i3c@lists.infradead.org,
 netdev@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 14:10:56 +0800
In-Reply-To: <20261213-net-mctp-i3c-v2-3-f9e8ad8b04b0@microsoft.com>
References: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
	 <20261213-net-mctp-i3c-v2-3-f9e8ad8b04b0@microsoft.com>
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

On Sun, 2026-12-13 at 13:21 +0100, Felix Marti via B4 Relay wrote:
> From: Felix Marti <felixmarti@microsoft.com>
>=20
> mctp_i3c_remove_device() waits for the TX thread by taking and
> releasing mi->lock, and then frees mi. That is not enough. In the
> contended, non-handoff case, the unlocking TX thread clears the owner
> and then still uses the mutex: it takes lock->wait_lock to wake the
> waiter. Disabling preemption on the unlocking CPU does not stop a
> remover on another CPU from acquiring the mutex and freeing mi in that
> window. Documentation/locking/mutex-design.rst says that callers of
> mutex_unlock() must keep the mutex alive until mutex_unlock() has
> returned.
>=20
> Bus removal is not affected, since mctp_i3c_bus_free() stops the TX
> thread before it removes the devices. Driver unbind is affected:
> mctp_i3c_remove() runs while the TX thread is still active, both for
> an unbind of one device and for module unload, which unregisters the
> driver before it removes the buses.
>=20
> Give mctp_i3c_device a reference count. The bus device list owns one
> reference. mctp_i3c_lookup() takes another under busdevs_lock, and
> mctp_i3c_xmit() drops it after mutex_unlock() has returned.
> mctp_i3c_remove_device() keeps the lock handshake that waits for an
> in-flight transfer, but drops the list reference instead of freeing mi
> directly.
>=20
> Sashiko pointed this out on v1 of this series. The fix was drafted with
> GitHub Copilot and reviewed by me. I tested it in QEMU (ast2600-evb, not
> physical hardware) with an out-of-tree module that starts an endpoint
> unbind after a TX transfer has reached a mock I3C controller. Across
> five boots, 100 unbinds and 25 bus removals completed with KASAN and
> lockdep enabled and no errors reported. The test did not determine
> which thread dropped the last reference, and the original
> use-after-free was not reproduced.
>=20
> Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
> Signed-off-by: Felix Marti <felixmarti@microsoft.com>

Thanks, I guess that's the simplest fix.

Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>

Cheers,
Matt

> ---
>  drivers/net/mctp/mctp-i3c.c | 21 ++++++++++++++++++---
>  1 file changed, 18 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index f2ba4217c877..ee05117d51f2 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c
> @@ -10,6 +10,7 @@
> =20
>  #include <linux/module.h>
>  #include <linux/netdevice.h>
> +#include <linux/refcount.h>
>  #include <linux/i3c/device.h>
>  #include <linux/i3c/master.h>
>  #include <linux/if_arp.h>
> @@ -76,6 +77,8 @@ struct mctp_i3c_device {
> =20
>  	/* Held while tx_thread is using this device */
>  	struct mutex lock;
> +	/* One ref for the list, one held by TX until mutex_unlock() returns */
> +	refcount_t refs;
> =20
>  	/* Whether BCR indicates MDB is present in IBI */
>  	bool have_mdb;
> @@ -266,6 +269,7 @@ __must_hold(&busdevs_lock)
>  	mi->mbus =3D mbus;
>  	mi->i3c =3D i3c;
>  	mutex_init(&mi->lock);
> +	refcount_set(&mi->refs, 1);
>  	list_add(&mi->list, &mbus->devs);
> =20
>  	i3cdev_set_drvdata(i3c, mi);
> @@ -308,6 +312,12 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
>  	return rc;
>  }
> =20
> +static void mctp_i3c_device_put(struct mctp_i3c_device *mi)
> +{
> +	if (refcount_dec_and_test(&mi->refs))
> +		kfree(mi);
> +}
> +
>  static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
>  __must_hold(&busdevs_lock)
>  {
> @@ -327,7 +337,8 @@ __must_hold(&busdevs_lock)
> =20
>  	/* Safe to unlock after removing from the list */
>  	mutex_unlock(&mi->lock);
> -	kfree(mi);
> +	/* tx_thread may still be returning from mutex_unlock(&mi->lock) */
> +	mctp_i3c_device_put(mi);
>  }
> =20
>  static void mctp_i3c_remove(struct i3c_device *i3c)
> @@ -344,7 +355,8 @@ static void mctp_i3c_remove(struct i3c_device *i3c)
>  	mutex_unlock(&busdevs_lock);
>  }
> =20
> -/* Returns the device for an address, with mi->lock held.
> +/* Returns the device for an address, with mi->lock held and a reference
> + * that the caller drops with mctp_i3c_device_put() after unlocking.
>   * Returns NULL if no device matches, or if kthread_stop() interrupts th=
e
>   * wait for busdevs_lock. The bus removal path holds busdevs_lock while =
it
>   * stops this thread.
> @@ -359,6 +371,7 @@ mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
>  	list_for_each_entry(mi, &mbus->devs, list)
>  		if (mi->pid =3D=3D pid) {
>  			ret =3D mi;
> +			refcount_inc(&mi->refs);
>  			mutex_lock(&mi->lock);
>  			break;
>  		}
> @@ -427,8 +440,10 @@ static void mctp_i3c_xmit(struct mctp_i3c_bus *mbus,=
 struct sk_buff *skb)
>  	}
> =20
>  out:
> -	if (mi)
> +	if (mi) {
>  		mutex_unlock(&mi->lock);
> +		mctp_i3c_device_put(mi);
> +	}
>  }
> =20
>  static int mctp_i3c_tx_thread(void *data)
