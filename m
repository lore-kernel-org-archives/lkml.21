Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291379;
	b=pjYfXniAtzK4l7VExTLwuXRsNYPPyXGxcKYArsPLo20iVQ3xLKRI1FbyjpXEfd1hJK0L
	 blOoSYvC8+pjBRvI0Rwj5Sw8bcI1Ck4IelXIghI1/jXt3YTZftcf/UDJlvC910mlWInbd
	 XAfMv18eb6uJEmu2eV1fTEUBbUFB0nM6Otczl3rvCRPqLVCDuQ0E5HzGE5/AfnYDv7iEi
	 OoXZ6z5zm/yMFkBWzlK3nJXST//8Eh4Ad2+QdLMAVfuAQbX6fJ6ZWdQdVrhmQAyv5/PMW
	 JO0fzh1cSc5PakRt/soaVFti5i8xhoBzKmXkNsUvozSTrx9hqA77VMYMHwjF5eXA5Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
	b=ECzrrBsRREHhNpmZzdAiMwOeoLxOMjqSoH8a4AmZAH5IUZebD6OtPqAQE7OcCjnbgqvX
	 vV7H3dc8J+sSsxyWkUBbwdyeP4A1xK39aM46pXFP61y582EJ7Uxqgn6m6spK9Pk4FI1hX
	 wBfRRDwoV9UBUPQQ+sDBGTRV9paDEFomm/CkKU5O2hKZejI6RrJACREB6vwmosNn6joK9
	 NYTDyBJyaIF86zvfYnD8KDXJkixDfI1p5NHF3f7XhzrTzUogHfCqtzJe+zeW338DYodA2
	 4eJIPoEBLMSwhPI12CbHb8AKgQEemyUhzAikLhRkT5VZotvHhZWJBtFAjM32r30YWrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=cWohGFhS;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1F7606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1F7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=cWohGFhS
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so43160a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797291377; x=1797896177; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
        b=cWohGFhSyHPxM+13lr0ppMA522H3w0vhb/sap819K/eMrU/wiwUSaxQ9g+eIInLwzw
         C3b5jZlUmw73+k83JhMCdFj1wsHroh7TGu0zUkh2s583DibDxw/RSUneLP0QdsxL6fkF
         kBns4/x9rlGSbNo1mzhw5TIB6x9OuLrP+qP0s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291377; x=1797896177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
        b=GEKeiw5zvquEacjaTbm9nHUnE0CCPawwF4M9Wq8krJw66ElcM9++gQZZohI3nwku0M
         6tuwTavOsnQkjyjYdqtHcGxa2AISVvGibdMnEj9HNapAV0VWe+0GfsQY5DqiL4QvKT6y
         Xlyi8Vo8Pr9LrOz9xropEOHmQw5Y+YvtZN3Rz9shM4GJaEKj42+Tbt5RnaMw7iYK7EvE
         z8/9QIUrkRDaGFy0SJw4ZdErY5WKhgghwTQgp/lDD6/Wn9JwZb1BgQ9NFWV17tC6WWG6
         gDKEOgjlpUbDIeVg6TQUxkfXFixmDlnRoPcbIEdesTKYQKJXmUKFj+bMopYumD5CJA9g
         /d9A==
X-Forwarded-Encrypted: i=1; AL+hErE2ieEcEK7eIdovrS+KWfnvbQ0A412lg3RvG0tnY01repXJxh/ixhxMAcUeF9N8iOtkUrLK817RXln6MQ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZrGBfzIlbExh1ClBsjZcQtS9iSEZRwnofgTORc8AwGrJ0psC+
	oWOaRGY43fQhFKYJbcWaD1x/TmsKkVUmT2b5+uJWsYdI6grEa4Iy565rRPGnQpM0063PTfUonwn
	/X119w5g=
X-Gm-Gg: AZFdTZdaWEINmC4wHCVHDI6XN+ZNtTrR72JQOUl5ZRh225QitoyvWJjCIhQ4Mhmugk0
	kybP58pqNg9wp+BPSFG0gYcWkh/g9m5Axyg+5nbrRdOQ5WDPVHzipK8sbdhZOtwHsk1zzqeNAcd
	lNHP9dfGpq3K0HHuKVus2C5xMXqpfCUe3tLmNMiYSC9HRCft5LxwnA+iWpY9Mgmic0iFkrIusRV
	N7HK5xw69bXxR/4FRe+5mPQjBBkxNrsuw+2zOYW76837wOn0O0Gbmio5zM3x4d74Z+A0s+gCfvu
	r/u4mMMDfh7G8A1YEEzzheneXESBDqqXHcyvhqhm6Ob4cIN0J+7mOxds2H+QDzG6V25PGK2EpVo
	naX0da6ZLXx3DivqA7Kjlry7QpgslEeao1S8UwCl7IzM5QV6h/+vV54Kt1gjhO/DNigufJDz07e
	EzZSB4oRepCNzMD1xOl7S1cRLTqaXO9gTop2kUSlsADFaAnvO4Xs1j7y1ZgPgW3D4KiuwX8AIGT
	a5j4p/J6+3TbJc2ZEWhxYEzf4M/Raj12WBxnpCbzvWTUgUmiSlLH8C+gBCHlHN/8wTJBlATLuYL
	uX4qH9OCqCfMetDWQ4XDGw0nDe2KacJlqeQgNqft9xNUJwNVW4xU8LE1y0wVWHP2mrdlzm7rGiZ
	kfjY=
X-Received: by 2002:a17:907:3f19:b0:c51:e6ed:9e0c with SMTP id a640c23a62f3a-c55f3a7b916mr522993266b.12.1797291377143;
        Mon, 14 Dec 2026 15:36:17 -0800 (PST)
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com. [209.85.218.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565109016fsm7179466b.39.2026.12.14.15.36.16
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:36:16 -0800 (PST)
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55b2b09e44so28355666b.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:36:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHSK6YX1CbG12x9PsN0HYnR6jlTU1n7tYmADy8yxbmC32t8VbKhvS7yasrpeW8uk9BcvWgKUhHUdwyxQt0=@vger.kernel.org
X-Received: by 2002:a17:907:c392:b0:c52:4d8d:cdd1 with SMTP id
 a640c23a62f3a-c55f3bf0a9fmr496807466b.41.1797291376379; Mon, 14 Dec 2026
 15:36:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner> <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
In-Reply-To: <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 15:36:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
X-Gm-Features: Aa3M54qpbs1webEZzH5IISlVBtbSDN59LiXXrckdiqlWO_BGwyIhZG14B2qVPrk
Message-ID: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 15:13, Christian Brauner <brauner@kernel.org> wrote:
>
> On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> > Look what it also points out based on reading your notes:
> >
> >  - exec_update_lock: proc_ns_readlink() copies the name out with
> > readlink_copy() while holding the target's exec_update_lock. name[] is
> > already a stack buffer, so the fix is to move one line after
> > up_read(). Christian's planned lockdep marking of this lock would
>
> I already fixed that.

Yeah, the point was not that it was a bug - the point was that the
tool ended up able to flag it.

All without running any kernel, and without any lockdep hackery.

              Linus
