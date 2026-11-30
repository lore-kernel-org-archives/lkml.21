Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000449;
	b=mh+ZiCXcQA2sFnWEJHuwSyFiCU1lUChpBVsBPO2NLziInUwBZ/4/VQ0CsaLjp/Ao+Vie
	 A7NDVnEF7TJSM9xmWQ53RgOcyHzjUTyIrKfWuoshnsXOdl6eCxVT+sU7kCH2qdzDOpJFs
	 Ai2j9vJofewhDUNJeysrIWsQ4FxWaePnicrevoJwbkIQ3qH3+U6SwYKMByiLH8M9cfvHq
	 tm5Zb/iEFg2hfMjxo647BtV2QitzXZxEWa57MUOMqbl1rfe1dV80b7O2RYMVuuz4qv3nK
	 ZU0m+E6ngmT3mB1FKoYcpwWGd/YEz1pwmDt8+TMvHIfQ/FlsJO20nUWOkn6SdExjirg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=38cFzPvUMxtA7zizxQN7BCoRdpGhhcuH9gArMlGzi7s=;
	b=Vy+jrCB1lAUj1mg2KQguazi8oUhl3VjZgaOnuiHNdhjEyeCCKKEbwi7GAYxFKP2astgl
	 0d6v2Uc01E4eMseHSDAKAVXoXz/F6Btu7sLcXLpi/hC+YHlHpOpQVHeY3WjXpyqGq/trz
	 hHeq6g3Xb7rhaHYrVN9U+soD6r2CW7ntBrSo2PjjVFK8eisWzW1BE3C+TbzK2ptlI4Axe
	 1HtLRQM5b0MFgKX85qtFec6JMt/zNEBuLjkSP6nnwUrD//sxtHFc4TSH0EIxH0+EzY8uU
	 MsnByKXDzwT2ccJY01cV5oLBfQIrq4C3jIWLuB543jMu+fcpFbEpoFGT/R95JCLR5Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNaj3oiK;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCE5606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBCE5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNaj3oiK
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0621eec70so70759885ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796000448; x=1796605248; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=38cFzPvUMxtA7zizxQN7BCoRdpGhhcuH9gArMlGzi7s=;
        b=jNaj3oiKhpk2nIatVvu8gpIwv0A6yLyAXzT444ESCHLy0w+E/3pEnnnIJ+OSRE3DMi
         fgX1N1r8vSnvJk4qn2TXoSsiSppZ7PuEkGnK0UtPAnfZYhAgx8cXhtiteOMjbpR5+CP3
         IEp37EQcP1oAz9wvzkiLL/NfWekv26GKFzI6a/mDOzGp9JSdi6Xwen0s6gZQiN8M32cC
         lWFTtCRQyYkh6iuCbPcmErS1nG59pJsiumTfN1kCiJKNUDEZA0Yd2TShuALUDjwxdAD/
         OoB4FN9LIouhsvwilwZniHvjKKbCfWctjVklqPlmXssirt/5GApIVUwldkhDJrWTWYdv
         kfsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796000448; x=1796605248;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=38cFzPvUMxtA7zizxQN7BCoRdpGhhcuH9gArMlGzi7s=;
        b=0iDSQWVN31MU1K43Q5Z1g7lKyfN/9gkRqtYw6gtPSiMBA/A9i+wrVZekyPB8A3ywXc
         g5kSljkZvP1nS3B8vG16elLF4+uQp7ggv7XAoUdZ30GG8Y7CXi1LC5jIrlN8ILXdo754
         IhJQHL/jl2fwfq4KJYM5thy5rgMZhBctq1GpTtijPpVhN4fINaaeUJv93LgYfVMJAkhl
         anmImCZpNXYbiRjTEz9Quvh9JT4BSNqJyGphX2qFPmOHcSdJC2FxK66r/VNbX89ko5VZ
         DjNXzYWxW89tQ+sd+hQqYly1AEI4VG0ZF4b7tR+kO+0K51EATeyOquFGVwtObbR3k/+l
         mV4Q==
X-Forwarded-Encrypted: i=1; AL+hErFqkd6KTBxVizgB/7H5bx1gI7naM/PfBJWIhgU/0+3ED3trN5V1YteTsHVw8x/oZBiwwD+LAgZoa7QUGbs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zYa1kjQCncTNh3VbeHdJfxZKloNtMGaoAValHWCjT6C536TnW
	pzp9BeFrdWqCDniJtpR6C7LHf6L9NeIiHoMfMERw0UWk84pZur5nIPg8
X-Gm-Gg: AZFdTZfHARz+XVHuy7pPESCh3t0qZaqKTAwvw4Qq/PQddrhdXoB5bAfvIdFMBkb0lbe
	vizwWnWozNtymF8IQO9dTHAsL/5uKDwqY9JwplPRI7kfgFFUIVOI81lMW2fTDGQLRZG1BU9vDdf
	b73mKP+3XhZ2hg7Zx9IhWmRloro4C66ACSVdUjaRl4MgttSYURzrjUJiPzjccbfWUzvTH9OE+Jm
	M6p3S/Ys+uxj47JTo5Kge2JermF3EsQBKIwfT63DcjPP/PJbzUv19XzRZoFyb0qPMs2Rl6JHl3Q
	yThIQIo2msdPa79VKR+tX9VCoHGEsDVm+ymlbNZJvprXBQWBP+BFAsi+uXpQlTYl9ImY/PzIPbH
	GBQxFr7Pgp+BLKAigzpLiLLVT5TezQysMSee4L5OZrbELdF/qLzrMDS3uWaKRkLIe/2dkYIGeno
	hok949MfX6QiwDQ/ZlfeG/ylXmlanWR/31rhTl3OoqDitsuCgpFzv4ThQn0l+iE1fGJz6D18p5l
	gDD990Li9MT2aG9sXem1hmUP2ngY/Gqh4NJrRV58OoFW6yPMLhqsgIBkUxihmb8+npyef1tXwFP
	4DKvGYufthQEaJT3+iictvs5IB67XJTm5O5RmSyf5hCBqM39Qt4VvV5/WSOJUXwpRLrZUJlApti
	D3a+s4f11CdULcTZoiqK946jVXLSorF5kO/w=
X-Received: by 2002:a17:903:1745:b0:2f0:5b55:edf3 with SMTP id d9443c01a7336-2f05b55ee4bmr302842025ad.32.1796000447842;
        Sun, 29 Nov 2026 17:00:47 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1207f1sm155588925ad.64.2026.11.29.17.00.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 17:00:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 01:00:46 +0000
Message-Id: <DN850V177P5S.2F41971NJXQTD@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Richard Cochran" <richardcochran@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, "Nicolas Schichan"
 <nschichan@freebox.fr>, <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3] bpf, arm32: build constants inline instead
 of using a literal pool
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ramin Moussavi" <ramin.moussavi@yacoub.de>, "Russell King"
 <linux@armlinux.org.uk>, "Puranjay Mohan" <puranjay@kernel.org>
In-Reply-To: <20261129232844.2693843-1-ramin.moussavi@yacoub.de>
References: <20261122195600.2573516-1-ramin.moussavi@yacoub.de> <20261129232844.2693843-1-ramin.moussavi@yacoub.de>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Nov 29, 2026 at 03:28 PM Ramin Moussavi <ramin.moussavi@yacoub.de> wrote:
> Ping.  v3 has been sitting in patchwork since Nov 22 with no reply, and
> it still applies cleanly to bpf-next/master (fcd1857c35eb).

Applied to bpf-next,
but let me ask why do you care about arm32?
You didn't test it on real HW. Only on qemu.
Why bother touching a mostly dead architecture?

