Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058305;
	b=N/G/vgf/6wP0X7Q08CrL9YP/H0jysHwgisBkiu1etrWvJhdpfb4IZ3UVJtFPSSBx3PT8
	 H9vy7k1CIPi+q/K4FmXTaskyp1bP0SttfKhzIpvgAbxxbZgf9C9ANWhZueDieRTj0TDcV
	 yupihzYyyami88GlybWb+vDKyQzt8y6Twj8z4YrVmbnY6TUM8OYrZ9i5ADX6SKnpIRbow
	 ynSDa7NlC3uMCR6DmZMEOEpUHTWXnYK5jo4/mqNjYMaVDodCo7iPdanh0wGL+bz14MZn9
	 1XuRGvIisQDUiwYBrpkYf3d8TBaDOQegGVpF8egGULpwYfzpYqcsbM36bpozNS7jk4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Pl1mA8OXNqcutXDVoWSXuyDff0QmU1u4FuGXnl3gs1Q=;
	b=2Synehq3a/vEubq/q19uNez2cG4Cd0WziHjkUJ5ddhwNeJ+tiHfHqPdVPZ2FxHWMP36G
	 kKwQt7qMGXXhDkBtvzSUn134WBpmSUWG7LSTub2Vw/uGoDQ24e6t0A90EV4fpTIv94L9p
	 U6WLsP01f4hXiZfcZmnkKN6qyJlztktJLjXO2NVctHL08/JMUVlg1aolpkCEm2r+SYdrF
	 Vw/lsXr5KYdVS6X1WX64gtjC3aVAUoZNHa8+dSG9PIBxp5ZDp/zuyABZ3d0mIkWwjWTLZ
	 69jjyMs6RbinekbCb0RCgWJbzs9Tcghf2CHlrAEUPXIZESoChCjc1YOrovIv6sDRe+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=E3Fgeqyj;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9A6606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D9A6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=E3Fgeqyj
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2600898a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798058303; x=1798663103; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pl1mA8OXNqcutXDVoWSXuyDff0QmU1u4FuGXnl3gs1Q=;
        b=E3FgeqyjwY4V/G5GHzJIHbi1DEElUbYnQ2NWZR3MzC4+EObgsKJb5tL8l0/OJSvvCW
         ICd4uqjC5tpZy0cFZe4EdTYISod3n9V95XrJsQVhfKaZ5VX27LViMh6aVAW9srgUUeHe
         YpqXcl1lV3ld98E5S4zvFTx1MIMzpZ5Fou65A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798058303; x=1798663103;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Pl1mA8OXNqcutXDVoWSXuyDff0QmU1u4FuGXnl3gs1Q=;
        b=t9r+wk9jtDwk0O+IjPg/TSJldLPlbeIfPgFYLvV+OkJrXk30bUxgC9iNHEbEiGRc3d
         u1C3FlbjbfeZxb18O0G6jdi6A52xLFG6GYrQ2B7RrT3K8B3z0/5gfsx608wZuRBUspdV
         W5on0XROhopI66MUjNnUhFsJoAktHDmKouAUlTYSK1hce3UKqJDz6alv/h00wuCmE+Yh
         RaKBEKy/WXKax2YgGs1FdHCCisLjcmCml2eI2aszKuK8h5y8M09AvvFkG8cUON8XH5Jg
         E5clS2bS4GeBven9+FpR05kjRmOE1PcSAqzeXKYx8il9tVu68C8sLgKdG2Fe0L0jfieO
         IEFw==
X-Forwarded-Encrypted: i=1; AL+hErG7re03UFw7GfZ2xv3AI+YdOSNfipgKHl0QJ87wXSsuqUu8bzs6LYLLMBv9h3RHsKVbD5f1i5CG3UVpfSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvPSL20TIa1XexAMAbn4M8Rn1hI/s8z7F7DwNt1fYYe7kKdRv1
	67sHnBisXS7YgsCyW6h16JlM0vY+PJ7wgN76pkbQLIu8spE5wf0/bmCNmzXreKRHep+XD7XI2Yl
	v+7Q2DSs=
X-Gm-Gg: AZFdTZfzgtDh95Uqto0UZf14OMHVAV9fT/jkSI9YjXdtdImL7BowjT4x4MYuBF7vXsd
	/sZQsFPFcvqJ52gg5qnfndOQXN1mtMxxx3oFaQTO3ySJqSUq3RuttrLc5cCWUt+sY+1vb62lyGR
	iEQlkb/lMrAq1IIQXXOneURC6namArO3k2GtsX3DG0wC//2PqmUSZ93xVwTWsOOPQ5t8LCq7toq
	thkoW6v/bz6KPRj05g2B84K5WEz/tG7UKOz3WxCjrikJwNx/hMfalc52B0wKBZtbYAGJanjVx+S
	lfEwDjY/XKTjk+Pe9H1JrCqZ1Gl2pLUUSMYZHDyuONOh7Tit+5V4+f81F/m2JO49SGLGu24tvMc
	UIWVm/ae8RM2d5/Xm903zGzBdcOg8MTxnsOz5Zloft+Nbp5k7Crnqs2sTpu/xASaHuUZxwUUJuz
	ndypOZAUztTh/vjmO1n2VDm+S8PWVDDG0ca4R6UUqfCJ2WKD4dDgQeigO7pYs4sWFzWZycOjuXx
	YECT+8tJC/VqTlBLhIOuB41KvFGiKq5zl3Lr/8MhmnZEJkmQlKE433gbDPLT6NSsfomE4K9SAZ5
	dOI6HLiwcezyyCL92rQSpiu0g/TFZFE8jAvEX44Yh0oM7I8ZDKzwI+uE5R9hHQ/xs7nIEQaO2OP
	DtO9AtXZf56MpiAxtbeIWRkbS
X-Received: by 2002:a05:6402:c501:20b0:6d5:9895:3fa4 with SMTP id 4fb4d7f45d1cf-6d598954157mr485125a12.12.1798058302696;
        Wed, 23 Dec 2026 12:38:22 -0800 (PST)
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com. [209.85.208.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1b2e7dc0asm2476026a12.27.2026.12.23.12.38.21
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 12:38:22 -0800 (PST)
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2783479a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:38:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFs8fVmFalf/qAN7e8CP93MujSHSCby7gUA7XIVmxwSm9dLaq490/h8iAzYODkpl8FOmK0MRwRqKXPmp/0=@vger.kernel.org
X-Received: by 2002:a05:6402:5110:b0:6d2:980:e661 with SMTP id
 4fb4d7f45d1cf-6d2fcc614fdmr4377278a12.6.1798058301725; Wed, 23 Dec 2026
 12:38:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <3899eef826fc3c1717c5ba1c961c8b4db654aa65.camel@kernel.org>
In-Reply-To: <3899eef826fc3c1717c5ba1c961c8b4db654aa65.camel@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 12:38:05 -0800
X-Gmail-Original-Message-ID: <CAHk-=wi7UjOGpZo25=pBqwdT2bZmHk7j9AJ-eD7ehuCZZ-zbHg@mail.gmail.com>
X-Gm-Features: Aa3M54pISFxPzfXGGx_dPO2wnuHtCHBmR-ycOvlXvQLiYp01q8AfhnUrrmjbg5c
Message-ID: <CAHk-=wi7UjOGpZo25=pBqwdT2bZmHk7j9AJ-eD7ehuCZZ-zbHg@mail.gmail.com>
Subject: Re: [GIT PULL] Please pull NFS client changes for Linux 7.5
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Tim Menninger <tmenninger@everpuredata.com>
Cc: Linux NFS mailing list <linux-nfs@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 12:32, Trond Myklebust <trondmy@kernel.org> wrote:
>
> Chuck Lever (16):
>       SUNRPC: Split recv_lock out of xprt->queue_lock

So because I don't have cool projects like Horse Tinder, I have to run
my AI helper on just the kernel pull requests I do instead.

It's not glamorous, but hey, we can't all try to improve the lives of
the single horses out there.

And my trusty little helper noticed something I never would have: this
commit appears to have a semantic conflict with 9d84719d34cb, where
xprt_mark_matching_reqs_disconnect_on_release() still walks recv_queue
with the queue_lock, not the recv_lock.

Anyway, my merge now does the receive queue walk part under recv_lock instead.

Somebody in NFS-land should really check this all. The fix looks
pretty obvious - that thing walks two different queues, and it just
needs to walk them with different locks.

But sometimes the next word after "obvious" ends up being "garbage".
So I'm just notifying any actual competent people about my merge-time
change.

[ Side note: I don't love how the xmit_queue is protected by
"queue_lock", but recv_queue is protected by "recv_lock". Would it
perhaps make sense to rename 'queue_lock' to 'xmit_lock'? ]

All of this is very much "Monkey see, monkey do", but it looked like a
real bug with an obvious fix.

If it's wrong, please edumacate me with small words.

                  Linus
