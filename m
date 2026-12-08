Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720751;
	b=zXsZIqzWn+BYIZGc0BBJVMA7znNN3S/1VSLGuRawr8W+Tzoul6nBCHDh0D3lDSDy7Ii9
	 4VuWyet7Xp6GVj5efDjF5KoQTjYnr+dbszcOMSv9yG1amXWEplsTpBvpba/w6ekZSzX5m
	 PLKdt18Prh+j865qCUhP7d5eL4N+l6jdJRiOONNTwdOU3JwTsxnFRL7gebj9Zld+Fv8Bd
	 iyoU5OnNRVERzwlf9GUbFzIOzBEXh1wlzbgDtNsNzoMO03IqHDbfQ/BauAGXzn7nZY1z6
	 uQv4L7JDIJBODKG+5HN0MVrHYi2kQRgtJJlMm3V+N7ksQ2aDR4WvzVCllW5U6lYJKMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720751;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=0b67bnPUsDR4HtZd0Eoiyncbg6f3ZPtM1NvEtuPBicI=;
	b=4nxHjiofJa7FW6sznenfQGM+L37fF7NZJ0swNW7iDUhio7R5EwGpf7chgtiFkGUwv2AM
	 xl4WJHZpH0Bnx9nP5TyV/hkVAgPGrTV6xrTZe4w7NatGDDiAiD5elZHfcL2tBnysaY1ej
	 0dg0Vjf9d3re5XOkpHpF3PDQ9jB1IIl8KbRJSJDpTjlqjFGqWg104pVtjtpzALBjVePeQ
	 KC64Kuk9oOrF21OFerASte5EA12FB95Ow9xqxc68xZAm/xmujbOAGL2eVk1RIBTrsmQOU
	 bgUdqKqEQBkmcr2+ejS53pYxy/h04mFESgyXZ6qQHsW/9qpuWGmuSiVy7lJjDZ7J1yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KTZUzSYX;
	arc=none smtp.remote-ip=95.215.58.169
Received: from mta1.migadu.com (out-169.mta1.migadu.com [95.215.58.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87269606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87269606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KTZUzSYX
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7tgYNRdwTx17dIOJJ0peaAojbiqMsrSbW5UJ7M5fo+4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796720748; v=1; x=1797325548;
 b=KTZUzSYX/JBeiMZavU6kbjgygKwLOgW4U+lxvd3nXWZklsgGmwT9tZUhIWCPqwRpfgsCdfgQ
 dlf+YWtWd7wHOt4Lnu7EPgOwGVHj2OEdEepD/5eV/cXAFjaY7gFO53OKrguhsJlD6UiNo3AH/EB
 N4bmxYy7hihTmhhlW5hsIxmE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e23b378782e5125f;
	Tue, 08 Dec 2026 09:05:45 +0000
X-Mizu-Trace-ID: e23b378782e5125f
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c35549daeaso5688e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:05:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHl90bbcaP0uJDyEGmfp027+BeCkIMrknGT+GTKGQFj38GJkyjmgrmbZACggopTkzWbqNXgwMeqoyqNe9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9hUXBovwknkg0rHNA5EX3Ghiu1WrfseyM2Z1oWiuP4dwrImMl
	nwZpMjo7uOOHgAIh781nBADtKSm0ndJqJv11I0L3uJ92XLdlYNI2+HfvGoBYYl78h2VSZRUVZ7R
	Fs4sXBkCgEmZcidmKZGf2qPGTORQS4Jp/TM5H72G4
X-Received: by 2002:a05:6512:3e11:b0:5c3:858a:6fcc with SMTP id
 2adb3069b0e04-5c3ab6c98dfmr66927e87.29.1796720744809; Tue, 08 Dec 2026
 01:05:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203132517.428942-1-fuad.tabba@linux.dev> <20261203132517.428942-2-fuad.tabba@linux.dev>
 <ml5zhp7s6ilqx47bpyzo65jirqdc5rfhpnhl7anaukew2eomiy@ljsro7fmwitd>
In-Reply-To: <ml5zhp7s6ilqx47bpyzo65jirqdc5rfhpnhl7anaukew2eomiy@ljsro7fmwitd>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 8 Dec 2026 09:05:08 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxse7tBjk-_S9uvaPpufZY5VwGzzzwzgHHSCmpCpM9p9Q@mail.gmail.com>
X-Gm-Features: Aa3M54rACt3-NwJyvwg4Zj2p1d-ZBXNJ3hwka4MNewn1RYXRa3yCHyXtKTkkZr0
Message-ID: <CA+EHjTxse7tBjk-_S9uvaPpufZY5VwGzzzwzgHHSCmpCpM9p9Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] arm64: mm: Mask the TLBI operand in kpti_map_pgtbl()
To: Anshuman Khandual <anshuman.khandual@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Ard Biesheuvel <ardb@kernel.org>, 
	Ryan Roberts <ryan.roberts@arm.com>, Kevin Brodsky <kevin.brodsky@arm.com>, 
	Vladimir Murzin <vladimir.murzin@arm.com>, Carl Worth <carl@os.amperecomputing.com>, 
	Linu Cherian <linu.cherian@arm.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Anshuman,

On Tue, 8 Dec 2026 at 04:43, Anshuman Khandual
<anshuman.khandual@arm.com> wrote:
[...]
> > diff --git a/arch/arm64/mm/proc.S b/arch/arm64/mm/proc.S
> > index 12aacc74f7647..e122622838ff3 100644
> > --- a/arch/arm64/mm/proc.S
> > +++ b/arch/arm64/mm/proc.S
> > @@ -252,7 +252,7 @@ SYM_FUNC_ALIAS(__pi_idmap_cpu_replace_ttbr1, idmap_cpu_replace_ttbr1)
> >       str     xzr, [temp_pte, #8 * (\level + 2)]      // break before make
> >       dsb     nshst
> >       add     pte, temp_pte, #PAGE_SIZE * (\level + 2)
> > -     lsr     pte, pte, #12
> > +     ubfx    pte, pte, #12, #44
>
> Might be better to add an inline comment here explaining how
> the VA bits get extracted for TLBI operation in non-TTL mode.
> Because significance of these magic numbers 12 and 44 might
> not be obvious to someone reading these assembly code later.
>
>         ubfx    pte, pte, #12, #44       // VA[55:12], TTL = 0

Agree, I'll add it if I respin.

> >       tlbi    vaae1, pte
> >       dsb     nsh
> >       isb
> > --
> > 2.47.3
> >
>
> Otherwise LGTM.
>
> Reviewed-by: Anshuman Khandual <anshuman.khandual@arm.com>

As always, thanks for the reviews!
/fuad
