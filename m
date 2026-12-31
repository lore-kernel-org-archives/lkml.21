Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676135;
	b=X2L1RyzcnTKQmstmnZvngPwlnBMhFL66p+nJlxL5nYe31d5nsu4wjz0mCD+lpw0f5GlJ
	 gnmWz6OKgTzQEwZAtvPVJN9QG61Huo0TWKazy0OYRQIH1Kpw7JyvvKCr4RSvpFWgRBd5M
	 AQ3sii4IGfP8UD0qb8+upgeT6DVnJYrE+tEcrJK8hj+QOISQ1PTCGi4SuvVPydGUFJWvm
	 44OeG2zVnYV/MYMPB4eUqeA1BhUrk+YTLKQeJghmLQb7/hJtdBwip8wv0akJdFRd7Z7G/
	 oxmi/WglKQTWBBRO7ExkGcBSe+oC55UB1oViiswoWnO+eV/73x79nSDctUnYSAJTrwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qrseN4fJXt/Rk20o2E8tn3f1KjDuiCOBacPBAEVcXDQ=;
	b=FDQ98Kd/pQ+nu5MhXfZFGXFilW5nZIipItf1QLVz6km3fQbBkDwPVZTa/fFgYkWlTT7s
	 84ajGm8AjOGCPf0MR2zH91CbIBw0irtwH3V0BaX6nWOlC1FowrNhUYMqcEOyF3LkPCg2Q
	 G4SGs5c9/JEKR7WlnghF8+WDgkpgcs2f90hmgZIIEY4ye81D40mWfvdrM/PoBsR8EDBRf
	 avbN8R4yLR7BGpzNsFN4qDJzEr8K2ihX3JuxHP3MEMUgeE20AYSy+1aHuXJ9hX3VdRJfB
	 S/GejS+GF+eMGXqoRY/7p6DUI47aIMroGjgp0t1sOyhmYqPlUhHmxYWyMrscMHWBM0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOvTu9ol;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2255C606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2255C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOvTu9ol
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d1f92f073so4330383eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798676134; x=1799280934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qrseN4fJXt/Rk20o2E8tn3f1KjDuiCOBacPBAEVcXDQ=;
        b=JOvTu9olvNSORbByywgsGXKrC8H2vVxBaDtKYuwHk3HswMDi0kSJ5D6t2m7NfX8PyW
         I/qbtzKvMrCPCAOYvEtiQ6mTHsb2qivMfG6MBRsu6t/XI9wsXTohzoHUTPTbeaV+QrZN
         +tMbSCsOioOiJ4bG1FhojXQ8JXX31xlemXJYUMSZL8X+sB3KlUQ3OmzsV09fpTgx0qXA
         FbWN0CCUXfi6UKhRt/gd3eEjOchyfFJHAf1RjOlI8U+lIoAw7SJ1yzXqBUGBn8qktWUn
         5YW95nuFmX5k1BPURqzePsEOnGMf1p5tqwTJ7t0IKnPzCFXWBrftjgBLt1vqyN+7n2JZ
         NvoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798676134; x=1799280934;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qrseN4fJXt/Rk20o2E8tn3f1KjDuiCOBacPBAEVcXDQ=;
        b=P7Y3syujn4Sn71cb7K5YT/gWduX9kgbX0SD01TFvGtUni+vLnESsQrvERwhp3WWvQK
         gcR1TXcPyIli3ADkaNDsAa7DDPPVwvDATal3B5aqZSOGUfi0Q8ckIUbUoJrus7nddiI5
         zVye8OwoPkyxQcwoxtVX2mCio2Vg6wqpvzSDnbQnkJWpIl5Poe6usuUOyX0TRtekREfg
         f+Xuj/AQEK+/PTMc+6hQrzBDEHhq0ZjDkgC9vbQstdfyR+4l7vo+LVR2uMhenW56IBiP
         EeWZi3qUNYHhJNqnfnnUH+JxzWr9hpBsNBJQ0O1nICOyVqYTSRjHS28D/IbBgO60t/HI
         LECw==
X-Forwarded-Encrypted: i=1; AL+hErHb/OF4zs1Ghq3Qlqv/wTCvC9xxPs7urMElYzYYUfs+O2rPEEhwtigz43l3InQDsW8TMfeT/xcuyNiv3FA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEunJ7N/tilg70H0PKRq494tD3yM3QZiYMj/AQCwwHezV1MmWVF
	nBpj3qFLwOkB49IVcv9m1ZT0fhWZiIg7luEKpQQaf7TELu90almm0ti3
X-Gm-Gg: AZFdTZcMzgaYE6Uz5vCBwnwP6cmIbKv7Ugul6PK893e4Kf86ISWFqZCyxIs3q1qoUz/
	Wykk014BQkS0bdmNQX32/DB1AtFEuz4oUtLlqy+RsKG0BlYIgVCQtsTZ4lAzvB96pTPc7473l/5
	v+dKwieJRruiOgbKFGcvTwvjj+f8MXgL5XgfzTqg0bRwIO9gtSZAR0WqVaf63tB0IbzpbPXZ7TS
	jGrUJrT3euB1xQQfx7K2O0JI3v6WmB3Mr52xonY205dZpuScVsFc0pPPva1B6wth2E9xBc01r18
	jrPcoYhhLE2wnB5aeYS1MGe/8SEz7PT6wRWYn85WDGjlba9ZhAovcOFfjP8RXS+tb1YQ5xApMe4
	fMhpUecf5YBHr56Y5yftJho8rJdZzgGKG31vuicHztASZ5H6usGnNGEOaobykdaspXCGy8cEK/q
	TmMKJGfT+BQ+IkssQ7SEGLHL0U2L0owu24CX3MbOT97cCpdeDB2E6E+TkH17Ov8Ur6bDoBeRRzt
	I/0uxISOzVFTJMW/p6+fHFeSfA161G49U+eAdFjfHPPt1e6iPdNQto3X6dBTTvkOswe/iFIhcft
	HWtX8Vz7o7vkxzGOVnumI3RTH/QTIz55rn2XRCPqI480Udp66f5cywXt7k0UaO9BNrQ29/cUYeM
	Ub+LwV0nuznHuGJ0hvSkiYg==
X-Received: by 2002:a05:7300:d709:b0:38a:ca28:64b6 with SMTP id 5a478bee46e88-38b279310f1mr43095725eec.9.1798676134160;
        Wed, 30 Dec 2026 16:15:34 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm91280342eec.15.2026.12.30.16.15.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 16:15:33 -0800 (PST)
Message-ID: <a55e9a69-7938-4dcb-b1a6-e864f88cddbb@gmail.com>
Date: Wed, 30 Dec 2026 16:15:32 -0800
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
Subject: Re: [PATCH net v8 06/12] net: au1000: restore receive filtering
 before enabling RX
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261222174133.2885567-7-f.fainelli@gmail.com>
 <179818811512.179043.15173953077303562078@kernel.org>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179818811512.179043.15173953077303562078@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/25/2026 12:41 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] In drivers/net/ethernet/amd/au1000_eth.c this patch moves the RX-
>    filter logic out of the ndo_set_rx_mode callback…
> 
> --
> 
> net: au1000: restore receive filtering before enabling RX
> 
> The patch moves the RX filter programming out of au1000_multicast_list()
> and into a new helper, au1000_rx_mode(). au1000_init() now calls that
> helper before the control write that enables RX, so promiscuous and
> multicast settings survive a watchdog reset. au1000_init() takes the
> address-list lock before aup->lock, and au1000_multicast_list() now
> holds aup->lock while it updates the control register.
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> index 60631f0dce183..ea2766343d518 100644
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
> 
> [ ... ]
> 
>> @@ -738,11 +741,14 @@ static int au1000_init(struct net_device *dev)
>>   		control |= MAC_FULL_DUPLEX;
>>   	}
>>   
>> +	control = au1000_rx_mode(dev, control);
>> +
> 
> [Severity: Low]
> This isn't a bug, but calling the shared helper from au1000_init() also
> brings in the unconditional KERN_INFO message that au1000_rx_mode()
> inherited from au1000_multicast_list():
> 
> drivers/net/ethernet/amd/au1000_eth.c:au1000_rx_mode() {
>      ...
> 	} else if ((dev->flags & IFF_ALLMULTI)  ||
> 			   netdev_mc_count(dev) > MULTICAST_FILTER_LIMIT) {
> 		reg |= MAC_PASS_ALL_MULTI;
> 		reg &= ~MAC_PROMISCUOUS;
> 		netdev_info(dev, "Pass all multicast\n");
>      ...
> }
> 
> When IFF_ALLMULTI is set, or the multicast list is longer than
> MULTICAST_FILTER_LIMIT, the message now appears on every TX watchdog
> reset:
> 
> au1000_tx_timeout()->au1000_init()->au1000_rx_mode()
> 
> On every open it appears twice. It is printed once from
> au1000_open()->au1000_init()->au1000_rx_mode(). It is printed again
> when __dev_open() calls dev_set_rx_mode() right after ndo_open:
> 
> dev_set_rx_mode()->au1000_multicast_list()->au1000_rx_mode()
> 
> Before this patch, only the ndo_set_rx_mode path printed it. The commit
> message does not mention this change. It is also still present at the end
> of the series: au1000_init() still calls au1000_rx_mode(), and the
> netdev_info() is still in the helper.
> 
> Would it make sense to move the netdev_info() back into
> au1000_multicast_list(), or turn it into a netif_dbg()?

Yes I suppose it would be adequate to make that a netif_dbg() print instead.
-- 
Florian

