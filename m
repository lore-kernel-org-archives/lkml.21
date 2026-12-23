Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048568;
	b=w++bCNs7Gj5D2PnH4hxR0t1AdmnFw7+70KF4J5GCTyaweZl8SPqLsxEozWnbHwwbR7fQ
	 TACtmqvog/n6SFmsiI8u9WazT/1i9CDxdKJv07/22jmi7jQLue4pi4puXqvMPkNGW7LuT
	 oeZtgGCAIOhD0qRmwrQQhDtzHc705VkjUvVGCXfMmLq9+F2Fqpdo70S8SNTsT0iR/MfsO
	 sQAZUgWjqF30SlwyqPuu67Xe73aIkhFxZcwYYizk0AaGi8z4mlf+ahqyp+8F1/su/3bOU
	 4M2ohQkKbptjqUA9zjga6Nql3X/bDXEsj8x9gLKbjXmVhNpbVGQJIybpsgBg5Xjk8hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=r6oZ9f43bXRb+cHyKNuGT9fR5QUWIfvyNIKNhNFzVAw=;
	b=j+cq9KFjLuDVczGReUEsUGnKnjMxpTRCKyF4KljPxyLG9RbNXZ8xmBL2rrh4Vvtyh2R7
	 3YObsnL2HgrXOKqjvj7GczrEq4dDIuCf4tYtbC4Cx65TL7pULAHr5PfE09yaOG2AJWToj
	 +WYVE9a9l1LMHHYBKS5T7nlheyT2xoTFHwsyKGQq5zE51LXg7ZdSoF5cAIoTjGrDuIwVs
	 VX16lB1t1lFpsBwfdN08ajPNWwrnozukbZ8r/S4uNb9EC6cagYeQZNbux+d1nmhXh6ZKy
	 G+s4C5xLMyce5Z8LJM/Pomk09aKZCN7EQGVwqz9gTPpH7UPM9ofq9tW/wZ9r4b0cmsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=djdU5tft;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0A2606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=djdU5tft
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c598e3634b5so394142166b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798048566; x=1798653366; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r6oZ9f43bXRb+cHyKNuGT9fR5QUWIfvyNIKNhNFzVAw=;
        b=djdU5tft7D9J1WNT9w+0Lt5AJ3JlMrwzbKfXtY/ZfENmSKvyTp/xBONPoPvzLpjFso
         0JGYUmCEOdRfC1m0UTXYN4rGfF+MqSyZgRCeevhSxssdyBwhjKgqnVr1rCjogKRS2zd0
         Fp8WBkP9kxd5NkbD/bU3ZSnIrQiU+Fu1UWqLg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048566; x=1798653366;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r6oZ9f43bXRb+cHyKNuGT9fR5QUWIfvyNIKNhNFzVAw=;
        b=iv5uqnFGKgaGvGSexLsbeK6e5S2IOghDQ+EjZ7ysbeD6pSZWUcxKHJ8+6IuwbmT142
         edytOKW5Uf949zZgYMKtqlPRLaPnAuHDRJY1yenyvSjZsiS4qblfzKaDxBUOW/FxBHQ7
         YtMbzmqz9wpXsZhyqmjemIJVRZHXzGVBFViNKoAdMUx+zaxRrG64m/fX55D+Eom0XI2s
         1kPm46vl6yTd6WkKG0LfGeZYlTnyCQb66i2EzN3SgytVyEP58qF0zi+dZaiBxyGxaELD
         sku1DdFcRg8svdNxJHF/SMeWKd7xzg3lsjo/sCzyv9d2mx8/zTsXvq3riGbgZtvIIwXT
         dwpA==
X-Gm-Message-State: AB4q+uHCS6afZ00/dEtZ9XpfyDHjXWfvn7gHJA8eLJ3TtJV76BB8gEfz
	fG2m930IEuqXKa7XHIwuoxHAUZqzComygYqu+ZjaWP9KatYb1KXRzPOI0a6T9LiFo0k+PaXVdF1
	c+C0gSAw=
X-Gm-Gg: AZFdTZdfC3rHwn7qCVdzJO3WNt3jF1qENYjfrEz+0qgaNqnDoUbZYwDrw1SvTsgW+4L
	tUx5UEkcZjwkfUADiRHmdZdu3SV/StXyONn/XFmgTZUN35OBq964zC6JPybX5zyjDC3FbcxH2Vn
	nWbxAK+TBj0BGT/3EZMHhwaFcq7mEW0ZxKQZBhAPwhAdCh5IjC8/CgWcL3/8fW7ZGjhcP+CeD3E
	jqYmGyNtLpS53HvJVPXjCWFh7Mt+xRo6gOw/xMf5gO41s3lBrqjLYhnVGno/AmYC5PYYG+KIpdg
	aM3BSKOwFTpLWq7pYxlT4VRob3bKQQI9YfyCLik8DlaU1czzaCt0RXTXsZbArlnsNqPDJpCgxPf
	9YX1wAL0vFb5H0z8t5x60wM4pRaCNO4DILLJt2JBeTbyf+agnPDt+BoWs4Y/Eijh/0LxgTVUMHI
	AuwIHA0hQ1oBbZ8izR2C1tgsxSBH5jhDVInDciEyjDCIctG28xIzo22dMEKyh+IqdCDptstdSiV
	CrDQIaSlYPJt7/9NFP+Vz/710q23LAYHWMznaCvIVvtYqzfUEgO5O3OiNZpZIFmTFK1MQPZW3XK
	pWfkuIlORBTP5IqT58YglKJt1s962k3/iJEUbtnPx4pfNGNIFKDR4hV7XSZYniVSsqVMJbvx3XR
	ht3U9L+cEIsUOdAZKGWZNW8imnQ==
X-Received: by 2002:a17:907:9688:b0:c55:36c9:5907 with SMTP id a640c23a62f3a-c59ea7f87d6mr457005666b.10.1798048565649;
        Wed, 23 Dec 2026 09:56:05 -0800 (PST)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com. [209.85.208.53])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb184sm346206066b.29.2026.12.23.09.56.05
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 09:56:05 -0800 (PST)
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso2284548a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:56:05 -0800 (PST)
X-Received: by 2002:a05:6402:2422:b0:6bc:9f1e:9f29 with SMTP id
 4fb4d7f45d1cf-6d2fff907ebmr3658506a12.30.1798048564932; Wed, 23 Dec 2026
 09:56:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayvbowP08WEK7QGd@mail.minyard.net>
In-Reply-To: <ayvbowP08WEK7QGd@mail.minyard.net>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 09:55:47 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgwDwJU8N5RPbXLB6qsuM90zzw+xboM092kFD00TO1JMA@mail.gmail.com>
X-Gm-Features: Aa3M54rW4RQUihYL_POxB0Qh1asCM3JDC5_rGbsLDWfi2BIG5wzmQeOjTj292VA
Message-ID: <CAHk-=wgwDwJU8N5RPbXLB6qsuM90zzw+xboM092kFD00TO1JMA@mail.gmail.com>
Subject: Re: [GIT PULL] IPMI bug fixes for 7.5
To: cminyard@mvista.com
Cc: linux-kernel <linux-kernel@vger.kernel.org>, openipmi-developer@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 at 06:33, Corey Minyard <cminyard@mvista.com> wrote:
>
> Note: My gpg key expired and has changed.

.. and you don't say where to find any new key.

Ok, I fetched the tag, then did a recv-key, and wonder of wonders the
pgp key infrastructure actually worked.

... but now I have a key that I have zero reason to trust.

It doesn't come from kernel.org, and it is only self-signed.

And the key github exposes in https://github.com/cminyard.gpg is the old one.

Please people - don't do this. You literally created a new key with
those fancy new elliptic curves that aren't as safe as people thought
they were, and it appears that you didn't sign it with your old key
(or pgp "helpfully" stripped out signatures somewhere - it really is
the worst UI ever created),

So what does that new key tell me? Absolutely nothing. It's a "Trust
me, bro" key. It's *COMPLETELY* pointless. The old expired key is
about a million times better, because at least that one says "it's
still the same person". The new one is just a random number.
Literally.

                Linus
