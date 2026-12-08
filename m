Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796725671;
	b=Z1hx5DABjYy/xJ1FnqAD5L0CmB911PLcET9W9Wm+LRrXVGsraJle97KeGhRKxctq6uXO
	 BLZqcKjkGS2WR1K8r38si9y7gAgv6/3brLbe7Z/ewO3Ouae6tMDZywx3fbWur6D9fyt+e
	 bqbHxRGlmhQc7+iouuBb1QceDc9nLSFGurXlmxZkHMnf9stikTdP5CfNsXx+zVcb3Y2Kl
	 YsuxCPIE2mfe5mFSvdb3KU/Zbb+cy5R2Q3pZ/qiC+p+rGUxEHeDbWSIAl/4yesR6lp8At
	 KVX9gJ8Smevvp1wE5oi/LCJ/eacg/YwRJGsr5qjd2tSOkRuToR944tCpA43hCoGhPeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Z/9Gs3cVoJtikz1JGijXT/7GuXVb+eQzvatbVvyI2I4=;
	b=44qKDuMOZBDr6Ky1b1W4pv69DkJPzXzcID+2Nw6S1oJOYVzluQO2semRWzTHswvWTZAc
	 NcAFW8q1pNUDiaHVemFa9x5vICKaB3CWTlrg6isds8QKLdXxJo2gg/Yscut4oTqKdqx8m
	 GzO16qKCC7egmy8z1Q35G7Jz1Re5MW/mZFsPVb85wG+eNmwsijuQzUh/ZKdR0+rfV+htm
	 xKCLb86qT/ae8tUSzm9Y1Z8KLvQfSeYB8v+5vNN8EsQw7vqvSS1PfJfGDXcHycHzjAJXu
	 ow+WX+mJ9bntxmc1FtK35+VH7B+J0syHRy9fz5nasGl9j1+SWRxp0LG/wC67eQ7LuFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdGTbsIg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24FB606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E24FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdGTbsIg
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92106d5371dso8550666d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:27:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796725670; cv=none;
        d=google.com; s=arc-20260327;
        b=IPXOTs5ZC1r4S9xpqxNp2f4IyWhV7idgue7wiDgIpLLfTP9kQAv0jsDmYna/sYuGTj
         1XF/tuX0jfoA1u/7DznTlYNjjwBtZL4zp+3D8SI75MQ5VZxVUsFiywSJYhfk45soDE3q
         JqF6Irvc3qnq2RarhzISMg6w7ceLZgAFnkCI4gTygCgZZEqdM4rAt8tdFimy07x+6zvm
         Bh49hYlIHtxg2aZsw9W00bsX7vcMqVpWI+vdopBTw88OIoJxP0SfpB0wjUcI2FSZAzAK
         KVlM12w6Ir4tRUCWTq8F9BBJ7FleeTUU7jOJZMvyAuNZLRCXXsUvvxA2ild0r07RvqlT
         1mbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z/9Gs3cVoJtikz1JGijXT/7GuXVb+eQzvatbVvyI2I4=;
        fh=dk9E9GkcewJGAc3KW1Rz/06iUT1cyl6pTPMdnkETyzg=;
        b=b0ugrpR/hjOF3TTOJDOMq/jIQqywvVU0l+C/AHJ1oijiEMbpRhH+ilBfnmzf6Dq3y+
         x4n1jLUQgTCmZOe+ZoJ7Gm4ecMsEwpGQXBBV2P61+MHZ3AVf2NqEb4Qsyn0d/smxAN65
         VO928Iv3x2fQKsjqMK9Oq9Eu0shKwrnN7B95YW8xGbyQJkvRFqBNmenPunuzjpS1X6dP
         o4kLGamTWeh2O2ftQN1TdyrkBWTz53aBReMYkn6MJ3eZ/vjqTn9iV/E3qZ+u2G1eT/Ue
         dLxJ88BUznKq9cKzFYdDC+2F/Do2I5JEOKTWdcCdemWEIX7a64e7YOw6eNbiZZYy+OeV
         K5Vg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725670; x=1797330470; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/9Gs3cVoJtikz1JGijXT/7GuXVb+eQzvatbVvyI2I4=;
        b=xdGTbsIgdbtNQ6KhKaaiYozON0ckEij32q/R5yyAhZ7O0jdogJHOpXvVW+bqfPsg10
         LR4gOsVO2JDD2Fa9X16zPvQ0hDRkNDCRClMXIIB1TtPVpsMUoEi7NEYJb+JZuNQzcId8
         SvafxLtO1t4ebNwpXP7915khG27JIXYmGxedXAAioUn1dLvvBdBokk2xU1QkgHquX9DL
         kZw63YLA6LlhJtKD3wX4ajFuPB+mBDupPYFneuQbaJsD/4oZshQrwdyBX4+UIMBiFKUg
         o6X/VIJwG+kAde2LX32A7NHzl8PSgpAet7JVd1N7Vpa6gCCqFWQ/BxzQuXDjvpRlW1fk
         +VSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725670; x=1797330470;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z/9Gs3cVoJtikz1JGijXT/7GuXVb+eQzvatbVvyI2I4=;
        b=T6wvfJqQVIWs15LnvaSOykIBohbpXomCV53zAnUsZHuLsseS2we1SUdJxtEHhtqIPN
         3vUbAF3JYthaK8C/UWzTWHat1Q5zxtVSYqQ593Jhp6AQa4iFn4QqvRV71V3N8oiUc/T2
         2yE3LFjaZSOxpXvrOufe/vwSoF2+f8L4wRIgJUoLV5+IZHkP2u9EyheVZi4cKROXNSFn
         wjWDGwU/3mKA63QIDS4ZoOUrtdlY5nPsGRwCs9gfH0CzWLD5JvNtTRtuAwuTjAa1gAkl
         pGKMhHI/w2eoqN5V+UTZLeeJY9mSzPst/92z8IXZjaZvbMipKAJhwuHIxpw5gw1OYauY
         /2dw==
X-Forwarded-Encrypted: i=1; AL+hErEzJWfxbIJiMMS1s+xSn3AyGNgzJdIeD4Qm6UnD14Lvht7RRIOcriZ28+60PMAlo2/SM3qCLWEZLzBOiLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlJ2/nPh/SWUn49LeBf4q4U6EeK5jCk65LCj8+uc05dmBgWaGb
	DFK86gWy1ZiLQq3/tu1hw3oe8n76kdtAFxpSJV4oxWfJPAouEk+TIdMkb08xiJ8NGHzm1hv3YjB
	OH3xEdGdR/XQeZOLcqaG8m4gv9WFk4VA=
X-Gm-Gg: AZFdTZcZS6x9x+dz+AzUyr61qCWXlJFjWWmy17wOngMUVuC3lX+TwV+dDrmw3SsyynG
	/LCZ5yYt5jWP3HZcwfEOx+snNBYjcHz1nVN3Ft/4ICMDbx4vTpIKJ7H/CXj81OS56eRdTryuT3v
	Yg4XHgF4gVS8BGet74WwI1Im2UCjYSKvs/F1hnRTWLvspK6nqQf4t5Ujk1e42rStBHBNTQV03IE
	xXlEuBXGQUoIjfeozTn4d35VbW/uhIhB5ve3mTz9istT62xUbfRy3CLq5TQc4CktQ9HTBr7PNLi
	vEXlkWfCEqPCeymSzcEz12H6Bhh8UWOr60pceIgl0xCupCW8heIC9SSNoocd7WJ0bGtYhI5fUvK
	PfqcH4IUghMIBaqHbCL9AF07k9Ahgb2bBMV8JcSPNlBDXBKpywr5z+MfhlmhAS7TnjSRI1AIyAM
	qHviaICl2SNCLtdTlybipMzwxKc2CEdDD7M99tYWjtOHAt0OIHXCZ/uuw67nvGCt7OtCDRrS0V6
	0+Y7otWM0JXqJM66AOvgQQQQ+rCCN8jrL1H/8wyd8gXdvvsQUvcWJ1wEw==
X-Received: by 2002:a05:6214:300a:b0:921:d9d7:a15c with SMTP id
 6a1803df08f44-923b47f9173mr31428916d6.11.1796725669871; Tue, 08 Dec 2026
 02:27:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206001844.14858-1-ms1qaz@gmail.com> <20261206001844.14858-3-ms1qaz@gmail.com>
 <sashiko-outbox-252017@kernel.org> <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
 <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com>
In-Reply-To: <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Tue, 8 Dec 2026 11:27:39 +0100
X-Gm-Features: Aa3M54p_fTRb1eoeF3PPoP9T8ovVpobsvr23refwsMSCebpkj66fLVEyiaV8Pdw
Message-ID: <CAJVRaEXnCNJB5ngR-bPP1bSAOHWKQ=ca-waCTWjU0c46EUjyzg@mail.gmail.com>
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 08.12.26 11:13, Oliver Neukum wrote:
> If you really want to do this efficiently, use three passes
>
> 1. usb_block_urb() on everything
> 2. usb_unlink_urb() on everything
> 3. usb_kill_urb() on everything

Thanks. Sashiko asked about the same window on v2 [1], which only
unlinks and then kills. I couldn't measure a difference with a CH340
receiving continuously at 921600 baud, but blocking first closes it,
so v3 will do the three passes.

> I would very much welcome if you could centralize this
> in usbcore so that we can share the code.

Sure. As usb-serial and cdc-acm both keep their read urbs in an array,
I'm thinking of two helpers in urb.c:

  void usb_kill_urbs(struct urb **urbs, unsigned int count);
  void usb_poison_urbs(struct urb **urbs, unsigned int count);

Both would do the three passes. usb_kill_urbs() unblocks the urbs at
the end, while usb_poison_urbs() leaves them blocked until
usb_unpoison_urb(), as usb_poison_urb() does. v3 would add them in a
first patch and use them in usb-serial on close, suspend and
disconnect. Would you like cdc-acm converted in the same series, or as
a follow-up?

[1] https://lore.kernel.org/all/20261207194052.24897-3-ms1qaz@gmail.com/T/#u

Mateusz
