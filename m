Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038097;
	b=VBRG3bIl3M8c2xl1oFB65kaleiq3e1yWgF0o+S3jDE0BPCEsP1nfj+GqIiPlDhBD3S51
	 sAVhhheRMu7QXR8ZtbZ+m6iuPTqz5GjLYselM5O8OhU99En0cNd8D+/hG5CDfQGQM0+SE
	 OFl4gXncO7M0PVlnXMpUd2d2/glWw66vS0EsAcUl1xPz9ngjp8b86qiOH+9NGjA11K0h7
	 IPkK7NuJ1/GTCjPl56ITy/Ve2vk7GT6r8y5TVOjWJiMxiOC82Y9o4HsdVxZ+Nl8LJKDQA
	 LYoeF66bTSTGAHGP1Fn4SriD1BY4EBuDJtUssN4ZCpCkYkPiKmG8K+YYNM4M/rfxCjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038097;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=RtTbyeYSZoZAYSzG5ZJmElWZ5uTggoW+3hHSGy36BLs=;
	b=lNTl3n7Ofx+Htr5u1uKkEUGAGaah7LuiWarAGxRjnH7S9QfceerSMtSAnDHEodGmJovZ
	 jmZx2ppbZH8FyzpjBVFDJFPWEkuX7nflGygLhUyzAECBC3lcItZ7yVDep3hXujQ/dxSUe
	 bq7XWiu5FEoBUOLdq2mm9xRReo3z3V7d8P0yT39eXzHwS3K3K4tyylp9br/hPc8MF2z0w
	 8PtKCvTC76FlP4gAkMocf6oDmi8qCDCDUD0YVaAgRo21+pYEKnICXo/9p26QPTYzQBB97
	 pvua0voybCZ50BUf3k7hIvSY6iKmDUfSphn8EXyl1hwnBNYZI6T2IjG3pZLKax+4GMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=aPh6bAqG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DxVU5Isd;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF289606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF289606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=aPh6bAqG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DxVU5Isd
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 434607A01E7
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:14:56 -0500 (EST)
Received: from phl-imap-06 ([10.202.2.83])
  by phl-compute-10.internal (MEProxy); Fri, 11 Dec 2026 20:14:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm1;
	 t=1797038095; x=1797124495; bh=RtTbyeYSZoZAYSzG5ZJmElWZ5uTggoW+
	3hHSGy36BLs=; b=aPh6bAqG+fy/5dESPP3CGwEFLd9Rpce6pN4s5fyg+2VFHgok
	wEWALF+0cT2+4nlqcSbnbDG51mUEnbpRVROrs2wH5CRNrBqwiJdxI1sBeUFWP2RF
	rgAMz4VbWDyaCf8P2fLEki2rld4QNL/YdSewr46H8OYUuMOZrSmn6TXq+tOb0EoZ
	YFntJOqBZVBq/gfXfJimMCIePxZJ2btLL+2IwH/w1pog0rjUlV4CPpV3N0QySYWH
	ujxPaGQ9KKhdmA60gdOVoZbI7oIE6SVhX5knvPya4qmXBwuYSNaTN4GZS5dltgwy
	cNj0OZSaGeW5zwJJh0NX7zW1FpINwAAnSr9DyQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797038095; x=
	1797124495; bh=RtTbyeYSZoZAYSzG5ZJmElWZ5uTggoW+3hHSGy36BLs=; b=D
	xVU5IsdxGGVpXdzn49h2Ioy67CbFQSoBOF/XeTLjCLhuIcIfOn5Bvz+qY2mG8Tlf
	G9o0hXwnfecT2slTxcFQ6Sqmpxwy2XPl7QBl0UwUCj+7We3Jfw9aLuJBjUPjaMlf
	wBZLd12B3q9sE3+ozX8hO5A/o3hncf3jDL5uBRvjZDgvja33I+yM4KaUrhaa8VwV
	jb+VmSPwZhALUPXuMymd/dmNjzcLdI1i+oDFYUJtWn8C/h6zcYw0SCoHDpNsmxeo
	4V2DIhHRC5x5k/U12AafYMKUqtgEl7qxZNUWV1x5ebUjEHkpfRAWq0vUfbAOJkQq
	ycEq+493XyAIRnzxBTilg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797038095; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:TvN1X/2snXuGkrSc17JHk2cOi/phxfO3dDTYXxVlCIOT398
	7qChBolIiwGCZOOyWf1Rp9eqgPo7w40PyFQXfs1MObeGoAvuyMXJl2ctma5QRFrT
	BdKSaKd6iwZwDGbERU1xltrG0jxq/CHmqbBF3GizHfC3eZJdfCSuNW4L7bkNJFOA
	yJHkauAdfi6uUvSk/jlDfr32yRjbyWOMYc9lnye661mIsmpbIX+01+L21WGa4xZ3
	j6oiu7jp1D4B9mlaXG0vEIrZ2hzErKKgcJbNuI8Rv1feDSqtVQX7OueuA+G274rO
	h2F8qBB0HVG0u1Oe3hTaCCKXPln5d5V1YR9iW7Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jaT/IwviF3V5taH6LqidU00Cksw3hamiPCZEGi/Ct24=:JM6X+V960gRCPLxrZ4/4CEXrvn9OqirlFZQ072P2ECc=;
X-ME-Sender: <xms:D6Aca1H7cJnuO76Y-UzMg0ifk4LywhPlc9kdu382fO9qvUMN2DqhVQ>
    <xme:D6Aca1KbIJ8sMW5xVBAjHQ8sYDb3HbC5S1Dfb7EbkAMKXxR6kZgVPINu4zQLDcak7
    aR1gt57vpOuoW3A6q7S-hNOu0gZMiFUL9xq7u1WL6WwA0ru5SSzuP97>
X-ME-Proxy-Cause: dmFkZTExf4m94jTuowLzb2oaiIyXU7eFVKWRhmHXFm0kQYJJ3qc9sM5hmQNaaqgHHWnzt2
    ln8RKDGXrVuJ9ne0ooASdI0Vfvxwp8mDJsgKeYYDHbmVJF1dcumFDeKp88RUEWLDoGBizt
    yButUOKsY+LlMkME9lJNM3bLOrU5pHkPYG+qIn0glw7TboDTdx8OdLPn1IniSr+x4Mnasf
    eNx3qeToxNtaClALQFgGyC6goaKxg9xBFqCwib5iglDOjhb8bH58Zsa1fLRh0srjZIufYu
    koJgIZ3dncuU9V51uLCT1aTcPgcQYM1pJJnVWepvEm+gX94Mcbt7dU71EAryMhpcTiqDjb
    /NJT/jmC5139K5WwLqk/6yPoxRtcSRuVzZW4aLNfp5OgtLhH/Q0jMAIrvv+w+6/fJf4SAL
    GOKaFykhODKC6kE7f8aNgwXw3V1nk3H3gK+90T4fj0b/P3bpmt+VdFqW71R0Okw1PwpAoy
    c8mxEHbGumtpMHLhSgMjs2f1xcU0X3AqIuKwe1ux8kMT7LuYLeKMJnPON3NFX+c/Mry5RR
    vz3XZGw411Lbl8u02ZCpzxwLQNlvOi4aV+7cnN/BemVM+ONjhH7zpBsDc+XukFhKs9fkzr
    LDqam5kPIBpxzGlnnggSIf4go06VLcqqeofLFQi4MQWV97Pg1ldXPrmobDcg
X-ME-Proxy: <xmx:D6Aca8rRTcrpGRe2G5SDC6pwFt2ibCjKFmXWpWQh2Uh2t2TsbdnNFg>
    <xmx:D6AcayxQZ6pCeBtjh1fbg69xuPFBCl5N9vDid-_RbgglxIqdsx-5pg>
    <xmx:D6Aca5K0Z96ylGyOY8Czc9X6HD7UKqsXNUjXY4wbrViuvJkNmbKAjA>
    <xmx:D6Aca8LOKVQNZxVy80pptOGoFTqMbg_Szp01_KiRphv1OMjRpYz3ww>
    <xmx:D6Aca5TWltuVLhYeM9q5yTk4t03DSAseStmDqfguM-Eegaqkn4sv1abT>
Feedback-ID: ie8e14432:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 77B8D2400098; Fri, 11 Dec 2026 20:14:55 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AmeqJnXRMdoB
Date: Sat, 12 Dec 2026 10:14:36 +0900
From: "Takashi Sakamoto" <o-takashi@sakamocchi.jp>
To: "Lee Jones" <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net
Message-Id: <656fba2f-cc6a-49a1-bf23-f09fbfd52fd0@app.fastmail.com>
In-Reply-To: <20261211095650.3293141-1-lee@kernel.org>
References: <20261211095650.3293141-1-lee@kernel.org>
Subject: Re: [PATCH 00/10] firewire: Fix concurrency, lifetime, and cancellation issues
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

Thank you for sending these fixes identified by Sashiko.dev. I'm sorry,
but I'm currently traveling without access to my development environment,
so reviewing these proposals will be postponed (likely until after the n=
ext
merge window). For now, I'll just leave a few initial comments below.

On Fri, Dec 11, 2026, at 18:55, Lee Jones wrote:
> These issues were reported by Sashiko.
>
> This series fixes ten concurrency, object-lifetime, workqueue teardown,
> and packet-cancellation bugs across the FireWire core, OHCI, and SBP-2
> drivers.
>
> Cc: "Kristian H=C3=B8gsberg" <krh@redhat.com>
> Cc: Ben Collins <bcollins@debian.org>
> Cc: James Goodwin <jamesg@filanet.com>
> Cc: Jarod Wilson <jwilson@redhat.com>
> Cc: Kristian Hoegsberg <krh@bitplanet.net>
> Cc: linux1394-devel@lists.sourceforge.net
> Cc: Please notify <linux1394-devel@lists.sf.net>
> Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>
> Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>

Many of these recipients are no longer active in this legacy subsystem.
Please drop them from the Cc list going forward.

> Lee Jones (10):
>   firewire: core-cdev: Capture resource handle before dropping
>     client->mutex
>   firewire: core-cdev: Hold client->mutex when publishing iso resource

At present, I would like to leave these as-is for the same reason as
the previous proposals:

* https://lore.kernel.org/linux1394/20261122123358.GA500423@sakamocchi.j=
p/

Please drop them from your next series.

>   firewire: core-cdev: Copy inbound request payload into event structu=
re
>   firewire: core-cdev: Publish iso buffer atomically under
>     iso_context_mutex

These are related to serializing system calls from user-space
applications. At present, I believe addressing this class of issues
will require significant code refactoring.

>   firewire: core-cdev: Check event pointer before queueing in
>     iso_resource_auto_work()

The object lifetime for this type of client resource is a bit
complicated, so I need more time to think it through.

>   firewire: core: Clear root_node and irm_node in fw_destroy_nodes()

A topology build failure is unlikely (I've never encountered it), so it
was easy to overlook. Good catch.

>   firewire: ohci: Cancel isochronous work before freeing context

Looks good to me.

>   firewire: ohci: Serialise ohci_cancel_packet() and at_context_flush()

There seems to be an alternative approach to handle this case. We
need to refactor the relevant code.

>   firewire: core-transaction: Cancel phy_config_packet on timeout

Yup. I have long considered it problematic that static data is used to
transfer the PHY configuration packet. I have held off on fixing it
because doing so inevitably requires changing the prototype of the
kernel API "fw_send_phy_packet()" to handle heap allocation failures.

>   firewire: sbp2: Fix list corruption and UAF in sbp2_cancel_orbs()

This also looks like it will require significant code refactoring.

>  drivers/firewire/core-cdev.c        | 186 +++++++++++++++++-----------
>  drivers/firewire/core-device.c      |   5 +-
>  drivers/firewire/core-iso.c         |   8 +-
>  drivers/firewire/core-topology.c    |  17 ++-
>  drivers/firewire/core-transaction.c |  11 +-
>  drivers/firewire/ohci.c             |  80 +++++++-----
>  drivers/firewire/sbp2.c             |  30 ++---
>  7 files changed, 212 insertions(+), 125 deletions(-)
>
> --=20
> 2.56.1.987.g2ec0ab4260-goog

Anyway, next time, could you please send your proposals to
"linux1394@lists.linux.dev", which was newly set up this week? ;)
You can also get automated assistance from Sashiko.dev there:
https://patch.msgid.link/0c2ace2d-6827-48bc-88c0-7682fe08ceca@app.fastma=
il.com/

And please rebase your working tree onto for-next branch:
https://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git/l=
og/?h=3Dfor-next


Thanks

Takashi Sakamoto
