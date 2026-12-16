Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440086;
	b=c0IUkqmRlOUTmwiuX6UxbklwGkRlx9nAujh5yWWNO1gVcXblWEZf04emFMVriIFhkUtu
	 zoAUM7owaMVYbcqDskvo8oFnlyxQPOrh1Q2sl/EtYae64FivJoqM57he6Nc69HaMxL+tj
	 rxbU44XIYbhfm6lsAGJYRxdp01zI0nynGqPNZjbnIhkBoUbV8xYD6rF255Yec8d8sNPuK
	 CMPodwkse4s+8Ypl3YzHHKkHmgriAKqJp4VDaS2n6wjZd83R114cxwSdkWlVWoErqNO8x
	 /TV9uW6CX4ZBPWjTp+41lUEJDSw67vnPjpLIc04zgiGcGGPfq6eQzRO9bXG6c3kMJmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440086;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=iHiERCEFlZEsROw3LZjYrlwaj99GYcoxT5n4K3I9404=;
	b=HpiSECY25J4zaPFpJu63UKq/Br3z2OzYxOMW/nMXbuW+kTjOv8EGtIgQTsBuuPDe8dQR
	 KjnIZABe5a0Zxfw0NsnUgyCUSNrJqdn4LlTa6UWYSWtQk1H8ispelSNGPjb2NEbSpAqb7
	 MqMVfdRdaTU4hq1w5U690BE9vAs8dqc/dlYRB6GyFi3AQAWHsr3HB0Xh8B2BE9ez0br1b
	 hWevuwNOw7aHB2YAHX37TzhaAJwRaY1LW7FV15Hei/ozg0KTV660vTQxJikRKSsIhmbKN
	 DmYV2i4UWSD0tLw8WSvw+zGq3+yDxKaJdVfjP18Hw6AV4aFrImiJx5iWe+c7BI4eObQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G2pCELz1;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9841606A31D;
	Wed, 16 Dec 2026 16:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9841606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G2pCELz1
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 364BD1A1AE1;
	Wed, 16 Dec 2026 16:54:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EF21060887;
	Wed, 16 Dec 2026 16:54:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F0C04103C107F;
	Wed, 16 Dec 2026 17:54:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797440081; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=iHiERCEFlZEsROw3LZjYrlwaj99GYcoxT5n4K3I9404=;
	b=G2pCELz1pWxOKU4SQsMgnuqZBvj/DkJvNVHs3YWHFTVicUtgAd5K20ULjZoGQlUdlxw2Ch
	aSMASU7FDni9eCWvaOTXgcoGYDHiGOZghs28Km/ZADiAlXdRwAhA8DWFSPIl5PSuayN0/O
	rDkLdldtkMweGDPvI7nD6IUuQuCd3gpDUPsm1/UdkV6S4+fMOXkN2mAdshV0WyOMlSNv9/
	P2qdoPXd+XqxYUIGBenk33D3fPNAQ4FONhG4O4zOGyNvDVzAhv5oGARmBYZl/tDdd4tYA5
	Z8W60wKkwMBmLLjKhPwQmj/iDrs1dMUBEaUFqsw3pE4i//mZvDVvvNFUrTR2xA==
Message-ID: <6e5e06e4-3e5c-4563-b4e3-dfca6e74f4d3@bootlin.com>
Date: Wed, 16 Dec 2026 17:54:32 +0100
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
Subject: Re: [PATCH net-next v14 12/15] net: phy: Add helper to modify only
 the PHY loopback bit
To: Selvamani.Rajagopal@onsemi.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, Eric Dumazet <edumazet@kernel.org>,
 Piergiorgio Beruto <piergiorgio.beruto@gmail.com>,
 Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 Jerry Ray <jerry.ray@microchip.com>, Ciprian Regus <ciprian.regus@analog.com>
References: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
 <20261214-s2500-mac-phy-support-v14-12-75475944266b@onsemi.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214-s2500-mac-phy-support-v14-12-75475944266b@onsemi.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/15/26 00:38, Selvamani Rajagopal via B4 Relay wrote:
> From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
> 
> Add a generic helper function, genphy_loopback_no_speed(), to modify
> the loopback bit of the PHY only, without setting the speed. This will
> help the PHY drivers, like 10BASE-T1S or any other PHYs that want to
> handle the loopback bit only.
> 
> Signed-off-by: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Small, and usable by multiple in-tree driver,

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> 
> ---
> changes in v14
>   - No change
> changes in v13
>   - No change
> changes in v12
>   - No change
> changes in v11
>   - Made the changes to phy core into a separate patch. Previously
>     changes were in a patch that also had vendor code changes.
>   - Documentation in the comments section is made accurate.
> changes in v10
>   - No change
> changes in v9
>   - replaced "fixed_speed" with "no_speed" for the API.
>   - Improved the comments to be specific about not setting the
>     speed.
> changes in v8
>   - No code change. Changes were in two different patches.
>     Merged into one.
> changes in v7
>   - No change
> changes in v6
>   - No change
> changes in v5
>   - No change
> changes in v4
>   - Moved the onsemi implementation to a new, genphy API to
>     make it vendor agnostic.
> changes in v3
>   - Added loopback functionality for onsemi's PHY driver
>   - First patch
> ---
>  drivers/net/phy/phy_device.c | 24 ++++++++++++++++++++++++
>  include/linux/phy.h          |  2 ++
>  2 files changed, 26 insertions(+)
> 
> diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
> index 4730105b15f1..1ce1aeffd046 100644
> --- a/drivers/net/phy/phy_device.c
> +++ b/drivers/net/phy/phy_device.c
> @@ -2944,6 +2944,30 @@ int genphy_resume(struct phy_device *phydev)
>  }
>  EXPORT_SYMBOL(genphy_resume);
>  
> +/**
> + * genphy_loopback_no_speed - Enable or disable PHY loopback, speed unchanged
> + * @phydev: The phy_device struct
> + * @enable: Flag to enable or disable the PHY level loopback.
> + * @speed: Speed setting. Not supported: -EOPNOTSUPP is returned if it is
> + *         non-zero when enabling loopback. Ignored when disabling.
> + *
> + * Description: Only BMCR_LOOPBACK is modified. It fails with -EOPNOTSUPP if
> + * @speed is non-zero when enabling loopback, or with the error from the
> + * BMCR access.
> + *
> + * Returns: 0 if successful, negative error code on failure.
> + */
> +int genphy_loopback_no_speed(struct phy_device *phydev, bool enable,
> +			     int speed)
> +{
> +	if (enable && speed)
> +		return -EOPNOTSUPP;
> +
> +	return phy_modify(phydev, MII_BMCR, BMCR_LOOPBACK,
> +			  enable ? BMCR_LOOPBACK : 0);
> +}
> +EXPORT_SYMBOL(genphy_loopback_no_speed);
> +
>  int genphy_loopback(struct phy_device *phydev, bool enable, int speed)
>  {
>  	if (enable) {
> diff --git a/include/linux/phy.h b/include/linux/phy.h
> index f1b1ad1dd82f..38a60ad4f68e 100644
> --- a/include/linux/phy.h
> +++ b/include/linux/phy.h
> @@ -2318,6 +2318,8 @@ int genphy_read_status(struct phy_device *phydev);
>  int genphy_read_master_slave(struct phy_device *phydev);
>  int genphy_suspend(struct phy_device *phydev);
>  int genphy_resume(struct phy_device *phydev);
> +int genphy_loopback_no_speed(struct phy_device *phydev, bool enable,
> +			     int speed);
>  int genphy_loopback(struct phy_device *phydev, bool enable, int speed);
>  int genphy_soft_reset(struct phy_device *phydev);
>  irqreturn_t genphy_handle_interrupt_no_ack(struct phy_device *phydev);
> 

