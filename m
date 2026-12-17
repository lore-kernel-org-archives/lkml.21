Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525962;
	b=Ermk8e0JptRUqCABGbc5TWVi4wsNOcRjzES9MUMg6pfolUB3nM6x47RcIr+HJuRBTjnx
	 2Lny2t1p1ZGqOQ+nf1GBaA3RZZwonaZvEUsksEul8wRH1zrG54sGkfCk1toXU9RukAejp
	 ZcXxWPCx5wEyP3GgYOSa388dBOBCRtvJTivxXla6obvUJLmaKJKi27K2rAUKZTZ5GBkXd
	 Re2WUh5ZVOQzJdLbcOyJKcZelyeoUVfAIc387OzzMTfHz+/L34aFFcUblzBKROAIiuNkm
	 wHI9dSzCuN2wcY5Ove+6j7S8lMCyK9YrqXQy+vENbQqsRe5l89KJHTlD2lcqKgpOD+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=tY7lA3UzCkFOLvqDD/xjkYaL5KphG+BAs9UDEI2a4Ts=;
	b=4Pfq3jkrOP7RSn9SRUOq/hzDJiqNW482xhlfHFXMt/w+A0WTQ2/DARAxe77zPmbeWdpg
	 UM7IG0S+/zAXhXrHJRfASveZ4Xe+TdjImApCjnGoe6TW9NZNQRyiq4p2x36PTRdLK4bNi
	 tSK476wdg+eWxSUFmUDZ2JN+MSl9qQobLvr0XwwFM7Ianc7cchna3fPpc4a19V+t0hrCh
	 TOTkGQC/niQUGhYl+cBlgQwFiMkMGyYI862OSVG7gBXQRdbuSJysYvEhVoG1DI/2Bu6l9
	 /YgrOOoMRWvgiHDxUxpFdtnzFbpkDTsJ1cQv3hFtoRHhnPqzxkG8OujV+HZVt59dAlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MCjzFOLG;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D486606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D486606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MCjzFOLG
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f53e3f1f92so6605145ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797525961; x=1798130761; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tY7lA3UzCkFOLvqDD/xjkYaL5KphG+BAs9UDEI2a4Ts=;
        b=MCjzFOLGJ7hqK8X17o7+kQ3ZBCDbgpu2V64ZSHFDOuTOxs3dt7zr9uHnpLwPrVTVzD
         r24ctdIhzdb0mNiPk9L+rq7LNsz0ZxvTpFK3FYMGZNIW4r5Hs29Vu+uyywNBVn2INV9J
         HrwrVUR20ja5G/Ojj7A0SalkLmJDni+CP7xQbmKDMecvkrKOJ27olTkQ//wBARGs1wqO
         8RhIE78vonObyL+a30P34CPauCrMRdbCIpWPtdY/Y85CGPygqSKsCdnNggRSYG0nn61Q
         ItuQu6GI0tVM4RphM/f+wLqH/Pg6+d1+mZmGyKaJODtMIWoZ31DwheTnN+2udX/1gmsJ
         xqJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525961; x=1798130761;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tY7lA3UzCkFOLvqDD/xjkYaL5KphG+BAs9UDEI2a4Ts=;
        b=IbhBPH1jfHS6v0A8FwWVTJNfJFRD9zr6peFFs5VQCzkFF7EGgBl8fMr8lvxcpzniZL
         LFhjvOO9TVrVf2thDHXOvMjetv88z6C7qeQLnSleAG1RtHJB2t3cLpxoRVZInPpn+TvP
         zIWs74Lvf6F4U1LHXuvlZxW/0vgehlVw92gMB4rExdwAtcqKylxZxB2VcA2/fHqzctkX
         ogMSw/LKpHiDS8LoSm22/rRGTq+Mlq2BnfQIvJlO7l5B1iH6RrnF/7ykJbLB7YtKEoHe
         FijJsdZvwMJD0P4d/1GSrAVQ/s65yTjvE3MZuoyJ8j7ZCaxXiVYV5koxm3MNVcvT6MWr
         qjRw==
X-Forwarded-Encrypted: i=1; AL+hErFDSk1wUn70eJK3MC2XJxQPcplJHPf4H4sk0pL6s19AfqS3/Vkf5H8GatBad3K6AQz9noGy0F8S09P4Stw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0XHMBjnr2X5rlnPNWObLihrZRlPfeoFPYk2YXrebBbgRTkry1
	YZDk2Uld0ZDgESJaul9J4IhmTpIupiHDOB5Szfe7NzasY5/zfmqyXWIUfV0bspxSvho=
X-Gm-Gg: AZFdTZfmy8fn0VivZ26XXfufh+GFJJHecEBY/qWpXMNzXjhAoY65ZK9fFRKwNXJAMgF
	7jwleAc7WXxvKxEkt5l2/D5v3BVHs6WQDPzP7P6FacPKbaO6qp9SIq0Vw4KtUBlVJ+Lv1usZXDX
	X9k8YFPKxCrQJiqDNpFXYtEogPT1JjfzdTF/EGNsJWqpjr4STvSha8YLKD8HgPivfGPjEtxfiOh
	fZzhRZqBGgwH9OnqdGN1ttHP6xIHsX/PWVfaApQ/9bkK6YbKv4dh2yyijmzTBLwbZ+rej3pSEq3
	VDmufORva+D0T7cae58//bt7/WKpV/uHCJVXG6LLuuCVovP1NzCM5MInICgwRsF48/qCUY8Krd7
	dBOy85t6aDH15eQI8QEgNtL8A2nxtKxZorMgbgjB9JwAVw1nS5bGtcBPAmYmU+N+Ty2vJs0ICB/
	bgPMx7fmM0mieq89VezOczGi8PQUdm83nlHxC4GbvyRqW8oH9PXwbp314LfnX6spNLEoTp1mZiF
	jiJp/tzIdFR4bdwqtVszGD/iX/AdkR8SG+7BsomwD5e5/ArDwYdOramugPJZ+W46QyBMKpxZwbH
	wuTpvyl1Z6yFBqP/7um7zgP91pGSCZ5Dqw24XpkzGsG+Epjp
X-Received: by 2002:a17:903:1b25:b0:2f5:65e5:76f6 with SMTP id d9443c01a7336-2f565e57730mr2310925ad.43.1797525960863;
        Thu, 17 Dec 2026 08:46:00 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f56332eeedsm4487875ad.22.2026.12.17.08.46.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:46:00 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Yige Jiang <yigejiang86@gmail.com>,
	Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] soc: ti: pm33xx: Fix nvmem reference leak on every suspend
In-Reply-To: <rc-300c-20261202-vc-291-a46a1ec08f4f@gmail.com>
References: <rc-300c-20261202-vc-291-a46a1ec08f4f@gmail.com>
Date: Thu, 17 Dec 2026 08:45:59 -0800
Message-ID: <7h1p7flut4.fsf@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, 16 Dec 2026, Yige Jiang <yigejiang86@gmail.com> wrote:
> am33xx_pm_end() calls devm_nvmem_device_get() on the RTC class device
> (&omap_rtc->dev) on every suspend attempt, am33xx_pm_begin() does the
> same for suspend-to-RAM with off-mode enabled, and am33xx_pm_rtc_setup()
> does it once per probe. Each call takes a reference on the nvmem device
> and on the rtc-omap module and adds a devres entry to the RTC device,
> which pm33xx does not own, and nothing in pm33xx puts them. They are
> only dropped when the RTC device is deleted, so every system suspend,
> which root or a user allowed to suspend can repeat, adds one more set
> until rtc-omap is unbound.
>
> Use nvmem_device_get() instead and put the nvmem device after the last
> access to the scratch registers in each function. A failed lookup takes
> no reference, so the error paths are unchanged.

Reviewed-by: Kevin Hilman (TI) <khilman@baylibre.com>

Tested on top of omap/for-next (v7.4-rc1-34-g7f8780639fd8) on an AM437x
GP EVM and an AM335x ICEv2 (omap2plus_defconfig, wkup_m3 firmware
0x192).  Over five rtcwake suspend/resume cycles,
/sys/module/rtc_omap/refcnt goes up by one per suspend without this
patch, and stays put with it, on both boards.

Tested-by: Kevin Hilman (TI) <khilman@baylibre.com>

@Nishanth.  This file touches pm33xx.c which is under drivers/soc and
maintained by you, but is really about the legacy devices.  Should I
update MAINTAINERS to add this file (and wkup_m3) in this dir to be
under the OMAP2+ entry?

Kevin
