Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468843;
	b=YJw2owVbZUj6GmnItysHLLv8UM2bFPk6BcDh2Y4UoZJUCld7GAYEGr8O2/CL+63Wwtvs
	 Rp5WN+vSeDw0bdZ4SGe9xNSO2p3fvkuMMmGs8FbDuUGcStPbC2NKDyJG+htI1Z8srggK/
	 WBa0QOiFZONTeMnmmtGws2QEQJl7mt6jUv4sFTArX2AThiBZPBmlbFCeXEWvq+6lSXU02
	 VObd0tWf7lSAwTtj5ufiPmN4WpKdEnccSx2gl7JLsBYIoRywmVLRF30NXvpGxIQimpxrc
	 CogujLRHu+BRK9getBgiRZlZkLrvBqmgDYg7tKxF+4dczF6lESu3UkAwB+kEES5JISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468843;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=jXfhIzUvfuoOwYA/nv3n3Det/KnHrAzuI4Y+2+U8iC0=;
	b=YQW+97jPFUJ5jk/EN81q1TuO/c/2YL1kEfZ4opFTE70IHvlDjuID6rshRkg2j/clxdhl
	 +eEtg0Whs5VF0DsHSd90ATaTUHD+AFPDeFQrX3QXESpO0J+rRSjADm9Yua08e21n8h0EY
	 YB5yNeI0N/vjh6rla7M/GEZKCa+zNk5Y3YaRAD+vz0mVBiz98+LcLFmR9m4/x9QQVQjp7
	 +7si0Rt62HjD1BQDLT5pta/LCCYGykjpZJhEbDUZx3y2UrOdKQUEO731RRikIaS/JZuYM
	 fLdsxNrRNWDQVtWf1//HmEGROkQMRe6fK5moxsYsaqzwn+tdNFurV+zR6Uw1ScjNiQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=Hma+Mpz7;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDB9606A322;
	Sat,  5 Dec 2026 11:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDB9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=Hma+Mpz7
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EF648A2067;
	Sat, 05 Dec 2026 12:07:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796468838; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=jXfhIzUvfuoOwYA/nv3n3Det/KnHrAzuI4Y+2+U8iC0=;
	b=Hma+Mpz7M2zmBt3q8qQ13t1UyYJvePmEJUuq3GdVv5a4o7HLsxqaECCDAfPh316/9lHI72
	a2w2q1ITxWgrasV/IkqMxTI+DChwlPTBW7dxEc1RXek5YQGE1QFaTgEG7KSxGsQRaIdT3M
	LKTuRZA5MCXMep49uhrDxas5IbTlyLWTjZjKJMqq7l0pquJGZDAxVgn8Ko/6G7t50+Y7vv
	ekKZ6Acz9K2raIQ9DLKD0uVb//K96Y0jp1/aaP57/vQORSVpdWIZhb9wTegsdCD7NKUvwR
	UEQ1sIyVsbcsdm0r0XPc65Pi03tIXaPER2rJ5uVcGoepUcFsqz9JWiPEU5OFoA==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 12:07:13 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: javen <javen_xu@realsil.com.cn>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, daniel@makrotopia.org, vladimir.oltean@nxp.com
Subject: Re: [PATCH net-next v6 4/4] net: phy: realtek: add hardware
 timestamping for RTL8127a
In-Reply-To: <20261204021116.66-5-javen_xu@realsil.com.cn>
References: <20261204021116.66-1-javen_xu@realsil.com.cn>
 <20261204021116.66-5-javen_xu@realsil.com.cn>
Message-ID: <a2095414fcff5615d0eb971b4c231534@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Javen

On 4.12.2026 03:11, javen wrote:

> [...]

> +static int rtl8127a_ptp_hwtstamp_set(struct mii_timestamper *mii_ts,
> +				     struct kernel_hwtstamp_config *config,
> +				     struct netlink_ext_ack *extack)

> [...]

> +	/* The hardware is either on or off, only reprogram it on a change */
> +	mutex_lock(&ptp->lock);

IMHO this needs the runtime PM check too. The MAC may be suspended, e.g. 
when ptp4l starts before the cable is plugged in.

> [...]

Thanks,
Nicolai
