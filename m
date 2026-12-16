Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414164;
	b=BPDX00E0c8d4d/hpOdBNj2ylkx7W+cErSuFMzb3lWy9j4gcCrT4+Q5Bz5vknfOqcQ2pJ
	 wMRvmA5xXSry5waYraEuUttVy+natHSI4vLfyOeQXvoYL9OOB5VozbCP07GLo7OlBAu2l
	 xoDeDoIlqSCGjCWiNSONcDFuckyA//Spe3M7cj6peTsWpHX9zgGINBu0ahkPFtvmLRh1C
	 Jx/d8FV5SEModJ72Q2RGH3IxZVajGqbXwatIyFwf3iK2ctyqgaTXNrIe07cnKiW463HXQ
	 S/7u+IBY3ttXuvFkc/vWEYOgD/20NNe0E3pNIXXItPYUpBO3tVRWr9tFsGgFrsn3vQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
	b=VK232KqUdhvu5UDW+AoQ/d53AOmaCAuxgTDqWmsxRauMuT4R3TmYmFwvyJRXN7CJCxZj
	 Pq3zDj3cmM2IjUtYGnXOLJO3+PHJF3vL+SfqSj3GOy7Pm0bemS/qitNRsy2TzT4gXlY4b
	 tYYl/p98ZSH/mkGwli8OV9ogPOhYbQcR6sKoDMbJlYWyRGtF83NT251sO4mHs4Tq/t0Ic
	 nVviJkvghcITpXVcygN6z0osV6QIxOBU6bpM3g9jkm92EmWWvmBROHjTWG70C34d1N4mT
	 tkzr3PZTq7oEgHP20DQJbyAbVt9PxOvrUY4FUNz9xlFqUEfncEcNY8EGU1C9WEl9vtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GPk1cXg8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7762B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7762B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GPk1cXg8
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so47145ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:42:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414164; cv=none;
        d=google.com; s=arc-20260327;
        b=RnTJWYEW79Wp9eV5Wqnik5dwQmFv2k41PZY0eviO6KY30ea2T+bVRObVpK79BxSvMU
         bYjexBN8ZMop7AZG8jKmrUnYeSKPANOSDbhdEyruEn43hdV0eA8YMH5FxAC3fNL9sgy+
         XVK49TdSWDxw80shXXOnRClMZXbmKQt3vM0mLbkuUm35Eqw478Hpm7ESacFnCtT6kmbH
         IqoM8fwxQYmoDFsSuVwvNRE5Y/sCSOgcllebra1NNKSMHd7Dplnib3OtnHmKd8WG6IsG
         OPsjZJ0zaNeejap0v1hlyQDV/o+s/TWtWO/vhLshOYqMPrM6fEdwTtuL7VDTkbhfWCrp
         OTmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
        fh=qP0eH/oudCK1USoigw9i/FlWGxjLxedp313HzuhbvD0=;
        b=Uflx9+rL7J/0dMBhW7GNCWvWqlc3MXDKRdsHSM2/lCFQ8wcYcgsIn+CPEys985Excq
         09aN06hpMZoVGfEZtJ/MYFkWCi8q51iNEhgApy1kRV8y8L4dW5+tJ6U48AhVeeq7tYSF
         LdezT3OBElxNjwWebaWLF7mshLbiY+22XaKGvqzw7B7UqYEMGgyLDADiBk9GbQeUZQAa
         mCvxK3Ur7Z6oZRYy3vG+NhvFHWZO2RGhTNj4NMB6ONppZsUDqwnP7GraNfdhSf4Is6mr
         JPI+BfSpXtTCFgPhiga2jLY1aPtQUcwrCSwiCTuujUhYZfSykHd4KTuoQomoAYUNXYWv
         Ajyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414164; x=1798018964; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
        b=GPk1cXg8BhwJYD0siUDGTW55R+A0Mu3gmWbVbe2G2lvO7Lx6CFJ6XjJbNsEgpovVJu
         a5Y2aopWoahrl09WNP/RG5fYucEoz9YzkyC5St6JH2LEBdhS8N1dyPDNdH2L5Shu68el
         dR4gnlltV8SEjBupW6IYaVC6BCA76RAlZBk/b8EIS8LsgV9bNhNiHirTTcnN4p8gkmXv
         UcV5SLyI0/r9Lvkbpdahamg1lu++IFjMP2dYgqRxPX1YjCdMOL7sux+8745PoB/ZM6JQ
         qQUhm9B8mqkJvBocy89egnwaLgFdb4JZlzb1NuNrfD460r64HS51rDCdDYXCryYjc+RY
         LrXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414164; x=1798018964;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5sCrB4zWLDFknSGxDPMBn5tQQjKvjosBQVAIXF2Hr4E=;
        b=Vrs5h16TJk/i0JZq08LYahGVQIzg7TfdjbAoYSnYyNNHVRQpe7Z8BhkdiMNk32WuWZ
         JkGatvv9Ih6F/Ffrm5VLD9VsQ1N+iGaHrypcrUxbSxr5IEXWlGZnWkAuccCx8i33dJVG
         y2UNytpsyHH6sqHGOvetsymTB7Sij8wf2/LvvuDh4l5etMSUZZeTZ79pVMzGoLvkf4DZ
         88KYDSaE2RUlWlxtRqtFGdR6m9qVn9fvZae/PK0u6tsRBI+F8Prwg1V/ERkdB6Vpmyqu
         zefkqev/rj/ct5sSgEXM3rsV1BG8hedw9RO2QkR31kEBQnYq+GbVLC9UdjwDLj7G06wk
         EwZw==
X-Forwarded-Encrypted: i=1; AL+hErGQyt2dxzi/BXNXD4688zymq66hrOlX08JIiWWIFdwHSZ1go5bLbC1tHhg7WjNO/6amR+Mht3I4pf+y14o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ/swgzlnpyP11X64yh1BCA/gdKnCQiNAE1PuoiY+7NX8UPebh
	CkUA1SnvSEKp6OOPMUoiK/g+bVhZ+oeo4PgCjHTbIcghVSWQaTXHzoMeV/FwnStKUYVp3YwLM6L
	6Dd7WDI0O0eiRPCSihMtAGkujRsESuT6UJvskiMKz
X-Gm-Gg: AZFdTZe7HwMcCl9mZlj1xWJyBC+bCil4MrLdxg6g7eiw7Z6ro0Dw4oky5YzVjc9h4Tj
	YgscYa6f2FfdVUf+n9g9ruVMOJkxsnbAI/WHpmOxjQYbx2ZcM7o0b5+EONQUIovBnN4hGWkMxZf
	Sm7VmihNaT9HJ+ikOl7g/K8OrVZ3IoPJW9A1AXsOId4cUJwdZN9T+KEOBX4VH27oJNZ9L2qTlfA
	aEkr7fHD79J0uLQv2Nepz/pWwJk46B/Czj75VqjvqYRW9uBwGYR4g97tOGFo+N97xXSceR0Jz0r
	Rzw4jtfidfS+RaVZFdlzNhsYdTHWiiM3OCoHp0eDVlfgNOFDRcNNaZ9yt8oRWHIlk4J6YR4M2Qg
	DFWODX2D+Lboi2N4mwimbzacNFiJbJvbrS2b1jBUH2pdeEvmnbLexnkHlUI6fhOshoEclF40YDf
	/bO/S6gL0THFDmZIUgNw==
X-Received: by 2002:a17:903:3b8d:b0:2f1:b826:1fab with SMTP id
 d9443c01a7336-2f52068fccfmr2004985ad.20.1797414163395; Wed, 16 Dec 2026
 01:42:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-10-stani@google.com>
 <DMXTZHJA6OGI.3RFGSK5SE9RUF@gmail.com>
In-Reply-To: <DMXTZHJA6OGI.3RFGSK5SE9RUF@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:42:31 -0500
X-Gm-Features: Aa3M54qPEv6ZtbHmVtFcsgIzcI4JMPk3n0zo8xNnusTvU5Kb2sB2A4Fzw1YLNUg
Message-ID: <CAMGmCKfqeobmRBDcZQnpm3pTn-YmU=8BEkf-46sVYO+ThmD3VQ@mail.gmail.com>
Subject: Re: [PATCH iwl-next 09/15] idpf: psp: add support for psp key rotation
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

On Tue Nov 17, 2026 at 5:15 PM EST, Daniel Zahka wrote:
>> + rx_gen->cp_gen = cp_gen;
>> + WRITE_ONCE(rx_gen->gen, psd->generation);
>
> WRITE_ONCE isn't paired here. I'm guessing the Rx code in series 2 will
> copy rx_gen->gen into the psp skb extension, but that would likely not
> be correct. The generation field in the extension should be copied from
> Rx completion metadata. If such a descriptor field doesn't exist, then
> the key_rotate() implementation might as well pin psd->generation = 0
> like mlx5 does.

I would rather not pin the generation though, because of how this device
rotates. The RX completion has no field for the device key, but the
packet has: the key phase bit of the SPI selects which of the two active
master keys decrypted it (the phase bit alternates on every rotation),
and the control plane returns the generation of the master key with
every RX key. So the driver tracks the PSP generation per key phase,
separating the two live device keys instead of stamping a single device
wide "current" value (unlike a completion descriptor field, a packet
still in the RX ring across two rotations when its phase is reused gets
the new phase generation, which fails closed for the old association).

What it buys over 0: on this device the control plane owns the master
keys. It rotates them on its own (the driver gets an event on the
mailbox task, which can't take psd->lock because the lock is held across
synchronous mailbox requests), and a function may not even be allowed to
request a rotation. The PSP core doesn't see these rotations, so with
generation 0 an association of a discarded device key keeps matching
packets of a new SPI with the same value. In v2 the driver advances its
7 bit PSP generation by 1 whenever the control plane's master key
generation advances (in both key_rotate() and rx_spi_alloc();
key_rotate() restores the driver's copy first so a failed rotation
doesn't advance it). For core-initiated rotations old associations stop
matching immediately; for CP-initiated ones they stop matching on the
first rx_spi_alloc() under the new device key, even on the -EAGAIN
attempt before a new key is handed out.

Thanks,
Stan
