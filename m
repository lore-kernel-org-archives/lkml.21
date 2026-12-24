Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134216;
	b=33S8wPsfYjBnSeHiRhCCWFalmADXMJPDx1ueRYzwDPyMQiWt4osB/oWVSZrzvkOtVCj+
	 aQFFCYUJt6l+OJFj/UD2lqcSNVw6Mx8r0uzwuvyMvMVqB83BLlFECHvrTNF5TrntJnfry
	 ku8PBneLTCLIJ+DaiJ0hhZEr0tA4UtsrLVAFVg2Zr3ar2bFmnW1U6bPcNzGH51R7UVuiP
	 1Gyj0b4shxhEdyai7bofG8tAOJUHLhg9Uq3k+2v4lNYBsp/7iWUVFHSkvvgCDEYyY+p0O
	 d0mvGE2vy763ljtvEQqP3J1VJB/2xk5J4+7qRW5Z4iMRRzi3ukVvSsVD0/5aRReWbbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hLXpwAgN2ZPr7bAE9LAuaeH2nCvjgIP22NQ0v9XETuQ=;
	b=lIVhwIGbqunl/95z38djyyhCJFySm/pvMGC5QSlx54Rz3CQzg4vYGTTTK9awvHomh5TY
	 hld3IqrH64/O4JWeoQUibmg1MQc1r95s1/O2ji//RJN5zl/9ymzSD6Tv+cFJWKb6LFWgD
	 GTgoS48dikO34PqH74gFeTp3kNZaX0U6G4LGDBfFxS4tAImJL7PO8pViqfmJVKaP8ppor
	 MF0T6lYzdxQtLvQ9pomwhIbcNPWjqLqRMI8B7taMdAK+1CEEb/MisGDsytau4xygxXJU/
	 e5O1Vi98mePyvkVc2kAAUhhzj6VIs4rX5EI5NkUg0tu9tSbYr7OQn1cMHOfn0ot6X5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=DlBPyvJA;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD13606A321
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD13606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=DlBPyvJA
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c530a7692bcso358914966b.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798134214; x=1798739014; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hLXpwAgN2ZPr7bAE9LAuaeH2nCvjgIP22NQ0v9XETuQ=;
        b=DlBPyvJAyuMoADNRoK7UiDjNlKj0nORSL6a3M8WVdG9xLoQ0CnHbL5eMNx/ljHu2/7
         nfNvkbpveskFgYCp/eK0ubpMo9j+GhcEBEPvIy2SNo73p2OrdPlqsLiLuAUirLoyo4k0
         6/pH15moj928b8NjJORJzv76RV1RgYw20qa2Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798134214; x=1798739014;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hLXpwAgN2ZPr7bAE9LAuaeH2nCvjgIP22NQ0v9XETuQ=;
        b=iZUJ3z+ZlLZBebd4WRsOMFJ6XtgsnKwNl424izJuaxeTRVrVaEQZgSWOg1BVnt2h0y
         /DI05tHmQ1DX5bApRkwVIopoL7bFyRRSn7bWU4tKIhDxe9+/4GH6gGtXDCn6TZ9LK8CT
         roT1hiRc6JxnBh5/ud4atKOFBQd0fXsEEx8ZUPoL5k3hMWi0eik9kSxTmnwRAOrvjce+
         28s96dy3nYeEn8wAkiw5yrjIFM3Rm8vfWfDWQQ0jEHqfZUhRRwHZWCr9LoNYARQAvZHb
         PS1pCmHv+8MFPd0STU0lutDccoAwap96FsDTubmNM/QWx2BBnBf6SF6NmLGotsOP1pO4
         XkVw==
X-Forwarded-Encrypted: i=1; AL+hErEpV4BpgxONXs9Vlc2O4EzYJU2antESAicSzp5tFNC7n/kP4Zk00Bs0BGa20J9dZ5FRwm0d2ImmiqS8JX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrpE6jHtweLas6QijAyMmrtn3Jq/XYJ1YvK8cqsLckTcVuQEsO
	ZXoL3lcGN/HjVErIuGpiY+quU2DK4JceKX+CMYKxqekrn9GPBndwmEcCkI779NIZU4Ib7D52Kj0
	8w8dxN1uZAw==
X-Gm-Gg: AZFdTZc/LqXoyQJg5CKiXVjsb3cbTdL/5nk8YzkNm/gDwS3Gz8QRP7N6xulGuoan/iA
	Nq6YnSf9TEqbNJXTdfhju7WvpHv71xfwlM4dJ6gUUbAkXrm+eu7SS0NJ/2DSZACa1euCS43gVCJ
	VP9TkYUKmgCniwuefFtAnyxXu+XLb3aKeur0clZkJxg0uhcWqMI6xzkWY/484wov91iLQ2QPPNp
	rQrXP0f0lfIkdFPEbWgNbPfu6XH4by6887SPBf/o8l4MHJxKJKEsYcbuX0vQ3ipK3kQ94ciuccx
	tDWqWe0MIppYYWs2dniFYHGEQT6yfH7IKiozNbnIu3WsXjtf5lJ7FSbZwaDhqJW44OBweQv7KMD
	teaxilSAt37lBYRa3NJn6O3xDKGnJjctr5YGEE/T9Qdcfs990ifZYdFnwjtFgEAnjkPcdHvbARL
	xDeOgvlEMZtPt03OyHzoO+Clc6SN9FaEwxrANqNI/A1miAgEJzTn+BsGsuVkvUs+UOGT6M6uYDP
	5EEAB8lQCwXLyhLcMHh/4r9Gjen2FkySQOaDQ30xbKsjZ9R/642KkssYBQjtV4AyrBeiYP680j8
	eYM/ArwswuEoxl5G1zBZ7QloZZfZ5yiKt79xv54Br+DnDXr6PDBwueQNwf+tzmTLlbwamD8dTQ9
	B+lzjXeiLTWTZPXqJ/DVgozYS
X-Received: by 2002:a17:907:b41d:b0:c59:a8e0:5280 with SMTP id a640c23a62f3a-c59ea82a182mr614149866b.32.1798134213852;
        Thu, 24 Dec 2026 09:43:33 -0800 (PST)
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com. [209.85.208.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f32f0sm456976666b.45.2026.12.24.09.43.33
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 09:43:33 -0800 (PST)
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso3484263a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:43:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHUitQ/PCOuECULUmPmGe9MOjsfz7Hpk8EoHiynRNsyRHmZihm487cpGnXtonCUcY9p4ivr7h/kTWuxYKk=@vger.kernel.org
X-Received: by 2002:a05:6402:1f0b:b0:6d2:72f5:2ac3 with SMTP id
 4fb4d7f45d1cf-6d300275d9cmr4911654a12.34.1798134213130; Thu, 24 Dec 2026
 09:43:33 -0800 (PST)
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
 <CAHk-=wi7UjOGpZo25=pBqwdT2bZmHk7j9AJ-eD7ehuCZZ-zbHg@mail.gmail.com>
 <gmail-patch-my0q4mnq.r44ax03t45gu@linux-foundation.org> <67522afd2898fa807fb6145bdc2b39de08e4186b.camel@kernel.org>
In-Reply-To: <67522afd2898fa807fb6145bdc2b39de08e4186b.camel@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 24 Dec 2026 09:43:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg1-Wv1crM4dgAKjen8t+a+r51cs7=yzWVS3xnnKSwHkA@mail.gmail.com>
X-Gm-Features: Aa3M54r1epmi116j1f3S_FJFF6z_pbce7hc8ostKVyaD_st4BEh5j8p2X83KNh0
Message-ID: <CAHk-=wg1-Wv1crM4dgAKjen8t+a+r51cs7=yzWVS3xnnKSwHkA@mail.gmail.com>
Subject: Re: [GIT PULL] Please pull NFS client changes for Linux 7.5
To: Trond Myklebust <trondmy@kernel.org>
Cc: Anna Schumaker <anna@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Tim Menninger <tmenninger@everpuredata.com>, 
	Linux NFS mailing list <linux-nfs@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 24 Dec 2026 at 09:10, Trond Myklebust <trondmy@kernel.org> wrote:
>
> So... That bug looks like it could indeed happen, and the fix looks
> correct. However my own little helper points out that there is a second
> possible loop that would require an extra change to
> pnfs_clear_layoutreturn_info().

See, this is why I sent that patch out instead of committing it. I
just don't know the code.

I'm assuming you'll take care of it. It doesn't seem horribly urgent.

If you want me to just do it after all - with your suggested addition,
I can do it, but I'm just about to shut down for the holidays.

                 Linus
