Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239138;
	b=iMV3FRx0amFqPpy6TdZQmNUFZTmHv6EEHIjYMbz+O0Je84nQC30anE/cBp8XBJuoPPBp
	 HWf2jseW5byA2ll/YEv8gyaZy0eWHk68bRPZkaVTjdAg0KH693/HJj/dcukfsFrmJBXxH
	 fJ1g92uTPbXjIE6Vsa/EBhOS3c44GdsusHbdQcmd5w8o7L2/VskpAS+6dJXhcLNLSLk56
	 JXrK8DVbMSJSDOPZPesGg2Ygq9qVu7N6257y0f7cpaHCKCiQmg188emtgPNiF4+ws0xnE
	 k+/3fczB38UbMa6W6aq458rUiX3ZQsBULMblNQk+vqKfgYqq4aR49RvcXYrkd6fEAlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239138;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=OGWJVD956s5zP8pkJ9IgdG+atsrxbJfIanSYwb2m3JU=;
	b=k43CjTmeE1JGCK2/i82CUaseoLOhJVc9r/8zRlYTatxjnF4fWt1NJnFMc2NcN6+ifeKw
	 OR9QC6CiPPQWNAyNCtFc7b9Kqm/tv+exPPZTUwlRbXz3t5c0Y4fsjWYuxp5f6XtRUsFHQ
	 UIy06GgT7DA/JS8n2xZwAAKM/f5+0XNthmQGHyeDqNwmPVbD2x0Em9nPWRZAUb5WTotCD
	 RwHfbh4z3MzzzaZF4FsDyHlLWLPKA5YZPA+cRG5M4Xne2k6q1sZzEQjZlSQIR8DRFSLbm
	 zmuKWRgliYxCnt2MY+sZOvt+hQ1G9fYWpQxALEJTBYo0dRXYgSWsxWIQzYJ1MqsWw1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=QmKijR33;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tvuEQITo;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0C0606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=QmKijR33;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tvuEQITo
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A31F27A0073
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:05:36 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 04:05:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797239128;
	 x=1797325528; bh=OGWJVD956s5zP8pkJ9IgdG+atsrxbJfIanSYwb2m3JU=; b=
	QmKijR33bAlvEuzRsgqyumAoKXBdNrR1pVmDrbMV7CXlKW/MuBQnNx4UnWrCNfB8
	FJ3ub7KwhuIIsafhYqGD96AhRBrzVJ9omeiw4tT0TwIFVkWpG2t8BRViNtZPqYo9
	PRtX+zfJ/wqTyK+3dzYGftu2nUk7UJfM1Afd58YzvcAKagsaISNR9pBjIYnMq9I3
	WdhgOa74On/c9gUiiyDdLgydISWJRVMqdS5OjIa4i34btoyHottn0fQntlYOFq5x
	GVPrCuR8YPA2FkPp657V/oB33+84CXjVdaBm25d5sDmcSvld8wY2aRXXpZ9ZLGrx
	H2MmS79bVO5fPoznppGR0Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797239128; x=
	1797325528; bh=OGWJVD956s5zP8pkJ9IgdG+atsrxbJfIanSYwb2m3JU=; b=t
	vuEQIToRzUvQgTiiZjxYeeCBkQVrTjXKqFkDeXN3hlWaunaxJ1ELq7OqzutHqaqD
	HIBcrh/oVG0gjiwIwqSIwEpBvS9+6lOsNepNGgeUZ2HkXvTqXSr62zYjXD/W8Hf1
	Qv+DsL8+/jtIwnj+M5Kla+zDUdrab4jmVDNQGobgrNI9YWkU4WwkKZW+1dLt4tCq
	3JbpNi69mxStiUI0MYoyaCo7fgMxbQqS+Rhv7Skh0YOhhumPNAJDdoPlrkGlAf63
	8OsWoEq9Go/axYV7rkLbYU26WGd3zSWF5iJH7RMJvE0gTYdGDgTqFnhhPXbMw1we
	lQ7eKd8Szh1l58pKT777g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797239128; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:WZgJ33hpa1vpmj41YwOPOm2qo8xRccTzGj2oYHEGHX0IEXn
	yX1MamxipLoRJrj/zmL14bbaPmTgjB0Hpo3mzaCeUdCfChnhD3dv2Ue9rikfU3p1
	zaZxfp6vk3NfjRUw0WpMZJZ993VUblYtNfqTb48x1r2btKYdW1ZP5WVue2hJBDxM
	1UD7MuXUcXZiAq0VZlWVHEyUy+MfPg9yRAVSR0BFoMb/77acGIPu7keXzuoSW2zu
	5t0AI9UjPCSj0CJxDHv1VWym6YlZlLC2u8kDmqAbGjpEri4QJYGR4zl6mKjHkfey
	zl3//ae4P20xpJCgETIc9l0OUT0Sqvz/Gm6+e4Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:NtuKMep9CRnrzXSW+UlmVOmfcXKRyjkVQF2x4IWZeig=:h0bWQwrx8/Qx1hQkBQt2dpAT8pVmaLHz8I47K7cEpwY=;
X-ME-Sender: <xms:VLEfax8JSii-D-ui3KIkb9VcgauwFso1QaOoeC65IkLxnJKmKRzyaQ>
    <xme:VLEfawiQ2tGgbN0OigKEsN-DnLykLruI6oQqNCvHgkQFw8jZhWoUMlwlsrxjzdPVY
    _IWkMzyDeuEVVM4E6jzW2915KMH2mxuJTkqFj55LuLUIDO9j7EIEbtD>
X-ME-Proxy-Cause: dmFkZTFxOblTpC9fWYG30iNLSMyiT+FzB7efRq7QoA2H9m0ky1I++kzzMPwrLHgY2GwIqb
    QElIMIzweNnjwYusFLuMnXUjrcBX+anyXuT9EqIPouoaUg1+VJSIuAu3b/d4pAVVlPhSwK
    e5qBpAWYwM/hCy7jK+Ipi+tpCaf1NUVCG1Yxbr8mIFy/klV5e4e3AyaH+/jhhIuoKwbxwP
    bwkXvfXw/eS1qMlT7KK7ga0JRRVHExq+XowU2MmHGHGwfVbAd6mQeyosWuqzgFQIZMwiJD
    Ks4uLBnwCFIZVXj150NSSlaxYH4qQvygUmuZGWjlJa0OD4YU8zxROJAPcaI0m0V4SzJYme
    gu28JEUOjWc84/JCwshGM4yj27phmms7rOQZwRSA9/uwzViJtnXRoWFEHnMAnrHmUcbkKm
    9iNg6IqnCWxxmgjD4jhCoUeGQ9qg8R60F5qeB+Wt4t6oWpPotNREhbHX0ZqSZcJGRurWP3
    ZgE7FFpd7xLOzePq/sw8zbI0XqoHoVzCQIqPnQ3YFYq59LjxlpzjuvlVvpc91Y2LViY1B+
    wrSUIeq52BoAPYdo2QHBxkmjcc5Foi4LrOTDR0YoU6Gq9fvyp3+MFtjHTuHANXTQ+JVwCo
    85JeaqP1EEclbNcEQKhz2pDqAfUAGl8fGLZPsnjrpHR2eOmwUnSgN3uJwbFQ
X-ME-Proxy: <xmx:VrEfa5qA2fU1duzmVYrbb1VMRF7nFbwOXzPsHgiS9t68WKvXP6IEJA>
    <xmx:VrEfay5rlfiHbvJEOtoSiyAPS-UL4AdDpro5KaOk2PIpQZoQ5i7cIg>
    <xmx:VrEfaxE-0vjtKJhcmkgjUmcjoAwIx7_T7lCyFo_u0NbzY7HgNnYVsw>
    <xmx:VrEfa007Xurk-niVwgaHhbEcK5Esrmw-LAUvK6onx7VZ96Tq_mfmrA>
    <xmx:WLEfa8vkLEXrkqjjr61py8aWeYzyX5kKxAwmh6oybyl_jQsAz2k1z1kU>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 50FA032A00A4; Mon, 14 Dec 2026 04:05:24 -0500 (EST)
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
X-ThreadId: AvMoSe7Z49qo
Date: Mon, 14 Dec 2026 10:05:04 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
 "John Stultz" <jstultz@google.com>, "Thomas Gleixner" <tglx@kernel.org>,
 "Stephen Boyd" <sboyd@kernel.org>, "Miroslav Lichvar" <mlichvar@redhat.com>,
 "Nathan Chancellor" <nathan@kernel.org>,
 "Nick Desaulniers" <ndesaulniers@google.com>,
 "Bill Wendling" <morbo@google.com>, "Justin Stitt" <justinstitt@google.com>
Cc: linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
 "kernel test robot" <lkp@intel.com>, stable@vger.kernel.org
Message-Id: <2937a51c-5d42-477b-9898-1deddeb5b374@app.fastmail.com>
In-Reply-To: <20261214-time-compat-ifdef-v1-1-3a1e230198f1@linutronix.de>
References: <20261214-time-compat-ifdef-v1-1-3a1e230198f1@linutronix.de>
Subject: Re: [PATCH] time: Gate the compat gettimeofday() definition behind
 CONFIG_COMPAT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026, at 09:12, Thomas Wei=C3=9Fschuh wrote:
> Compat system calls do not make sense without CONFIG_COMPAT. While the
> related CONFIG_COMPAT_32BIT_TIME has a similar name, it does not depend
> on CONFIG_COMPAT but can also be used on 32-bit systems.
> On a system with CONFIG_COMPAT=3Dn and CONFIG_COMPAT_32BIT_TIME=3Dy bo=
th the
> ENOSYS stub and the actual system call are defined.
>
> Clang with CONFIG_LTO_FULL detects this:
>   ld.lld: error: <unknown>:0: compat_sys_gettimeofday changed binding=20
> to STB_GLOBAL

I haven't been able to reproduce this on i386_defconfig with
CONFIG_LTO_CLANG_FULL and using clang-22, but the patch makes sense.
Is that the only such error you get with LTO?

> Gate the compat system call behind CONFIG_COMPAT again.
>
> Reported-by: kernel test robot <lkp@intel.com>
> Closes:=20
> https://lore.kernel.org/oe-kbuild-all/20261212222403.fiNPujte-lkp@inte=
l.com/
> Fixes: dce21fb3d570 ("time: Respect COMPAT_32BIT_TIME for old time typ=
e=20
> functions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>

Reviewed-by: Arnd Bergmann <arnd@arndb.de>
