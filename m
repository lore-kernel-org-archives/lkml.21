Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064930;
	b=Z44NHMMyMOGGt/PlLNwe4TtJQ7tYtSeRdyMvxISmvfxzbHFsF8KhoKmUH10S1RgHOHGw
	 zCxQ290Vx2i7GmIxoniXrX7jgK9jJ1hYnNRwartisIWk34xqigw6dOBqO+zEK0XwuqWB3
	 eGR4+C5XlWDnOgCCEuCCWqVhLpa613nD9aICPkcVARkXyDUMJJGft2n5z7KDAvlJX4ULZ
	 BuCuGoHlYf6FNbmyMnia02TnvZsJXivmUTp484ObH9OXft9eYWBjyYZHEtvol/HYaExAl
	 ihwY1ZHqFAYE8s7EbrD0T2Ym515+I4o0jtrifcZ3mH9mOTZMZurjgdzsjF4HBl1QtiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NtsFrW0kdHqefWAlevo67KSF4XyCzU3hKCd8uL7s5O0=;
	b=YZe96hidgQvnO+wMW9++ZJWd7JsdAM6s1xa+X5e33CnwdPit7ryZfcLWTyGu/CMd+Hcj
	 LikfCOCd8/YXUy3C2XeM9jqDH0PAAKDBMk7HsGRCi1WEGlivDNvvDTw36kwYZLCUWusiw
	 A6RtsKDdPoFJF0w5kQKsXr5pGWJ1IT4dUIYJbQkTwJfEUIkzADQVsDG2jaIAHlI5jlxOI
	 zz654jAY34reZgCkZ0w5lrexO8j9I/qR48tvcrvawBb2of4hYW0hd87hpK3mF0YFeoqG8
	 JZc9hsuaN6/v+urTtkpZx4zDee02o/x4AmEzyA38PkEMlnNZrPsasLiG1eWfnkz7QdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LETUGdaJ;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E88606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LETUGdaJ
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so2673619a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798064927; x=1798669727; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NtsFrW0kdHqefWAlevo67KSF4XyCzU3hKCd8uL7s5O0=;
        b=LETUGdaJCaWMZaP5SNmsECPnHm+cTYsTyWP0kT67QFK5sVhk36uzN2vIOyv1J1nObE
         KQdwGxzSbsjUwuoKxiSTQDvXcX81Cgnslgn68oelymZJquk60n/S7zCmcbREIhkLGBLa
         B/gMFGOOBW2KKZt7luvI+nEHIxPOzzwie83ew=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064927; x=1798669727;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NtsFrW0kdHqefWAlevo67KSF4XyCzU3hKCd8uL7s5O0=;
        b=W5a56KLOjDhKLIi6tQIzu8G3vjpKpAzhoekAz25Sc0F7T3bvd1p7dIl35MTLrwyFoB
         5kCxOc1CwxdyW7k3zfHlsOfCOA9cVC+ql4tHZ1tP9Tgu3wWoiYGOECTLximZQwyc/ZwO
         7XnMrPr8Zbb3lmzla0PGr+MYs8MI1PKjLGlmaskifFzjPC2o8v8qrFaEQvTlnQJ7Wy3O
         wA7gtif0OM973Qwfvz6U1L4NCBLLMV//6cjDekG4xswnV4StAatYTga+6sA1S5YBqEg1
         lkdwkeh3QivMvhGGDn/vdoV5ORf21I7QEowIMLWTU8e/bURbBfgpV6aPh1xHNc3hqXNR
         jbzQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ30l6JRPWRPei8Qk/NGDyZhtjAjft4ftEnlt7Ah4KsEq6p0GzbgVq8r7NQcYfEWuOmHAQj/uhx70azGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjLF8k4VdBS3RKZxnQieHwXYE8TlUFoH8MRJ8AfASWMSxnD0n1
	C0pl9TFRS3Hpj08WEhXIFs+TSLZfvCWJvKtC9RZIQEzn/2sd62bj+ZYqEOOctf5JECe7y8x4j5L
	hoUWgZ0g=
X-Gm-Gg: AZFdTZdOc2Cc4X5rzFpY+WHkpbITUJ20NPXKNnYPTyOYOxFs75Plxhcmr1Sigrzbo+0
	sqzVmlGxevGUMHHtvXOgdoUC2ntZzboxSoi9Ng9perm4BAbnE3ZYU0hx6on5S3sShDQxVlVGKTy
	gm4AC/znHRXEGXpOTurDCTDHXahidHzaCnc7Q8YnKeOi7MIGGGrKPv2YkqWXcFkNc5pynlzWL4N
	bYLbCvtbcAdLQZKjYLhD53H8Ygg5mTsxB+RmJ7dm8yiV2LuiVio/ercMdZQ1zoTvbvt7sdp9CX9
	FHBjo1dkstILX0UGgGI1N9V0Sn0uL/JRsUOJHqMWb55hhw7nl/cXC7OKcBf9UYcTHPotjuw/VVd
	WfSsRYrRlBBoxZdQL2wGQ8nU4psfuJH5qUtj85Db9qV/mw8o/l6I2XxHP7lGEZ/H/KMD6CkUyO1
	+rlK2zcDtUF0iiYBrVOtKjoH7zduXcSN7hfWzLpfGIWdXYyDDVtSOdEVvPDpSbNIk9K5iMmyrQR
	UiCgkIPm+/tuCRwUjz1ECKqo6RX+Yesf3KOkRRH8gEGysCWH2W9lqI/ION4lQNNDXFuy8e4KFUd
	Qp+pEDY+IANVaEXfzV3O9gX17QjD9/QftJN52L/K39V4/7ujX8hvRewXApInPVtiVRwOgYrF4kS
	f3bEDwLF9I2f3ubpBtYc5AEYy
X-Received: by 2002:a05:6402:11ce:b0:6d3:e9b:f3a5 with SMTP id 4fb4d7f45d1cf-6d30e9bfc30mr3490330a12.39.1798064926975;
        Wed, 23 Dec 2026 14:28:46 -0800 (PST)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com. [209.85.218.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d45a397229sm1174454a12.14.2026.12.23.14.28.46
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 14:28:46 -0800 (PST)
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c525b413cceso389170766b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:28:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFIP1rHV5QcM43cczKh8tVHbVrVdTPCMe38w2GB/4EJ9W0oJdjmIyIjkOTAdXzCH/BQm7DMDzFSyg9dQmY=@vger.kernel.org
X-Received: by 2002:a17:907:da5:b0:c56:5dfa:d22b with SMTP id
 a640c23a62f3a-c59ea80cc66mr474343166b.31.1798064926402; Wed, 23 Dec 2026
 14:28:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayvbowP08WEK7QGd@mail.minyard.net> <CAHk-=wgwDwJU8N5RPbXLB6qsuM90zzw+xboM092kFD00TO1JMA@mail.gmail.com>
 <ayw8W6Q8j8GuTiBH@mail.minyard.net>
In-Reply-To: <ayw8W6Q8j8GuTiBH@mail.minyard.net>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 14:28:29 -0800
X-Gmail-Original-Message-ID: <CAHk-=whyj=Cdj6eGwguTquCqZVMyHihg7eu4vb46H_EkgCjhpA@mail.gmail.com>
X-Gm-Features: Aa3M54qJWz6kaocn69ZSKQenklFsxkAHPma_5rfKsnsvIkOGeKGVfVXJ28B38bY
Message-ID: <CAHk-=whyj=Cdj6eGwguTquCqZVMyHihg7eu4vb46H_EkgCjhpA@mail.gmail.com>
Subject: Re: [GIT PULL] IPMI bug fixes for 7.5
To: corey@minyard.net
Cc: cminyard@mvista.com, linux-kernel <linux-kernel@vger.kernel.org>, 
	openipmi-developer@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 at 13:25, Corey Minyard <corey@minyard.net> wrote:
>
> I did sign it with the old key, but it turns out that keys.openpgp.org
> silently ignores these signatures unless you go through another process.

Yeah. I *hate* gpg. It's garbage.  It was likely the worst design
mistake I did in git - thinking that "hey, I should use that default
thing".  I never realized what a pain it would become.

(git itself wraps the pgp side enough that it's all fairly pain-free
*until* you have key exchange issues, and then we rely on the key
distribution mechanism, and that hasn't worked very well for a while
now).

> Do you prefer RSA keys?

No, either RSA or elliptic keys are actually fine, as long as they
have enough bits.

I just despise the crypto people who spent years trying to explain how
we should use elliptic keys because they were the new shiny thing, and
then they figured out (ok, AI did) that it wasn't as shiny as they
thought.

The very same people are pushing the post-quantum apocalypse.

Which matters for these things not at all.

Banks and the NSA may need to worry about "it's probably made-up scare
mongering, but just in case it isn't..".  For a random git pull
request? I'd rather worry about things that are real, not the
make-believe.

> And indeed, these UIs are awful.

Yeah, it's all very cryptic. I think crypto people have confused
themselves into believing that good crypto should be cryptic.

Yeah, I'm a bit bitter. These same losers also never got the memo on
"SHA1 isn't the security part of git", so they caused the whole "now
git needs to be worse and support sha256 too".

People waste a lot of time and energy on these things.

> Ok, I extended the lifetime of my old key and re-uploaded it to github
> and openpgp.org.  I will re-submit the request with the old key.
>
> Meanwhile, I'll look seeing if I can get a proper key signed by someone
> else.

I'm actually perfectly ok with the new key being just signed by your
old key, as long as I can _see_ that signature ;)

             Linus
