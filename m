Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963697;
	b=JEOIRXdYzOgxhAvomKusy4K8zd1DcylmjiTATM++uKcgKvTXzEaItZgMXOmb+E/1znWe
	 jq4ji9zs8yCtD00m34iGMUeQq9HXfu2+6OVUBZjKgxo8buhuMnFZ6YTM4Sq4UlSp66/p6
	 UaVS0xCqh1mgARlN3dIFLlgsXvC9BZxjGMKUiiznDBaNwNc6Jf7wOHt/6NifTohiJkqL8
	 ZZvrl350f6wXTwCptXhD+nJRLRyGUgRXvNOHNkjxYxrQfVNU1nwKKqxC9oKojCoy82oMo
	 NvOtfxciese9NLmF7MxgPbLidjGRsnW40UgaSKVfYeCO5ddmDSNC7l3wTwsqH/MqJEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0tH5PtVwi5YhWcXA9xG8uLYpBxJeqLBM/Pvs2v75MKI=;
	b=QR5aIMvIero7QSj18xZTz2nQDW5NLyp1VivyXBmAUBuC4CCw0hu/BYfRTECVJApx5Iy8
	 7RoGFMA2s/YyBaluteKFAglWWiqGacQkifZotlHswcx3esJEmx2M3E1SuBIncGX7whK0Q
	 KT4riM98SJbaOzuFGuVL0YmgkfgMpX46xU2uAzlMLaqx+9Zj/WwVku5wRk5o2jeK6sDET
	 TQ4HPiS2FT0y4XBFIu3LoCXDV1qIO6+ucar86hE0X7lOgrsKmMZC+ixWl4U0sslvDFKzz
	 cELcmbQr45wqtxoDax7SE7E52cHnTyK+0EqTgoxPqmG61JxJbl3ijbAO6j7Azx10umw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Cq6qVmRh;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50CD606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Cq6qVmRh
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so314328a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797963694; x=1798568494; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0tH5PtVwi5YhWcXA9xG8uLYpBxJeqLBM/Pvs2v75MKI=;
        b=Cq6qVmRhKOaHslF433D4OvV6KuAUz/5yINXqCUI4/g4REzj4nxUwQUjUzH6nrM3jYQ
         dlyPoFXVRB4T7mnTWVt2dLF6qJ8wWZhon4OkZkq9xgGCunQ0eQ5UC0WLJ+2GsTlQlOJG
         adAnUNSId8tEG3+zqcBaPCPWJw00lZW2gAa40=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963694; x=1798568494;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0tH5PtVwi5YhWcXA9xG8uLYpBxJeqLBM/Pvs2v75MKI=;
        b=T9Ci2FYyWm72v8LEtX5sJdehW8FMlnZKEND8M5it0WxvCUdHqgb7PYSGRkQjXuos3N
         VEtOw7c5k1sz5uQoeWpaaXfK/cPf/cDSb4g7KVFpjhf3LIwyX6sIdd5JskAmnpNYBcS7
         ltQDMTdKGBkz2LEZQpUBpeTSIUdJnLh3FqadOb8eA3udm1lFU/5bl14d8GL00kSrnjSg
         hMMIz8HmdikLkiCkyqQlSPcm4mPMouRhxslUqN8gOEXGrKYtZCQsfaUAPHDeniRv2Q81
         loCA7ftFnKWDQWenfQIdiM4cOoIH38fsmnVpmnBrEqFFkgZfsXEYAFNqBsu5OSTzOXnk
         0JIA==
X-Forwarded-Encrypted: i=1; AL+hErFpp2wMmRRwPoS83YAQ+NranNNoZEGJ18URR3CN+wIlVNaPZ9JPtiRGZP9YKZh2/YmfeyXuewmsNKTvgUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNGF1FxXW1P9H/y9DCq2hr1X7XzofmESTa1nKuD2zXEr5Jym4N
	QngOGoyhkM8R+VhfkoFvTz90w0YnRTn6JjYRJvdQ9hfEK5Qp5QByax7+Ajnk9r8GBYW4nQufuq6
	FpmtTGrA=
X-Gm-Gg: AZFdTZefbqBG4Eh0lSA+qglEVT9id2ECLhmoVnstrmrpkqHu+nRScFGQyb3eJPEBYs0
	Q19wFw2cmpX0K+sUYUHuHjywGrxmhZ5DKkZ210GHE1TeMnJUt8ooZSVyxlDOfr7dPVRxI6z2veA
	sF0KXROpnUJl5qTAP4bmzjNvELaJE2gP5BiwGkTbAAgNbfast0LFpFZxxsrzEvZfTp3MAXpBPuZ
	2DxhWNKw9ZH0BX54OSZxGbb/SNWThXE9vpQkN+YJXChdyHcZrBMBYPf3Q9BlmgXUqmNj8dkuP7k
	ljN+xe3cbI0MQYmNPq50k2XUKaYTIfhk2Y++8sR5LivsnAvQ56x1a+oDa7SAc9dKSvLWRpb8OMQ
	AvlxipRfk69It9lAeiOC2E4mRfAEh7QFnc0pE60lxFeX1eQBGoC7YdwDILLNv56q/3q6tpy3c/h
	LiSM5mKZmONmv21e4JhHSwiLoZ6WQpDivx3Clwsdrtk4EAtLW/WP9eZk/ntqi0UggVXSS9CKBTX
	mf7x0Gl3j2bfj4A3NBZ8/ur2RMZq47T4WNFfhtzH8wsafjWdJO8tJo8IzKBjikr6tVCB9ZBx1TE
	pFCpzWLZxzai0nzcYO1u0rnNovsGRrQSMEqne+dM3V5wGPKkYF9AH06tiRbEY29UpOsjM0Kmtf5
	VGjMgXH3lQ/8Z84/q9LBtm0mV
X-Received: by 2002:a05:6402:1a3a:b0:6bc:a8dc:54f0 with SMTP id 4fb4d7f45d1cf-6d26403f94emr1950846a12.6.1797963694099;
        Tue, 22 Dec 2026 10:21:34 -0800 (PST)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com. [209.85.208.53])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm937404a12.4.2026.12.22.10.21.33
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 10:21:33 -0800 (PST)
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2041801a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:21:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE9Oa131oEDLy2YrpyOK1K7Dn8Sw6i3hBjOsjWr4lUJN5A1VUaKvcKiuwn8iigWVXiIAjxkeqZv9jEu6YE=@vger.kernel.org
X-Received: by 2002:a17:907:7d11:b0:c55:96c1:b1ec with SMTP id
 a640c23a62f3a-c59e12c22b5mr287653166b.16.1797963693341; Tue, 22 Dec 2026
 10:21:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayqzfj2Z0jcme4Y4@pathway.suse.cz>
In-Reply-To: <ayqzfj2Z0jcme4Y4@pathway.suse.cz>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 22 Dec 2026 10:21:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>
X-Gm-Features: Aa3M54otkJm7iQX2jhverUYGj84-UteTAZ_DhJ3sbvITdk7CA-UWwwClQ0KlEw4
Message-ID: <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>
Subject: Re: [GIT PULL] printk for 7.5
To: Petr Mladek <pmladek@suse.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: John Ogness <john.ogness@linutronix.de>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Peter Zijlstra <peterz@infradead.org>, printk@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 09:29, Petr Mladek <pmladek@suse.com> wrote:
>
> - Print hashed pointers when symbol names can't be found

This seems broken.

There's a reason we print symbols as hex: not doing it breask oops reports.

The whole - and pretty much only - point of '%pS' and friends is for
debugging. No normal messages should have them. So trying to hash them
looks like complete bogosity to me.

I'm dropping this pull request as nonsense until further explanation.

             Linus
