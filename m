Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439362;
	b=AoGNAWnsmmHB3pl6r8vwmjQ4Pat6m6oSoaYD9A55+n4qaSUmktKXE7y94Uizq+a0Zsm1
	 DSHvMhP3xTLbCwDRuGw8NkmoheW2ditRj9YyiccsQlOiPfI/MuWCAFoXlPntst/89eTWB
	 CN1FoSNmHnJjUzWOrvI/1oNvwsxAINFhRrTsoJDeNnOKM6LXmu88vl4MVvhoakHtz3Fax
	 65XVKKeg8jouQFzbe7ZIxDkM/d6EL5UCr8ZzbpQ3SquMLZvGk0sEycO/FRTpebZxbKgup
	 CfSGQeh3H2JPx5i9o8syqq6NVnihsEPxD3GSYYYBJPEm7aNTExG4muH8pvrZihA93uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/92oLeALSOv3KBqIWacquK9KWBgGhzCaBXzjUDfIDZc=;
	b=F4EpV9LPKosxCKpyiMFQs1JxRQmxLXU3dp8hGa+uLXp1irkI6fqBAWwITF7VIP5HvwsU
	 NvahMxoIPVDkTK1yJAGAbZpSpCkQHj6vD4Ofi4VKTLPrA9uXgAzRc0Y4+3bq3JQeHy6GD
	 Q9FRIC6TqlKUzBwwLWEGKcDFz66Py9kaGRLaqbMurZHEp/XswC/dWPAP9fc7WOGHyZh1s
	 tawNBKGYU9w0HB5tHEY/gIQZLExpBb92z5WwNoA/Aqw7UOGaV6gKRTZvyu6VcYxzJHGFN
	 abpdi74QK/K4nAGAoazinjF+orhIfyoraHGBNFjy1MyW+IouVuON9UFbf1xf4Ut44ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dr+VRGcE;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A926606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A926606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dr+VRGcE
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b589050416so2911555c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439361; x=1798044161; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/92oLeALSOv3KBqIWacquK9KWBgGhzCaBXzjUDfIDZc=;
        b=Dr+VRGcEuwbZJV1/yigD+zoouNmm+nhzT3S1m81tmOwv2RZxas1v9lw2mMtxNhmkdY
         tXS/K3vYAWCU1GCrfNJ/ac2fxEidOGwr8VAX+yX2DwjvBcLqnW0A5JmP/KzoIkI1ISdO
         pbHbmSx00I/LSjXdDXbsTQJGgikjKOYjVQJOVdE2OLW7nFK4Je3nnfycubPH8xVB1Wzx
         7ohqTKtkONO1kvzdwNe+36N7PB7g/fuen/jcu4/BqSk9BeiGfYuil3zI6clU84RqejQV
         uuf//6VWFnpu4ROzGHyQCB+cvkRhacF3BTt0JI3XuJewX79Vpe/U/7oTvpGA4oNCnPYE
         BLkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439361; x=1798044161;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/92oLeALSOv3KBqIWacquK9KWBgGhzCaBXzjUDfIDZc=;
        b=mLkPGjDroVPLcqdF+8CIn7kllYChJNgjoZR8KAZjX/KySLDlbYBYDw1Qnm74hGr+ln
         1YWnbB2dA+/EDzqppxtL6PKn0dE02vvOhyQaDyCce6M5uU1E29qXDGuUio0KcvSiUyUV
         V2EV2pZIiXVCSDMYs47r2fvdf+IMkmUiB/K+H6xen5HlE7Fk9a83k2jIYplm/NYOnVBl
         EPjmHE34Ih2bq5SLFTW0R7MDH9U2lbJoDiJSmW+xmW754hxaVJn+2lzquGKzACxv5VoL
         Yw937O6AFLpvD86DNncsOmC1BBx3U5ockaSOtI47afTFjQILIPACQ025HG9LhCi0bFm2
         tizA==
X-Forwarded-Encrypted: i=1; AL+hErGDXtrPYvOgnEq3/252XwiP0s0Puku2J6Ia7zKmHezcMelXK7HXjg5yr2jVW/AZkQh1GXunb2WLl0GFT3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmNtFlqXFAP7/4ngLGlb27IyM2WjJk8mDcWRXECLmwuaR01wkA
	zMFhAdY1/I8VrTn/1sMJ/DZIwLmC49SXVBXCFYVq6JjGPoPxQ5Xgbo/J
X-Gm-Gg: AZFdTZe+IPI3YN4jOjgHufasJ0nqo1f5Pm+UO6x1tsV9J3/34Q9f6t42ZQ91BDWn9Se
	RjSv+cqJ7JsANddEaYTjNcGu8PDOzJNNf1G70EBlFhQVcjAKmt/VGTl6I918eQjpQrkSiI83a4J
	C9q9rbLdjBDEat8fWq6wLIUBcisReCjvSnRororTcDAS/RZ0hEVuzmpHV4I5iTKsk/fGFYLOoRA
	JpXHr7IsrG14j1O/bRu6jW0JsL2mV0NQRXUPPbc3vrADM0fCAKyiwwfMeGxu1Zkex7UxjpkLjZj
	2bI+QSiRh/ZhPot39QxwIP9FyJdTXKCid0cldvv/b8HBXI1t+eMRf0DYSYi6deyEwSOgH43/luN
	9gLZDu3w+TXsMcna3QKdlSbBL4OdVnzQnxg0hzkNTAPWm4ote0bpRqsDjfHjrGKbIb8cO5vOIUU
	GeYR7+EvucFxIjoMbu8oSYAZfIATeaSO21aq9SlDss7ZFCL/773LjxQ6nMD8zlxzSyrVbnVmsPd
	RINL+GhkSC47ckoDrLNAITepEz0twPSyYBfLo61EUUxynRRlYH37TWEgRUYEDyMgSMLrOXaGIMj
	8L5897KxvjChL90bCOoQktm+73fPLwDtmq5O2OlCiW2ZnPDWEZ/GM7h63o0RLf9a1heCvQurXIu
	UdvNkKz/yqnYDDq9u
X-Received: by 2002:a05:7023:e58:10b0:1b5:aa3f:5ed6 with SMTP id a92af1059eb24-1b8ed252bf0mr2585062c88.18.1797439360342;
        Wed, 16 Dec 2026 08:42:40 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:4190:c5e8:3057:f27a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm11559356c88.6.2026.12.16.08.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:42:39 -0800 (PST)
Date: Wed, 16 Dec 2026 08:42:37 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Zixun LI <admin@hifiphile.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
Message-ID: <ayK-cabdeW4cXc6n@google.com>
References: <2026121639-surrender-nimbly-dc51@gregkh>
 <20261216161551.1120431-1-admin@hifiphile.com>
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
In-Reply-To: <20261216161551.1120431-1-admin@hifiphile.com>

Hi Zixun,

On Wed, Dec 16, 2026 at 05:15:50PM +0100, Zixun LI wrote:
> On Wed, Dec 16, 2026 at 08:45:16AM +0100, Greg Kroah-Hartman wrote:
> > Is this a new bug, or has this always been this way?
> 
> It has been this way since v4.2, with commit 5235552273e6
> ("tty/vt/keyboard: define LED triggers for VT LED states"). Before it,
> kbd_start() injected the VT state into the keyboard being started only.
> That commit routed it through the kbd-* LED triggers, which set the LEDs
> of every keyboard. It has been reported to distributions, for example
> Ubuntu LP #1845214 (2019), but I found no upstream report.

That is not correct. In console mode there is no per-keyboard led state,
they are all synchronized to the VT state (on switch or when explicitly
set). This was working (modulo bugs) way before the transition to using
LED subsystem and LED triggers.

> 
> > How does this work properly under x.org?  Odds are someone would have
> > seen this by now here, right?  What is different to cause this?
> 
> It doesn't work under X.org either; the test below covers both this and
> the latest kernel. The X server, like the Wayland compositors, writes a
> keyboard's LEDs only when its own lock state changes, so nothing puts
> them back. The Ubuntu reporter above saw it under both Xorg and a
> Wayland greeter.
> 
> It goes mostly unnoticed because it needs two things at once: a lock
> state in the session that differs from the VT's (NumLock is off on the
> VT by default, and most sessions leave it off), and a keyboard being
> connected or ungrabbed while it is on. Then the LED is just wrong until
> the next toggle, which looks like flaky hardware. On our production PCs
> it happens all the time: NumLock is on in the session, a remote desktop
> tool creates a uinput keyboard per connection, and the barcode scanner
> application grabs and releases the scanner.

Since Wayland or X want to manage the state of LEDs themselves they need
to manage the whole state and fully restore it when taking the control
back.

The behavior is not a bug, it is a design decision for the VT console.

Thanks.

-- 
Dmitry
