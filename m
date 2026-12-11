Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010306;
	b=MdYEiEogqteDWLQSdGP/M3HFwX3nKfoIW5rvR8IYSZAXUtZDC+jX9M/J7BtQWSi4Mpjq
	 qcJSrT6DT+zbU0Za8kebdtGON4dY1WAKG5ssbp8RvagBVaR/ihvUHrY785ck6p1R4SsD3
	 uycQ7/SQcz4WyPRLBeJGN7NSHRBdTavuWxNwVrQeiFSbAJK6U5qJfZRNidpH1juPoDRaY
	 9gXpTZiaamBzWao8opC2pq1sTyOeRp/V+jKHX2kivwFrHC479qHD1bjWze77Jagx+lEPr
	 07Jk2JS7raYFCAn7D0OacnK+jv9kyLAjiOEy/VYgTA/k/fg1QJHOFVgONzY266cRMZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nVwMhG7kdx4SqAf3LlF9eBhGx3E3BkcfI6dqQjVQWf4=;
	b=PFM8IAOj5p9ChxuHLO1mBbUE3rprBwzHZfB4N+M6cav/tcBjjh2J52mmGJCAp4GVTahT
	 4pc3kLZ/ijD3VokRqLLMb9onG19opwmvJW619l4xJScuGylV1BCZwlSpcwmpbipXKRRiB
	 uB5fdrpYPxYuglHGGzLUinEpHzLxrThc/sfOl3pxqQkz72WaH35V+T0FVfP+whir7TxQc
	 mGCPDpb/e+Ije20MPD1O9l5hqJpxKxAh+ShuLP8woMQnZNkeiU7ByGKIJ7k8cEjcdb6kD
	 jjoIcnpLzxgVujQbD9N16emR4aR00MTJJJ23RVIC8DfkVpUErp4lXvtubgZm1/52AOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=g08kGVD4;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFF5606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BFF5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=g08kGVD4
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55e785b41fso41135366b.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797010304; x=1797615104; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nVwMhG7kdx4SqAf3LlF9eBhGx3E3BkcfI6dqQjVQWf4=;
        b=g08kGVD4KGFj3IDQGu/cZDTaXEYbJUdQrlGJjeDSUP4YV2nmDfA8zP86eUmfs6GRpW
         Pm0UiK+jhTc+uC8XgkVB7gtxEzympz+Q0dgSbvO1vyZKXoJucdkmqs7qiiNBhNfr+2c/
         AKriX4jr6Uva4Zdv0ro9X+whGjOpV+NLAFkJU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010304; x=1797615104;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nVwMhG7kdx4SqAf3LlF9eBhGx3E3BkcfI6dqQjVQWf4=;
        b=uSFi4liPQEc/RpfW9A47d1757KbN4+jrB5S0IDV/b7SGt1b24xrMY72rxoOLj36P3d
         DQfs59ko3UTGuGI952HRwd2Y8fU7mcymP+BPCj0RZDiHs5PPasYywemYft2g/3iw1Siy
         hu+YMFMLIBYR3VabWIyPfaWWcNDrz8r6iMQAnTe1exx5Zy6Kt2B86GEWjigIsNoHRI29
         yE63FNximwraBAl1Jkbh3LzfOA1fS7BjNcfdY+pxsJpKBwIX3vShXDS+BBaXCclhl/0c
         LT6SXPq53KwlbxhrTzF5TllduzEMMNIxjLF7BboR8HEqoKJZRCYoLG8qfqZMgIvrD1Ga
         +J3w==
X-Forwarded-Encrypted: i=1; AL+hErHiLC4SZdELBAjL4g6SRZ6xvgEayIgo/zoLolOidKkUzyw3z07UiVQDiaQQwXjaR2tGoGPmwjPzJ1Gdb/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbavwhR1OJPYhzlxYnnPysin782qOcX2uOVf5RIpmdZPMtLCVL
	/fNGMvYBicXLHnl01OJYqEzDp66kRF6HzdnCzoKMyQhKRe9jgS2x0y75Q3LM4edmThuS5RKT2ff
	wE32zQQw=
X-Gm-Gg: AZFdTZcOmbGNMDvyZzoYpAbkPHZnIy+cstW95LalpQmsh/QSSdhsDmLXbYdykHJB3rV
	SFdDXcr0K8FLGwTgkRrVabNrrmmL5zFWRZZuiFxn71Naa0DSgFdXUU4VxWS/PVX6WMhed0aw1h/
	KH21XrZORkCuPudp+m1l1MOQnYfEbDI/XFZOvuDA6e3dZV/6cdRX/9JoWaaKRAy+/j2LBuDCh3e
	TOmpDGaNc9Lji0oaV1t1hWXjG/lhzr7D0Kit0NCv8rnGVXf6vVNJzI7xzfKusGZtRpCYxqW86J5
	vRfbodJw2hUzCl6vVabSEPfsIXDTvzaAYXpG+PQkY/d+a/oMp3BEO/eOb5p8XvndNtfgyLo2Jwh
	zUgDKE3TuwI0ip1gfRUx9KRaZLCSN0XOU7V+b3mXIOzQ9exl2qXdCPSJ4NoqpvzzPtnbSpAxWvN
	oIFTPCBFKYdWfPQQEPUAZ+BvvTg1WagUly2gYMltlrPBQjeIzBdWyf/kTjCmQZh4YUpNRjSnXYd
	2Nx8/mRzNrtt9s7PwTtqzMtYwwaEKo/Mv12R0NvSYOvTjVzSTD6F9MbFA6iqo8Xb6cvA4xYRor1
	4KrZpQxKthfHh0E3DGVP85V+zRno7KGwsF9Yio52JzWIFlAnuPjDnfg0uM2O0J2rCkjg9a/X4MR
	vscg=
X-Received: by 2002:a17:907:3f12:b0:c51:37ec:380f with SMTP id a640c23a62f3a-c55d096b1b4mr249879966b.0.1797010303828;
        Fri, 11 Dec 2026 09:31:43 -0800 (PST)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com. [209.85.208.41])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa9a06sm102848466b.50.2026.12.11.09.31.43
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:31:43 -0800 (PST)
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so1154599a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:31:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF9MJ9VLK0wiMcwJVinqyDw4DU9hUFo9NIaEeTOvEuqAEY9E/v/D8qicmDUpgf7wCwUN+7AXjaT1vFW4uU=@vger.kernel.org
X-Received: by 2002:a05:6402:14:b0:6b7:bffa:6f24 with SMTP id
 4fb4d7f45d1cf-6c28671b9e8mr751783a12.0.1797010303095; Fri, 11 Dec 2026
 09:31:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
In-Reply-To: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 11 Dec 2026 09:31:25 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh3-ok2GkVPZOawGtRme_TTUcLC0tKni0j76=X9yr55cw@mail.gmail.com>
X-Gm-Features: Aa3M54qc0ipBoEyzJzEwYUI8k060rA8aK_d1LH9TpsWSffeIQPWdmiY7fwy1_4U
Message-ID: <CAHk-=wh3-ok2GkVPZOawGtRme_TTUcLC0tKni0j76=X9yr55cw@mail.gmail.com>
Subject: Re: [GIT PULL] fuse fixes for 7.4-rc7
To: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>
Cc: fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 08:38, Miklos Szeredi <miklos@szeredi.hu> wrote:
>
> Christian Brauner (2):
>       fuse: make readdir requests big enough for the largest dirent
>       selftests/fuse: test listing directories with long names

Side note: I think we should not accept insane path components like this at all.

Afaik, no actual real filesystem supports them anyway, do they?

No, we don't have a real system-wide path component size limit, but
maybe we should introduce one instead of just saying "PATH_MAX".

I think all normal filesystems effectively limit thins at 255 bytes -
and we technically do have a

   #define NAME_MAX 255

in <linux/limits.h>, although the VFS layer typically doesn't enforce it.

But that NAME_MAX means that *userspace* already often rejects larger names.

Let's start enforcing a real limit instead of doing things like this.
There is no upside in being silly and accepting garbage that isn't
realistic.

I've pulled this, but I don't see why we are bending over backwards
for "look, a bad user can do something that no real filesystem can".

Now, there's one subtle reason why we might accept more than 255
characters: Windows.

Apparently windows also has a 255 character limit, but when they did
their (completely broken garbage) UCS-2 thing, they made it be 255
UCS-2 characters.

That's not the same thing as 255 full unicode characters, but if you
translate it to a sane format (ie UTF-8), it can become 765 bytes.

Put another way: I think we at the VFS layer should limit path
components to that. And because 765 bytes is such an odd limit, let's
just make it be 1kB with the terminating zero byte.

Ok?

                Linus
