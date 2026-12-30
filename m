Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641597;
	b=HrqaZgv0xYwCecy91surgkv8dyRimdXxEYXJNOWVEXM5+DIUNWEjHRiEOnh9T/B/xOal
	 Pxt1goXHhHLHsp5ajd92wj30tTlgukT+ekoBAdUUb1uvgmTxp2veqRFwwa6xWAM0woZsL
	 mm6JUqjbYb77lVtYMvs0zu6tfmcAEd4OfOPJg3BtJKCx9MnRcioLsEXK3XTiwLhy9ph+m
	 MdTlHWAVoKfNwt3b8/BLxHZxCsSC67QbaSIh5Fag9hNGBeWad0NcdryTaR01LCtf+V/ng
	 Inn5tHrW0PPV5Tv9AzsAbxM3v5uw6DD3hHFgxgWJSlY8eph+3/Lk+/OPPo2ziVRaRpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=tB4XtqSTBn4/vto4z1+cCfJGwYB/vZ47GkLMenM8tC8=;
	b=GQjnHiqrQORL9EPJyiPDwQBwS2cRx7WVKXZZQAOy4s1VM8UVDfZ7PNODVuRGo3zTffYS
	 hF+m/aYqxUQvr1LRbkGLkkhx+d5V17pIVaU/zzIRgUzkRvg0W+srFdRc9QZNkH0Rbw3Pf
	 VpmiHe287kmLto8z8XzGbJu4FnxTaAs9LLG9ZQRUMLTKy9ZP+5O/BoYet2QW0no/G1SUX
	 TH3Pags3Gu7ZVHpeIH+0biB9qlGj+AVM5PeZ4OWh4OxB+MBIbYR2xRn7+6bge3qR6Gbn2
	 KMmEnnt3jNLSI6tKzGRUkmuEpWvLXs714IAqBkuuHC4RjO9D9ufehS+h0RzqzDp0A/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=CrzDB2nJ;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7E5606A686;
	Wed, 30 Dec 2026 14:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D7E5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=CrzDB2nJ
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id E1F4AE83129;
	Wed, 30 Dec 2026 15:39:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798641595;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tB4XtqSTBn4/vto4z1+cCfJGwYB/vZ47GkLMenM8tC8=;
	b=CrzDB2nJxEi4dHzzpKvblnrQBj3+7uUKFlxmo1vKqXZ9590V9sSwyR5f6BfzVSEeYhrW/W
	aErhRtNabGc7RyJHekflzrsjLIgBjINTPBPP/ZEYUgoZ8yaLqHxIRlE99JRmxrB+Sh9oJe
	V6rJVikHR0kA2+EYGLyBnVsLlx9ywzhdf/eJS1krY2k5LnC9a8JN+wRy4RN/p+rfcHSEHg
	ZOtFxcrQ9wWfUXViTu8edhMlKnqsXF02EE/BY+m6anrOY4PbvWN7pNf4SCQdT9DRSOeJ6N
	H1oQfRnN7SzcYqG43UceqWq49ZNGbx0qfNURIyHvP15kaNtqk/LUbAcknxYjkg==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id D52ifre-_YZL; Wed, 30 Dec 2026 15:39:55 +0100 (CET)
Received: from p14sgen5.netbird.selfhosted (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 15:39:54 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: netdev-bot+sashiko@kernel.org
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 4/4] net: pse-pd: pd692x0: restore the firmware state when prepare fails
Date: Wed, 30 Dec 2026 15:39:52 +0100
Message-ID: <20261230143952.1091808-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179854718203.2435140.11725500711962630397@kernel.org>
References: <179854718203.2435140.11725500711962630397@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 12:26:22 +0000, netdev-bot+sashiko@kernel.org wrote:
> Is this description accurate for every failure that reaches the new
> goto err_restore after the download command in pd692x0_fw_prepare()?

No. A failed send or resend returns before the reset. A wrong echo or
an error report returns without one. After an error report or a reset
that worked, the controller is in normal mode. In the other cases the
driver does not know. I will make the text exact in v3.

> This is a pre-existing issue, but can a cancel request be lost at the top of
> pd692x0_fw_prepare() in drivers/net/pse-pd/pd692x0.c?
[...]
> This isn't a bug introduced by this patch, but can pd692x0_sendrecv_msg() in
> drivers/net/pse-pd/pd692x0.c return success for a download command that never
> got a reply, and so skip this error branch in pd692x0_fw_prepare()?

These bugs were there before this series, and it does not change them.
I will look at each one separately.

> What happens in pd692x0_fw_prepare() (drivers/net/pse-pd/pd692x0.c) if the
> download command took effect but its report was lost or misread?
[...]
> Would it be possible to confirm normal mode before restoring PD692X0_FW_OK, or
> to keep the ops blocked in a state that still allows recovery?

Then the ops can hit the 10 second stall, and any user can trigger it
with ethtool. You are right. In v3, after a failed download command,
the driver asks the controller once for its status. It restores OK
only when the controller answers in normal mode. Otherwise the ops
stay blocked, as before this patch. A new update then starts from the
old state, not from PREPARE. Only the hardware can tell if the
bootloader accepts it, so I will ask in v3.

> This is a pre-existing issue, but should the err_out path in
> pd692x0_fw_prepare() (drivers/net/pse-pd/pd692x0.c) look at the result of
> pd692x0_fw_reset() before restoring last_fw_state?

Yes. This was there before, but v3 uses the same rule as for the
download command. If the reset fails, the ops stay blocked.

> Should this store in pd692x0_fw_prepare() (drivers/net/pse-pd/pd692x0.c) be
> done under priv->pcdev.lock?

Yes. I will fix it in v3.

> Would a malformed or crafted firmware image with such a line send adjacent
> kernel stack bytes over I2C, until a zero byte or an I2C error is hit?

Yes, 253 characters plus CRLF fill all 255 bytes of line[], with no
NUL. This is not new. I will send a separate fix to net.

Carlo
