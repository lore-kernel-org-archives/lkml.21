Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427721;
	b=SH9ERusEUpzrSIjjmcwwrnOZwWsVEnGLHwtXoaxQELKGJKwrgw9PzkpaWdaZWl/S0157
	 P991cj6SSdA6wrptAzF18aIvLt3RVKlr7IPjGkNlCwN6AMkhldhswpE5jO6Q8LUKyYozG
	 PsW36478aE3+5YblgSVmqRwnixTuEa/wwkvIkXi6GUb+YBwqEhlWR1PGMLz0V6n3ZlMiJ
	 2YCBv3l48u+Dp6dE/+qlsZCwdJEBxSZHnQjZFvRP8yDsxtiL85FVytKSOnmBgprFpJhI0
	 FFQdziZ9TV+tpSrNcM1JyK57vFCqBMyxmuIYV0gQlbrgyPXmX7WUyrhfkORGZ0iwoIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=meYhrlGz7BtySK/ZRcCMWthi+W93iUAuLU6Elc1wcZE=;
	b=fwuf2ikAAIabYlgc5byqCkDcfzDje31Btc1fN55zFke7fmY0pBxVURCbsTIxCpvxvxF/
	 UGXOSXkGiv+QWc9lsxYDMoABS+9jAdupbONy5kI6T8+LxSCr1+99GZqNSyaMIFqvdkRmF
	 QuL+w2Sx/+5AynSnS60daJKVRvggsphe4eEOjYEUBmgsxweNoqF7NtemcGsSph/wUxd1o
	 h/6jPq7WHcPrYviLg0abcwF3lnpZzas82jmyVUekUC38KOlqDEZJvIuLGBGXiLcrqjrhb
	 eAVzT8g08CFu9rqKPZMjoouEGuc94XghKlCyf8+umv4kTSgHbxO5wWvaWXbOwu9Rk3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOaJ5NN4;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682DD606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 682DD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOaJ5NN4
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2353262a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797427720; x=1798032520; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=meYhrlGz7BtySK/ZRcCMWthi+W93iUAuLU6Elc1wcZE=;
        b=KOaJ5NN4QOhtjK8VsNDTVcxjkcLgUie3QG5mXB/USbI3nhWmpNybPEvDMZWcz9UBs2
         H01V0WqBVvhIz3a8EOqfXuFvQEBkMh+KJL8H/BR72iCnRnMq9SGKziyYL3zhfQMQe1kP
         J48egnSrb5Qwkq7rc5/KamZ64SMgBsYgV5R0aN1PzZyf7oyI7xGj5DApIWzj52rcrzfG
         X3pBJwBDRKimMUnpb/zgx4nTXn6zlD3VN9CmuV5cktou7s4/sxdnV3XTCkpCwRuEoNVk
         8gSaSU7j9XBBQB3AWAFsWZsTvdCdBuGCweERAa6TxlcRdoKToJgi53utZStKz+FcEKgM
         ZiMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427720; x=1798032520;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meYhrlGz7BtySK/ZRcCMWthi+W93iUAuLU6Elc1wcZE=;
        b=w5ZmmFygkss1UrkUz2K7cmO3jjwiSMiYGPLZ3e3cP2h3VR1Pd/qs1A+H9cJLnslf7e
         0WqjU6rp9p9AqsS202AmLQ1WEJ3tL80198OYk2nx/xjTKCZbgGewWAJETniacDB8gDgv
         rKEpl/S5J/CLtVGrXGgXahRf068cKhE/7uM261GD46nSxxCTVl/FZcKB8xkceT+A2ei4
         f06eW5JLZQZeT+0iho6fre6RWGoEVvnE7EcunbM54qA9uUJGG8BlOWNZ1Qj/7qeZFCTE
         VzLgycziYXHDIam0Avy5raGQeBo19mo5SB5CO40gFxuIOEs2+jkD0Y+Zz1gDjvvSp/w7
         r2Rg==
X-Forwarded-Encrypted: i=1; AL+hErFuix9OJRXKl+Bc/E544yw92bH16Ezgy9wjWE4p4CfOTiydGhQXOuBPstipUwyIDLH177hqduXfM2vYTjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEf6x+0XMZtcpmZyzL2CoKLSrISiU5Y+W5jNGOk8ItrLTjQLtI7
	uuaHdGbMsc50soB23Qe7sNGNStbwwTukTS/lNOOw5K3x5AfIfbFE9CMS
X-Gm-Gg: AZFdTZflPx7YmBlHI2CC0n/c0FNzT1o8jLIb7n8kIsu65vGK2UM/FLf5rEe2wwgtAhM
	XuNhA9AxlNZQtdg6T0NcAurPt6Qztq6eQblJ51CUMYRR7pMZeJQSiOd1DpPZ89eQtwRQ7Gaq7rj
	QvPD2iOm0l7U+bH/RTXZrH7SZMZ3rWUjMwbBVm9wjW1qTr4ITZH35pxuZND4vnLepF8P/WOYvD8
	VZ1s/2pS+Lt46CRup3qqFqIltsaFSXRxhV7oq8Sl7FDh+3Y4JzumZGQ/n68F8UZMfpLA5c0YHhT
	hgrE5M9J1YvA7MP6YrIpSu+5GaA/bg6u6Km6Tq+YPdZfcsWnEI3Z4niMo+Islfm+7hwL6xYOsi5
	8rTJbAH5DJlBj9r1e55DEAe1qXw02tpLmgGknedZNyDro6+VBfEgcUgTlCZ+7F5aYCS84U04Q7Z
	asmOXR175yAp5QBYUziqfMjoSI07nyTuyr6HnPHlZ8xU/PNu+sqcrzLIZ9sJejB+BRUdLzjlVI2
	kal1H03oRkcj9SBuDnCfX94zjp1hICDViZE95hSqeYYjBOZgctQcNV64OAiTzDHbhHoarr/dtJt
	7KRmjsvANBVVvWmzAoVkZyV8xqTB5HGWoSk6ZYH1m+i6Um9xmskLUX1Y2Mv4XVExiUcr3hJ4GrO
	Z7+9p7TTqvy0P
X-Received: by 2002:a05:6402:274c:b0:6c6:7d64:4bfa with SMTP id 4fb4d7f45d1cf-6c93330fc15mr2064389a12.23.1797427719452;
        Wed, 16 Dec 2026 05:28:39 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm6055092f8f.59.2026.12.16.05.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:28:39 -0800 (PST)
Date: Wed, 16 Dec 2026 13:28:33 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 roman@damex.org, maxime.chevallier@bootlin.com, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com,
 devicetree@vger.kernel.org, Netdev Sashiko <netdev-bot+sashiko@kernel.org>
Subject: Re: [PATCH net-next v3 02/10] net: pse-pd: Add a voltage check to
 avoid integer overflow
Message-ID: <20261216132833.54ac9775@pumpkin>
In-Reply-To: <20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
References: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
	<20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 10:49:57 +0100
"Kory Maincent (AddSecure)" <kory.maincent@bootlin.com> wrote:

> The calculation of uA in pse_pi_get/set_current_limit() can overflow an
> int if the power is at its maximum of 99900 mW and the voltage is below
> 46.5 mV. As the PoE standard specifies the operating voltage to be
> between 44 V and 57 V, this overflow is highly theoretical. Let's still
> fix it in the code to avoid such an issue.
> 
> Reported-by: Netdev Sashiko <netdev-bot+sashiko@kernel.org>
> Link: https://lore.kernel.org/all/179686506770.3148.2838849342671972061@kernel.org/
> Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
> ---
> 
> Changes in v3:
> - New patch
> ---
>  drivers/net/pse-pd/pse_core.c | 14 ++++++++++++++
>  include/linux/pse-pd/pse.h    |  2 ++
>  2 files changed, 16 insertions(+)
> 
> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index ae31175921a07..515a0e0026cb9 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c
> @@ -785,6 +785,11 @@ static int pse_pi_get_current_limit(struct regulator_dev *rdev)
>  	}
>  	if (ret < 0)
>  		goto out;
> +	if (ret < MIN_PI_UV) {
> +		dev_err(pcdev->dev, "Voltage too low\n");
> +		ret = -ERANGE;
> +		goto out;
> +	}

There is a check for 0 a bit higher up.
Why not merge them?
And put both the read value and the limit into the error message.

If the read voltage is a measured voltage then I'd also allow values
that are 'a bit low'.
It isn't entirely helpful to say 'error' when resistive losses have
reduced the voltage to 43V.

David



>  	uV = ret;
>  
>  	tmp_64 = mW;
> @@ -822,6 +827,11 @@ static int pse_pi_set_current_limit(struct regulator_dev *rdev, int min_uA,
>  	}
>  	if (ret < 0)
>  		goto out;
> +	if (ret < MIN_PI_UV) {
> +		dev_err(pcdev->dev, "Voltage too low\n");
> +		ret = -ERANGE;
> +		goto out;
> +	}
>  
>  	tmp_64 = ret;
>  	tmp_64 *= max_uA;
> @@ -1976,6 +1986,10 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
>  			       "Error reading PSE voltage");
>  		return ret;
>  	}
> +	if (ret < MIN_PI_UV) {
> +		NL_SET_ERR_MSG(extack, "Voltage too low");
> +		return -ERANGE;
> +	}
>  	uV = ret;
>  
>  	tmp_64 = pw_limit;
> diff --git a/include/linux/pse-pd/pse.h b/include/linux/pse-pd/pse.h
> index 17738ffcd224f..c0c83b5b0873f 100644
> --- a/include/linux/pse-pd/pse.h
> +++ b/include/linux/pse-pd/pse.h
> @@ -16,6 +16,8 @@
>  #define MAX_PI_CURRENT 1920000
>  /* Maximum power in mW according to IEEE 802.3-2022 Table 145-16 */
>  #define MAX_PI_PW 99900
> +/* Minimum voltage in uV according to IEEE 802.3-2022 Table 33-11 */
> +#define MIN_PI_UV 44000000
>  
>  struct net_device;
>  struct phy_device;
> 

