Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284537;
	b=ScwP4pXZjmGTK1tdkhSKDDRylTNJTiLHG1IqS0F21esLUYCGldnGAzGRIYkNvun3Y88C
	 LeqLzm79CiAlPR2ZSS+WTHZqkC6XbQYksfxq1YvVr5UAKrOrlBvRNynafe34pd25paGsg
	 BnZbbquhgUZFE/ufHCXVc10bUe3KoJKUYCtqhqSrt7tsgycwJzLIBgKkqFQfSw9HHf7QG
	 HvTAJBMS10zvU56HtOdE2zOkTz2k7Ii5DlzG7grbpBChAJXEsxIvN7YVV+BJGhPwa5SmD
	 tsHbuwBsuld0HLHaGbfIAdL3EtNqg3uYHFnzNx673k+S9MVaLWO48szCubMW0Gz+9xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3n6fXvfAPoq/vloiSCMhqvpCPOKMFO/J58sg8o9bNCg=;
	b=ju1wX+3ZgNz0KEmCV0w1YPPwlZZv0HkasVE6lnTlyRdzCemeu7F+613AAqj8y7VZ/ZSU
	 g+3gyFFKGabzPreVg0ggRRWv5dkGH8SCN81YgFgPT64soq+DbRlEiDDvPstB35TnCPXBZ
	 KNEm5USaJtvt2KfQUvzpRneJ2ikEWNgp7/DFZYXarjv0rW6Wz4pmg1CVZMSNWTbvnzJ3c
	 FTQREtbHRSy2l3ohJOAh8lV+O9kjTTdYbYYECsjkKDw6zYJQK++mIPN0F6O48qUP6udT2
	 736ETYQjHNlaYxrPu1kWynFMUHVOPR1h5vy+6V9Jqt8hWegqi/bfV4Lu3axlUDflEbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eh968rDS;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C22606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eh968rDS
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6d6133ee1c4so2229445a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284536; x=1798889336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3n6fXvfAPoq/vloiSCMhqvpCPOKMFO/J58sg8o9bNCg=;
        b=Eh968rDSpBK2gJMb2KxvRtLdL+x1yj28XsnWc/rgGvy0VJIESoBZHyu2OXEXbWXHOL
         ben2kE0PKbuAdvrG9rfg2gUOZPDbeDT7EG68tSDx3JxSyizXKC6IWHlcvb0oA77/LPVp
         LtQNOZiS4WlVawpgcNbAvWzQEGO2Bg2XnvD6Bm5A7YNb2VVboEtL2hPB17udnX9oQQFO
         x8G3TJQqQduIjpda3GBtUAK7v+UbTG1pwd3hY4fnXuKyHgkfujA3YcAMFlRBwhK62EYD
         PU5iIaQRpXWNWPWchvdpOyW152YZIgVxZGRqIsNHfZbE07XnnKIB/+UPlrJEEzCAMLHY
         HVAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284536; x=1798889336;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3n6fXvfAPoq/vloiSCMhqvpCPOKMFO/J58sg8o9bNCg=;
        b=0gYyA6VX0AQ7djZv+KiqtzSqWq4lNmDkWE3nvirIO4bgKWKhjkJ2oUquHWhzhBhadv
         AAodgcEK/lsSYqwgZrQjBCdrxxAexI7NLkPHC+BuY3rZTGeZMfd9NMGcPvUrnS1F0/qF
         t+N3iY6j1yQ3uCBvh+4TwRV+z5JKimyr9s/d15f+ps2EPO0Mr1UldL4EqWTnVJ5k2OKU
         2FXmlNd1FqhgeVsPfIaawhb6YC+bzcOhwN2nMZe0ZsBb06sxzp9Z3q7Ord67UVWDZqkD
         rWMxxLm3bSZ9rpKTB/oYfeY6E7fdPkvHoSO382Nz42O3TekxjFE8znKRh1FUxUFW1bpP
         uVKQ==
X-Gm-Message-State: AB4q+uHEFc/Pfga816B61Zl2hvZFiAsuXMW68f6VLw5RmB0qFq3kzwCZ
	Zxr7UETHE8D19TI3lBv7tBXd+65TTmNbKXnHgHiH8BmjcP3oNF9df9pO
X-Gm-Gg: AZFdTZc/8x2feHczyyBhMvwLehRy75AgsBlKfarJgXe/vyCt3zlEJ8nyVPQlGTif2yi
	86aZiIQl3vNtuSynbUwa8KNd/qyLgpPBxa38HZ9lM0RdGZzp3yQFC9AGzcNQbxeYSXwT6OUE2MD
	8vOq+ap7a67WZ8dyU+d7SS+0dtl5XIqd68aMk5k/ijRJZxtrK23NqoGrYWvP9PoxTQb3YEbHPFY
	iZ5Gqziilk7dHeKpkMYIO2CI3/oKFysWNHBzle9Y8NgzztcTApkOmII6fMQH1YFgxfNiegC1SUI
	Luphwz3xWveyNDr6SYoCWdwACnqCozOC1C90XsyQ90cEQF7YuBp0TQYcklBbjOdjSzCrbe2/8T9
	DIjdPtXLPe0+zjGHjtfoySo/PRMbFYt9G1dch2TAGCZ7YKGP2WZzDxw0nOonwrbL8MT+1fOZlie
	zBcTixavfzcYjf8GCdxBP/RP5/5Vp7Y3muZB8Hc4dsScuFk3ew/auWWCNOE3DrC6h2b1GDVmx3d
	/cCKXD02ABEr4ihqGMSnhr77zb+ehD9UhoO0jHKO0rObzRg6AjkPiwhCsm+0oQrifoNxqGK2Gho
	kAZnO+UtLxxeyFlO2tJ6UCCxcXqYSgYyLhc8go8fEy5/Q6xlMrp9Ie0=
X-Received: by 2002:a05:6402:2809:b0:6b4:329:109c with SMTP id 4fb4d7f45d1cf-6d2fcc61715mr7549540a12.4.1798284535482;
        Sat, 26 Dec 2026 03:28:55 -0800 (PST)
Received: from [10.165.118.96] ([152.233.51.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm5055361a12.32.2026.12.26.03.28.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 03:28:53 -0800 (PST)
Message-ID: <ac0bec20-42e1-4625-b990-9084dd85905b@gmail.com>
Date: Sat, 26 Dec 2026 14:28:46 +0300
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
Subject: Re: [PATCH v4 09/10] can: ems_usb: Prevent double-free of RX DMA
 buffers in unlink_all_urbs()
To: Lee Jones <lee@kernel.org>, Marc Kleine-Budde <mkl@pengutronix.de>,
 Vincent Mailhol <mailhol@kernel.org>, Pengpeng Hou <pengpeng@iscas.ac.cn>,
 Sebastian Haas <haas@ems-wuensche.com>, linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261223143500.2034586-1-lee@kernel.org>
 <20261223143500.2034586-10-lee@kernel.org>
Content-Language: en-US
From: Pavel Skripkin <paskripkin@gmail.com>
In-Reply-To: <20261223143500.2034586-10-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Lee,

Lee Jones <lee@kernel.org> says:
[snip]
> diff --git a/drivers/net/can/usb/ems_usb.c b/drivers/net/can/usb/ems_usb.c
> index 2d31f0b86859..cd68d7e8e785 100644
> --- a/drivers/net/can/usb/ems_usb.c
> +++ b/drivers/net/can/usb/ems_usb.c
> @@ -752,9 +752,13 @@ static void unlink_all_urbs(struct ems_usb *dev)
>   
>   	usb_kill_anchored_urbs(&dev->rx_submitted);
>   
> -	for (i = 0; i < MAX_RX_URBS; ++i)
> -		usb_free_coherent(dev->udev, RX_BUFFER_SIZE,
> -				  dev->rxbuf[i], dev->rxbuf_dma[i]);
> +	for (i = 0; i < MAX_RX_URBS; ++i) {
> +		if (dev->rxbuf[i]) {
> +			usb_free_coherent(dev->udev, RX_BUFFER_SIZE,
> +					  dev->rxbuf[i], dev->rxbuf_dma[i]);
> +			dev->rxbuf[i] = NULL;
> +		}
> +	}
>   

There was a similar patch [1] and as I said earlier that just papers out 
problem. Seems like calling unlink_all_urbs() on close() is just wrong, 
since urbs are not reallocated on open().

I don't have that device nor I have understanding of why unlinking is 
there, so I am not sure.

Yep, that patch is not making things worse, but in general open->close 
sequence in ems is just broken

>   	usb_kill_anchored_urbs(&dev->tx_submitted);
>   	atomic_set(&dev->active_tx_urbs, 0);

[1] https://lore.kernel.org/all/20261119085329.539894-1-alex@becholey.ch/


With regards,
Pavel Skripkin
