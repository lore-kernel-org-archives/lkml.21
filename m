Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821921;
	b=OoHClLEO70ef6HjpMv6s0jywd2uFdsipSxhEWu/4db431ZCHkCkN/03w1LYmAe+GDr/E
	 +jVxgoEVyDouvxx2WA/bKMHa7zdNt9ZAO15Pcc+Bjj5pWZ2fsPHdDQLCQaVyvjCZ+wChx
	 rXs01FSosUBgn0lBiyBDwkBYQOCpdZ4jncTjvfuFVC5euhcTylU6abJQUXyRWI42uzTjM
	 wyu7imvMVn2cottdMKaY44AitRPH0twfIY3QsnFoFeInjuKqy8tBYe7QqJTpfG6D+yvnO
	 EITWWolBpePL/GyB48afHjBXevKTaqHcJXAgCDCdSxF90O4eTREjLBhIHAMxX7qf3sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=57Zu9zkZPiJHS3lV+TyFiWj51Op+0TmbcivYJa59mJY=;
	b=AUDV6+tVl4oae5F+3nbLgH1SkQ5HLP35tF5d69Cd4o9rD1pCh/xZxj34MfcRr2CrXd/M
	 4J2L/g2Tie8n9ONlysmjnzXH7ZvndLWOcynHqavyFrecj+/8n2Wkh2UBpPkqnMLbsRjBy
	 8dqrTmLAD2zPFFgfpTp1frRkt8pAyIIh32U9w4DmrFITGx59pLXpm7srPyo30fi5EfFCX
	 MOCFTjGy7kC+Gui+Soh9MfWX2amW1LnHO09F2sUu48wwf56R9HGMeDCgEfuHNCMqwNmrI
	 yaH4SvtUL485UiDTHvQdGOzsMhWbwsKUID1Y4xqzr2My/pXZKPgrINsfimqXUARAmsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=minyard.net;
	spf=pass smtp.mailfrom=minyard.net;
	dkim=pass header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=kqgMR50U;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64EC606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D64EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=minyard.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=kqgMR50U
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-70b875f6f1fso801380eaf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796821920; x=1797426720; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=57Zu9zkZPiJHS3lV+TyFiWj51Op+0TmbcivYJa59mJY=;
        b=kqgMR50UYAXrfuLr68OdH5wC+bO07p6ixAo30ZjFH6feI1EZEVKWkatIiaLvlSkD7J
         B/nHFy+CDIbk+drLbh+bNP9LSZmvPzMO26mJ33iLfBwfx5HMBwZEw7l00orsoXaXIJTJ
         LMIHT2gZFI6Vy/ARtzbUUoL8kaBDMx0INeFYwMjuoKdLfKLqOJyWse7J4RQNHpOOgbeY
         kbfM8eZu2nNIv3BfPGNu1+Y+IQr4I5F4AjtaFsqvLgYtUbSw7/saJPu5Wgevg0tI4tcb
         5fUHHHFK2KIp0LYQiSkNEa3YhD0Q9K2mR6k5Pb1A56tPxXTbI5Mj1KTfsTkX5CHnO75T
         eatA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821920; x=1797426720;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=57Zu9zkZPiJHS3lV+TyFiWj51Op+0TmbcivYJa59mJY=;
        b=I1vtno6QqlcuVoU/RHZzvKoL17zxRl9nRXN170ivhQaFJWlenXpMa77eVy1xkI/BAX
         3Xw1lvemBu+/k3Qh5r94YH7C6vW2ousO1lrWnlTcY13FL9wB5CwFSZzM9Q57NzEh5vGc
         qEUuH6zdxCOLojT+FLYHgvfKhhb0qVBabItAdV/RWQgehitz8zMXGoS8MjfBWl5EVOn6
         vFFdRVv8O0GZ0iWc3y9N8x7zXS7QZhPfB8Y2PN7APglCNAM2my2BAiMO8b9R0A/ePOx7
         kaidhf9hx1n88nXPW3u/scgWtp/1014vG2gH+VC1nv/1s/aczRQSMpKf6rJG1dTjelZd
         YgAA==
X-Forwarded-Encrypted: i=1; AL+hErE51en9oFFLoXsQN2xs8r5ShEWHk3Lnpyi5WkWintAMNANupcPu46kzhWC3agKGGBmC0I0Yur3HBkHqnak=@vger.kernel.org
X-Gm-Message-State: APuU4Z++IJX/G7ZVpIR763QU2GAKhjSUYXwuZYc/z4eZnY0LIgtq30/4
	IG3shmD6N8hKv0OK7jdKP/XS2m5Ko1hEMrAM9XoO+/9vbZxSDf1OmJalmcfno4Omx9w=
X-Gm-Gg: AZFdTZfzvQArxbfkjXdhW1577kVV2YJzW+1PKLz34d+Bqb/ne/1BmD7zYgrpyebTedl
	H0whvYefAUrpLuw4JZYBMvtpJMpJW8TDXvLYxUEbOi1Z6Ac07eAXRScov/g0FM2NOUQNJndpLVo
	79XED4NHN+XgKlILlz4Zcp1O6qzh4dv8bHdqbv4yJr6IqI4MaB++S4ql0B8ySFRHnBZ1/8s0dhr
	r46BMp0Ffkla7AOIURF+iYeP1KaIrcJjSNVDvXrszkWWKX77QQzGoCcfSfbhRh5os1aWq9hW8/M
	A7hmiJao4/u428jCQITPIYnOcpuGpH30ds6F5mifQu/PbUR7APYmEOlJE4ARbKRRl7ULhXvXTAF
	Swte3CrhJsyECAlfOsTRVJ5pG+W7iAjyIBZbQiYz+i2x8ON675EA7NUwjRdP+/AIZV76g9Yaqvm
	3wlKbuO8CHyUUIxAVFLW6lSF1T7y9MGVtJoabTiDcy/dSMNd86MKbFX3OveMeKMp6dvNefdg+is
	QWln5ru6BuQB0K32D2tw3jmCpSIjwgYORJV09ENeJprgYC77dRj3MllRAHTbyuLT6S5RWNke8XU
	8g2tLFrsjS0IC/YIeZaY1HI73FVZvJ315PJwmM3mLAaCNzlEkeINZH6+I/nh8+K5U05zcVu2ZaX
	75DKUsxEZFzqxkFUv8Sd/7D+c778OvGRLJ0omjOcMf8kRgAbhOXNnR+WBSvi7SslKX1baFg==
X-Received: by 2002:a05:6820:619:b0:71a:fb0f:8148 with SMTP id 006d021491bc7-71c29b7f39amr1977502eaf.51.1796821919696;
        Wed, 09 Dec 2026 05:11:59 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:57d3:3838:9e09:fdde])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ace1038sm2509765eaf.14.2026.12.09.05.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:11:58 -0800 (PST)
Date: Wed, 9 Dec 2026 07:11:53 -0600
From: Corey Minyard <corey@minyard.net>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Message-ID: <axlTmV9bRZ2UBqN2@mail.minyard.net>
Reply-To: corey@minyard.net
References: <cover.1796754196.git.william@wkennington.com>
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
In-Reply-To: <cover.1796754196.git.william@wkennington.com>

On Tue, Dec 08, 2026 at 06:23:59PM +0000, William A. Kennington III wrote:
> This series fixes probe, remove, and unbind handling in the BMC-side KCS
> drivers. The problems were found while making it possible to unbind the
> NPCM KCS device at runtime and have the hardware stay quiet afterwards.
> 
> Patches 1 and 2 fix the kcs_bmc core. Both device drivers request their
> shared IRQ before kcs_bmc_add_device() initializes kcs_bmc->lock, and a
> failed client add_device() leaves the device on kcs_bmc_devices with
> earlier clients still registered against memory that devres then frees.
> 
> Patch 3 fixes the Aspeed probe ordering and adds the missing unwind when
> kcs_bmc_add_device() fails, including the OBE polling timer.
> 
> Patch 4 makes the NPCM driver quiesce the whole channel (KCSnCTL, KCSnIE,
> KCSnIC, KCSnST, and a pending KCSnDI byte) before requesting the IRQ and
> on teardown, and frees the shared IRQ in remove() instead of leaving it
> to devres.
> 
> Patch 5 fixes a use-after-free in kcs_bmc_cdev_ipmi. remove_device()
> frees the client state right after misc_deregister(), which does not
> wait for open file descriptors, so a process holding /dev/ipmi-kcsN open
> across an unbind keeps operating on freed memory. The state is now
> refcounted, and file operations return -ENODEV once the device is gone.

These all look ok to me.  I'm not sure about patch 5.  But I want the
users of this code to comment before I go forward with it.

-corey

> 
> Testing: the series builds with W=1 on arm64 with both device drivers
> and both client drivers enabled, and was booted on an arm32 NPCM730G BMC
> (v7.4-rc6, base 36727e33dc6a) where KCS channel 1 shares its IRQ with
> npcm7xx-lpc-bpc. On that board we verified:
> - Normal host-to-BMC IPMI traffic over /dev/ipmi-kcs1 before and after
>   unbind/rebind.
> - Sysfs unbind of npcm-kcs-bmc clears KCS1CTL IBF/OBE IRQ enables and
>   KCS1IE (to 0x00), preserves SMIPOL with inactive output levels in
>   KCS1IC, sets KCS1ST to ERROR_STATE with SMS_ATN cleared (tested with
>   SMS_ATN set before unbind), detaches the shared IRQ handler cleanly
>   while npcm7xx-lpc-bpc remains registered, and causes zero BMC IRQ
>   activity when the host attempts KCS transfers while unbound.
> - kcs_bmc_cdev_ipmi (patch 5): -EBUSY on second open, -EINTR on a
>   signal-interrupted blocking read(), ioctls and close/reopen, unbind
>   while /dev/ipmi-kcs1 is held open (blocked read() wakes with -ENODEV,
>   blocked poll() wakes with POLLHUP|POLLERR, post-unbind read/write/ioctl
>   return -ENODEV, close() frees cleanly, rebind restores /dev/ipmi-kcs1),
>   and 20 concurrent close()/unbind + rebind race cycles (run both under
>   live host KCS traffic and while quiescent) with zero kernel warnings.
> 
> An earlier 5.15 prototype of patch 4 was also tested on an NPCM845
> board. Patch 3 (kcs_bmc_aspeed) is build-tested only, so testing on
> Aspeed hardware would be appreciated.
> 
> Not addressed here: nuvoton-common-npcm7xx.dtsi maps lpc_kcs with a
> 0x40 byte region, which puts KCS3IE at offset 0x40 one byte past the
> syscon regmap range. That predates this series and needs a separate
> devicetree fix.
> 
> William A. Kennington III (5):
>   ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
>   ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
>   ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe
>     failure
>   ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
>   ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove
> 
>  drivers/char/ipmi/kcs_bmc.c           |  14 ++-
>  drivers/char/ipmi/kcs_bmc_aspeed.c    |  43 ++++---
>  drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 157 +++++++++++++++++++++-----
>  drivers/char/ipmi/kcs_bmc_device.h    |   1 +
>  drivers/char/ipmi/kcs_bmc_npcm7xx.c   |  73 ++++++++++--
>  5 files changed, 234 insertions(+), 54 deletions(-)
> 
> 
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
