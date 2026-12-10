Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937592;
	b=bSMnvFq4dQm8WKan7e14VfrX0EkLQqILWweA2ppiGn9XsAZ4rCo28zi/6gaAOzdkw2b7
	 J2FKFPPL0qsZc0F/9EJgmiSvhquxzC47ziqEDXZZDAXZTqA2VdsPinXKtkesmh6fGKwqb
	 ldCbdEbKLbBLRp7TEUOyZH6KTYFbEaZuB4xR69OQzQK/MMkaMA0GnjP+FpbezwRoT0Qmf
	 q3KA/UgISmrKtn3gJQlSGxdu5d/+M4REn94/bpu/W4UKTTd+ZnOWvZq1qjpZ0OtDEnJ6o
	 pQpXeVQTYZngpsRivN6SQebZcKzKfrI3KLhnmtMj5QbFQ98MtbPzt+xt8SNLB8RlP9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
	b=nrpfsqqyiJcZQ01JgasqnOW6s0bRlpsjO+RBaFMyS+IDKg9lz4MDL1GgBkTyOzLHLsBI
	 OfmO1TE0J5vaTA0WJXXBE65xZa8uQz07h47whalh6tfIhoGCltvmuIobalFsH7XVnwXS9
	 PmJEYXk2Nihu6OPXizbNTH6wAl0cY7j5WI/8dnU+DBG7mQe8uhxstnoajynTurlly5uuN
	 nwSVbwCylXHZKIS1XhLuVU9e/4VgUX8FxHimMX8ADXoBm+0FWBLuFmNQJygoYHd9DJFsw
	 Bz6BrJYnCf80VGq6eq4ZC0zpfD0Z0UKhsFcmlQRqORl7/CdknlJmTaAKbzr98wUz/Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XQZL3EOw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C1B606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XQZL3EOw
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so298975e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:19:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937591; cv=none;
        d=google.com; s=arc-20260327;
        b=J7bs0tIWnQ6sLqC8Wq5DwxzdIRglQW5J3w7H49MbN9eyFlElkWA2hskqNhbec4EJRb
         9XNmqU1gIldPGI4AUhiGpYOLpWwQ0G/PRY1mR0kbDQ/ChT0wQJ+z1nvkfO0jRtrGyAt1
         jY3jr0BVOOHCRpgYWwvFO2C4Kb4JwD4l8safcwS6fOk8pBqgzwhcvHb0jEhziadIyywi
         dw/w0ypJ9pKsZ8ofnl5namg8chMdyQNM0TniNRwf8pJagkzVSAqY4UD+/qwbA3Pyy5ye
         VlyjPafgwt3ZO+C5I8WLk48DkyeOIq1xEtOwP77vHUUVF/fZZPVbmhPoyQo2NzxloNYd
         EjgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        fh=yz1DFQh1MgVbgQ0xriYnhwof8wrl7P8MkCc3OFFRTqU=;
        b=GDfwkQhGY3DIw59dLzylh8OIkTLY/g6ZmtEUd1ER5VXgp7nqo2oFOBSVtQYBGbn2CW
         0IblelC4d2lrWL1cS4Sr6zn6lXVbF5ivU8j0gqzNUoK+ZZfvHoo8lPer/EtBAC5BpjP1
         xUgE+lLUDW4TR1BP5EW3B9AqlBtQCMxI5kjKEjiJFWzuPQMuxHE4G4A8RE8hBQp8ZzOF
         Xq0vqMovR8rAwdxoUvV4HgnPmEnXswIc8yfJPeRE0j7i+UNqRdBpDlMcS4JqK6i5cpMW
         su4PxmPQRtk4Zj0RlXgeT1SUkbzS4MToep+sJtsSAF3+zegpXQ8aGB4KWUG2m9Nny/dz
         Q2sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796937591; x=1797542391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        b=XQZL3EOwN1ysXu9Qt3oyr8vSzTMAQVLn7QSwrvwjlOSVqFd1poF3ozn4MavMvz3ZoJ
         0EsXiF/mC5gt2Sp5TIqOU4oBfS7w5gixjtwzeAM3s8xKQA3tZlhxv5JkAvQl/g5cSkeg
         3shyR5zaOPH6LKpYdp/egAIUNDhFQX2Se3+rrFccXCp9Nmod5/bUT0TSRdppi3MGwBlO
         6SpWhkbArmLYr6fX1xYCBUbtm3yZd0AGqlIvTG677LHZQmQOAJ2DP0e/qIWnrtgKRS5n
         GDKcwdPx6+RmX/S8TBcvte1UQ9NoseSb6+5ewYunQ8ox31f2WpiS6s2yOOjPAEaRq9gE
         SrnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937591; x=1797542391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        b=F09eYHZSRWOVTWEa+5jcGdxamxiY0Q1Qb21uVdvD8ZXNane5odt4yfkCwF+9aUpB+E
         HwbQ8Gw9cidySyhgMcbY8TuUgQ5N3L5BNPphEZ2CRkpOQWxkzTeItQa+B+Joc6QS5DAb
         EYHVdB+98Fhch+MeU+wlwXxg4RS3qu+XUIG6z/Rpma9how7v1TAqEQMJTnQ0Ry9nRtV7
         AKHl/B+l4+dqdCJop7iVcppJSVsR/H/CviBjh9gMyz4XKNcb06dd1jzwkoR0n0m1s3Z4
         sCFTHYyLoFbhB516w5LO4Qek4jSQmvVZU+PQ6sEfE4Aelrg3F48fuTzSJua/oYqGRu5V
         rs0A==
X-Forwarded-Encrypted: i=1; AL+hErFNvZYxdxav3HkX1EpDg0YPjCHH3P2XLNvvu6JxZiiqAigDy/1FPqD7BDOhBS4r04P7cIbkLJExk9RTZRA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vETUhi8lHOBzxdljm5WrRYWrrc+4Tmmu4og/mnlzmP+neK1Vs
	0sb+oyA04mC8nXwpfeTBcoLUadvWMkGRv9Lb7FFQrw1vBFGGYo6rR7DZV025KdtF4PKd2YkE9EQ
	MMkVK9rFUBw8TCJYPTymIZy2vhGZj107Xqms6YJY=
X-Gm-Gg: AZFdTZdlzLijoZkb7AcSNtDNLCTpaeli45+EIu+Sx4herKGfBFkOpY6aAB5F3MLyFUy
	rTtaLjxcUVHx3HoAKTyO+01hvfvY5sewUldLxQwEB+Zw4+fzKxDv1o6MVsJuLjvK5i/ZkpGupxQ
	6hV8QOieSG0jeGza2rWDqfrI8UBvavvSOq7+f0gMTmlx7Q2Q2SudlM3MNlyib6uvZPJiiXgU2xn
	TwqKZQ+3LVYWaREHXuwkWIPZH3j+D60/L/n7GGMDJb8nqmGwbyDJMdzj38zXdFj42SQbZvWIi0s
	zfiM7tLNWuhAsxWOqgoezDfsukLlwA5Ilvv5KgfndPd690vnG03Wo8BJM0uertjAHbHlODGJngA
	9KGVPXG/ydRAfsbNup1OF9OYzQQlQqfHqLyN2EobUcj1MkpronPbAxhcK9WDkmcrjX1/RAu6e5C
	0Lpcz1R3yo0rZ3ybSza9aR6yZDBZ5dYulXWZp6hwf8Cn4C/3/6AnPHCn/R+9CZEFxaB+4q0SeFm
	AyGui9SLS42gAQSeHtToDGB8X7Rqu1FdUAWNnnxdvUhnoMlcPZqUbOXHbI5aXJNfop+BcAdiAE=
X-Received: by 2002:a05:600c:4e8c:b0:4bc:2633:65a7 with SMTP id
 5b1f17b1804b1-4bc279fdd3amr11000565e9.7.1796937590409; Thu, 10 Dec 2026
 13:19:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org> <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
 <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
In-Reply-To: <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
From: John Stultz <jstultz@google.com>
Date: Thu, 10 Dec 2026 13:19:38 -0800
X-Gm-Features: Aa3M54qRPIYIu7CCymqXbUPG3MIA5Mv4VkGdTywOCwmiVFHqvLKnd4ULa8FFjWY
Message-ID: <CANDhNCqB2dmF4sHE1gY3peFVUBJwQ_ed6NpJy9p1BgiLTA=6Ww@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, 
	kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, 
	hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, cgroups@vger.kernel.org, minchan@kernel.org, 
	raging@google.com, ishitatsuyuki@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 6:51=E2=80=AFAM Liam R. Howlett (Google)
<liam@infradead.org> wrote:
> On 26/12/09 12:56PM, John Stultz wrote:
> > This may be a little more complex for applications to utilize. As it
> > seems to require them to always have an async design around the task
> > being stopped on a fault (potentially even after UNFREE was called)
> > and having the userfautltd thread to id the buffer and do the re-fill
> > (or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).
> >
> > So I wonder if it might still be useful to have some return value from
> > MADV_UNFREE to signal pages had been discarded?
>
> I don't think this is too difficult to add.
>
> ...but the migration of entires will delay the call return.

Not sure I'm following this bit, I assume it's the cost of actually
evaluating whether each entry is still there or not when marking
UNFREE?
I'll let others with better context comment if that's a problem, but I
suspect its not a major dealbreaker as the old volatile ranges had to
do a similar iterating over the range.

>
> And never written pages would be reported as a lost page (does it
> matter?)

I don't think so, you have to re-fill either way (or intentionally get
zeroed pages).

thanks again!
-john
