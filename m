Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143428;
	b=oNHTRbcmnry8qEguGYSfvQuC7LasRNzpDT/e01S3V/DTlCl6KRRtzKY+2xf7u4+zjTE6
	 Se1SxGMrdS9tXPPkLVUWBF1+WhMRN7uf0dcoqzpgoWPczyna0LaHBZnSJHKX1oOXM+qCM
	 kxDPMRh/R95+BLZKD+TFmcg+UVDtudEWGQJRwIBVstYsfQJD2gtOmFuUv5WcQf7BbRiaU
	 8Oh8QVaCh4HY3K6V0kYCj0E+0p9k7Ov17BGHsoLEfomyM62L8gWaLaSsNIeiwldF4BeWJ
	 2fMdJP8g0zfhQJNpvID8OavcfWC4ss5Jqj7anMm7Ftnv62AAmkjLQ7BIxPxChN9sKTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hyRGjo61IQ1tKfu/JIqx+MEKXNNMBLnE8jWHot03MuY=;
	b=K3uaIkAXu4al4z0qHxeJkvEF41jML1N/IrYkk1ZrwiiaJ07+K/LUwpyCBY4V/LDyS9w9
	 Gte2Y75CnnedDTR6C6uNPu9RhCQ9E9nJMSb7fza3VlcygYIr8XunszjVJqYzJHsEuwj8E
	 kjW/KlUOXGHe5s2wlwH3SdSnM7MlBDzgp7t8YSqrTTUYfRuz87YOfJUfb8FGO6Qs2Cn7I
	 ftdnAZLAP2XtI7r+2xdtK4RYq2t9thqWJC4UrAdR1PJpAS0+SEmBjDmE9HXCIdNh272G8
	 bnNzUvq/Dn9Kp70nUN6Z7oz4MBWElD4c3u52paMDlDFbavJBQrfhYnWAcpUrzx0BqeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEiI5ra2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40EB2606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40EB2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEiI5ra2
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3adb75e65ecso8204351fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:43:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143426; cv=none;
        d=google.com; s=arc-20260327;
        b=Pc695w7t92h/EVk1DlxMLbqU6LdEfVV3Jkgfs1fM0CXFpXHxk7z6FowJuM6RSxSgcp
         rqbKCPnJxFMkcOITQnTcMuHnbs3c8kW8SQxNSsTKdMNIFZzu17a3rzu3oNJRyizsS2HG
         EfzmsdhrRsJRmGjytAKcGW8eKuF2WekvD+6G8nEAY0AFu5FqZeGpiT3otG+ibkxpiGsB
         xiROwOGZHv3gVncoPZA6BX9xNzditwgFSJ2jlp6fMQvO1QuqE0+8mlaHkEyG1LlMdyJs
         AT/GYQI2BMi5ORUpAhtTsxAcv+OkZcGZEaygGdaXPQS4L+YkObEkptwb2f+wlF7iaweP
         fVKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hyRGjo61IQ1tKfu/JIqx+MEKXNNMBLnE8jWHot03MuY=;
        fh=kkbvToWOYyghZ9Zz7aA0VaFTn/8U5g4Cc5jH3PCXs3Y=;
        b=VlqOS50HzAk2FMygvb8pzsf7DK5/A5CSYqhjuO0wbQp/lQVZQ9CWkArjGXrql7vq52
         y1hKO61cNxgubEL1AapV1k84RqPrTAjeuWxS1oOAESkxk/sEvq6EhRPGPnItQR+8DtNS
         olpdfbNpGzp508rfEk8UIPnZ2B5ntWcjjUs+lSF3ggyKe/iE9nbevGPX4kT8JwHGniVn
         r9Mdbq1Ka1cy3bFoEafQlAMl/Vg7vIDdV0/xBDl1zUzpjQ3pW8c66fepbyB5yrh1I2No
         Qryb6HhB6AtollL4eMK6eNRSpDWt1YMvnH4jItqKR4VNkL3IJQP2uO63Cb8PuAbqMI5K
         SPzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143426; x=1796748226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hyRGjo61IQ1tKfu/JIqx+MEKXNNMBLnE8jWHot03MuY=;
        b=CEiI5ra2g97HyktFi/UsAHAiQps9oD3l3j7kvb6sA11AY32lsiAnvFxUaCr+A0igY9
         g60WY53vL957iPf7BuKMTchF9EzC6HF9JetdiDkOSGK930QWhVQ3MQEKIbK1vzSNvEor
         FgLXBrwblCf7TYrKqklPhXzYBEVDU0IClGqnzm3keEB7fsIzXbQl0vJ5s76vxdl6N669
         /bYM0abCFiUkvI2pGtNznNljMybG1N+Ae/iJWtmZftLLz2q9NixBlwBzy/nEhTHkCA+k
         AF5f3QauVAFPMD9mZ10w0HVpue8jReR0K7TxIQeZIOt7eKhGN0RDTBrXAzl1RsVeFjvl
         9qfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143426; x=1796748226;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hyRGjo61IQ1tKfu/JIqx+MEKXNNMBLnE8jWHot03MuY=;
        b=B/lyPHigm15A8kmhQw7Tp96INAVaKetKYG1WWUnTlCcdW+Kn2Ri9BYzZEyyGclzKAP
         h0q23cNHqbhveIKoMDIOMRL77gcBhd5XKmn2PtpCGK1oSndxvOnNGzLcRYViOV1AU97E
         /iHs4chFHwVQOxJvv/21UaU1b3xR61w9126/5BN81YUWe6tt5uGmpTsccGGcmjvfC7gl
         +bhyjw5y3wgbdpSBfdw1iZJDIfxvoW484LWiK0TIJNzMZtXvW4zYrzeQ2wJ+mgkFAawh
         RpAvbKgb1VCK0HpiRQKluU6DFpSW0+m8IAZoWysKaxtZeExAfFaaVh97GSMdHiSv1EsT
         sBYg==
X-Forwarded-Encrypted: i=1; AL+hErFkzc1pDayAQWt5G7FYn4AMJDxHm2X88Yby3eVylhBkupzTD6D7w7D4uePvfkVRRcLvjF5bi2tKpn6WOjw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NZoo2C6QtgE7C61/hQAkqmKh+AItlcBTrnduoNVR0Oucv89Mn
	nfjKyMq2s/2b1hWyvgCkI6Q5moTc8mB4vfbrkTVmUQAN3qE059FAhGGUaeVThbgS9SG4RLAR6FZ
	8Ga6WsU/8kkGYVyhdpB//cQZdeXQp1t0=
X-Gm-Gg: AZFdTZcK32MVRM6S2Z2b5lGkuFdc79po7x6W/2ZuUzGfR1jgCOV5w2ysuTzmgOH/HOg
	nYkUznUvE3M6TS/151m6ZiEG9Y1o6w1PcdXHj/RCkniFFmSMPu9oeoMRdNSKNYUOdXIFB4ABI+j
	6Ldi0IzS6lCzxYp06lX2jQZbIgoWqPnYim9JP8UQatjCjWxjaPafPKT5kjo2tBWZAa1rgzKRgmv
	rwkkIKFRu5f6zAEG5OzW87iZpXaIOn6xMAJH7pTEbBRhH3IIhSWwLjG38bWqkwweNIcO3dgA9xn
	Xo9aMK5zmrxYv772Or5EQk8N9TagrxbTkwOddynF5BVy1J0dWyFAHBVn1+uFBTIHyudoPh+TlcE
	VbYQBDAQYcOCoM15yzHshJDWdiU/4lwZkzZ+17Nyl/cVXqZ3X97b2E0Oo/eT6VgMDNLrwDKPhwY
	3ImRkksMeiXXTdLJyh2w7PsuAIN8457k36W3pJ1StCiLLpPsB9/37cwxVQFDRLZK0tskKndesxu
	O/83HEFxSUH7G8s93FQSPsH4E8bY9x+SesyxGpCwgqPU2U8+pbQwhskqyQuJYjoA+I/iHku
X-Received: by 2002:a05:6512:6313:b0:5c1:ac32:9904 with SMTP id
 2adb3069b0e04-5c1bc80e619mr12073298e87.3.1796143426121; Tue, 01 Dec 2026
 08:43:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-formatter-lifetime-v2-0-e216d86ffb57@gmail.com>
In-Reply-To: <20261117-formatter-lifetime-v2-0-e216d86ffb57@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:43:34 +0100
X-Gm-Features: Aa3M54oWmQYdxUN8rcwJzl8mDoV8qQ-WQq4DChS4wHujPdIMWgxkT_K8SjP1-5E
Message-ID: <CANiq72mDkBkPAabVt3pO4vgzC7gemAva-ptxFSaqDXUFFyHfdA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] rust: str: tie Formatter to its backing buffer
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Georgios Androutsopoulos <georgeandrout13@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 6:57=E2=80=AFPM Peder Bergan via B4 Relay
<devnull+peder.bergan.gmail.com@kernel.org> wrote:
>
>       rust: str: add an example for Formatter::new

And now applied (just the second one) to `rust-next` instead -- thanks ever=
yone!

Cheers,
Miguel
