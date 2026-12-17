Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527431;
	b=wFgcXlVoNYJ8Q8FacVMqqRbYwDYBDoj0mrUFJZYs6hUUdcHMd/CrCM5VdLzfiv+LGeo+
	 h2akxHkMFIQZ+vSmVRfnGkynKWTD7R1yldyU1bGLKHFQMVb0+XnGqFq5qvJB1kZIBXeCR
	 7j/iu3idE1L32JDSjexukGqNMwa0lriLUWmVtTEmMMbx5V4yy91Vhopvu/al1PJUxUP+v
	 pECsdi+FYs8iiMfVYk6hsuOMGqGClm/4S6wJ/+V+aaz4YVZsL7SLPezZy6Z0ZONGkXu0n
	 BQFU8vAxGsS+1Wllr8sjEe0kBabADSl+y/zAebYg08+9aD0Q+/IviEAbTQs1m8lDXIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527431;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fk0mwEZkjWgYJ2CkOGMdpnu54JPB5k9zg8yVv8RtcUg=;
	b=f9lsSy9AGqq5PkpZ4cNgJj7YoLp+s+Jv+zsNvKI2gJZlZFHKlbQklCDgA1DG7mjU7l06
	 UTeadvfgNv5Eq8LBjalN2MwcuhZzrCdrQnpgiaGjQpXtE8/waIw2Wxd4T6iUryIUMMvG9
	 oXMdYcf60GgpQTsfcop/KkuguDrFFLhYquIV6gjihVE0V5ux3wKF6eCHy+5mxSNJVTaUG
	 97x9Cg5HD4QSECYa4xsMWPgvBDwfAaegWzPk+yGsN5kyhxz90j/DGi/RSCPMsCr0w8L8w
	 j+O77/4ocRTUFPoQhamtiGZNr0UeEUxaNREuxkUL2HcMOSqs9wFa8YxxYN8A9SPY9Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PVEvfw4U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABAD606A32C;
	Thu, 17 Dec 2026 17:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ABAD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PVEvfw4U
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BB8C5202139;
	Thu, 17 Dec 2026 18:10:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797527423;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fk0mwEZkjWgYJ2CkOGMdpnu54JPB5k9zg8yVv8RtcUg=;
	b=PVEvfw4UM4qkF2kzApZ5ojKy0IjRk4o4QH5CnnIYfeffUn3b+mLQIm0YisKxTTtiXfFKYS
	StFYNmGUFtPzmaWARvjDYbbX3zSkQ2VMhqFpsjXqe90cYLoUMWHmY+fnWFV0pFh/QJgtB2
	7aoXPscv+p9wRAJ68zXroWAq6Z8LtKWPiQbYBG+jnWHIBUgU2X+lxroaNrum8UmdGFj16e
	Qz4pRIpFQ4d1WjobuHxQSzAJhqkf9at0LCBGvT8frAhtp98JCzTQGWhQooOX8CZo1ss/P1
	OKsweEQgYVs9720fqJIagzN1WYLTmfri+ou43JtD+hod/dEEYl+7vZD1tIOzTQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797527423; a=rsa-sha256;
	cv=none;
	b=dGrX+FTkIiGyJ7y7LdpG6CX1ut+n5QAeMOcbLyMoqSpukgEBFJY/XAosCOxoyBbeKIyNUS
	qZmJahswKSCH4EcDPQWocBMA1e5mpwarhpgLHAmit3ids/UzgL+MtTJZ+onbdUw6j5qXJF
	grW9ZLSJqbe3WAeAzRzgjzzge5UPCb+ZozuyfLBYote4Ax+BuPkMq1xZSHLVzMNk6kODWP
	yD6zLKU4/WPJCPpK6EluZ2ttxjK0f/37+weKlJmTfYT+fXAAguDSB+7V/zthi4UNFmlXhD
	T/QzHABktTYG7ZthPiym+CNRIZuVEg2mZrPhhyKA5UdzGj8kxf4Q6GIw4mCZBA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797527423;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fk0mwEZkjWgYJ2CkOGMdpnu54JPB5k9zg8yVv8RtcUg=;
	b=XbKKVOPy3Z7cXfu/tbWkk7Wk4KkQqJo1jKTxUit8u0cPvfVOLgjqB3WsKx51i4keFj8vjn
	+gn2uPpMdZCEz0IBgqeEmJQ6VbTRn6qSEY/unc9Li8RyjdyKd1w3dgEABME+um8kcFzbYI
	NLmJemWy7Z7qbdDXo6gkQKhBnt4qPlMR91IQ0jyv7/SrarR5v5y6if931PKIUxWC63woki
	HG1uB5JabL+TPv1CQPL0nAPo5jmqPblTNJjXk9ksvkQ09L6hFaZTxtg0CNc884zQm77Uji
	RfntpCRYdfeA+cjO/Fy9i5CiNx/NbSJzmHcCvphxi/R03gm6yYOTE2eyNhG2sw==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 9A1331BF719; Thu, 17 Dec 2026 18:10:23 +0100 (CET)
Date: Thu, 17 Dec 2026 18:10:23 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Carlo Szelinsky <github@szelinsky.de>
Cc: Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 3/4] net: pse-pd: pd692x0: set the firmware state
 under the PSE lock
Message-ID: <ayQXf5tQJp5O9_9R@pengutronix.de>
References: <20261212203813.2704048-1-github@szelinsky.de>
 <20261212203813.2704048-4-github@szelinsky.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212203813.2704048-4-github@szelinsky.de>

On Sat, Dec 12, 2026 at 09:38:12PM +0100, Carlo Szelinsky wrote:
> The PSE core calls the driver ops under pcdev->lock, and each op that
> talks to the controller first checks fw_state. pd692x0_fw_prepare()
> changes fw_state without that lock and then starts the programming
> mode. An op that passed the check just before, for example from
> "ethtool --show-pse", can then send a command in the middle of the
> programming handshake and break the update.
>
> Set fw_state to PD692X0_FW_PREPARE under pcdev->lock. An op that is
> running finishes first, and later ops see the new state and return
> -EBUSY.
>
> This relies on the commits
> "net: pse-pd: pd692x0: check the firmware state in get_pw_limit" and
> "net: pse-pd: hold the PSE lock when a PHY gets a PI".
>
> Fixes: 9a9938451890 ("net: pse-pd: Add PD692x0 PSE controller driver")
> Signed-off-by: Carlo Szelinsky <github@szelinsky.de>

Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
