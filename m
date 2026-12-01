Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114118;
	b=AVn4SYPmMyiKY/m9xy2O1E/NZpyId4wGeXjxFBiFYk++o6h/zBpPdx6h8n3+bYBr1nH7
	 TorkUrIl3jqHxeGKBq6/n9tHGAiTqOqaRTrp1eQjGDuY3/8jAcILUhlxkThAUV1zmS9JH
	 isrLGvob/seVFt4FkMNWxjipopYiAPK6+tW14hXy/hj771IF5YSfCCVMIaTsWb+absYhE
	 K1wdHVFkRWUwwrAnvOdgbaiodbFp0uhd/d+5yM9vUvxbqZHGK1OK6sMPbmhZEYj5uCqTo
	 4FHx+Tpsk55JRsJe/dslAfFetYcl91651n1drt3PYZmtXC11RGDpxcQY0YCZsXgEoxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sKnKClluxdPViez+D9Y4F2f/FhNCTDXvx1DRxacTZS8=;
	b=qV2yV3jUdFzBrubx5KRpBN2f9K2k9gvcfmwM3fCjl2cWfeL4IIrHRh4SbQDPI1OyYyCI
	 FIhZBWZVPbCF7mP4R62A+hjyb/Gn1WfU2QUKHH/eV0qjCNtIKdUUEy6ekYDh4IBm4Ssh1
	 ORNtHsy3PsjE5SPFsHzKQlzhOLttzuq8i/6lwREdKLtBG9A2xTRgGvitiSbGQlc4FYfjY
	 r7+C6Djmf9RSG1Iwqabe+/wc9ROj/KP0ghwx7f5JRonaiFEaYGUplYNjmB0EY5zpjFzmQ
	 VdA+reTewZVX3ZgJFkz59dzyQlYMPw7nZcHDN7WypcaOBGJbDY4oW5cDmQGgUH3N3mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlfoA5vh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FED606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlfoA5vh
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso6863566a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:35:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114117; cv=none;
        d=google.com; s=arc-20260327;
        b=mi1kZvCPmIlBz3ZTYosmInhvrh/nOVYXr31I0r42Wm3dPp/TLcJY0K02mLMlyXWhMw
         E44nfmMxaj9ihovt14EkI4mawBZRtCrUUQBJsMZ2mTlYSK1H3I2p2jLVkgH68W3zV0QS
         KureatGddLYSTDh/wLTH9dJArkXHXOd5nWyXeVNRc54cNcPyXfOtHiITXL6tUiIcDDi6
         ABueY7U6g7B3iIN3m/oDSMWU1rdbZhYVdf9ZTpa29o6Gp7f4BD1yHH05GPv6bjo7xILV
         OP0OzXfPfWiOH2dw9TC0zFI2qa39gUsiZ0ZuK9A9PiKZY1qz7yzW213JdT4iA0Zh+SeU
         tSJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sKnKClluxdPViez+D9Y4F2f/FhNCTDXvx1DRxacTZS8=;
        fh=N2jD0UL0NTvYVRBt7sA++FnS6qrvwRWQFdHEVCUMo/M=;
        b=SkWGHl0ZbGw3+YL35f6dltZsg5vs4Q4QDOqEcBvKezXilFLkSTzU0W6UuVaV3/cbah
         BgwGZzKj979rE/kNTra3n1pgnJxTBNSQutybTy3jqfVyQoJi9AIQija3Uq/VW0Nr3gzJ
         ITmZ9xaK6NZwnK1JE9lGJAEZ3tstaDpYLz7QK/3H1xB49yQSiml38PEm/OnXdWOIQ0gy
         qwQKnJ7KPAAe5msVRb7TNplRfPTRv4sS4GLVWujLkpSIs94xLtsKZeQQfFJxjlftcjtH
         Alf/Yqj0190nXx8lSGbEkpIhX3GTnpkpsQDB5BBwJ/aAs40zdzfng62qlZvTEj0KJ0if
         DMww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114117; x=1796718917; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sKnKClluxdPViez+D9Y4F2f/FhNCTDXvx1DRxacTZS8=;
        b=GlfoA5vhXIeilPNJecFn/sZJrmHRmzpVmU7dB3Dp0kqH7D1MnbrWihfWsmIUUvFxYh
         baMOr+2LxYpKXOCPUTXiVjUFEC5IzNQQYW6Nec4ijUwme7Q5vGnC8+rcYGwC6a97vCJd
         NGuC5fm6aiCh8XcTA6kivh4VGvEhlfUIGhMc7GCUMSDBYWjKgaXXaEucfC1nz8tRxob2
         nt2EvBIQqCEHfwGGvRBwKp/Vf/vSBtjPUhNyeWYQwt73Q8YBxNysFP10e0v5mGh91CBI
         150wWawCsaaUT9bK1FdZsFfZXKE4J4lnOBiuOwO6dWxDuNATAR/6J5i4I2THjz9bLufx
         9F9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114117; x=1796718917;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sKnKClluxdPViez+D9Y4F2f/FhNCTDXvx1DRxacTZS8=;
        b=DHGb1JyqjC7AvG9OpZfn7uUfxkb6R77KkWE0Mhb3vX5r7zbY4LXKgEObMHUZOm3+kH
         NwEDbe5b17gGYclGuJv/ImHqpPUCAmYqQjSQKBHcSRzvSeIaphIu9/mixwT2UUSzjsaX
         PKZbEx9+4s7rn5ArUC6wkXExY3uKaqWd93d1h3ps8obN7JZmaaPHhuKvSpQNTQggwUAp
         t8rhecr0ujCGO8VCaMeINEln3qR9MSAzpTMNTCsGeqfwyiB+TFLchEYri/nnO/BgcGDr
         n/4+Rb4f3S/frBOHrbdQ5Go9X6I8o/hTvyZhaSJBRi7z3ALkCSXKWiPi7BYfC4ApeE1i
         EZCA==
X-Forwarded-Encrypted: i=1; AL+hErFMouqlvvwa4VhJGa+OR1ac9rIRGUMgoz+GaskNncFMfpeaHW8vGIzTXrCJ6gERP0dD2d752FR5P3TLTJ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CjgdZRvFrMEmTd3KC+STAT/hDc3V3aZwOPGupqEigJ4sPQR4A
	am2gfXT9+MNB/3TJ7y+Kh/6j6A0TxNOmWug0DIYMhOi9tNGa6d48vfN8HJQWZhRp4+v2uuCcC3n
	rZpD4Y19zMNQP2PZwB08sJRyJr9jVfOE=
X-Gm-Gg: AZFdTZdg4rUiFqyhgTNL/j9ySfUSkFsTmkVzj/+wO7+ih12ftKyeeWn0bNi8P7evggZ
	n0M+7Jgvcsh9unCy7diwj9JTtmeKUozgyHGHQsQn8v/tleCJT3CZ3IrXC8Zs86OaDbE1agw/g1n
	wq5GzcHGee1hXkfJapXnCB4d3jc+LUJRDIPCKgCow27O1T8lexIfOqgOaAZ2rYEtdLMY/GOSFke
	jRK/X6mFkVQKaZXiGlIsqIcmXjsi4kFBPVT9AMmkxCLLKAUTuTL2+k6p8XE55RMdsoJehf4RyUn
	7eoO1LrUN5ryPkk0VjHZdmIjazhPAeC7KYzDk70jiXggXRkPthRt6clQLIbaCOr9YaRewh9B1BB
	ps46AIY6aSxSpYBdYTqkbTapqFiJ1V4Sweq6F8oT8I0HZD8iaT/RyXQlpz0RexquTfqVtBs3MN1
	X19YZfzlYh7Ue/GhNuF96s+Guy9WBVfnAbezI1jYKhrKkKr/06
X-Received: by 2002:a17:90b:3d4d:b0:3b1:6689:a016 with SMTP id
 98e67ed59e1d1-3b41c9082famr24755405a91.16.1796114117292; Tue, 01 Dec 2026
 00:35:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127092345.12383-1-phucduc.bui@gmail.com> <20261127092345.12383-3-phucduc.bui@gmail.com>
 <e8344834-5cfd-453e-af28-5a2bc385e582@foss.st.com>
In-Reply-To: <e8344834-5cfd-453e-af28-5a2bc385e582@foss.st.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 1 Dec 2026 15:35:06 +0700
X-Gm-Features: Aa3M54rRw3lefNKK2qVqy3uyEWU0svllYQ1VLEPHM5F8UYLmckO3QDcfH0a1T9Q
Message-ID: <CAABR9nH+LrxbRPCRoj5J47-g8maJUKHMiUueEJszjwbdyccfMg@mail.gmail.com>
Subject: Re: [PATCH 2/3] ASoC: stm32: spdifrx: Fix refcount on sync failure
To: Olivier MOYSAN <olivier.moysan@foss.st.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	linux-sound@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Content-Type: text/plain; charset="UTF-8"

Hi Olivier,

Thanks for the review, you're right about the trigger path.

>
> I realize that cleanup path needs to be at least re-ordered.
> I will think about another patch to fix this.
>

I'll drop this patch and leave the refcount/cleanup rework to you.
The other two patches will be resent as v2.

Best regards,
Phuc
