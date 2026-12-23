Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031999;
	b=sq6B9FHqv0XIrXMn3NVSHMsxFG4yET8Nx24LXGNOlODqg2rRI+gEbFnrCKasR4njwwTw
	 0okRbdPfUU3Vpy9/OY6fsli0hCMNzKmP7r+V8QnCSYJ3d469n5WgZonxCOeyMu/jJS5fT
	 M2DsXqjcIdKLB/Nw0bebW0sLyNfItt8TcF4E9pyCz2In+uwpajYeG4rGnCV89Uu8N53Pz
	 SmdvfKQPI1E0n0VXSHWWscAx6rgH1XGJidpUTpbHKpB9YHN6HNoUG+e+7BvBxnAgTQ03d
	 ycyjnYB6kXlz0X82lb3KemymOuH6CJhY9giShN4lStKC4wZ7Tqxn4Nk2eFhn2FkHVfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031999;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=DUari+IZBDDaZjOHMS5urHrhu4WrBe1FvLZn1cKCAbo=;
	b=HzTR14u6ZKKK3KtFXaHnilohuo/LNTYYJ0qdJs9+BtR0Npg8J4A5kYvyTWz4ruZQzrFA
	 E2R9pdHf7xJU2kyVidIg5Cmr+Xp3ayF+Bz5aw+MIB5N9qIvyE3kMeEancPqTXebE+prYI
	 kUA/AKZ4EDbmLgRDCGpbq9ISidIOkUQ1i8+Au/lKIPTlegCV7GhCl+E2yN74zNYs/HzRh
	 RyB8GcbSKirPZ+MwCLRo//gfr9zpBQycrAhjl8DSUJrDUrQdHglhRJ2HwLCFvpwITk7Ma
	 slflkP5KCwgslCDs7BGuzhURspy6/Bj9w6/kzkYMNud9MuiC9BVYKeWDHU3Pem/VFMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="2LCY/PmL";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DB2606A333;
	Wed, 23 Dec 2026 13:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69DB2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2LCY/PmL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8CC474E41A87;
	Wed, 23 Dec 2026 13:19:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 568D76088F;
	Wed, 23 Dec 2026 13:19:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6F7DF103C1AAE;
	Wed, 23 Dec 2026 14:19:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798031995; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=DUari+IZBDDaZjOHMS5urHrhu4WrBe1FvLZn1cKCAbo=;
	b=2LCY/PmLl31736wYd7DIXpjCOSTKP6oSy1wM9XwKwENj+cIxiyHjqQRDdbNAYq3jWrZI5q
	BcXFIevSn02tWSV/cRWYhwBDtjFoZqmFY84Ce+0c5XlZy9KVD+om+3lBkjjh3kYKspIkvO
	BL2svP8MGr7hs24pfWiWvtPP3OqM600jWXuMVvh4RN1Q450VOXS7veTdV0fmPB0VKsu9Gd
	5O7QEWo/8U2n4DZ4X5QqUr/84/CgE9zyXNsqHYQDp27VhDjKgQ0kXq5F3BLSjA5tT5Ijiv
	6f5NVcO3Qkh8vKM8B7C75qun07h0IfBM53kaCDXStaXi4PsycGxD0xOLuSQ9sA==
Message-ID: <a73af348-88c4-4943-a1f1-e7e0907d674b@bootlin.com>
Date: Wed, 23 Dec 2026 14:19:39 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 0/2] selftests: drv-net: Add a EEE kselftest
To: Andrew Lunn <andrew@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 davem@davemloft.net, Willem de Bruijn <willemb@google.com>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Heiner Kallweit <hkallweit1@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Florian Fainelli <f.fainelli@gmail.com>, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/10/26 16:56, Maxime Chevallier (Netdev Foundation) wrote:
> Hi everyone,
> 
> As part of the Netdev Foundation effort to increase the ethtool test
> coverage, here's a first version for an EEE kselftest.
> 
> The code's already ready in patches 1 and 2, but the test logic is
> described below, more readable that python code or a mix of unfinished
> code and comments, let me know how this works compared to the Pause test
> methodology.
> 
> As a reminder, EEE, or Energy Efficient Ethernet, is described in the
> 802.3 clause 78 standard, a.k.a. 802.3az . It describes the mechanism in
> which 2 connected peers over BaseT can enter a low-power mode while
> keeping the link established through the use of the LPI (Low Power Idle)
> mode.
> 
> MAC can assert LPI after a configurable amount of time (lpi timer),
> telling the PHY to send a signal to the LP, telling it that it enters
> LPI. The PHY then shutsdown some of its transceiver circuitry.
> 
> When a frame needs to be sent, LPI is deasserted, the PHY sends a wake
> signal to the LP, and traffic resumes.
> 
> This is a mecanism that has proven to be pretty tricky to get right in
> drivers, as it involves both the MAC and the PHY. It's negotiated with
> the link partner, and actually only really works if negotiated.
> 
> The ethtool API is:
> 
>  - "ethtool --show-eee" and "--set-eee" is the main API, it allows
>    getting and setting
> 
>   - The supported (RO) and advertised EEE modes
>   - The "eee" mode : Do we enable or disable EEE
>   - The "active" status (RO) : Did we negociate and are we using EEE
>   - The "tx-lpi" status: Do we assert LPI on TX or not
>   - The "tx-timer": The idle time after which we assert LPI
> 
> The ML has been browsed over the past 3 years (I used an LLM to assist
> in looking through that enourmous amount of data), and the common issues
> found in drivers are :
> 
>  - The MAC manages its own "eee", "active" and "tx-lpi" state, instead
>    of relying on phylib/phylink. This can cause weird discrepancies such
>    as EEE modes being advertised while EEE is disabled.
> 
>  - LPI being enabled by default, instead of relying on the aneg result
> 
>  - Reporting the actual EEE status instead of the user intent. As with
>    Pause, EEE is negotiated and the negotiation result isn't always what
>    the user asks for. non-phylink drivers tend to fall into that
>    category a lot.
> 
>  - Sometimes the PHY driver is buggy, but that's mostly because the
>    values reported by HW don't match what the PHY actually advertises.
> 
> I've therefore written the following tests. Sorry for using a
> click-baity sentence, but the last one is the one that worries me the
> most, it'll surprise you xD
> 
> None of the tests actually send traffic through the link, we don't
> validate that LPI is actually entered.

V2 will be sent when net-next re-opens, in the meantime I was wondering if
we should also add a simple test that does :

set values -> down-up -> re-read the values

We've had lots of such issues especially with stmmac, it loses the lpi timer
value for example.

Same goes for Pause, overall flipping the admin state of a device seems
to be a consistent error cause.

It may very well be acceptable, but that should be documented properly then.

WDYT ?

Thanks,

Maxime

