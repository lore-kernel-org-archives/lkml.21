Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254100;
	b=Mq6WXG28r74wC9sCtP111bVu2WgfJ8h++X/xRE9tBR937DNCo95OFI2dZiiKYP/KpEox
	 /SHmHRbZNRiqGz5BGgWQHF1XsKjZqU7ZdZzNKI2aurwdVoitu9IE3LFMHe2jXgvGfJnzJ
	 6/AdWAJhWEIvFDBQh0ni4GxSF2ZSYNDAhOAjlxdUn6fod5Y2xmNrt0R0aYK0Yvw8J8Ktw
	 x7+J9DTpbYqIvPpUNw6Vis1F8BxmOwPL1ne2by6M6uJqaEQZVKldX0AGbHGcWTAF0ZwK3
	 Z5qPyGSlY0JTKSmf5y0HY4wD/0T/R7eQkQg/R8xqgBRqXgaPByyQH173PNV36MKgbEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=BEEoVK8KCFO/2vBVRsqD86ivveCDSEkQIAQOF5R5GCE=;
	b=WqLwXAaGxjJwQ+lysupJzqpdd+L1Qr2hCtup6oyBV3MFJ01PWizOh6kcniVwHnAwLv8k
	 ZqyPDrJaqhlj2L9XTZlFZ7ezUCKAYv1h3NpUH9KRhjEg0Eo7v21CwsaJ1gcqx999EkwaI
	 p4avRAk9+iwnSopoZkY71UrkgJVKRDfI+t252ad2IUQX7sH5mWHWH81JIvId2cU/j/sAw
	 og/vKCs3ZtEsdpwXpBtEjdQmtaNz0IibP0e639mrDXBs5KXbjY9/wV6wyR9Y9/AwikjGH
	 4X+a7c3sZ9yaZUVNk2ZfySFDvkYu1NeD4730dDYNn8pn9oK7xD7Ar3e4mPRG8vuI3tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iMUVuXWO;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6C6606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE6C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iMUVuXWO
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso5052930a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796254099; x=1796858899; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEEoVK8KCFO/2vBVRsqD86ivveCDSEkQIAQOF5R5GCE=;
        b=iMUVuXWOkkqDNXLeFybAtM0Q93Yu6QPXgmDOOTRbWsO5NjmlALg1yj7EKDIGdhq8mz
         dN0aA+9RiWvxHuyCXwIDtoe4CviTtkoSoqRBgSky/hXmwMfIAtApelOGsMsj2GRutbPH
         47DQkITg6mZMnsHdtHY32xVHBZx9ZRV/xznZhEPGePsf2WHbGIoXxcvgt1an5OPdMfte
         NMtzYRPbiN8GP1XmeQ2/9eGzUtTvwOo1FhT1FRAkrAl7FukApLWLfLHMU5Is2V4I4aFF
         YNUpm5V19rJALA15XDdBnmBQ6JfnIyn6yR0096+/gBs3/46nFzQ5V2ECkz0fCOgo/Apq
         +Yvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254099; x=1796858899;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BEEoVK8KCFO/2vBVRsqD86ivveCDSEkQIAQOF5R5GCE=;
        b=qVLWURaszUXOZ51JpDxZhci6c+wOdZNdp48ksyphhbOgfkPFStHxQUNU1y+k6BuOCe
         j8lUK54x/BiyxpV6aXL8ui2d2+kl6+sdieb24czPV3mBhStzTE+mm0sdh77h8Au+fR8g
         mEONbNsJghkWCoCbCtapvMsHp8fqTyuWKkIMRDjah7HGnrE8CIAa9vQCxkHdm4ukZTCS
         XB1U331C1/euiMRHxttHk/DMiZTiBBX8pzTDNyMmWM4ldXYXaZkw9ykF45LdQgw6zzDt
         hURi9YHcE8I0xinA399DB7RyQxzcyR7VDVLCIs+N7RI0Bv+T4HfgTn6hvAxh5pxaAL8R
         MqFw==
X-Forwarded-Encrypted: i=1; AL+hErF51oKorRZLqMh9PKm5QvgfkQsRk+o/SAGZq15djmfFRyqihs2TcceKz7NBkUunsm38Ns8JOBpcPcndzw4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BtSga09Mg/4PpysX/0dgR2+Fx+Kffp/ri9bBumpurQKSBWacl
	HKK+edKWzEQPwukOXGwwrIGj/iwsN1j+wuXBR0SbfbJD074ogKfhxVdFEQltgNU+9hs=
X-Gm-Gg: AZFdTZcwn3HGq9Ir45kXNJJqFCK1AXuWyVEchTYYIYmRcyBuC8AF/ILRwyEwG9oAaAa
	tJEKahCkflzPPm7BF+SYa09LDwIDXeYYJL6Yz2Zio3jzm7lrqV0Kh3DElEkuRUu4WsvqVEL+fK2
	FwK6AXeQaDOUx5f88817lOMHHShq6piIRnoby+E9NnmlG2tQeDUYxcUHmTaWU+R/LrZ6b204oQ2
	G4pbOlheJs9xhB/txVExYfOoNgFlpFut/d8GwFolxQGxWurPAqWBobwL21bniItx2OGbLQ2nuzF
	GvHpL5HSorVgS7spYOWs72dNwHeipO7UpZxeLPEBlegcNDeirecYt5kGa0yczI/Vsyo/Hr651AK
	DQxE5Vd7+jV6MN90sHMhAh+mL/dij6JObGNFf0GuTAX+UDDosJNnyn8IyZ+2beUne+wKwiEWlIt
	A/XVym4KcRfia2VK12nhTSUN7X+0/FQ0s30HIIBYKSkv7wNek3TyVivmfCnvVEbeCJIHIPzboTP
	rB6PiXVxRJLQptQm4NUbwsvbpoV7ctJi5lwBdaG1OznUu/unE9Aou7vP1R4a/eFx8gR30FivZVU
	PQ5b8N15Mix3AN4LYnXoWnVZfQ==
X-Received: by 2002:a17:90b:3912:b0:3aa:6b5d:9fe4 with SMTP id 98e67ed59e1d1-3b41c8e171emr40851814a91.12.1796254098895;
        Wed, 02 Dec 2026 15:28:18 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c784eab9sm1298145a91.7.2026.12.02.15.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:28:17 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Andreas Kemnade <andreas@kemnade.info>, Aaro Koskinen
 <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, Tony Lindgren
 <tony@atomide.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andi Shyti
 <andi.shyti@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, Paul Walmsley
 <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>
Cc: Sicelo <absicsz@gmail.com>, linux-omap@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Andreas Kemnade
 <andreas@kemnade.info>
Subject: Re: [PATCH v2 2/3] ARM: dts: ti/omap: describe omap3 i2c via ti-sysc
In-Reply-To: <20261110-i2c-sysc-v2-2-490cda69e350@kemnade.info>
References: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
 <20261110-i2c-sysc-v2-2-490cda69e350@kemnade.info>
Date: Wed, 02 Dec 2026 15:28:17 -0800
Message-ID: <7hbj73ntym.fsf@baylibre.com>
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

Andreas Kemnade <andreas@kemnade.info> writes:

> ti,hwmods is deprecated, and the power management there is working a bit
> different than the one in the ti-sysc way. So if something is changed
> with pm incfluence, it has to be tested on both. To reduce that maintenance
> work, convert to ti-sysc. Also fixes an actual crash with OMAP3 and
> suspend.  That was caused by a commit enabling i2c access in later phases
> of suspend until the noirq phase. But that causes some state expectation
> mismatch between omap_device.c code and the i2c code leading to the
> following:
>
> Unhandled fault: external abort on non-linefetch (0x1028) at 0xfa060004
> [...]
> PC is at omap_i2c_runtime_suspend+0x1c/0xd8
> [...]
> Call trace:
> omap_i2c_runtime_suspend from _od_suspend_noirq+0x44/0xe0
> _od_suspend_noirq from dpm_run_callback+0x4c/0x1f0
> dpm_run_callback from device_suspend_noirq+0x208/0x594
> device_suspend_noirq from dpm_suspend_noirq+0x1c8/0x3a4
> dpm_suspend_noirq from suspend_devices_and_enter+0x10c/0x840
> suspend_devices_and_enter from pm_suspend+0x25c/0x3fc
> pm_suspend from state_store+0x114/0x130
>
> Fixes: 7da7fd7e66ac9 ("i2c: omap: wakeup the controller during suspend() callback")
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>

I've queued this for v7.6 (after the driver change is merged), but I've
dropped the Fixes: tag locally.  If I keep fixes, it might get
auto-backported to stable, but the driver is not tagged so would not get
backported.

Kevin
