Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885786;
	b=27arp7JJQeBs82ExJa9CAVDbvF+08HwEaO+/7D2SK8kVTOPxt8BOd6Lt64E8lQcndRbW
	 KHWvm+cc0cF9BOVG7kmvjYetSWvEoip59PsHOWaED8G3ZxOIjtwPwrN0JZxs04akPp4jA
	 lZcYJ9idyROEBZ1Ph1qRZ+VoYm2ZvdwIgq95mQnqdS2ZnMU4D7oOn7oJASMZDRIIcrPW0
	 yUU62Ts3E/4aoA9DLF0qMTSq2SjCqfsOzuCFrt+MaVWYRKdJGws8xsYJ4DHLE7MApDLgx
	 N+R7z+uecEp4To8xVB0fEXKfA9FPyiuzmQ5IRyyvJg5Dz0jo+J01gymriam+dqNtesg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885786;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=wwZXPZouCL6YpT+U/pYxMSHo+yKAKvHBryqGSY1B3xw=;
	b=Q8i4GpgCU9ARTFtq0LUia8se9M6qsm2gAJZ5+o9tCnFFwBdG8d/pnIRUvHmUlZrcuM4Y
	 H+2Rsf/pzrXY+832f8XK2+fl+n7neS7T93x/KFzeHJJ5ygEeEVvfIhenrBKttY5hBBunj
	 UgBrx1MY39iS0NqypPZOzfqF2PQdgAcnkdzjTVkhpJKdCe7wYRK436PTr4IH5oJvnxbY9
	 cMDKI+ZVfx+j3FGrH7UAAfGUbPPyl8Ryec251huNxYN/4hDOVUTP+XAuyFWZVEjogWgWe
	 VfVHHl6My1yqyYhS9a2bR+jDFoUyvAZXsHcEhl4ngqAYKBbG3cQgNTNJaGmsQuKBafg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cViV9xiQ;
	arc=none smtp.remote-ip=91.218.175.180
Received: from mta0.migadu.com (out-180.mta0.migadu.com [91.218.175.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB32606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cViV9xiQ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wwZXPZouCL6YpT+U/pYxMSHo+yKAKvHBryqGSY1B3xw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796885784; v=1; x=1797490584;
 b=cViV9xiQkFywJKuY4VcTMBBTGNl2u7oID4KfOnMXnVGqRZEskWiEudZW2ZK6f3DAQZZwgLKr
 7LZ/mUY/jqTQpUa4M84joy039g0GPyfJCtijMhjl+tYf4Dq2qefRMzU2uKnidKYuJjTcaI1y20k
 DIdB6OtY4V46T9Bq2AXrCLD8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e5898f02936d2c04;
	Thu, 10 Dec 2026 06:56:24 +0000
X-Mizu-Trace-ID: e5898f02936d2c04
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c35549daeaso5468e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:56:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGX1JR5dAwxXSy37Ju44ihJp8FbVQ7IJE93vn2yK0pPet90kZ//NrgZiKq9gI3hwKmVIhC+28a4xZXXrck=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0BCsLkhL/fIvkrmC04lsVysXK7G+FyKkX/ai89NWyKND+fzIY
	C7mv4mD0qyqEXGctTOkQ3KiyCdAWy6nDsVuRjvKHMuqw854iLOh+luTaI7IJFU18qsEpuGNpcSb
	gCITwokmm/OEwrA7Q0xdgGuC2LeHqwHUGtdj/dEeL
X-Received: by 2002:a05:6512:2313:b0:5c3:9bc3:cd29 with SMTP id
 2adb3069b0e04-5c472a4318bmr66613e87.6.1796885779236; Wed, 09 Dec 2026
 22:56:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209092740.1055831-1-fuad.tabba@linux.dev>
 <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com> <axmg3oYcGYkp9Z0w@arm.com>
In-Reply-To: <axmg3oYcGYkp9Z0w@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 06:55:42 +0000
X-Gmail-Original-Message-ID: <CA+EHjTx2FZWr8Swg4s5_pWaRPhtGBKu6e86TLjjP1YB9_76CGg@mail.gmail.com>
X-Gm-Features: Aa3M54peRuMMUDEpws11YUSbQx4B9L_ZE3N9dCqk48U4qF3jzpauH2bDP9wGgsU
Message-ID: <CA+EHjTx2FZWr8Swg4s5_pWaRPhtGBKu6e86TLjjP1YB9_76CGg@mail.gmail.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-arm-kernel@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Catalin,

On Wed, 09 Dec 2026 18:41:34 +0000, Catalin Marinas
<catalin.marinas@arm.com> wrote:
[...]
> I think we should limit how much we include in the vdso, or at least the
> compat one. Something like below (claude helped crafting it and
> testing). Not a fan of the guard in asm/barrier.h but we could introduce
> a generic vdso/barrier.h and include that instead of asm/barrier.h in
> the vdso code. Anyway, the quick hack, without dedicated vdso/barrier.h:

FWIW, I built your diff with clang 23.1.4 on top of mainline, which
now has this patch, and again with this patch reverted. The compat
vDSO builds both ways, and its disassembly is unchanged from mainline.

Cheers,
/fuad
