Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578414;
	b=ZY4Ivb0Z3aXNiK22LkVEPiXqt49Yghs8w8ZRlcRIS2YhqX73R7kPNrrn0LKM5QtiTybX
	 sy3c5FWvyiXTIZTdrQ0TaSv+gN/PK1d1yRXTFiU53Qc+lgvLe6lcsPQyxZOWmSEiJhDeF
	 o0Lp7OAWRkczo7SEyoBxH+tv5/BAGOD6cQwn8gSewPXoemJFOJmIitIiF6aYdNGKqSduh
	 bO0XBYdBluusN9pktPWXLnH14DR1lvEkpNGoprmlXfR9Vorscfrzwd2+yCZZ+eo3wjl+L
	 MU1EuafyfzWU6ACYdVWdyOKi2CIh1/Jz1Mgc1iXQJ/OcJ31ozGlfSaODuf0IxSQn0rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Hx3Iq/Yky3ffLNq97f7kfWnt2AR/Lav5HTvuFyVPFZE=;
	b=KhMWfzJqcn+vg7CI0JDjJn8Lq05/JVYs9L+VEGD8WKq2uvzu14Gc0Kwh89T7/kQvtlmm
	 MvienRG+U9G2HrgT5VBNdQDkLd98jzQcIPMrEhAuzM+G8RFhqm/2K3IjnMV1tdZV4LYeu
	 hwEjGYnQeyovXBabH1ws6Vqu4UFjQnf2bu5m3H0KM7RbCxr6ENc4nkhxh7yWew5/QNqe/
	 AxDmuoqBE9thKgM50JHHFK80UYfFPzMv+cGu3AYDh23im4B1+AtFQSREiGojgcu+o5gZC
	 /hJs0Hj7EMrX5nswZkQ6aksF854jc1b53FCQbY5eJ0+Aj63yhS/5+TqhY/WRxVPlRxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=He7MRgcj;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51784606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51784606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=He7MRgcj
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5235be7be9so380571866b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796578411; x=1797183211; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hx3Iq/Yky3ffLNq97f7kfWnt2AR/Lav5HTvuFyVPFZE=;
        b=He7MRgcjxC/KGp+umPN61y3G93M0SVwtqNqppXywuMXIXxSLCHKL8Wxfj+F3O3IPWD
         tpTeNUvsV5Ceozglz2Amp8e19i5hG5Xz2hVD55/Pgj6+f0beq4W5dJ6zJWvw5iko4pTp
         inxBZ4bC711seIK43W6vnFYaLBrwZxjYf8dLg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796578411; x=1797183211;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hx3Iq/Yky3ffLNq97f7kfWnt2AR/Lav5HTvuFyVPFZE=;
        b=uKZvln2Wz92RuYzC4cCy8UTpsS0FQ89FTKk6k2g0luu2xGCQ+XKH13oLjwdrYIlqRF
         eiUNZ0CZgTgzEGPc1KhoVuNY7vEVkHC+EeEAoE/tP6gH1GGDj1FHIET3jOsTLcjgyiQZ
         jTBw5Rzt49oEP77itEvhRnG/RgXQ+t7hzg6BBx83suD8Zpaqudqomh4rXVSUlYKB+s3e
         XfkXo/xsju1qa8gbcQvGtNuC+aUZNZK0wDARU2Yc7l7IVDtjRaxeI04pTPGSM9qQ39JM
         /pjs1w2ifrTKgABJdiO0D6+tCLzVtqQqP9bAIbg33U4AkMFyVD5D08iMAiNz32CrH6xY
         NE+A==
X-Forwarded-Encrypted: i=1; AL+hErHaGDJjTivwFKKe0NHoGl+XD2vUy5irfdehNnL53t0Jwpz2kO0RXLhyPYADuL/D3nq40lAHhxr6+Pn1Alo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9F/NmdVM0tC0oNeKBmREr8M9+AA9Xxy7Q1Qv7ihbFr4Vwt816q
	kyWMGMwmJxHiMO7BNQ8+TaZNbWnRGqkOhGo2flgpvUKWyhsQhhrr7bqksObLANeaqp5sX4/N7vn
	qA/ecDA8=
X-Gm-Gg: AZFdTZdUkg9Y9DdFgPZq6VM1q4cPTlRzS+dIKTIPLJe6ANuFDGAphslkF41DflPzdyf
	+N7JmtbnxPLKDIxM2yfLLGDdPxfzt/ZwBruxGt/+B5rw1XOuDTNChsAiVOJ5gfbvV3t2hh8zyDX
	/trIJRDe6YnITemJH2OKFrKRTIqQay6eBoKBVqYvvler+HXtLpZXzQ/ap5b6nt0Ss7Tn0IhPWIz
	2thdY5+BN1Md4zTTKS070ToqA7WyWAdRGpOtaJ//g1v9UM2YJh93W4UDBgtWUMhJ0ZdGGCHye1Y
	MGxYE9kWDU5BxBEbTkEqHuvk3NoT+B04xJuTvnpVV2U+KLi+dv2/iTamUH+rlSNbatyV31NWfcY
	bhuPMs/3AkDmjlX8pYLCoYb6EiaUGnpNhs6/CM8Y42G5RpWVQKM5glAr1w7HtO4saNHSLqJHKQv
	tRaPABKXUTCW2qCTn/bKLJnnDXUgy+PKE9cHSjVQxlXQSFU6HdjAnzDCf+Z56aiJ1fdCVcvCiEm
	/1nr+DDOgDke7f6mmz6wtPsOtNQrdiqkStmQs/9QXm5JYau+ITw28pzmLtl7Pn6fN8nIHdmMjwi
	geITrIHH2RMU1TBm8Iymocw+s/F7dYwuD+DM1zUYpeRj2EuemvIYRHYzNVV761vR4AcftiO7TJA
	d7U6axPtJDYF5JC4GzUynMVI=
X-Received: by 2002:a17:907:e8d:b0:c50:4a70:b7f5 with SMTP id a640c23a62f3a-c526247029bmr484505766b.17.1796578411513;
        Sun, 06 Dec 2026 09:33:31 -0800 (PST)
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com. [209.85.208.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd01sm354062266b.16.2026.12.06.09.33.31
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 09:33:31 -0800 (PST)
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso3003973a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:33:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHP4TQGIGb8kgfd221kcHrCi6BzqwRytbwPb7349x8m3owBz1Xyb2kR3UJALUqYt7s4XT4cEEbsydBwkRs=@vger.kernel.org
X-Received: by 2002:a05:6402:4517:b0:6bb:64cc:b96e with SMTP id
 4fb4d7f45d1cf-6bcc1d0acf6mr5013924a12.7.1796578410771; Sun, 06 Dec 2026
 09:33:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203192223.1259240-1-mic@digikod.net> <CAHk-=wg23T4sgfm0EjH=TKBmfjJfJ-pLp6-fySwFRxNmPzZNhA@mail.gmail.com>
 <20261204.phoo5Ehaicoh@digikod.net> <CAHk-=wg2jo+Wvs407PPHTF_RuLh8_z8JhShT-fk33qDmCJ3GWQ@mail.gmail.com>
 <20261206-mokieren-masken-perfekt-1a9ab67b7afc@brauner>
In-Reply-To: <20261206-mokieren-masken-perfekt-1a9ab67b7afc@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sun, 6 Dec 2026 09:33:13 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiFpAs8A23FZs3hTExauwPd4d-Bvuu-Y-oA-2NDKut+Cg@mail.gmail.com>
X-Gm-Features: Aa3M54q2slgllOH-nypfMlKWFp20VkN27VszXJ612PG_yk7-FNEbMqNKFlQCHZE
Message-ID: <CAHk-=wiFpAs8A23FZs3hTExauwPd4d-Bvuu-Y-oA-2NDKut+Cg@mail.gmail.com>
Subject: Re: [GIT PULL] Landlock fixes for v7.4-rc6
To: Christian Brauner <brauner@kernel.org>
Cc: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Lee Seong Hyeon <ihopenre@gmail.com>, Oleg Nesterov <oleg@redhat.com>, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 08:40, Christian Brauner <brauner@kernel.org> wrote:
>
> Yes. I'm appending what I think would work. But I haven't given it too
> much thought so ymmv:

Ack. This looks like a fairly solid design.

What I really *like* about this approach is that I think that "wait
for tsync" part actually looks like it could be a generic thing and
wait for any random cookie.

We have something conceptually fairly similar in the wait_bit code,
and in a few other places too.

In fact, I *think* this code could strive to look like that more
generic pattern:the hash table could possibly be an array of
wait_queue_head_t's, and the entries could be a standard
wait_queue_entry.

And at some point we should make that a real helper pattern rather
than open-coding that model ad-hoc (wait_bit being the most generic
and widely used one right now, but we have the exact same pattern in
the folio_wait_table[] thing, and gfs2 has it in glock_wait_table[],
and DAX has its own wait_table for its own specialized locking.

But even if we don't have a generic helper it's probably a good idea
to at least follow the rough existing pattern of "hash array of
wait_queue_head_t".

Hmm? But yes, I think your approach is very workable and does not rub
me the wrong way like that TSYNC thing did.

                Linus
