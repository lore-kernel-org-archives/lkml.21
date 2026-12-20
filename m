Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727438;
	b=v8eWftJklyYPxisrBiw+WK50zKl1FScLT2ITKjGWcIYdEQ1exqeLAxhmVlwM4RU6ewMV
	 hnlWM6/vQQdQZxGhzuFdp1kuD/447aSSiV4YNIAK5g9wRvKSH9FW0teusKia7ztrQDvrB
	 bIBMd9i5AmikZhPUHWuCgCqKTtEWGCs0M1hmUChQhhbh4EU06MtOOlHBPn9ploiWk5tI+
	 knGe6yAkvYlfBuy9iDcH1vrGXNtzew0/LhoTwbP78yuPz6UAG0+jBcE/g0BBPLIIhoGBw
	 JaE6nFacBo7TcYiJdBCUHTRC4/K9RiJTf9wZsyhQBsCJX/XYwJBcpuah6VVlrHNYp8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0jlLk/PNv0kueoQdd1u1KpMQGVhRLvRd+PJdXwJbumc=;
	b=d1ZdTzK6IgkO02fQp7QNBEIXr1KQmbQfgcbUzOgYjfy+uH1xaIc1itofwcpC5VlRgZY0
	 6yT/ZIkX/WvM7qe+KUj2LPKUEsS4nTVkzDrcvpu9PtHfCPraq0OqyM/BSY+uxEmdn5LHD
	 q2ZWD6tZTmCboyy4KJNCgg0566PPNsbzKlrCiD+kqIEP3vpr6tPPhw8bqC6fw7buAnAr/
	 M6eE8tmCys1O1QiPM+89lmVHAJul4l1XG7wOQ5104WMs3voc+qqjprOEbggCaEPBGLJgd
	 lwozPZItScwY1w5hE8jo/CSDCAPfc+enJyJxjZrrREs2/O6ZpQ7OdlHsJD3xQ+dAIxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pgw1YGfY;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69057606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69057606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pgw1YGfY
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f712c0186cso1277915ad.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797727437; x=1798332237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0jlLk/PNv0kueoQdd1u1KpMQGVhRLvRd+PJdXwJbumc=;
        b=pgw1YGfYS/yO92s7oU6hnmGj/4TE9jJkiBdoNBC9TV4CCAMxvRCbpPRAqzsWZTkUqs
         mL88lf3PRpr2OLerrI/UarNY1Rr+ra4XY8UHByvBo/bFaZq9Qz0YpWSi6R7LSa2RgJMf
         2KcrNUWpb1ko5mUEk1ARuViNnUeDdNyxpfbZo4BmNyjCiIQGPc9mYNSWoKzsJeVRskhZ
         BUodh7IPL9TLreBwI5exmYe2/VaOwgfRKtZnnTa6o7Fnqe+ze9bPK9tko2kgcbpHmIeR
         d7nxAVNi/+2dTHKZqEITsGqGT8MTcG034Ia6Z0EacPca1X6Q6x5I1t9QnCb7qemuzIFv
         iUpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797727437; x=1798332237;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jlLk/PNv0kueoQdd1u1KpMQGVhRLvRd+PJdXwJbumc=;
        b=MNEb+3/HlVUa93IArJXEDST3y1cvuIB9BBt3z2Rax8C3+Wzrj432OCUeru2lYe2tU+
         +85WZl0ydpGhyJqMh3vN21KzwXzoe+c61eut4o9HmTDFU4h3bJsyDPdxYx+SM2bGjbqT
         pv7jeMjWunY8MPIBuW2z/7K//Co/BiiKz2HrrhaBrU/72jvb65XO9yJlQkQGvtPMOmrY
         DfDFuw6tSK5FN3mGTD7Teg3c+sQCPTp0DDe7S9roN8wRNFrmlGi0AOvpxgnathO4Du7f
         DZfMkeSGFmo+howWHEq0VEEn9c4tni1aexZbdyZIWLZx+ys5banPSpX0MJw6I5pJ50/q
         9wjg==
X-Forwarded-Encrypted: i=1; AL+hErGpgWUPhAhA+Ts5Hjg0vVKgHfjAx/6raS8eiIRR2Fm4Uru6j2lHx18tcVb3SPfhVYWgOQy0e4EzQjCwbwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEONeIsZCjccYyv0wwOf54lEVhFHyc2ighnLyrkvIp3IlJvqG/u
	XBTxuGUj3svU5tAvd3ll2qO14+aADaZW5Na8mqR370hJKlmwxQDuN69P/3bzJfpxjGzx8EX1etc
	tY7hpOV0=
X-Gm-Gg: AZFdTZd8w5LD3wFc2fcMWnehu3OB0Xozc3B9rlxfN9jWJjmuwqvS3n7yU85VDfC60X6
	P80HYGRBxTwRYyGswHtimM9MVgCI1y55w9Yizy3NcUeNaLINvAyvh8YtcEOJDhejrzHNh+lHaeY
	qtHHj03k/QAWIHv35Cmslb5WqKxRCvW1SRYUOqnD5Ua5SiorQR0VhS+ZmRK+BP080dWLqHjs8Ly
	DfybWXPDkbdB0cwqRJ/di7amwzdHWB6boLfzSRGnBeaKQYYd48TrlPLcCLRi8NsZLRN+bqOGoxe
	QCoJwW4w68wZ9lZV0M3c0qbWCp2aktYa+q5kWG8KtjhzcnfQo+MyK3FUedVAs5jzLxmEvJckA91
	BITgHtjk70rsJzpMFpOfpde41kLAIWt1q6oaP/rjvqjr60DCZzHp7rj2TefFh0PjmW8A7zoGalS
	5T2rNwsHWceejfgP+leFvxVuuSUltgGkqgEaOQek6s9QfNkmF3sQXC+GvWYLBwAEKBNon+6KIoQ
	KxUrkxZcPDfIqXO2Pp8/rlX/pZsHm184Lp97MBm0I7/iyYKjv2uy+YOWo13QeLNvV5OVd/U0EwD
	VSOqYXKCtqWa0ZCHmxrEhOuVr82oIybOUBXb4M7WqC1jO3cbwJM4sZJJGKkyMSHVNOwYCwJYdpk
	BgYa0KDWYCJxkTD+LLQ==
X-Received: by 2002:a17:902:fc46:b0:2f0:60c4:9cf5 with SMTP id d9443c01a7336-2f590f09f90mr22061765ad.61.1797727436807;
        Sat, 19 Dec 2026 16:43:56 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52db2esm17237825ad.76.2026.12.19.16.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:43:56 -0800 (PST)
Date: Sat, 19 Dec 2026 16:43:53 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Vincent Jardin <vjardin@free.fr>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Donald Hunter
 <donald.hunter@gmail.com>, Nicolas Dichtel <nicolas.dichtel@6wind.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, =?UTF-8?B?QXNiasO4cm4=?= Sloth
 =?UTF-8?B?VMO4bm5lc2Vu?= <ast@fiberby.net>, Danielle Ratson
 <danieller@nvidia.com>, Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH net-next v6 1/5] lisp: add LISP (Locator/ID Separation
 Protocol)
Message-ID: <20261219164353.19900be4@phoenix.local>
In-Reply-To: <ayccvAE0a1XrSQ_a@L30177.local>
References: <20261216-for-upstream-lisp-v1-v6-0-93df2392ef17@free.fr>
	<20261216-for-upstream-lisp-v1-v6-1-93df2392ef17@free.fr>
	<20261219151215.0591f141@kernel.org>
	<ayccvAE0a1XrSQ_a@L30177.local>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 01:09:32 +0100
Vincent Jardin <vjardin@free.fr> wrote:

> On Sat, 19 Dec 2026 15:12:15 -0800, Jakub Kicinski wrote:
> > It'd be great to get a review here from someone with routing know-how.
> > Perhaps FRR people since you mentioned FRR in the cover letter?
> >
> > Is there interest in deploying LISP on Linux?  
> 
> I am one of the FRRouting maintainers. I prepare the LISP support:
> a lispd daemon will handle the related kernel LISP nexthop.
> Before I emit a pull request on FRR, I want the kernel side to be
> solid 
> 
> Of course, I do not merge my own FRR code, I will ask other FRR
> maintainers for their reviews.

What about interoperability? If I remember correctly Cisco had
there own non-standard extensions to LISP.

What did you test with? Linux to Linux is uninteresting.
