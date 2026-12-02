Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210967;
	b=Iv1TDY7Dq4cTNx4Zhnd8JS8gSVuVhPKCOuQuS5QATLWBOhsWUTdB94OPQXQjzLWq4TIX
	 FLkj1xBQ6L0GF6Nm+0EdMJs1ng2E3Rr+H3xxK+JvqSxHl+qHOkEQIhOP53MOnqzoXxM4U
	 U9wORFhGhtDXjl59JdLtlut2LXeMc8ltvmJoU4a/WN6vwwp7iuuaQExCx6LMue9E7TpXA
	 feg3ySlc4GJablcW1MF91x1j2icPM2MtrdWzcv4fCltdJLxIEh6Ju9BkWok96x8sz/9DN
	 bXh8WNc6KSqHTLiec/hV8r8o8+K5v2tJKWpvLfanKyKbwO82Uf3csN/mkhkC2jves9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210967;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=lZ0sMPTK4VAYWx3B455B8pYG+VOMKTdi5Q3topTnSDo=;
	b=O9mdOLpJsNyHZIWYkSCmwDV28/9Fpk9EUB7e5rUZk9rLNpcn+3M8oDdBFTVJr2jS8kbc
	 Tp3m1ApvWu2IHPb54cznXJh2GX6xVUidNOxBTZBWqO1Uc6JDxVVcOaMT0DIu6dWwr6hJI
	 tD6XVjYngT/2wCcj/eX/MvzTtGNArz51BP7WXpS/3c/zL+p4cw8dME2vZjkN1BesEWgiO
	 JKBcRVjQF78tvmk1QN9EkQ/zF53CIHsjCQF2mFHkWClOtEEiIwvQ6Gn4uCci8oXaI7WPO
	 Xo9Wo+cJnZPeW9qACsO/+AwYPHy8S+GiQICcKtuaWul/jdOPHhZDrOZw1c4CHdbW3qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kJxZPjne;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25C2606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B25C2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kJxZPjne
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C7C6FC2AC48;
	Wed,  2 Dec 2026 11:29:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D4A376075F;
	Wed,  2 Dec 2026 11:29:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E7E1A11EA288B;
	Wed, 02 Dec 2026 12:29:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796210964; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=lZ0sMPTK4VAYWx3B455B8pYG+VOMKTdi5Q3topTnSDo=;
	b=kJxZPjnefQFf9Eomcf7LslDJbLWjzX2mUsw7c7WeuR/6itwgJAE1BlKiTkKqiF0oHyLqi4
	jDvwAmiuvBflMgL8d7Sq+AelbI4hXaG0+J5efxFzdd9z7BwGZIajRWophn8yjPpjPy7cvK
	c9MkmtL0pw6zhMgOYsZNgrc+GzfM0VAxgdcXtObQZ+eWHY4KIiH3Y2GJueSosfq3vgmkMB
	Af6Zk0qBRSzeCMPJnxv6X5bPSXaqIWILzF/Qfe2h18E+0p0n7kZWx7jKEZj2WENSdhAKeI
	G0lneCRDTFyDk6pGfckkdkssnGt0Twb0UwM4mYSymv3MuNn6zEC63BRS8hWyhQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Arina Kharlamova via B4 Relay
 <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Cc: Pali =?utf-8?Q?Roh=C3=A1r?= <pali@kernel.org>,  Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>,  Jiri Slaby <jirislaby@kernel.org>,  Gregory
 CLEMENT <gregory.clement@bootlin.com>,  arina.kharlamova@mbzuai.ac.ae,
  linux-kernel@vger.kernel.org,  linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: mvebu-uart: do not leave a stale port behind
 when probe fails
In-Reply-To: <20261201-v08b-v1-1-add40eb9ffee@mbzuai.ac.ae> (Arina Kharlamova
	via's message of "Tue, 01 Dec 2026 23:19:52 +0400")
References: <20261201-v08b-v1-1-add40eb9ffee@mbzuai.ac.ae>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 02 Dec 2026 12:29:20 +0100
Message-ID: <874icvor8v.fsf@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 01/12/2026 at 23:19:52 +04, Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:

> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> mvebu_uart_probe() stores the devm mapping in mvebu_uart_ports[] before
> it gets the clock and the interrupts. If one of them fails or defers,
> devres unmaps the registers and frees the private data, but the static
> port keeps membase, mapbase and private_data.
>
> mvebu_uart_console_setup() only checks membase and mapbase. When
> another port registers the console first, for example with
> console=ttyMV1 and ttyMV1 still waiting for its clock, the setup
> callback uses the stale port and accesses the unmapped registers.
>
> Keep the mapping in a local variable and store it in the port only
> after the last step that can fail before uart_add_one_port().
>
> Fixes: 68a0db1d7da2 ("serial: mvebu-uart: add function to change baudrate")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
