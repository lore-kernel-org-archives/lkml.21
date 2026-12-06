Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565267;
	b=GHv/XtyE+MmxhH9+j62xQXceA7TAz3l8agDipdJhuzc6/hak5E1/fDbB0+zqUBQmaeku
	 LWAf65VSYgg90Anr8+F0JSNpf0nQtI2klZ/eV96PvHn2uHFEhoi4Q8rJHiLHQ21KK2Y76
	 caYeSgvZAzj0uIlv/Ok5bN/ja/82/c3qtD0YICI4GGBjR6xIi3gDei7klielm9idvHnel
	 wmWqoFd9qrtIq1BCgH1uhDzCLYi963rxfY624j0fnQt/9UOUyWUkfeB/hET05RzWmxP6t
	 qQ3iU0Sd3BeXW+n0HDvAqOLKVkSke/jsY2Vphn0sE6MWKluvWuFtJdcA1ospARgo1Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Gwbp6LBpTqW9ilY5HayI1atqJUgAoboYPc5Re0XXb68=;
	b=02NlySmU9VJkwYShfunWDKmHmzHhOcpS12ol4U5jafosiKCi7chOmvSwwyvfX9hocFcL
	 Kpnymm4xPo3nMVfy2CPOOygn/K9h0kIDEcWEk6ZBj9xxNnwzppHVPDVHM025GOXqjJo+k
	 ewGPe1JCdcE3Rp27SQDdfhh46+HSnn3TB5QbDXgHjVQchBgcoV5fgRK1WUA/9B3f6vn8m
	 nkXpROaSqQV3rQtQmkQiPsEeuZWTxcTu5sjW1dr08BKqa4ed57M9lC5/NOgvpr8zp51Nu
	 ktVO1QuIlckyhjiMxAjFHsVPE+qTv/Wqbyt/5KzFTOcg5LHXeRbccJ9oNB6skg/YYOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=minyard.net;
	spf=pass smtp.mailfrom=minyard.net;
	dkim=pass header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=gZEE9ho5;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CFE606A680
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CFE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=minyard.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=gZEE9ho5
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-6d290b10a35so1027178eaf.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796565266; x=1797170066; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gwbp6LBpTqW9ilY5HayI1atqJUgAoboYPc5Re0XXb68=;
        b=gZEE9ho5BiL/ElQUyv1K8XRoeF/EvssoAVg0KEhGYBqGmxsXVYqlhTfccKg0LCBzcM
         g625gpoi5ihot65RlhTjZm06lG7rwtBL8bbrWAThj8WEfrFPM9pklqidksd9dRPtkt1v
         bGIjIw/9XFh+eWXlG5W5mmYKekZT3JoUxaIex00N3a1JwiXR4ZLxxIHuA3DA2UjJcQUX
         8WNkG/g21t3GuYZ/Wd72JMS3nWZLH+RhezKhsBCXJi69htyCCvRbGOA4W6aTxqMjfRh3
         xgEuhhRG3t3o6iRiJ17zu6aVPeHbtSyTcHYg8sQHWYdJaw1hz3agjPRO9qzCQtcHsjbI
         R9LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565266; x=1797170066;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gwbp6LBpTqW9ilY5HayI1atqJUgAoboYPc5Re0XXb68=;
        b=WfklDcHnV/IySISyC0KgFPpsMMsai03K4uapgRDPsKfQQoQ7xK4nkD4CScEiWZG+wV
         HoibkaZlRouy57NkIHyj6vJzoqy0EDx5cGgOZxQKBFHcRRejVz29dRUoBuBng2UeRxbw
         NR8+uMpJhr9jWRH6Tbb6ouJHTzTmIAAp674lC5/SYCqmLU4WgDqFnboeGaJzGiKGIR44
         yXcRAk3tR0gHg/LMoVbSR4K8QTxMWc17mX/xykvoOfHqCndnVTTisW1jdHXvjlwZvb+f
         q87nhP5/HkT1PlyzL6+jHqtgiNu3LG7TATHT0XunJAzy/b49L5u1KEm+4kKTrYuX36Lp
         EEGg==
X-Forwarded-Encrypted: i=1; AL+hErFU733hsVF656+91KQslCVFqNkxzI9Dhv5Mwn+mDdceg049GRWWJsDmE/8puNPqzM0cpyC1rnbSvt9dlxE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bWgd3LXdR9KmS46xJ0UT+i4pZRntSl3wmAqnCLF8PJQRwV++/
	k86dJFiTRKiVHvy1HiOSBoNXjVvNTovPcREw83DKuka4uOMty1jfrYD71jODLlFhAjI=
X-Gm-Gg: AZFdTZeYhT0PP7i5s3UzafQOSxC0ZNroiwmyofS32lT2Eu7EiKKRW7gkS//A/mejWGS
	enKcc22kzUJSTEdUW5d9gxmy9e+eeZeOAdwpXwT8a5OZKfbUCgRYx6iCdGMSfz0qYP5gJJ0wwql
	aD6X3Qd5MgksOlIfGgQN16rJSoDmC3/G59DWjMajL1xbpfV4STAWqVR2omHprKoqq3jw/MN9mEr
	w91ukm7nNs6zgm+kId5vi2n3jHqB3nO7Pau7e2tsY41+gnFInyZ+gg4mUQ9OSRg/5L5XbtDw8kl
	HSXmig01QHT7f8qNu7y1Xtlc1MFefSAysirMIQB60wrxILpchOEp+QtTJKB4uXb+JEDZvulbnsQ
	hID1GaeTZC6NECiqQlp4Ffu2EF6vycUUPg41dGZ0D0YM0F/rLvDKLaXbLvLDUFH3RrigZSl2UJz
	r8ciWvnmLH1G0m2Be09fTzrku6gzjN2+hzQPA/FEWr4VRS9yWVIp+n71ns4H9T2WELyvFA+rU1F
	Q/BJ2mT8GPgD9fiUFnAH2RU6OT+elU3T/Q5xh0IDqNqdIMROlQ1YqloMlyF9cEoyn6fddQXdcGH
	L5DVujBwf5nDnsuA/9M/RO+HOW5i2UjG9e2EVxSwALKz4yXHe7MqcQPZyRBwfSj1zHB6sXP1eje
	ddKv5GvmB2PTjWAtmFS+VQ4hH6NMFSYz+uU/etu/zP7yTe7WG
X-Received: by 2002:a05:6820:a65d:10b0:71b:c46:3ac7 with SMTP id 006d021491bc7-71bf1abcc5cmr4210013eaf.4.1796565266399;
        Sun, 06 Dec 2026 05:54:26 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:e12b:df64:db65:69b3])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e76cbsm7749255a34.5.2026.12.06.05.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:54:24 -0800 (PST)
Date: Sun, 6 Dec 2026 07:54:17 -0600
From: Corey Minyard <corey@minyard.net>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	Asmaa Mnebhi <Asmaa@mellanox.com>
Cc: openipmi-developer@lists.sourceforge.net, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ipmi: ipmb_dev_int: initialise event handler read bytes
Message-ID: <axVpCcNOikGMRABD@mail.minyard.net>
Reply-To: corey@minyard.net
References: <20261203063440.3753378-1-ericyunlinchiang@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203063440.3753378-1-ericyunlinchiang@gmail.com>

On Thu, Dec 03, 2026 at 02:34:40PM +0800, Eric Yun Lin Chiang wrote:
> IPMB does not use i2c reads, but ipmb_slave_cb() still has to set *val
> on I2C_SLAVE_READ_REQUESTED and I2C_SLAVE_READ_PROCESSED. It leaves it
> untouched, so a master that reads from the slave address gets whatever
> the bus driver had there. On aspeed the first byte is the address byte
> that was just received and every following byte is an uninitialised
> stack variable.
> 
> Return 0xff, as ipmi_ipmb does since commit 9f235ccecd03 ("ipmi: ipmb:
> initialise event handler read bytes").

This looks correct to me.  Queued for next release.

Adding Asmaa for comment.

-corey

> 
> Fixes: 51bd6f291583 ("Add support for IPMB driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> ---
> Notes (not for the changelog):
> 
> - Testing: a KUnit case on UML with KASAN, kept out of this patch and
>   available on request, calls ipmb_slave_cb() for both read events with
>   *val preset to 0xa5: before, it stays 0xa5; after, 0xff. A write of
>   two bytes is stored the same way before and after. Built for ARM
>   (aspeed_g5_defconfig plus IPMB_DEVICE_INTERFACE) with W=1, no new
>   warnings. Not run on hardware.
> - Tool use: found, and this change and its test drafted, with the help
>   of an AI coding assistant (Claude).
> 
>  drivers/char/ipmi/ipmb_dev_int.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/char/ipmi/ipmb_dev_int.c b/drivers/char/ipmi/ipmb_dev_int.c
> index 5edc2be85..4ccc75321 100644
> --- a/drivers/char/ipmi/ipmb_dev_int.c
> +++ b/drivers/char/ipmi/ipmb_dev_int.c
> @@ -292,6 +292,12 @@ static int ipmb_slave_cb(struct i2c_client *client,
>  			ipmb_handle_request(ipmb_dev);
>  		break;
>  
> +	case I2C_SLAVE_READ_REQUESTED:
> +	case I2C_SLAVE_READ_PROCESSED:
> +		/* IPMB does not use reads, but the bus driver sends *val */
> +		*val = 0xff;
> +		break;
> +
>  	default:
>  		break;
>  	}
> -- 
> 2.53.0
> 
