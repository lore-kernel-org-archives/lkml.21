Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440109;
	b=Qxf5x0F+9t10LkFNIVrtoEwec/Y5vPtX1uykNEmVigCR5x6A029zZ3t00l3jD03f//Dc
	 A5srhVRgIcXJkpNZ8RPznFzOMOkbX+D/guMJhFJ4+gvZ0N48KwNiQpDp2q0W1GlgGhbac
	 0zSdiYGVTIH9KVrAL4wuVrOoil6TiZ23Xh2KcWmcNlHyIPsGg7at2xbi1WDU+gILSENIS
	 6nplGP76Nqtrn5P/Klb0a72/1cRjJHnC/HMfLyocwSKKDqx+pg/dSQZ1MwF6BezXATon9
	 C+hvC5v0pjm5yLKagmp+gfLjEjR8LVnAALckBi5KxSl494UZ6+JM3JwNWJyC1DU8PAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440109;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=eMmgxy70UFbKXLQnw/xwnNezrOiJEgna2h6k1cR4DIM=;
	b=m1+dBpbJhScLucW2UDOLJy1j+HCRkTMz6PUGJh1FkLqtebB0bH6telYMMfbzKNMf9MBK
	 39ePdhev5mSZrpgaRyc7rbxXuyrvMIVg5ubfbvvzuEPADoRPuunxYa+GWgtpBGhPpacFK
	 GnmAG+2nETrH5dvVopw4lUfZDxIJSLP+pbWhuHdTCBKSVTRNgXl6hOjr/0vtMqy2tzaq2
	 YhcwAmYr9FsTn0WmSxP5bQnGsDLNVAxJ1YGj3U/R1i+xFf9HTm9IHWxIq3VuwKHsEqIMO
	 f4EXw6lWM5+bZv8OvigSXI980qFFIaXRHQrV0/ElYUYC+VnMaGOAtXHVPAoYvsiwsqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ItToS71z;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3E3606A31D;
	Wed, 16 Dec 2026 16:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B3E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ItToS71z
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 4CA834E419EC;
	Wed, 16 Dec 2026 16:55:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 12EA560887;
	Wed, 16 Dec 2026 16:55:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 83B3F103C0FF9;
	Wed, 16 Dec 2026 17:55:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797440104; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=eMmgxy70UFbKXLQnw/xwnNezrOiJEgna2h6k1cR4DIM=;
	b=ItToS71zXG2T8S1bk2D6vw9DOW9e97ukjx0OuLEVigxuSKyqX2wUDP5/BYMGpF79MVOXcQ
	l5FEUVmPJxat7tfCb5eLjRISZrL1XBy3e6geqrS5L8zFdbZ7dhVnUS0P43fMQyIhubm9QM
	tfJfUp/Z6Hu8LClnN44CCMZYn3kT/se6QtOuP4Nt62/G0cxdIzjgfdVGdRdb11i5xnHRXB
	EghvjtVRgKxE1E6a77ObfDMPcsAMmfSJkU6haWpv0l47G9uIK2AmP2lBw7Ku/ZrUjQuAW1
	GA79dddEZwhUA8sfgyAzIssKMssdc8txXqzytdsHu1k1uzcTAiDOaijAz4/dUA==
Message-ID: <26aa8763-86f9-480b-a764-2cfed94cf994@bootlin.com>
Date: Wed, 16 Dec 2026 17:55:01 +0100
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
Subject: Re: [PATCH net-next v14 14/15] net: phy: dp83867: Use
 genphy_loopback_no_speed()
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
 <20261214-s2500-mac-phy-support-v14-14-75475944266b@onsemi.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214-s2500-mac-phy-support-v14-14-75475944266b@onsemi.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/15/26 00:38, Selvamani Rajagopal via B4 Relay wrote:
> From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
> 
> Replace dp83867_loopback() with genphy_loopback_no_speed(), which
> does the same. No functional change.
> 
> Signed-off-by: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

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
>   - Moved the vendor changes into its own patch.
>   - New patch in v11.
> ---
>  drivers/net/phy/dp83867.c | 11 +----------
>  1 file changed, 1 insertion(+), 10 deletions(-)
> 
> diff --git a/drivers/net/phy/dp83867.c b/drivers/net/phy/dp83867.c
> index b4b4931c6f8c..dc00484c6c7a 100644
> --- a/drivers/net/phy/dp83867.c
> +++ b/drivers/net/phy/dp83867.c
> @@ -1057,15 +1057,6 @@ static void dp83867_link_change_notify(struct phy_device *phydev)
>  	}
>  }
>  
> -static int dp83867_loopback(struct phy_device *phydev, bool enable, int speed)
> -{
> -	if (enable && speed)
> -		return -EOPNOTSUPP;
> -
> -	return phy_modify(phydev, MII_BMCR, BMCR_LOOPBACK,
> -			  enable ? BMCR_LOOPBACK : 0);
> -}
> -
>  static int
>  dp83867_led_brightness_set(struct phy_device *phydev,
>  			   u8 index, enum led_brightness brightness)
> @@ -1291,7 +1282,7 @@ static struct phy_driver dp83867_driver[] = {
>  		.resume		= dp83867_resume,
>  
>  		.link_change_notify = dp83867_link_change_notify,
> -		.set_loopback	= dp83867_loopback,
> +		.set_loopback	= genphy_loopback_no_speed,
>  
>  		.led_brightness_set = dp83867_led_brightness_set,
>  		.led_hw_is_supported = dp83867_led_hw_is_supported,
> 

