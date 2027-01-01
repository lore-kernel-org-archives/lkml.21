Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798813981;
	b=pvV5G9Td8YBGskD+TRZEtO7s0JfaZEvfOBgn4nglAr/6c49wQwZ8uWchd7B2nTgc21IF
	 /pzFJ/zUKucTZzjMPBOfuWsl4E0bZzmq3Jt97/athCqhrOLz5u+1P8r+A1eINwUVMEzHk
	 HUT5X1OpjIBd4JsgWVzfxP84avm94dKMazQN/x0ECHc7AiBgc1y8gOePVn0xeR8JYYNV3
	 4MmxfuUdtUT/rqnHLqF3B1L4bKotdP+gtKrCwY8POefpgpo3qbrCmGGmUoUFd3cXWtilP
	 7YoSFYbXKJk1oaOjo3B5KM1KIIQJrdtMkpz+/kGkVpBN8LSczXFs2wjFrRrbbPcp16w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ld/7/1DQbmmDeWYkjraYl3FteIWJ5m5rwY/M+5K6G+I=;
	b=rg0zxH2UUwUxoQYBUtr/0Jktx2AJIjkUQsMMN0RE6vL39SCaq0O02GRGtBShdtu8zfwF
	 iTA/XQ6/5h7QNPhQ85JiAc3w9ZobsR/fwPCrjbLmBhFtxri9UrfVii0YRQ128tMGgNaPD
	 tV/ZMVyjh2T4xUDVqK+fKUl/9pBfMw2LoIeAaatpvmvZGfZonl/csKgmjppBlHL2FhH5u
	 v+c5aTr0oqSLEPxZwAK71Y6JHdA2GTDqEKU6GtpmPqo4Ze7e8SBERV/U+CRXxBDxohHrt
	 y4lkNIz5svrU9dcUSBWEkk5etk/zk2t+T0ttNP9b6ey7QK4t4LzjoShhXopVEIVgYQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vE2zDsdt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF9D606A685
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 14:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF9D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vE2zDsdt
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f8c4dee3ceso3198725ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 06:33:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798813981; cv=none;
        d=google.com; s=arc-20260327;
        b=Wp/YgZxaHCNcMPjdAKJWa+spa75W8N62LLE2TZZHgiT3jU6+FRGBDGfqKxiX5EDTyE
         DPdmrDswY0yd7kASscoLZz7a7HKLnNHhphaPBhuXLLGL9JEWJBuneF1EQxKyr2d5ri9g
         xRlsXT2Qm9VonUo2FG/qkCmMSY5Mpq7JY64BZnt+bIpovYAUxY4SCj55qSJkMmEg9BmH
         0Ho842AtlejlvMlMECZHABbKwzKlD27WK5SQsJ/Fn9nODYKHmMIA7j7mfJBPrx3GnxI7
         Z/4rBbCU/kNcndK2CekoZkk+UfyUHSQuRaJAPu99fsYENfAWMuIqC6ovFlsypF0NQXHU
         Dk/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ld/7/1DQbmmDeWYkjraYl3FteIWJ5m5rwY/M+5K6G+I=;
        fh=cC0GQDISmyEjsmbchrP3Qadfo/sNhMhJOm/UfVd6X+A=;
        b=KKOP1OpuuaQQVzATpv7ePum3JV7SI9GEwwHXiT5cYRrx6kPT4YPqqaubPXCXWJtD+y
         bH2pNqVxXWf2DhG6bYtvIuHzMeknLLVBUTimyylXyJn/d/oOL0T/TqkSJ31kQ/N1AMVf
         hb1gb+rUBBFdvc5JysytdVqi6MLLY8q5JQnAxyerqhHuhoSNhgQ7RQVMpoyQSOY7rUfQ
         EA5/FUYkvZ18G/W+MVEwIp03E5jU0oda+3qnoCwkknoSqzSEFwwgsBoX+6rvjvqtaDP7
         961dlmTngDcKaUpgjm+a6cYUcEZ6XCqU3mie1V5o7E0a5jY5UcpkT8VeJILmZG0kT/m0
         rO/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813981; x=1799418781; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ld/7/1DQbmmDeWYkjraYl3FteIWJ5m5rwY/M+5K6G+I=;
        b=vE2zDsdtJocTJYiuU3InLbTugSOU/vntB/brck93SgIqvl4BJnmDAGx3+zf7JX3PRt
         wE/WP7zMRjuZs1lNPrN9O+9UKfgSuZmZeyLIa4yqcKsbY+bwjoL5An+nRLCcDgdMI1f8
         vbJIBygIZ4ZrQLtOCbvNiLvBehTimUCwTpjzba6FzZKinxSGhmhlVMaY2e9Ll4c556AT
         HfmJw4/oq0bh6OlwhrNdRRhCQbiifFz8AuLpoEAaLDtHu3/roIO0j+zpF6GFKgYDvYj5
         UdjHumDuR9tLfJHuyOtYkoZiOeHuqm7+81U60dwTeDHexN7Ox9RDxzZQuLXvaljtnvDh
         3AWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813981; x=1799418781;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ld/7/1DQbmmDeWYkjraYl3FteIWJ5m5rwY/M+5K6G+I=;
        b=hmzlgviFoTnLUL6RJ5Z2PKzSen6u/iwHS0+QRiaSGNRxtxuxPVi6FAnPhb3i3yDIO+
         gsoAtimDR+pVzUErDe2SSDwFJTly2aLuned3fFsSiL+zAA5+LSuypmTENE410vWSHsBv
         S43hNddQMeSGATBaWgWmHcb+ZZGYHbgjxgQbiBry8Gxjk2KZQm0li0XNu6nrIhHVu8gO
         GxMqpv7yFj5CJfJqqmEkvKDWIlhwxhgWmnI85B6UZWImD4i1nNm+fVAdyc9ojVvoETub
         OBI9U771oZgtS4mZJUI/ZwhWHL67vTCRytg9zpSBypKsZww4bGbTXByXSAWA6bjC3Qq5
         q1bw==
X-Gm-Message-State: AB4q+uEYyLa656fADjnzgB4fRX34FI786i+/Qth2KurRZOjPgds7XS4f
	Sdi8HWkf8z7leHT4E4rUDuEFAUybrxw9OZOSFmHPwsLp5I2BBYwsyOq6FdIFmJe8tJTn/lCpiBN
	aXVUabMEQ//ke9K/rfpkiXJ3EG+pydP3eNg==
X-Gm-Gg: AZFdTZerXQN4AfyyAhg/Ufl+QLcLkxEBVj6IL6+UqIpbfGWPO33J4T16D6NGb/L2qew
	FKKiEHrxLPVZuc9qUZKW/fzWz7gvqg8YpuHKMHMJvxfO5qxu/RrD9KOIuPl+4PpNJCG7+pzBtH4
	nhZ52RUIpl5oMj4qDmlakXIKs6/z5+UTnUd0SSOlrloeWLoQhmmWdPI2roNVDWiCUFVt46VW+hN
	+Zjmc2ewR+i6Ji+tEStjuQzKQMfSEjz/aYFF37A9LaVY8sKRPaWft/S4/7XL3Bukf0BZUlziyl+
	B3GDcNluMmT/IQ+JU6UYKcf2dkLnErgaBKEbnMYK0LEly63UXGIcjtjohdYe7egfm6p0AVjBBXV
	QdrzRdNvpKSZ9ZFysF6vT3w6+2To2FxEz/6zOWf4hN+t9dxjTIIGardRVSPVoHM/3QeNRvj47tN
	X9VZi46s9l4UAL60w=
X-Received: by 2002:a17:903:26cd:b0:2f8:8b37:5198 with SMTP id
 d9443c01a7336-2f88b375202mr56647255ad.58.1798813980768; Fri, 01 Jan 2027
 06:33:00 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 1 Jan 2027 16:33:00 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?RGVuaXogR8O2emVu?= <denizgozen61@gmail.com>
Date: Fri, 1 Jan 2027 16:33:00 +0200
X-Gm-Features: Aa3M54qstzevjPkWIWwqTBq6L48mtL5lm4DYTOk6KGnQGxcZGLtxXUu7k127UiA
Message-ID: <CACtQf+5fRz3d7z4PBchPpT79jga0OAi4EXhcjGnr1r_yHG_8Tw@mail.gmail.com>
Subject: [RFC] arch/k3: Experimental Linux port to a 27-trit balanced ternary architecture
To: linux-kernel@vger.kernel.org
Cc: linux-arch@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am working on K-THREE, an experimental balanced ternary instruction
set architecture and toolchain, and exploring what would be required
to support such an architecture in Linux.

The project uses a 27-trit architecture and an experimental T27 ABI,
with its own compiler, assembler, linker and virtual machine. Work is
underway on an experimental port based on Linux 6.18.67.

The port is incomplete. In particular, compiler compatibility, object
format and relocation handling, and kernel integration remain areas of
active development. Separately, the project's experimental KNet
networking implementation has demonstrated IPv4 ICMP loopback
request/reply handling. This should not be interpreted as validation
of the full Linux networking stack or a complete Linux boot.

I would appreciate architectural feedback on the following:

- Which Linux architecture and ABI assumptions would present the most
fundamental obstacles to supporting a non-binary target?
- How should an experimental port approach byte representation,
addressing, atomic operations and memory ordering?
- What minimum technical milestones and documentation would make a
future RFC patch series useful to architecture maintainers?

This is an early research discussion, not a request for mainline
inclusion. No patch series is being submitted at this stage.

Project repository: https://github.com/fromkern/k-three

Thank you for your time and feedback.

Regards,
Deniz Gozen
