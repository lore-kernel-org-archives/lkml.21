Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999802;
	b=SXCnsmj9hdw2u7heGb1F46lT0MJAmVvT49TDm01B+q1KFLTnJ9ES8G2kt8DvNLggr9Qz
	 jlNO4cwTjuHHT2/QNbdE+7aFeTPllBQI0ZfK/ZtYKjfHd0xJHMlqm5nPvz6ezLDATJ51I
	 ae57tgbmy8nBhkk7YykSrzt9LyIGW/oh4Kzy1Rn1xu353xyz8EgTPcMxtvpktATGH1EJu
	 0HHcc4UsE2hiPkLJ7HhuzOSffAvZqUhFEre0l77evlnOCikAbllPLKwyLxo2eKFt8UKhY
	 Go/NEw1m3+VNO5e3vY2aKydFaAuMCvhv4pDiAb4lEWsHJiwxTiynHqaCPcrE74B9pbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999802;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:Cc:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=0Hsh3n69dtq/QIR5h52zq8IeswWLh/sp5gvgM3Rk8xw=;
	b=11EKag30JMY7Xsb+Zkk2N+WQmdqRaoMusXkivxaBcu/RjpEIPVTn35ZTupzh3owNGN/g
	 /Z7N0DNH7/FkJReC9vNUhdkhSzthY6q9RvSN/4sUxwrNTCNKR/NV4eWL48efc6MtOUBCQ
	 Vc0CPse3m1Du6ECePNn2esJgpuFuPSquV4zMj1CsZSXYI1uSPS5v3K/wznZkSU1gItxou
	 GUZAbsArH/CaCXYmjMzn/9ZYKjVJQm4cu0IfETyyZiueh0QpJrC2F7u6rJ2yokX++eSyh
	 LxlDjvE6m3mmL4FTF7kqN6TOiWU860GzkSoqeC6GtdJzgRNIcBl/illSq3X7vdHUEvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="p/yI/Spu";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B2E606A6A6;
	Fri, 11 Dec 2026 14:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B2E606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=p/yI/Spu
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 489224E4196D;
	Fri, 11 Dec 2026 14:36:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1515760223;
	Fri, 11 Dec 2026 14:36:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 689AB11ED0AD7;
	Fri, 11 Dec 2026 15:36:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796999794; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0Hsh3n69dtq/QIR5h52zq8IeswWLh/sp5gvgM3Rk8xw=;
	b=p/yI/Spug6XPA5C3TdAbWX99ULm3xlklpar21aHWSJdxpg6szaT0OFaChqj/9W6k4TfpaS
	b0o7EvRYyFLbV17rlewxtHDZ3V6vcWnvE2IuIfHS8Mg/GcTSaCtGJIw0IVlLWFtDqX4YOn
	GjfovrHptjHD4VTn4M3gb4as+griYohDdwV0WrN3820AyM7Bsp9jTGT3nLwfjcy6+5/LOu
	bcKN2xyABck60FML1sncdSVsk3ftxngI88GpmtYDegiyxANfT10oaTCaKeC+wMJSJHhjAC
	Q4XwvDZQ+FaAd1vUkL+091/Vv6GGyvo4nIScJ4K1adV5tWPa/dA//MKgdv2rpg==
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
Date: Fri, 11 Dec 2026 15:36:30 +0100
Message-Id: <DNHZ9F8LBE37.Y8TV6968A9QY@bootlin.com>
To: "Nicolai Buchwitz" <nb@tipi-net.de>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH net-next v9 2/3] net: macb: implement
 ethtool_ops.get|set_channels()
Cc: "Conor Dooley" <conor.dooley@microchip.com>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Russell King" <linux@armlinux.org.uk>,
 <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Paolo Valerio"
 <pvalerio@redhat.com>, "Vladimir Kondratiev"
 <vladimir.kondratiev@mobileye.com>, "Gregory CLEMENT"
 <gregory.clement@bootlin.com>, =?utf-8?q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, "Tawfik Bayouk" <tawfik.bayouk@mobileye.com>,
 "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, "Vineeth Karumanchi"
 <vineeth.karumanchi@amd.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261127-macb-set-channels-v9-0-0b3addec7886@bootlin.com>
 <20261127-macb-set-channels-v9-2-0b3addec7886@bootlin.com>
 <a541c74979251cfff2494537f8d42ece@tipi-net.de>
In-Reply-To: <a541c74979251cfff2494537f8d42ece@tipi-net.de>
X-Last-TLS-Session-Version: TLSv1.3

On Sat Nov 28, 2026 at 1:52 PM CET, Nicolai Buchwitz wrote:
>> @@ -3405,16 +3427,28 @@ static void macb_context_swap_end(struct macb=20
>> *bp,
>>=20
>>  	lockdep_assert_held(&bp->mac_cfg_lock);
>>=20
>> -	/* Swap contexts & give buffer pointers to HW. */
>> +	/* Swap contexts & give buffer pointers to HW.
>> +	 * !new_ctx means that the swap failed and we keep the old context.
>> +	 */
>>=20
>> -	old_ctx =3D bp->ctx;
>> -	WRITE_ONCE(bp->ctx, new_ctx);
>> -	wmb(); /* ensure IRQ enabled below read the new context */
>> -	macb_init_buffers(bp);
>> +	if (new_ctx) {
>> +		old_ctx =3D bp->ctx;
>> +		WRITE_ONCE(bp->ctx, new_ctx);
>> +		wmb(); /* ensure IRQ enabled below read the new context */
>> +
>> +		macb_init_buffers(bp);
>> +
>> +		/* Clear DQL (only on successful context swap). */
>> +		for (q =3D 0; q < bp->max_num_queues; ++q)
>> +			netdev_tx_reset_queue(netdev_get_tx_queue(bp->netdev,
>> +								  q));
>> +	} else {
>> +		gem_shuffle_tx_rings(bp);
>> +	}
>
> Under load the frame at txq->tail can already be sent, so index 0
> has TX_USED after the shuffle. Doesn't Tx stall there?
>
> Maybe reclaim completed frames before the shuffle?

Correct! Changes will be:

 - Rename macb_tx_complete() to macb_tx_reclaim_frames() and make it
   only reclaim the frames: no more netif_wake_subqueue() or LPI
   responsability. That goes in macb_tx_poll() which is the only caller
   of macb_tx_complete().

 - That refactored function macb_tx_reclaim_frames() can now be called
   on shuffle. This will fix our ctx swap shuffle bug but also fix the
   same bug for the link-up shuffle.

Two other changes that stem from this:

 - Another bug that needs fixing: we shuffle then TE, but we don't
   TSTART if there are pending frames. So we need a TSTART from link-up
   and swap-end (if ring isn't empty).

 - There appears to be a bug in the shuffle implementation; the
   shortcircuit if ring is empty is wrong because the scatter-gather
   tails don't have TX_USED set by the hardware.

   I still need to think some more about that bug before fixing.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

