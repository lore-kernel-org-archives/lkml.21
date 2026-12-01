Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120313;
	b=OY6fW9wyX6djlobnOojnve7YhV28iwn0OgVzHQo6mwKz/GdTVmgzyXWVynbQ22DN5Zk4
	 61axzlEUm/A1/z9LI1FDFmE4TAfeiz/S4CMbcYyElenbDVk5Az7+2+QpoF72eeyRIJFV+
	 9VDR57MBr0EU30rTaPMnurTmBqizc8flCOBZirrCpO1yaxqecgl+tBHlENeq6+tfaJVEK
	 6WMg1oLP3YG2cyi34veVvfQrA4ZMXfgkbp6fOi7a1M2sI+DPmY8Hh9HmlyQ+N8mklDSED
	 NTZ+dBzo2IXm48I9tBVv8mL5YAvmEKwmOp62+y1/LzjZ5AuuLYHNPQsSq/0QgyRRFXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120313;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=RULBfnQtXdzwAwcZVuuWy6OnTMHmmER/WX5Ety2jELc=;
	b=qTOm2xFFUobvQL26SUDtBkArudwSabi78WZYWoRB1gdLdd0XT9u0nungBJeCi/0VgHl1
	 d33eqE2X2zskEQdhaTE1yaal/uay7JxXm4SO4cNhucJOFzBvnZoQ4COEOV8MZGT0rVUCD
	 WtQ9eYUUHSDszptYrBF5vfNO2Md5U8fbPz3Ajac9Rew73aIpOZ/FqJI+DbC7bPYCmyLls
	 L6jnSenyHfTt217S59ySSFE/q/LT3K2ehj4oAYDTpbxkbOyZvbxEO4IqtFy4jm9t8cF/Y
	 QRIpQ5mPQynjBCTw2gtXiH82JiJC5uLMr/aqT9Oi8m7UfjntyVJ6oZp/rjYSqZrZa3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=Jq2qdpC1;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DF4606A333;
	Tue,  1 Dec 2026 10:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DF4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=Jq2qdpC1
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6D8BBA166D;
	Tue, 01 Dec 2026 11:18:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796120309; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=RULBfnQtXdzwAwcZVuuWy6OnTMHmmER/WX5Ety2jELc=;
	b=Jq2qdpC1x6sM9LGOD9UymfwHu+O64/isRFz08JMTW1SqIrrQ97lFaGeOaC1ep8ln/ADsrp
	fTLY5EF3Mi6PeQTpWOrX8wBuY4WXJtdbJcUks6Esao/pDYiGNx8CJT9He9AXTlJPrP2dk7
	Qed5dV3Eg445Vb775nDMfMIVpwIb5lQqOZANA3/OCt8z0aR+xX3Jn0waQqPMPNRtMa0uwn
	Z1tGUK0lYOPQIhtDcWtmEcc0+7svmCTR7DdPHVMSXOD3xjF0R7uGlvzP3HXKwWaGP0VX6L
	IMcaJInGGZbvye6L8n69x6qwsOpifQtvDxg1YWxK31OVQfa9jli6fRdD9+fMzg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 11:18:28 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: javen <javen_xu@realsil.com.cn>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, daniel@makrotopia.org, vladimir.oltean@nxp.com
Subject: Re: [PATCH net-next v5 2/4] r8169: hold MDIO bus lock while loading
 firmware
In-Reply-To: <20261201094454.1150-3-javen_xu@realsil.com.cn>
References: <20261201094454.1150-1-javen_xu@realsil.com.cn>
 <20261201094454.1150-3-javen_xu@realsil.com.cn>
Message-ID: <3851f40a836175a37edf704005bf7472@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Javen

On 1.12.2026 10:44, javen wrote:

> [...]

> diff --git a/drivers/net/ethernet/realtek/r8169_main.c 
> b/drivers/net/ethernet/realtek/r8169_main.c
> index f151ab681393..b289ff6c3064 100644
> --- a/drivers/net/ethernet/realtek/r8169_main.c
> +++ b/drivers/net/ethernet/realtek/r8169_main.c
> @@ -2686,9 +2686,14 @@ void r8169_apply_firmware(struct rtl8169_private 
> *tp)
> 
>  	/* TODO: release firmware if rtl_fw_write_firmware signals failure. 
> */
>  	if (tp->rtl_fw) {
> +		/* Keep phylib users (hwmon, PTP) off the bus meanwhile. */

nit: PTP doesn't exist yet at this point, maybe just drop it.

> [...]

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>

Thanks,
Nicolai
