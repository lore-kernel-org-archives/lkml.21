Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901047;
	b=d3q/MINnU8kOU0rhN8AnDvPuadsuHCV4ZdM6JFP+UYJI7KEqVeZu5tD+ws+Iotr7+8R1
	 jGob46Fm+hchc/3bnZYo5si8yPqmRrgZaudcD7/JIFXswf1lesh1qhugBGRDLxhnCTHX0
	 mx4pYcZmaOP8WUc1ovYwf+WGEKdlzOymTVJvdLhECmYwWoWSoZn+cMZUSwbHU+lKMpXxU
	 R2v9/wxQ9zHAJSqWiOov856vJFFtiNxCh5tkWj+bbOBUnH8lz8EEnmf01nI4oIi99GoIR
	 Chy2SmHRDTyWwKkkMnZmJ3IltH2k+bbt1vf6eI3mAqMePaeLtHdgBjF+O6F8BufKr3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901047;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=xDo3P+ssQzC/MpFs0Iq/lFAoMIpSXPxAyOYiWFW56XE=;
	b=4Lx4diejwM4ojfc4cBsLNIsNqTibOr+mrA2826TRfMSV0/KAF9mUkiYnjw5q7N3/vDCu
	 xmX847CYDtBXh0tDS5yGNqF3EZPxSo2jjJi1kiGJqvou8qYyfeqF8Hxfc8tWmVdE47qEy
	 GVk0ubIxvvi0HOw+kYHKQaj2RoC/2e2bA30MyuROu8e11hV6BjwAXR13wihOWr5xBl/RY
	 HK/EGIR7b5HCylhR2RyX49CvcgJ+g4AqUant1JIUEGQ59ByuEQAMvXt/nCYnwUqjN0PfX
	 WRqj6zi8R0IYw7UNviuaXdVPHvzd5btmiJ0yx/2JFUfO37C4JdSIv/uD1SnR89l3X1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=AWxxEW73;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C59C606A339;
	Tue, 22 Dec 2026 00:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C59C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=AWxxEW73
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797901043;
	bh=xDo3P+ssQzC/MpFs0Iq/lFAoMIpSXPxAyOYiWFW56XE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AWxxEW73uKb31iHNGcBooBkduSZLoHoQDyHnOdxDSl1RyardhQV/PVhuK9PGNwoZv
	 YEb2Ke8R68DMCiFE0s6io+8cEYCHSCn5mCXzDL8vfbl/0ivjpekgnj4Iywo/0yN07Y
	 gMzojU9vf5H4SvpIfW+xZHFuJwsFx2O4xQApFtiOt3FE7JDgI4BFSJ9UPZBx6AjXGs
	 f7AYp0lMM/a/hrP+ofyoM4xKDBizAk5DObX/Nj108epO+d6JDb9hUwMgv8O+ERFiQs
	 s3f2H7eBiwcv4meteqcutSbM/wavuCzEPsU4tJNKB49Gnb3P853Y23Js7KZIAf7z10
	 Rdx37rn9hVj1w==
Received: from pecola.lan (unknown [159.196.93.152])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 045A160349;
	Tue, 22 Dec 2026 08:57:22 +0800 (AWST)
Message-ID: <9bd2071733d61474a029ac6ce471d6c3aa1a06e6.camel@codeconstruct.com.au>
Subject: Re: [PATCH] net: mctp: i3c: separate per-bus device list lock from
 busdevs_lock
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: Keqin Zhang <2024302183046@whu.edu.cn>, Matt Johnston	
 <matt@codeconstruct.com.au>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 22 Dec 2026 08:57:22 +0800
In-Reply-To: <179787429364.243262.16531032434996920426@whu.edu.cn>
References: <179787429364.243262.16531032434996920426@whu.edu.cn>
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

Hi Keqin Zhang,

> mctp_i3c_bus_remove_all() and mctp_i3c_notify_bus_remove() acquire
> busdevs_lock and invoke mctp_i3c_bus_remove() -> mctp_unregister_netdev()
> -> mctp_i3c_ndo_uninit() -> mctp_i3c_bus_free(), which calls
> kthread_stop(mbus->tx_thread) while busdevs_lock is still held.
> Meanwhile, mctp_i3c_tx_thread() calls mctp_i3c_xmit() ->
> mctp_i3c_lookup(), which also acquires busdevs_lock, causing a deadlock
> during bus removal or module unload if a packet is being transmitted.

OK, that scenario seems applicable; is this something you are able to
hit?

And have you been able to give this a run through with
CONFIG_PROVE_LOCKING?

> Introduce a per-bus devs_lock mutex on struct mctp_i3c_bus to protect
> mbus->devs (ordered busdevs_lock -> mbus->devs_lock -> mi->lock).
> mctp_i3c_lookup() then only acquires mbus->devs_lock, which is not held
> across kthread_stop(mbus->tx_thread) in mctp_i3c_bus_free().

You have a note on ordering above, but it really belongs alongside the
code. Can you add it there instead?

You would also need to update the comment on busdevs_lock.

> Also read i3cdev_get_drvdata() under busdevs_lock in mctp_i3c_remove()
> to keep device lookup and removal serialized.

This isn't really serialising device lookup vs. removal, but instead the
access to device drvdata. A note on that below.

> @@ -301,7 +303,9 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
> =C2=A0		/* probably no "mctp-controller" property on the i3c bus */
> =C2=A0		rc =3D -ENODEV;
> =C2=A0	} else {
> +		mutex_lock(&mbus->devs_lock);
> =C2=A0		rc =3D mctp_i3c_add_device(mbus, i3c);
> +		mutex_unlock(&mbus->devs_lock);
> =C2=A0	}
> =C2=A0	mutex_unlock(&busdevs_lock);
> =C2=A0
> @@ -309,7 +313,7 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
> =C2=A0}
> =C2=A0
> =C2=A0static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
> -__must_hold(&busdevs_lock)
> +__must_hold(&mi->mbus->devs_lock)
> =C2=A0{
> =C2=A0	/* Ensure the tx thread isn't using the device */
> =C2=A0	mutex_lock(&mi->lock);
> @@ -329,16 +333,20 @@ __must_hold(&busdevs_lock)
> =C2=A0
> =C2=A0static void mctp_i3c_remove(struct i3c_device *i3c)
> =C2=A0{
> -	struct mctp_i3c_device *mi =3D i3cdev_get_drvdata(i3c);
> +	struct mctp_i3c_device *mi;
> +	struct mctp_i3c_bus *mbus;
> =C2=A0
> -	/* We my have received a Bus Remove notify prior to device remove,
> +	mutex_lock(&busdevs_lock);
> +	mi =3D i3cdev_get_drvdata(i3c);
> +	/* We may have received a Bus Remove notify prior to device remove,
> =C2=A0	 * so mi will already be removed.
> =C2=A0	 */

The spelling fix is not strictly necessary, but justified here I think.

If we're considering the drvdata to be protected by busdevs_lock here,
we don't have any indication of that on the set side. Perhaps a
__must_hold(busdevs_lock) annotation on mctp_i3c_remove_device would
help?

Cheers,


Jeremy
