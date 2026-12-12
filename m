Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105082;
	b=XBtRR1E4lLWAvf5/7GpBC+Dyh918u3YyM7S7k1giUGf07mjcLCYEwCeZVV9ZKci0Uf1q
	 ckDHt09ISVB9d8oHUE2PUfnntoOr57GAUCuO+AGB6XIagExxAWYfkxU3j2fT5UcgG9Vca
	 tCz/I5KTfPH/PrJFY3W0oGyFKVkk/ZN3obBZCHpskHKtpt9CvjJBbLoDEwUQ+Z/6veDSV
	 oBvrIcqNbYgr4GwykQBhj/HzX98mXkYolfLFGM3Jm+LVuVp61uyl38R5C0t2JIsc0ZRKn
	 dZ1KZXYuWUgiJvMeVdMQfa2p115L61nr1nbgFaoJC5oHervROA7OXaHMJgZgC3YbeqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105082;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=k71VvlziqFLS20Lmwdc0r0+sizKNQNOPF+hkHtd1KpI=;
	b=2+HkwTAALOhKDa9lEpzNKYrq5ltv83plao31OqNTR0Ff5potjM7UyNubyjyyN97UHPnO
	 UQ1K/jxMJvfJd8XSEEdj/WD6q0y48pukrZ7RZfr9+CG2vKrR+pGhLgZdAtMkzLB0YGX2Y
	 Q94vO0wy5yutFImi6DaHTTtuzlaAHIo9KQm45ET1gmSEsdccAkhN0xGknMp/evcsSqaOI
	 vzMSLzKe+o/J6b4sJQopIJGySim4gPGU/Bg7ZKO6OQ7ku1zhHGDGWmlRDC62QHIYqtaEM
	 2mDdoPnj+g5hhqIu6sOKquGOf8J5nDX04s5zbhEeWSHagz9D7wlls9mu2cA7ThYvAUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSEuEapg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF28606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSEuEapg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BED41F00936;
	Sat, 12 Dec 2026 19:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105082;
	bh=k71VvlziqFLS20Lmwdc0r0+sizKNQNOPF+hkHtd1KpI=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=kSEuEapguQfEUWuRxDQOKxANAqFppeOt/PUsaZpmfx3h7xAd6Se9ua5jOejrbOnIt
	 o1ORK/nosUZIpO/nYuVICY0460+5g+/apCebb2oajQwgDQAjYpvZ7czqecRS8azf4w
	 PmU0es6RIToGzv3iHQNaWS+Ih3XfoQZchU78Go8Zht5CLJ39MohAoMbldX7mKMvqXz
	 /Knk/XxYuUR5g7VbxrQw1k0caJexnlPZAae+eLev784GC3T6P42ASVGPTfDuRDCTUB
	 UzqFFcfj97PmSb5sGWy2c5aBCwlq3RCPRwJ3WwsltRieCHr5P1kQmP4BAHsncLKrY7
	 QeUlR/kc8e1fQ==
Date: Sat, 12 Dec 2026 12:51:17 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: =?ISO-8859-2?Q?Radim_Kr=E8m=E1=F8?= <radim.krcmar@oss.qualcomm.com>
cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
    Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
    Alexandre Ghiti <alex@ghiti.fr>, 
    Samuel Holland <samuel.holland@sifive.com>, Andy Chiu <andybnac@gmail.com>, 
    Guodong Xu <guodong@riscstar.com>, Zong Li <zong.li@sifive.com>, 
    Charlie Jenkins <thecharlesjenkins@gmail.com>
Subject: Re: [PATCH v2 0/6] riscv: hwprobe: do not report disabled
 extensions
In-Reply-To: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
Message-ID: <d543cbb4-d746-52df-2a07-fc0731f64f25@kernel.org>
References: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-334733382-1797105082=:511723"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-334733382-1797105082=:511723
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

On Tue, 10 Nov 2026, Radim Krčmář wrote:

> hwprobe currently looks at the hart's ISA when it reports RISC-V
> extensions, but some of these extensions might be present in hart's ISA,
> yet still disabled on that hart.
> This series improves the situation by only reporting extensions that the
> hwprobe caller can actually use on all queried harts.

Thanks, queued for v7.5.


- Paul

--8323329-334733382-1797105082=:511723--
