Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992160;
	b=tLUejeZoxnKcummWkrfQy4oDeSGVTd0Ni2GMK5Z+jCbLsni40zXjsaYr+bEbh8wF37uF
	 9Erro+tqieJwE3SuCqXFbHXkF7Xrxz+T3HoORBvN7T5YhH7P/UNId1KytCazPl3/qkDdP
	 ej1t7V9XgW4lkGkvh5ZkubTXPirMQ8RPPvIcHZM2lIvZ/Lg0Z4jUny6Qi2eDhZRUQWq4y
	 +N8LQ/FQy9QDy8zaFVlpUjuizcnFgNI1kILaXZ0OvaYZBjh+TCr68v4GCorxpMWlCxGCe
	 Gihda6H/UffTK5+uPFjQNgF2lVYnF2njWrRY6pEgZ4431sWB+w/GhgmUePtKRdyXT1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=lD6sJvGmlO2pGf5VZd9rSIdoxKWY2UZgBEbFPBmQNeo=;
	b=jSaxuewlzNDez23eCEr4A0mV6RDVtXF6HsTK9MgBBGfCGw2HN0a6lQIX2XTjk7lLsqV0
	 FCuBtvW4WDAJnGsNsk0NhcU9Yt8HzO2i/tGNZWs/WOxGoa6HElyrvQgrse8tIdY48j1zf
	 qzZn8ULFQAfwC8z9EJ2UQwS4RYzoccFIjYLIf0PjtIQy26HS4J/AFgNdAm7iCR500MzMw
	 MCCtXHQgzYnoUMKbGpZlq94C59ZFFQx3k0aCl00YLgEhPgfyU0nK8mX+q9z5VNBZy7YlR
	 9RnAxW8O2/Ju3vk5jgrdSsd13PIu6029ZztddO36+QBuyUqJMwF9RiVQTRzqUA++WDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fO4b5N1O;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B36E606A338
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B36E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fO4b5N1O
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2744028eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797992159; x=1798596959; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lD6sJvGmlO2pGf5VZd9rSIdoxKWY2UZgBEbFPBmQNeo=;
        b=fO4b5N1OsDwOr2PqWW6NkzFGXBLBZSJzFOlHHEKy4pjoQD/1kAjNdBdmg1bXiYpA54
         WM4jRA0qTPJhJxGQqueHJ2e8duTk3r5A1lpZM9KsnK75byxtIs2fqyJbTzarzrnv530T
         W4voZFnQQb5ONi/TGXoQn041yFOFpfOlLovU7fkA555wMLFM0LVW2qikiy606xYZkLyC
         UUYTRGvd3HMovNOYMfLpQiPPgVxsbnmE5HBcuxLs2Rh78UZU1s7uyZcsw7npZEWb9WHF
         iYDnCN+s7DGDgkujy98M3zUdvlsO8Ryeu4vDrE+GLDZYo/OHy1sVKgClqGgIM2YGr/wM
         Cyww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797992159; x=1798596959;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lD6sJvGmlO2pGf5VZd9rSIdoxKWY2UZgBEbFPBmQNeo=;
        b=J6/cLRRP24qS599G056ZKOFp3XDUCmRBrlEu0frTZKMUUY9CTcW+gnZpva1/wqleMn
         yI8fHi3ioWLji5edrmGa1wSuJQVzYQRhLCKrbGlp93J8h0sMy5vec3NXDjseBO2kqygC
         HsGcQUkQXM++QNt7xer/3PNvresfOjl8qcPqvqTIZAPS6jzuhiJTbO+ESVrgIn39FFu/
         hfej3SsISr3c/IPs9UUY+SGprLsJ7A3tnAPU4i33zNicGAU9JJ1rSgVPMh7VfalywEb7
         +J8GheX4YK5CQanUyQ6DFSOOMGTf7Q8r/Ce/2+YLror45/sfDyhInkILRT7Sk72Hbid+
         GZjQ==
X-Forwarded-Encrypted: i=1; AL+hErGBOsje0ZM1Nqyk55IvrBYBS6tA+elyqF/T/c2vbs6PAVWEjOn50ky7mTt5BcrE4rq60YKpkEZa9JU/rb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1uQ/dCn4YLcOoCGAicvfchm2oKHFe0ed/z0pNlFtVBbakIA7U
	L1SEgMx8iO4V3QudvMUChAALA712RETUPFygwXGgSsgKrLWthDuceX1UobxOeA==
X-Gm-Gg: AZFdTZegnojY7Ti3hXONgmy6QSH8h3F8Gs6ahi/ofloli8P5Axx0xBBMkoPBugthYiY
	c7gmHna1ojcTDua+DCkI/b664/LBkNHy+GDjptOmFrtWHIPIF1LFc6REMTbluA1lDalNKL1pIJD
	+r1+4AkHClvs2DhC5GRPQVR5ryO00MElbcq6Jr+SDF2gk9NoI2Dxbb5wiFfQQ6yNuiXtdu5UXFH
	QcP6r3WQFbtrYrCpBou0BPM1Eq9Efab88Hkx2m+m+wEvTjxZ0edarxP9qa6Cw81E3v3Ctw+B+OZ
	lVjTnBRzQkzHSEwwr4p5bpahTKSDWAerkxVfxfjDAU+cqyO1XI/+yEFBz00LY541Jlpj5y+KQw5
	/ZTNa/FBOlncmTOlglHTv9Oje5jJj0S3xIyIUiFw6j7gTM2ZJhTziCU2UQG8dO4kpXor1n53HbJ
	k+Mi9+5BYZ4OLV+LiojtT3IPbPjoaQvLxVJQW7gTWvpEDyjzl31XjVEvfs/0NFlJW8l9DHjuZ2Z
	19w0MY0kuo8UJzrP7VaPDR0S+vpBldUjueCILc0wnRnv60+kQ7RSpyFUNbReJTTt+0oNLjyu/xW
	IXhqDNrBxpOgf66B2EFU+2lpe28/7/X1ZVkcZMG7+CoGkdOFBiBd42TAowUxMZyhJUNwctbX3KQ
	RIMCtVDO3ptdKPwM2
X-Received: by 2002:a05:7300:7312:b0:387:217d:98d with SMTP id 5a478bee46e88-38b2795968bmr5004300eec.32.1797992158663;
        Tue, 22 Dec 2026 18:15:58 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:805a:cc78:fd7f:8838])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm39764855eec.26.2026.12.22.18.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:15:58 -0800 (PST)
Date: Tue, 22 Dec 2026 18:15:55 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Pepe =?utf-8?Q?Garc=C3=ADa?= <jose.garcia.robles@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: usbtouchscreen - release Elo touch on untouch
 status
Message-ID: <aysu1XZmBATHQf7f@google.com>
References: <20261222074723.594658-1-jose.garcia.robles@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222074723.594658-1-jose.garcia.robles@gmail.com>

On Tue, Dec 22, 2026 at 08:47:23AM +0100, Pepe García wrote:
> elo_read_data() reports BTN_TOUCH only from the Z byte (pkt[6] > 0).
> Some Elo 2700 IntelliTouch controllers (04e7:0020) send the untouch
> packet with the last non-zero Z value. With these controllers
> BTN_TOUCH is never released after the first touch: the pointer drags
> instead of clicking, and libinput sees no new touches after that.
> 
> Packets read from such a controller with the driver unbound:
> 
>   54 82 d5 0d 1d 02 3a 00   touch begins
>   54 81 f8 0d cd 02 14 00   finger down (sent while touching)
>   54 84 f8 0d cd 02 14 00   finger lifted, Z = 0x14
> 
> The same panel works on Windows with the vendor driver.
> 
> Check the untouch bit (0x04) of the status byte and report the release
> with zero pressure. Controllers that already send Z = 0 on untouch work
> as before.
> 
> Tested on 6.18.19 with two 04e7:0020 controllers:
>  - one sends Z > 0 on untouch. Before: BTN_TOUCH stuck at 1. After:
>    one press/release pair per touch, and slow drags are not split.
>  - one already worked. It behaves as before: one press/release pair
>    per touch.
> Build-tested on input/next with W=1 and no new warnings.
> 
> The problem was diagnosed, and this change and changelog written, with
> the help of an AI coding assistant (Claude Code, claude-opus-5-5). It
> read the raw USB packets from the controller with pyusb, captured the
> evdev events, and compared both with the driver code. The tests were
> run on real hardware.
> 
> Fixes: d2cc817a7697 ("Input: usbtouchscreen - add ELO IntelliTouch 2700 support")
> Signed-off-by: Pepe García <jose.garcia.robles@gmail.com>

Applied, thank you.

-- 
Dmitry
