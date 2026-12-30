Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631869;
	b=JLLwrP2zq44P4VFz/m7BuEafVwmnyrzrGJKIn/Df+Zn+rQMpuNjDBYHZnmXWDYXMEz/R
	 tjdUQYRE4EybTONI1rBRQZifcRWka1nHj2VHtHrpI9hnx2kfEsOwZAWlg8BnHu2yBr6bx
	 wTFigD9Fqjp8zTqG2o1WoFIYk6fCpoUJvdrhbfS5qu+yIcGg9WRDTsz5ME3ejZWu+I+/S
	 fhs/W8cxGw9SutjSBO4idEwkxK1OcA/y0wKT7rWatzJfAoxIMr2dvACMeSL7c8RsFKeh1
	 oWm8qWjSV/EYLfHYjiwGr/wodzgEKPCZCnBMDY7q0+0rsfCXBKTOzmWe9zMURUeVVtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631869;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Bsg5FbnAGQ/RhTPFL0P2QCZu4e4VJLWcRMIzI9KoDTw=;
	b=zwKSVf0+swT78jSprdL9VLrec1PELGYWYtfwK0WP8lLM96zqz8y3rrj8vjubUDw0HTy2
	 CBe/xXrTBTPGv/ltqEAg3+2RygEofuwftjZWb9SAkkonwPeUlDdjHpyqNeviNnSd68Eu7
	 gk30cQM+OJaC5qV/fThXEUTs9Hc8C/HKLcrb5DFfGakPD0pKCwGNVOOLWCD3w7ekdNdw5
	 AH5t1mIywnIlxOH3HKX9xtjwRZmEUTsiPRdNe1Iz/+r3ywQneb5TKUQ6Ng2B2ECT4vHHj
	 Nuz/HGgqSgaldMMWsZjmFuCBiBK+F4Ag4KqSTOcmKpqEz4BYwq6WAUCwRGbxCudXlFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm1 header.b=LNpmqg9F;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0FAZDbkk;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9D9606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm1 header.b=LNpmqg9F;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0FAZDbkk
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3EF8C14003B6
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:57:47 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 30 Dec 2026 06:57:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798631863;
	 x=1798718263; bh=Bsg5FbnAGQ/RhTPFL0P2QCZu4e4VJLWcRMIzI9KoDTw=; b=
	LNpmqg9Ferudfz+2NlZea/sJEDrT/ik/zv70rpZHFkCoHyPe3Ua1Z9zZIaOxd/kZ
	qqnkMGzNW+swGsEL6KlthwH0xg/G9cuD7+/N9DYAYABwVSrkAf2GyusBsvAHv6+8
	crDCu7/P6MemqZrcd6kU48pdj8MBv1gUbjIrt9jaLGCRx9rEs+w1k9qH8zzB2BwF
	jlerlOUMMOFIDRSYcSO7tgk22ZX9hZnmNrTpMQq6uUI4PIcoy/VcP2vlQRGZC0sV
	/Fz4uwCq4O2pSYdqeGNvglIKuIBH/nlPlr+fwquxqXPTzUNI6CmbJYaeo8N0FMPM
	RpBPmwn3R3RPYXN+up++IQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798631863; x=
	1798718263; bh=Bsg5FbnAGQ/RhTPFL0P2QCZu4e4VJLWcRMIzI9KoDTw=; b=0
	FAZDbkktF4qbMJgyoLEelm1Oq2+4ygwMXghzK7raq962D46VeqUFu34lEL3OUHoD
	lz5gQl6eVW+7OIJ54pORDeb0id9n0p+/+wVz8d1UPzsuvO82+ArOt8nLIgLBUdAT
	78+gbQP5Sn+wceZaVNUdKQ8avVNZZO3hnTK2yrd2awthc3XWkMo9qpdqYS/49fk/
	HqXXqGJEYKmpcDK1Za8UBY4dGRDb/C80pNmWXkk2uUR6H0DSlKqoKlgwBQTkQspj
	5pxcBJ08GUcbOiyQgqcY6+2cMJCD+8MvnPX8HHntCnvB/Sl6ZaPjwOEBFAIkurLs
	uF6bUklPL03xq4o18oYlw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798631863; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:WW6jQp5cxWKeDVLUenRz4cI2Zm+toQFkT9X6ndAjCwyL7ao
	OpGNt95ku8fTQ05gO+nCpDYPasmaMhBeVS90jVgjTa/Mj/lpNXpUMStACDzHMMOf
	5Qkie4CDJs5DHY1fn9zDYGOe0pn90YpVtx6yMqvZ0nuW+uhgRWKLdN85tR99meG4
	vlcAVTkn+IDiEEKvfilXIojweTxhnCNxHMfMEn7Y+dJd/J2b+8OuoI1fSJWjr4Jz
	BkV38OePMQuXI8LYlCfLeuMzaa8UwNCicUjhYCtTwoZuP7gSyYj3SWEcNCT50jQv
	ql+TTJ6/Tv8ITl/x/O5DhsrNjocnTdpQCV7j/tQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:U8GRjgB1mQc50R9DsUGUaV0Y0aOpan7MHLzj/siFXCE=:m4mG/EpsQh50MqrLFqettl/7QCgtkuL4OIVw662zJ1k=;
X-ME-Sender: <xms:tPE0ayh1V0aGd3IoV9TIdGHBQONkSiyqCEaT5lTjvE8VdSvHpZzwNg>
    <xme:tPE0a92l7RKquE2H6RL0G7yAQxRzreMXIoOsCPGP5bGbiO71rvfQFjJyjv_8fDznF
    1QO72OjrsMhQXGrRrvempezBLOE8v6GjjuKFIoxALyK4YR7jGZSGGRN>
X-ME-Proxy-Cause: dmFkZTGKck+wMgnQhzU3fgFS3SeoGXaBjncYLBbhpBaO0gldxPhVrodTZBKbbAaTXYafil
    VyGxBJ+UhRHDXGS1IqzFfU2CZVbJA+Vqcn88+mxka3uWWwkgc9HtTi++PCCyAzRVqxF0Mw
    6x0wTD359sRXbpjTnl5oolUgVD9N+xZznK8utafQrHRy/vFcLQQwYpfIjpqdzJ8PVFRYFs
    MjMUGgUck7OEaK8uZU305RfWvWVv7WELYVfk3EwL5My95pbtPomJ1cbShta2Dvh1xU6klu
    xJ7DHMjeOFhb3rB2O+94psPHR8vG5ekowMmwIGvd8XTP+VBFsj0ZvAD7j6wrz9itGer1I0
    O5pcDgrhOgzEKwnxax4TqpZIPpKpbY5vSYxD00y7gWQYQ/QPIS70j3Zpx7j6SmH1K5tqv7
    TVYrtXOGPbQJ4bOzjsp9G/mt7qT8QSx2yPkn1pbfyZPUJunNGdJNVxy2ZVDLDYPMS9NeOR
    XqKrkof6jrB4N/NXiuTNDeuLxPZXTvbCZQ7mkDx+kQB+SbGy2VnmeLP0ry9zOfrygRAV0X
    TKnB2EIkRJYgcdiwN6AFaSst7NtKJAu0BVa1ehoiOsSriWpuEuskkHH/YlrMJaxxxhp2uX
    hRl9s5CQb72as3EJWX4RbLH69pa1O5K+DhiR0onQSOaQ4yl9S8nGs5mqTQmA
X-ME-Proxy: <xmx:tvE0a3YPFCh7K1y9GftWC4dD-sygw_pi4vF4o2No8mCacABXbLYy4w>
    <xmx:tvE0a3EH5jkgGZNxY7l70v6z_Bf-jAu-E8AXdNs6ojDmv_MKA9ndsw>
    <xmx:tvE0a4KFgXOEc2puh0jzqBQbv4FCHiVUDcjMNVGsISliFKYiOfN3mw>
    <xmx:tvE0ayMEPq6F7F0bZ7TiXiRwd0DV42Kmk_K4VLiHkuR-yWnGbBN42A>
    <xmx:t_E0a1RCDGAl7tA-VC--9SuS3U415YG0ij5T5SxTgCuWWdA3n60RCSlo>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E476C32A009E; Wed, 30 Dec 2026 06:57:40 -0500 (EST)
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
X-ThreadId: A-u9N7686BlN
Date: Wed, 30 Dec 2026 12:57:16 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Geert Uytterhoeven" <geert@linux-m68k.org>
Cc: "Stephen Boyd" <sboyd@kernel.org>,
 "Miroslav Lichvar" <mlichvar@redhat.com>, linux-kernel@vger.kernel.org,
 "Ashutosh Desai" <ashutoshdesai993@gmail.com>,
 "John Stultz" <jstultz@google.com>, "Thomas Gleixner" <tglx@kernel.org>
Message-Id: <80a4278f-a9ca-4065-9954-aa5b6b789641@app.fastmail.com>
In-Reply-To: <1aa4fd3f-7bea-4403-89ea-a66d929d5054@app.fastmail.com>
References: <20261230022422.933766-1-ashutoshdesai993@gmail.com>
 <8fd5e0a7-0334-48b6-96fd-37f2a0d9f8fe@app.fastmail.com>
 <1aa4fd3f-7bea-4403-89ea-a66d929d5054@app.fastmail.com>
Subject: Re: [PATCH] time: Fix jiffies_to_msecs() rounding on 32-bit systems
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 30, 2026, at 09:57, Geert Uytterhoeven wrote:
> On Wed, Dec 30, 2026, at 09:42, Arnd Bergmann wrote:
>> uses HZ_300 these days? The last Arm defconfig that referenced this was
>> removed in 2021, so maybe we can just remove the special case
>> entirely?
>
> FWIW, https://elixir.bootlin.com/linux/v7.4/source/kernel/Kconfig.hz#L32
> still recommends HZ_300 for NTSC multimedia...

Right, I saw this as well but couldn't figure out whether the
argument still holds today: almost all systems can use oneshot
timers, so the timer tick would not be in sync with the screen
refresh anyway.

The option was added about 20 years ago in 
https://lore.kernel.org/lkml/1163018557.23956.92.camel@localhost.localdomain/
but never really caught on in distros (apparently Arch Linux had
it on x86 for a short while).

Looking at the other nonstandard HZ values, I see that RM9200 has a
oneshot-capable clockevent and EBSA110 was removed a few years ago,
so we can probably do away with the HZ_FIXED setting on Arm now
and only use the standard 100/250/1000 options.

Unfortunately DECstation and DEC Alpha always use an RTC clockevent
with a fixed periodic 128/256/1024 HZ timer (32768Hz refclock),
so I think we're stuck with supporting those rates even when
everything else uses multiples of 1ms cycle times.

     Arnd
