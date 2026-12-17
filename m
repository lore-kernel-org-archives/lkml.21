Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484322;
	b=DDMMUjxlLF2rOeMQ15REgr68xxBoq0XoRexej8Rj7D1cq/38sMIfbpcNYNsnq3KXRnFa
	 GFW99vphpZTLFozgpkupGsEFt2RZnsrdjDYXHSARyL89VkFxO/8/mNAde+OfdbqNgL91t
	 n+4QiulzNOfvHg+5eyoZeUqrqyMk/WoJzYCvAK2Tp9+bz93Ps7vq6GdNWcrJ83lBGE0n/
	 TU0KAF30Ss97cASXVDF0rV8xNwSe+6Hr3rB7tS4cj7h751Bs/l5lK5tQrejFMve6sv4s3
	 dJlVZwbebWKIohj6Gncgshe1XiaxCz33UsaHMMan/zw3VjhcyJVeYgP/i4nufZguSHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LLPYxmHPVO0x3940gvewqtDw6ZLTUyg3Aj180pxSeMs=;
	b=O35htLL0f4GmFPawscbilwx700JqeReeWHgMo7k95RRqzTXJUaqc6KBUytcvNlH5Xced
	 icaI7TOnLQtKbHWxtPzFrzZ6ZRwR0kvarvQQQ7N6JeAy/LO9vG9jEXtkY2iqj8lHBjI4+
	 /89KBqJuPKV0ZO5BD7emtSTt1ZTzy3xBrAWMhaPPlLxZq/761ICQPMTX9KtF+RFA7mknc
	 830lwDKLN6zf2L8bkKeoPHQM+8PJlY716EYyqs45wavJT0a9Zs0x01N7MA9tlNZiwaPQ7
	 x6LkAYSiwquosslAswmf2M7/jMqJmi4Y3iQXhfM9YLQdye4Qe1uieD2W5wPh6gkseYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Xvy6AxdT;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F5A606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F5A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Xvy6AxdT
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so2695495e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797484320; x=1798089120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLPYxmHPVO0x3940gvewqtDw6ZLTUyg3Aj180pxSeMs=;
        b=Xvy6AxdT9ibWfBm8BoYxPvkA0L7tBT1V50EE/1v6EaQdrm73KLllnx1FZcskJzDZBg
         9Pl21PhbDuGaZyoWbmTgRZkmsF/k2OvIvgprjII9wriWpz10RWyVNnGzvoWnTftgfDue
         7CtmeG+MPPX8LszcJIFSC9v1h72Ic/r46m3pjrEMi/6MSQHM/l/6eDpTsHBW7UxZcoql
         paK/GCdc57nyZ0HJvqp87R3gm903GaCfx1qIEY8+27ABgYSLJllO+8efRWSe7MPg/S0b
         8EqKPFHFHIYr1iAxFsI/jfg58z7lqwtHLwY04yQ50WFQIBa7vcqYU0B6SUrrNg8Ua3OF
         uNnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484320; x=1798089120;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLPYxmHPVO0x3940gvewqtDw6ZLTUyg3Aj180pxSeMs=;
        b=NdtX7n7M0sTyQFk25jl7FBx1kcMugqOesn9xjJneqU5wNsTizayP6bn7thxEpxBuPd
         Z7ka8aerJiyNU8n03USiX/LjlDnjRsh33HTv6b7lMUjm5O+X5FEE+ekacSXFajwZ4L/h
         GZ+MQv2ZU/UezRzljJ5bxl5tFM2qZcVn8XZHWNXxZNTvFOYXRyUqxdSc4GRxOnu/GeVO
         oDZ9hoamJdcJp5vIJ6BfEHw3eRlVs6DnxMvWHrNA3m1vAdkfbMq1r2sdJdfoYZGnOKfX
         FmV2R2NdKMhe0coWGMKM6l2uzg41hLukV14Iu7Tem9lnmyo+QrJZrAIKJin3lynHi6cC
         lWpg==
X-Forwarded-Encrypted: i=1; AL+hErEK3imIgoJwDo0LWZSPtC3OmfAi+0Jz/7Q5l2DaK5bgiHcqf9icwTrtTOwH0kc45RiFCzobvDSNZD1k/YE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmcPy8kep4v/Y5zLIE/48ScWRmjGPzI31TzebqmpIkEHg+mLGq
	/mfo/lQJqvSMj0t16PFLsZucsQoBmUSWmk7QrT48MBqVW/ZEFIHkAco=
X-Gm-Gg: AZFdTZeWallUahlj+ey11oFw2Q9ms2zf9k0ZOlXK3Ml6NASM8OlkW2v1g8ivkYCJrP8
	7tEXuK7y11pdtpvNfiNlnxT6vezHdpPiB3iaqUI7HTyIt4S7/fPTcn1G5v+eBD7bAXt9IOoy2Qs
	yENEaqmZZLzZQ1y8cskeLMQi+qfc2n4WuJjH5zEGIKt1DKpZW1qD36eAV3v0juhqWxc7JdIM97j
	5u4VRLPXd6INOdiZkmiD/FfJiHFQU0QC76m6K2qUV+59v54tcFWkHJ/38AoN4TwaP0oHm4OXXD6
	2FYg/ZTTOXveSmYtWnbA5l0PVEFqMnh4qDdMGIUonh3O48yk0kKrBQtzRJuxoNcBjAjnsiJzYwR
	slIw1ahsvMsRfjuMNdsDP+Zpb9R46nv4XNR4BYrNWFwpyabE48q46fowVfp+IpaRs6AUWdJri9e
	k+C/7pDlQ2cv+fQczIJ03VFJR0zgg1KCttsO3pZfi5lS1LYD6CdnFxeoM2jvG1tCKsFi0cR3GD7
	YUkgquHtcttRSTz+71pCitE84+TwlqXy7hO3T9MS8wcIY0ofuAo7AFLn7AfpAR8oxEkfKC0Jfti
	KPE8Lyf2i0KmTodEQ1nQUUyN2eNCL0M74PBEqbnwI8WGO4cOmJ/yu5WPq3rMaOI/0Wkwy5AYVxf
	Gl+VSaaIeemxaYniV1LbIHDIs
X-Received: by 2002:a05:600c:3b9e:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bd9e1268ebmr11683915e9.31.1797484320156;
        Wed, 16 Dec 2026 21:12:00 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm193023025e9.3.2026.12.16.21.11.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 21:11:59 -0800 (PST)
Message-ID: <a05a354c-7fc1-4e72-8817-a914bd0dfed0@googlemail.com>
Date: Thu, 17 Dec 2026 06:11:59 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145253.832805489@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:42 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
