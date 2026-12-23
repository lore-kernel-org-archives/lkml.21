Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.252.110.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041979;
	b=avKIf6NQHrRaV1pg3fcSFvpvidnSY8iiI03xKWXsxxHCz3c8pBli9kPT+Vjrx+vWf9fq
	 srI2t9nb/m0FRgqyE+VG7hPtIw9qj+wBfZfUOZ8V872pLBwGRLxErSC7k88UmgTlBfcHF
	 9ev2NuC/rqFWwHNbuJCrD8pY7me129CYIAOBzAjnyGmF/iHWVQKnoO3ppJEU+EgKpTWEH
	 IGgRxfx9sq6GmneSLIN85P4SHCeLi99cTXgmNOBw7r2Lr0PBTEzo1HIjKscTJFHITVGe1
	 hdYqUw/t9eLoUAs9dUlfd3K0FMNQeq2bHQoS9rjNcXTQm05whAoP+vbFwKjcIKy623Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041979;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SLVTCfpkxe+axE3hHcnYcXTKZcDI9qoV9iJHjuhrfww=;
	b=5YB3efJ5o9r5id53/QX7DZOgvxUPnENqPKP1DXTG0OkdR0608cLvyt1lSMYtS8F+MsEC
	 gk8EdUROznjIASQDmjnHUmA9enAiDT22AcxoTopG/CftKpmz/UrhvH6qDn83aBIuRQhet
	 +zvWMNUo5dnmOQXyusE/+a9PqJtn7lJ3EjUHzfaH28MIqMH7NbWdLn5NvYpDmiFkk90PX
	 QaBnOUQMeoUaLchvINZtP2J/l8OkVRmlx3kpFAxSSyPzKPlBxUDAlchL8PpBnWgxrMeC7
	 NG6ELSPLy11BbZMwaEXUmW0z8O/jjiDP9YhV2tJElIy/a8vMY5rGv/X/U6Z/SHMVJ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skyboo.net;
	spf=fail smtp.mailfrom=skyboo.net;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=UcPmfSt3;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=q3yvOWak;
	arc=none smtp.remote-ip=5.252.110.31
Received: from mail.skyboo.net (mail.skyboo.net [5.252.110.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43B1606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B43B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=skyboo.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=skyboo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=UcPmfSt3;
	dkim=pass (2048-bit key) header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=q3yvOWak
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798041968; bh=SLVTCfpkxe+axE3hHcnYcXT
	KZcDI9qoV9iJHjuhrfww=; b=UcPmfSt3V8hU9zpwrmP+sM6Ixce4YmwtJ9ZelFEbrCREQj+x10
	GK0saCzNxEtYuDDq/WPyngbkH0LYR/KLKMCA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798041968; bh=SLVTCfpkxe+axE3hHcnYcXT
	KZcDI9qoV9iJHjuhrfww=; b=q3yvOWakLrzv2ja4E2tosjGAQaB19Gpiw+PS6+lkbvVob7PlC6
	PzbMt14yp8uzPRDUiO4/8NvZWd80LQiaAr6uYxgNZsOldEa0Yb0WLJ5Rhzxq1fVSk1/ho1BI777
	aYefnpwjGxosVqOGhIzpjF+ZgygricpxODveR4xb48eMCFsThm+MVqfJ0hn1VZk895VMTkXr+DQ
	blUUUaFrYFNTMhTyKHss15lpAsgnhEVlyLKPsKb0oOWemO5hp+/4mpLuUnvaDIbMv2Wy/bmaivU
	qhY4Vyl5lP2gkuO1Jwf03cjcCCZ/toBBdrr2z6/rK2iXedWtu5o0PEc2NGSB5qkXbSg==;
From: =?UTF-8?q?Mariusz=20Bia=C5=82o=C5=84czyk?= <manio@skyboo.net>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-kernel@vger.kernel.org,
	Josef Bacik <josef@bacik.io>,
	Akira Shimahara <akira215corp@gmail.com>
Subject: Re: [PATCH 1/3] w1: w1_therm: release the bus while an externally powered sensor converts
Date: Wed, 23 Dec 2026 17:06:06 +0100
Message-ID: <20261223160608.584847-1-manio@skyboo.net>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2e594048-0648-4bbd-b50d-23142d66657c@gmx.net>
References: <20261223113848.371527-1-manio@skyboo.net> <20261223113848.371527-2-manio@skyboo.net> <2e594048-0648-4bbd-b50d-23142d66657c@gmx.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 23, 2026 at 14:34, Stefan Wahren <wahrenst@gmx.net> wrote:
> So this particular patch wasn't tested on a real DS2482?

Right, not this one on a current kernel. What I could, I tested on real
hardware; for this patch I did my best to reproduce the problem and to
test the fix in a VM with an emulated DS2482-800, before and after the
patch. Is that a problem?

What I can add from real hardware: my system runs 5.10.88, which doesn't
have dca5480ab7b7 yet. Its convert_t() already releases the bus during
the conversion when the strong pullup is off, which is exactly the
behaviour this patch restores for externally powered sensors. There, on
the DS2482-800 with 16 externally powered DS18B20 next to 31 DS2413, the
bus mutex is held for 20-50 ms per conversion instead of the whole
conversion.

> The Raspberry Pi 5 has Mainline support, what prevents you from testing
> with a recent kernel?
> Is it the missing device tree part?

It's not a Pi 5, but the Raspberry Pi Model B Rev 2 mentioned in the
cover letter. Mainline supports it too, and the device tree isn't the
problem: I instantiate the DS2482 from userspace through new_device.

The problem is that this Pi is my production home automation system and
the only one with the DS2482 attached. It's a custom system booted over
NFS root, not built with any distribution or build tool (not even
buildroot), so moving it to a new kernel isn't a single command, and I
don't want to break a live system. I'll test on the real hardware once
I get the system to a recent kernel, but I can't promise when.

> don't get me wrong, but to put it a bit naively, the fix just improve
> the timing?

Not only. Since commit 377195c438fc ("W1: w1_therm: release the bus
during conversion on externally powered devices") from 2011 the driver
released the bus while an externally powered sensor converts. Your
commit dca5480ab7b7 fixed the parasite case without the strong pullup,
but it made the lock depend on the strong pullup only. Since v6.5 an
externally powered sensor holds the bus for the whole conversion, too.
I think that was a side effect, the changelog only talks about the
parasite case.

What it means on a bus with other slaves, all of them on one channel of
an emulated DS2482-800, mainline with and without the patch:

 - nothing else can use the bus for 750 ms per conversion. The longest
   read of a DS2413 while a DS18B20 was read over and over is 843 ms
   without the patch and 52 ms with it. A DS2413 doesn't latch its
   inputs, so a switch which is pressed for less than that is missed. I
   have 31 DS2413 and 16 DS18B20 on one DS2482-800, still on 5.10, and a
   current kernel would hit me exactly there.

 - the sensors of a bus can't convert at the same time any more: reading
   3 DS18B20 in parallel takes 2.60 s without the patch and 1.04 s with
   it.

The patch doesn't touch the case you fixed: a sensor in parasite power
mode, or with an unknown power mode, still holds the bus when the strong
pullup is off. I tested a parasite powered DS18B20 with strong_pullup=0
next to other slaves, and no conversion was disturbed.

I'll explain this in the changelog of v2.

About your case: the "Before" code in your regression report, from 4.9,
releases the bus for an externally powered sensor too, and you couldn't
reproduce the 85 degrees with 4.9. So I assume the sensors on the
Tarragon board are in parasite power mode, or at least report so, and
then this patch keeps holding the bus for them as now.

Could you please confirm that with the ext_power attribute of the sensor
(0 means parasite)?

-- 
regards,
Mariusz Białończyk
https://skyboo.net | https://github.com/manio
