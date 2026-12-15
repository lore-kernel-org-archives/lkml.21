Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366328;
	b=P4xKCi4CKm3OOvX+JZl6L6gryMIlZ6h4ufpLrraKh2Oma9HSkJe0bmcqTarAUWLFFAJo
	 PFpPUkKkyH7ah0g/TPY9dIt6vDP9W0Zr4CrJKA/+XnIB4a6U4V7F/mPOpZSbWCMHDs7kC
	 6Ww0nqQdgJ3dyfv1jczloKT1JaDFEHyKxoA3AICjKJRWwHGqXp5xKBPKFuT4aK9l5cDEI
	 dU4gMI61SYT4i73Dh5mnQy/rHaS9wYSF5tH9RC2K7y/sWWI/aVVX9mFLYZs/EE7zDwDf7
	 YBhA3LiRQ/bh1U4UPL8GtXcA4p//4lCIcbc0hwxVw6qixg6LEiyAAqP+NJrvZrxQmjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=+4FZC/Hi6Bym0g/roDZzK9d7c3NriOHr2slyZ6Wjz4Y=;
	b=qFKxykKgptJvz3pa/eJvuYLTtiVzVMCo+/tYYYPebv+g7z+LUdauxJZBsHdMpsTb2Vn8
	 rLSf0nvYJk13+l74fLbPjoGWIH8s5OV7uh+bbnO20Ntv2J/EKHWh/wBiVRcVv7g/tPN9o
	 q+tCsM4etbTR6ThgdG9LLaASYh7XjKhn7Y7ihR92zWdYOYJY0bFUdkiOFrN5tvpFnJn9s
	 FCYkY8GmJfhqDo33B1vK3OKkZWdcmkRD7bOQDTImkXr74mZjvrElY/E5b8UscKa+ssyi2
	 AYI+EVlB0AGfbI3Jp7LaLw4oq9PwK4kz8lvBliC/TNt15EylN5Ux9tfT/vQrKvS3UwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hctWXAuj;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C182B606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C182B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hctWXAuj
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1341210c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366327; x=1797971127; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+4FZC/Hi6Bym0g/roDZzK9d7c3NriOHr2slyZ6Wjz4Y=;
        b=hctWXAuj8b4tKy6A43aAunPDBMrNmEjCW5cJPLsJW7K0Q8VAUh0eSVvt2HzF3nRRqr
         +fKaIhoI4Ce+d80Vku5BMquZLXniTd0Fy8xJflHrwk67BH3h6pDLryLrGyCp20xwhVXU
         +pHjpTCXM+FP1qBnpXoZ1mtpvFFmfy6TUnPp7Y14x1iT4NHxWLCTKdrWhw9Hg47M4ngR
         nFOZlTCmetLGhCvXx2yHDC0JSngLXRfbOQcKR+rhicVY8Z33/AOm6hntJEWZywq5W1FI
         5HRNT0niXCrTs2RuwyVPD1ZQlY4YEwvQQzFgsSI0T7bWXspeJ0fAr/+VBbjD8D4RjZjW
         H0mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366327; x=1797971127;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+4FZC/Hi6Bym0g/roDZzK9d7c3NriOHr2slyZ6Wjz4Y=;
        b=cFA5xB8dUC2YSVTpVTfykZXuzxq6+5kJMIg2Ao69YtbNH/6ZbovcYGByE8ArnNQPcZ
         FtO4cizyo5SOJRWKPsOVb8v09iLeftjnk7q9PzfCCT/FLZUcLmJsWdBfYyukBLzi7InI
         a7ILQzY5CI0Y4DcaH3Q67Mt+yM8A98/1RRMuHkG0p5vDnJSHmad4/p2wFmQiLWl34/Ud
         K+FHKROp6UY4kRauf+wB0j5ZslmIrMA0//mXK2MIbgxnE0wYtrOgAmKYrLqleu0yXe4I
         YpWapyipuKzxBlUV6h9TozdIIetpzgH8mCNn87V4FkMunu5jVvlezM4fE8e6UvyJd0dT
         PrdQ==
X-Forwarded-Encrypted: i=1; AL+hErE3DyQoFLVjtHsSDq2QIEv4ypdU2S8i4dqKrrq/9M+7AqfVJEfDCqInww1O36tua8O4od+hRwO8DkUPJG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1aEHQpfyjzWxWgEJQV6EhZ3SsZGkj3BeVPsq1de7/9w86Lbzs
	tuFf87MBo3YEJwzSLbYYoMGVL2OGV6ww69W1hYSOdi/6bltg9STJU9Jc
X-Gm-Gg: AZFdTZePSs8FPisTJpKvY9F6nL4RRvN68N1P4Kkm7r9YcH5o68W3snBL6VLI8KmfnA/
	deJwD44suW8l0r0xk/8pvMNKDZ2t4ORe2uHi/wchzvOhBXwu1sXKEOloY3hPYwTn/bj8xxMJb+S
	WY+QOEgSsxY0VXGGPI47PxOBQfnPK+L+iBJEHYLtihxebg6Jl2AQwAR3MlJ3lwRE5ZeJh3XBLYv
	CL78DkiRk/KLgoyqkZuBj1SfKDm92xiUtp8jYjGBvztUk6h4YfsWIpbbAyCs4We7qDm4zLSc8lN
	KScaU2EBxW2XC7Bu0/sdnRLKwVKJ7pw4q+WoEMETBxTJz5PY8P7B9Y2vioa7Mv0KopIrjCDDX7H
	Bbz/l5GPx98mhWV2aWyR+/Xt9YbyEYiDxtg0dXztTDyHqo1UehZzVj09h4/+z3m9MXhJnxvNJw6
	gQZjbPEAgsccspkwwqAXfaHPFmKZk3o7JJ0+/LlFVperDY4zeKqcFDGvrperbUhQbHoO65Kflde
	8RKokfCcwaAOVkYnc/YV4D9DnuZqGcjm85jNteDaltVdcUDvjMEX36YJ1ioJQysj5t9opAKP8E8
	dQQ14qU3BsAMajtLLCqV7QgimWtKcdQc367f3PdC1oOiqzbipySFFx9UR6fosw==
X-Received: by 2002:a05:701a:ccd4:20b0:160:a80f:3ed2 with SMTP id a92af1059eb24-1b85bac923cmr563755c88.10.1797366326626;
        Tue, 15 Dec 2026 12:25:26 -0800 (PST)
Received: from strix.localnet ([197.250.59.173])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm6219684c88.1.2026.12.15.12.25.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:25:25 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, arnd@arndb.de, krzk@kernel.org,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Tue, 15 Dec 2026 23:24:22 +0300
Message-ID: <nR8UNBfyRruUre-ObY-mkw@gmail.com>
In-Reply-To: <20261215160949.2137542-1-ghahramani.navid@gmail.com>
References:
 <20261014072109.1759502-1-ghahramani.navid@gmail.com>
 <20261215081450.828949-1-ghahramani.navid@gmail.com>
 <20261215160949.2137542-1-ghahramani.navid@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart9rtjqH6vS06SYJTZRHoNLg";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPart9rtjqH6vS06SYJTZRHoNLg
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Date: Tue, 15 Dec 2026 23:24:22 +0300
Message-ID: <nR8UNBfyRruUre-ObY-mkw@gmail.com>
In-Reply-To: <20261215160949.2137542-1-ghahramani.navid@gmail.com>
MIME-Version: 1.0

Hi,

Am Dienstag, 15. Dezember 2026, 19:09:49 Ostafrikanische Zeit schrieb Navid 
Ghahremani:

> For v3 I have a small patch for the shared code in drivers/clk/zte. It
> adds a gate type for work clocks that names the register clock gate of
> the same device. The register clock stays on while the work clock is
> used, and when neither has a user any more, both bits are cleared in
> one write. I tested it on timer2: turning off the register clock first,
> which locked up the board before, worked 200 times in a row. Your
> zx297520v3 tables do not use it and their gates behave as before.

I think there is a nicer way: Use CLK_IGNORE_UNUSED or CLK_IS_CRITICAL for now 
and let a driver for the timer handle it later. Two questions / ideas first:

1) Is the timer running when you turn off pclk? If it is, it might try to 
raise an interrupt with pclk off, and that might cause the crash

2) Could another part of the board be using the timer? On zx297520v3 that 
would be some firmware running on the M0 or ZSP. On your board maybe the 
Ethernet hardware/firmware accesses the timer?

3) Does the proprietary timer potentially feed the cortex-a9-global-timer or 
cortex-a9-twd-timer? If you turn off that proprietary timer, does the Linux 
time still increase? I don't expect a cross-link between the proprietary and 
architected timer, but it is worth a check

So my proposal is this: Mark the pclks with CLK_IGNORE_UNUSED or 
CLK_IS_CRITICAL for now to prevent them from being turned off. Later, add a 
driver for the timer that consumes the clock and turns them off in the right 
order on probe and turns them on and off on timer start and stop. I suspect 
your watchdog(s) will need similar handling.

If however other devices have a similar wclk-then-pclk dependency, making the 
clk driver itself know about this restriction is certainly an option.

I am not aware of similar interactions on zx297520v3. There are some devices 
where register access will stall when pclk is off - e.g. if the sram clock is 
off, attempting to access the sram mmio region will cause the board to crash. 
But that's something the sram driver knows how to handle.

--nextPart9rtjqH6vS06SYJTZRHoNLg
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmshofYbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoi4QsP/iaVP7rmuClOy3TeUIPc
LBd72kjXCcdx4g8kL7kOx7mctoTYV4YMyL86g+YMd+OBMtKtV9QsXHQ77KqsGuJE
DItp4F31Ox6+eckTx0VzuikVPoGNAD4jaV00Xh5YmFiSZt0b172qjR2vUE8MPrJz
Y7niteeV+stBoaifia79+b3yZ52A836sLyzweN5cCQxnxL0lvwaLWgwJgSI0Wdcx
DtU505TyOmGtMvagxQhTZFY+epsYvpagYIsXE+uQy5hjHGwtiN9TI1TD4Fxs2YKC
MlBgS7Lw4YhBJk8pvFpjYqGU7YTpRjRnpzIHK17V/o+El/cimZxOIbEGtxl0mT2q
Rr6ZnhH22oDW34sxBUj9PLveDoApQ+ZHEnQm5X+xLisrwc72np6pClujWF3D/6Uy
D1ICYZAkfqzWUkxtiSGcECtWMroAO3kp1MXxpuIstHoj/vPd91TybHtLM/s/CZzj
BvGiCA2B6pq5gJTPkQoTMrtB3xVqZlD3WrYqkWgNIeTMM10dscTglSym4YTLf4NH
21/nRcdNNgcg2nh1aW8zTcZpqgtwGtKnHGu2sDJUscm2mN/6iL2PebqSP6p8fwdd
iHvtbGSvUT1M+2g5HYTwiMtNw17Bi5ljao+y9YbRlPRmQkqnDe/urACi8O22+zZz
9rtfiKXCAXxnGwfGOh+/eb1C
=S+Du
-----END PGP SIGNATURE-----

--nextPart9rtjqH6vS06SYJTZRHoNLg--



