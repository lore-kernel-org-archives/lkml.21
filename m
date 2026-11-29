Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795966814;
	b=GnqGsFjgUUxUB1wtnXbGcNTcbXUj/1srjOajL3E9f5k/51/bebpKdRRd2SHHZV+uC2MO
	 8oealj0UTYu5T8w5aYCNM8UfBHdV0u7UAsMnOGXaXFAO54cA/kdQY1C55a97KaYKE7VuN
	 6UG6KbJxL/ABqcEx+9XHP1sdUH8TRMhjSKucBu0X82r2VfYEGZK7+nAi8X1UxeCEk5/FB
	 Mlgn2SylQkZ/6IkNUfsvN+jL/JsLYjY45l42+z2/uTJFZ6LdMlJbdMEZhDxpkYV/5wtDR
	 0jvnHAbvHTisHyR5ptQ8BE4TJU1yoGKh9nIqXmSRQfV98BXVg2J75ZcZOrkArcPdjJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
	b=kbRIElkx9mxff9sNgvTZl5gOpvVAoNPl9G3SpQwXpKoEB6X0PKmrN6OJgo+HjRjiqHiv
	 m3wfhwaZA6uKbhSlRpOu6lSwxjafb3Wd5Ptm/Xlehm6mSPfzd4PIuqmb2GxQouYkncxZA
	 /popL4NkfUilFueUViyAvh3u9Fa60jTx34O8zwcKhPLq5AmLYV+oUgCW0qBCzyeBOm9WQ
	 RyneUHCFrvy79BlfJlcDVvAoPlwojpLqYK/I4TuJEfKXM25e3yFYC+Z2ByYKzzoEzV/UL
	 hfpz8Yt7QnC/Ng5hFXavIV3GsjykCoyP+7Llx9N+F9rcA2w1/ONajgqqWUzOL2mYxwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU5dOGzd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23401606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23401606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU5dOGzd
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c14a204305so6417738e87.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:40:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795966812; cv=none;
        d=google.com; s=arc-20260327;
        b=QPcI96qwQpyYXFN2XhcsFVqXvDXbgvdGKmfEdDx67mo0a5nEC3kIeE3MLPJxmrgy9v
         Dk8nWCVh21n8F/7G4jn4HwAy5YRqo++2lFDifHGm4LSnnpEDUlCwDGICkPiw+Cg10ew0
         STfEQ7Xt+QWCXTbVuRtr+IccdLNG28o9hMfrg3DjgHxVJqNWModopeJwUyLb7SsK7Sx5
         fyt+J4J+JEE1FSZQk+6ha1LsriIz7tR68cxVaJL3gbFZ04Q3cR8Cacw8WkGQJbqcdMMb
         e/iMlNaVW+qwwwFgQJpAUKAKapF7ZDJWuyLa/K56OELaAVOQJ5E2/oaBqoihE0gjX5c4
         0ROg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        fh=cUxsvPkJ9gENWswXO+b4Gs1BO/zRzWkMieQKHo7caKw=;
        b=sN6S4uCmEhAQ4TIAsvLuX7bQTW5qPeXl9PqcN1EwL1sWbD4mQ6YZJ9jbzeGiav7GF0
         2TcDnhdkuzjlup12pKV9HnN+DI6j/riQTHBBmZSv8eb1MndN+xnfoBJa1YNuro19fhks
         o6IoR1pWInsd0nyvZRTAmyOJtU6Z8e2WscFSjuWPuePixQTbSKBDs9+Jfp0TXLNeCYfe
         nxNozIT6dmGEI5kFo4jyoPlrkS/nIHbt9wYry6mUnZm3HbKQD+/YfWHZm/uHlW67Auo8
         Uj0ZqosrbLDm64NGYWsCNMbu33//uOUnOYpLMHpGzsUI608uEzBMlFM6f2z1tcJxHvfu
         cUYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795966812; x=1796571612; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        b=CU5dOGzdBPToouiizxd3KxiULsa4i/8yxQwkJaa5puATr1x/GlfFVxUz81txlcSWeB
         5GvG642wx7xQHry06SZL+chd7CKXHjtDz4BQTU5sGIVjKXHAXIqw/Njnjlgy9+icoSHm
         TijUCbkJjcKl4I65QWeQ5EjuGPN94fklNFsFn7o35DAkUyL79coux+t7X2EnNQv71h6A
         ntkPW/h6weOWF4RUc7pWYB/Vg3N4wYGKFvkhusx8MZg8Ct5ooHyBc4x0V30MPAbU5XKt
         EYN1aZAICcThezDBaXPPnf0meX7deqFO61gW7BnsWX1oPdrmKtAFH2O5GtsmZNLhkUaw
         6Zxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966812; x=1796571612;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        b=CuUVQQqJxO+cGsE6elZhAw45CfMU05rLvx7+wR60SqkiecV0Sql+gsblKmghBIJooC
         NUTk3ELJ/uonAjfAwKcZ5Y0HFGIzhLjHcM1sZTUTobchEebeE36ZkOtEUJ61YU6BvnTr
         QXtElIKdO/g7GdSS/bQZb9j5BkfOSAHPpqDRG2G7hCSTr38Zt1ceCcimweVURT3q4znx
         7GF14oL4mZw6f7TCpgqK1SSgIwVOWfPExFP3Y60pK1WgZJxvqign1VX8GmDFzPuFBojT
         IqR2MaYCW06qwAF1n26VuehvEHh3wGkyDmz/D2zGqfyc0+YlzHY4k2yx8EWiEgXb+HVs
         Mauw==
X-Forwarded-Encrypted: i=1; AL+hErFhizPgkjVjt3yLZih/OQvqyKemnTZC8XxEPPVMU2Lxv40yyzIvcx2NqQ0Hwid1eRXAr2xDyVp/v+1/8F4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yWKY1vu9wPoYMI2WgaFBSwl8lESOmcCwU8iK6Qis5LTGDyIru
	hCCqQZYHBLwx0yU4SXUAlugNGhoTUciE1L9Rnxr7vOxTkxLkBNV2pY0Net2zLWA3NQ+0tzhZk0z
	3F6OyCJg9menrlARMNwtFHwavf5wmtCo=
X-Gm-Gg: AZFdTZd8mcuYA0pXUIKI6niBZV11kmcAOyMuq+zLE5GXZ6sW07Kdda5HLuoamCZ+HqP
	YMBR1JNrNpwfpagGzKnWCPiTYje6d0vyh3mrDrYf2fcWz21RntvBRAh9oHVtzbyM817D/IMQWE/
	Y+zLyqKbg8a0qANC58tPp1lAmpj7rw2sUm7O7XXxhWaTCup8JXWkVZjvLRpWfgwUDTtLRyHr+qp
	rGzALXXKMYgCOcn6VWBCNkUt5LPBra0NvcZb6xJHevDwhcGD1a/04/tMFDIpTYOnlzYbAuN1a/V
	wmbJ2D0ZndcHROHh2wTfyVGyt9pWppX+3XrOD+z0GjfsH3YTcvL8fkKxecDxLXN4kSxgdD+yNOp
	3W1NbM6W7oew6dX76QhWRzQ9j2c6JYNOjAubiKYQ=
X-Received: by 2002:a05:6512:3da5:b0:5ba:3fbc:272d with SMTP id
 2adb3069b0e04-5c1bc7d651fmr8765916e87.33.1795966811993; Sun, 29 Nov 2026
 07:40:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com> <20261128235858.39e8e5f6@jic23-hlaptop>
In-Reply-To: <20261128235858.39e8e5f6@jic23-hlaptop>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Sun, 29 Nov 2026 22:40:00 +0700
X-Gm-Features: Aa3M54pzSeN5nM5KeBLPKa-AMsmJPMHC_gN7W7JI7OUfQLL7k80ZVyN7LKllOYw
Message-ID: <CAO26r3T-2uY8QoxucKTPaFz75-Un1968+QR66zGZCXsOcfYDxg@mail.gmail.com>
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Jonathan Cameron <jic23@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Alice Ryhl <aliceryhl@google.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Mark Brown <broonie@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, Shuai Liu <847807867@qq.com>, 
	linux-iio@vger.kernel.org, linux-i2c@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 at 06:59, Jonathan Cameron <jic23@kernel.org> wrote:
>
> > This series adds a Rust driver for the ams AS5600 12-bit magnetic rotary
> > position sensor. It also adds fallible I/O, SMBus access, and the IIO
> > abstractions needed by the driver. The driver exposes raw angle and scale
> > through IIO sysfs.
> >
> > Feedback on the I2C and IIO lifetimes, locking, and device teardown would
> > be appreciated.
> >
> > The Region-based view models byte-addressed registers and is not a
> > general model for command-indexed 16-bit registers. The standalone
> > word-read helpers accept any SMBus command byte.
> >
> > The current interface is intentionally limited while a Rust regmap
> > abstraction is unavailable. Feedback on whether this is an appropriate
> > interim approach, or whether the work should wait for regmap, would be
> > appreciated.
>
> Do we have any like timescale on regmap support?
>
> Long term I think things should go that way simply to avoid duplication.
> Given the rust bindings we have here are very strongly assuming a register
> interface regmap should in most cases probably replaces these.
>
> The irony is that I'd be much happier seeing an i2c only binding if it
> was for the many i2c devices that don't present a simple register interface.
>
> Note though that this stuff is effectively internal to the kernel so
> I wouldn't mind going forward with I2C register interface now and
> then flipping over to regmap and deprecating the I2C register interface
> later.
>

Hi Jonathan,

Thanks for allowing the interim I2C register interface for now. I agree
that regmap is the right direction long term, and I'm happy to migrate
AS5600 once Rust regmap support is available. I'll link this discussion
in the v8 cover letter as well.

Thanks,
Coirul

> Jonathan
