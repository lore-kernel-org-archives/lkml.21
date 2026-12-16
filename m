Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414056;
	b=b9KkNrQKoR+J+F1kwj0JPPlyzSqC2rR3VTXt1rSg6YMMKBoO44uwAO/XitB38/wK54iA
	 88CVx45/jqh3PPTGLWdEDUFoqhQHoxJsUnC/79haDB+iO8MO5bB6jrfoILeydFiaH2+RW
	 /aWLch+ndu+27O3aJ96MVp98Cevu4tL0BVPG4wUDis04ubP/8wKVYYk/ILAfR6WJwqLqR
	 szZm6LkqBmX3ZBCb73Xq20hW0+J0VCp8Nm1m0N72qJ90XtBkJZtIN585rH/tIcSPWOpuC
	 37q6bm4S4z1KvzqkXC3vylzPTU4mYWY46sdVL+8jxVoxBWjXjSGc2dgo6GmeEFddjzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
	b=T5Hkqi2rJCAGD49mCUZvWsMA4+cccPrwb0OzyKHmEqW5L+imMux4seGXvUB9/p+hof/a
	 iHtKmY1jouQAbYv6MZt9ploZSzYWejMcQ6Sey7fQhhmpx6krtmMxtLxcPjIftjaYceNC1
	 /TDVearImJbAZMzr5aJoYBnjTRyga+DAkrd66624f8xqz68pf/VJfdTF1EB+0me/fbZTR
	 vrNYGhbpACfVDeR2YUYISNqa2wZ7oC07fD6CKMjamP74fltSFutbqrY3cJDtsAlw8drvo
	 F0axEk5bZXkwOUzqCb6p+LzFRAtjXqfmL2oLQHHo1ekC3Lzg0W8ofR+I7sRyeQp607Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oWRJ5mOr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07DD606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07DD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oWRJ5mOr
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f048bc09d7so41765ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:40:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414055; cv=none;
        d=google.com; s=arc-20260327;
        b=UsXw9mpZq1b0hTvjELBex6SWBwyuZQWhjtnxYxnM2vdF/o9P/YrBsaNXPmyeFtJEpc
         ad538LPL3QuMipzl3bgaYIqJxNOfWrl9GusvWpMkWkj0JqhdOrCPWY+dEObcbhcwO00y
         odrlkmOe0q6OOqOIp1oNWQ1fnKXbBmJY35ovKh6fw+y7sG3C/d2SMMSAVolQ6byK9BMh
         UNxwifgfWRaTiytABF6tXMJ6dt1yctKzFL6EAnOnqPwsnTsbFI/88Yvzat16B25l/Xzq
         uJKdHiUzxclkse01eIINonYr+vYqlEKUBc3CoWTM+80eAykKIvZnfnIw4Mg2+GrkITYR
         Z6yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
        fh=VvR7UY2ritY8qvYOKZ32Y+GnXVnfQItU6ir43oIInXY=;
        b=L3ioKYRGvrvyxTlMrlOaAhTEZwSyqp5us9acy5IrHwmtydmR/0ZGwUqufg1WtOnJOD
         QWIImWI9exsEgZYytfniN4Cs1EBPjVs7MZ0IvsDb91rWxcOrbKbkas5sjIhHGYuqFF6f
         zLH/OFl1PeerD7CP+v7dRxumycvVdjCIFHO6joTeFL7AHOBMIjv41PtayBJVsZrPOnWi
         NaEuvxP9nc/V4xPbncqRy0BeHfb23c36aF1N11JlCrJujDaM2Kv2+0mpmUGrAAhLMFiF
         jUJ6OQRXGnKJ/9xFjE4/A/chdo3kzdi8SpHrYRWPzXL2wCBkMum38pjXBcK1QPPErgZQ
         7MOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414055; x=1798018855; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
        b=oWRJ5mOrMydC7AEtvy0mLKx5tr6enqwgiclvAV17O0bAQ3hcAnWRXvbE127Lf7XlpS
         fIU6g3w2PhjG6PkBtdc0/L6k8j7NiH6fw7nAUx8W+sDcPV5sXxzdSH684GpbLAjUbQgN
         oSIcycAewGz/KQPRjud5aE8igDvsj91+NwjLRmQVthNNLx2MIHcZTuRVQPb/4Holku7n
         V7HEOtafZlds6hwWtVxVSB4+W613p1sBXl4j11/RMd3TB9IgTTdfmM5tsNJFzH52UE/4
         3TkzAqAcWS4S5uH7xJWhfJcpfp8sXTYWAqks34eFKR8Jv16TV9f2jydSz5bvAcEsGV/J
         +xYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414055; x=1798018855;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
        b=0fQh/w/hJja07IozWrjsWOgzka5/tb4VoyPFOYgxiNS7hD0CfA+NR7oNrej0a8qlO2
         qEpUJLdZ/O3AYgcT/GLg1eqQmAn+eBYl5B6apGoLfP0puFn87caSeeXdD19EvYxTWvWH
         sPTRkN1IeqxqUV2VzirLCxWrtaBrVzergGbbtfFRmHNIZ+1mzDKsdsUfSrIVeE4w50+u
         4rggb+nagKjOx1tBKHRlxQ9GmSDf14dlK+eiB8AsC2BTlr9RBZQRKlpuIo03uIq09axH
         7V6zSGEz6Q//LYRlU4qa8VH0zyEHcQJkqXbUS1Tk+6MaAX89ZwAlRJb1zJHtZEodddiw
         FaGw==
X-Forwarded-Encrypted: i=1; AL+hErFZExpnsECpVciUtiB08t2SHeOhN6LE6ARwqOvyMiwTYVFlXjmXu9yPR52Qfp7zelmJg4U7jnyf6L8ltNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0cdNRvxNw2ubzoa4xVQSQE1LJaNNlloHmoqBwC2JT/6xi5y/f
	gTUHOUr6Uh9HamHIeNB2IrPgxgFatyAft6+j2jL60aW6FXZgt201Iv8PI44wco57jkj49/iDF0w
	qAZL0GZg3X2Z1yBTz5M2w1AYqO+Sx/bfXOkdxZvNp
X-Gm-Gg: AZFdTZfi6yiV9/6UiJGLD+yRPmTtZCF48O9Hz6kLwAoiFuEv5SHVzjrs9ILsqFcY9cH
	ggPQS00ABiOME2tEyELFlXrNJeOct6rYSrWrDfs+3NxAk+md+TD/OFAE8DD9wU/55O27wQ0Kqnb
	JWAjne5wYNtvr4CPo+n0hZPu2dbT/grUvolmTQpdQau3SOREp8iTgnV37udUZLMoxOLePb6sTRZ
	M2EhN3o/h85uQIwU+Fhk8JAUbzpC/q1nAqZJSwCZRpp97ZuCPoqGzg85RnUzyYNPV5pLyOoEMRw
	Ul+y8Xh2f4dcxVy8wMr+ol7P00Pmo1Oxjxym2YiI9BBhdCKfBbhoGTOQGEVwV1+Dy/9IFBv1rjQ
	NiN59rsw7lWC1gs4mUhvNMpI4fSsJxDKkabHhLf/iE473k+QPi+gj8yycg3NGradTClmlMP5bDD
	UXoXFsU3wuoL0q9P61
X-Received: by 2002:a17:903:3c66:b0:2f1:b89c:159f with SMTP id
 d9443c01a7336-2f5207c69a2mr2101775ad.36.1797414054483; Wed, 16 Dec 2026
 01:40:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-9-stani@google.com>
 <DMXSBWB0425F.1NVVQK5JZ4IIW@gmail.com>
In-Reply-To: <DMXSBWB0425F.1NVVQK5JZ4IIW@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:40:42 -0500
X-Gm-Features: Aa3M54qY6-cektZw0Qbigs2wwjTeg9GXM2YNv39IWrWePd2hUxFbJ2HOtUjM0XM
Message-ID: <CAMGmCKfngRCoE8bYyNWtUH51NSO_Q1nr6X6DFbWVj72XaefpzA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 08/15] idpf: psp: add support for psp rx key allocation
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue Nov 17, 2026 at 3:57 PM EST, Daniel Zahka wrote:
>> + if (!(spi & PSP_SPI_KEY_ID)) {
>> + net_warn_ratelimited("%s: invalid SPI %#x\n", __func__, spi);
>> + err = -EIO;
>
> nit: seems a bit defensive not to trust the fw to provide a valid SPI.
> No issues with keeping it around though.

Agreed, I'll drop it in v2.

Stan
