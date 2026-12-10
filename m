Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864185;
	b=ZEnahdNndhqfFCJjFVOtx9ZQT9rxWn8sledcEaelYu9h+LZ+pIoeSmQqGc9zakqfYSPR
	 8Rlg5yVhQf61ixUdqU0sgxh3qtq5nwY4YI6lThxjlirGksxe/g+FtLghEHTdXvijx1jFC
	 NkV4O68uqxzpIVsrIt1bsXNnKNo6Z8uByz6xQkNCGmMG1Xg3ULhXdCnFlaLHT/9IHs21M
	 YvZazu1CKAw3r4hfTJQqymx2boGtmrRS+2c9UyTviCg50fVQx7sMSWjPVGe3o8yGLGWZu
	 hvp/ZRo1Ky0B38toMAQlEr1dKX6i/2H8JQn8rEk2PBz+tt1haKzgXx3zhYeA+vUdcAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=UmYTfnWLwZIr852D2IWqH7uy/Qk7JNR09LQnYHRT4q8=;
	b=oaGbPwVBp9jHHjdKfgDqogzd/1AV52KxHW8oqOnPLKMAl3glV/WolB50wMa2HI/YyDel
	 02/W3omSJ/cK1nfqLIxKRakJQlNqR3/zZsXn2kKHSq5+sjVKj6u+tMGAxN/AvXzkJ2pz3
	 HJJGC8EUa/i25TGgt8Cv4vNd0T0wRo7eg0wabgsAqKK1wa7gl+AAM5YQFRmV28JGivgVf
	 VB0MTuSwzDn5H2EckoaP9aKOX0AgIZx2VyC3lZLu+4KxwjVzWAqmiC4aOKTFYcG+HvDN2
	 FRWpZhoZy7kLUHb/zorsVsH7CzCkmwp0N/1UFFcwzaziNrkeJRYfe39vcoQ9FXknyGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=o7B97SvI;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E27606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=o7B97SvI
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b315dd057bso8215587b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796864184; x=1797468984; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UmYTfnWLwZIr852D2IWqH7uy/Qk7JNR09LQnYHRT4q8=;
        b=o7B97SvIq2Og7cJgK1MjW7bhz7HFYnVjKyCevxg0cpBwe3WEAZ5Y1hw217j0TgE8vq
         1YLv1NUIwDtbTP962yN6+SGKSkEftIwtUEj/HbAPsM/K65oaepznANDKkotiQDYQ7LPE
         IIfILhXBql+CUElDaL9+5OOWBuoozgMl/NgMU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864184; x=1797468984;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UmYTfnWLwZIr852D2IWqH7uy/Qk7JNR09LQnYHRT4q8=;
        b=x0DV2LAuPJc2IZvqosfpjhCi4B5pM9DoepwL0tXGIn4iL2JiVG1df18R4cHQfd/uz7
         verfTMc4C//R2KBc6rrdItRmU3S1XDY7W69FtJtLqi0OU5PcCE/h2XiilqkGc97ceNPY
         cER3LHJIeTnCi7Nvw5OsSPObVWdf3oT13ejOKnhWc6EDo9jwnHFtOq53FlBbBFrlZnur
         llXl86L76XaJzkcwCCHu4f3b4ON9n+FYN70C1yO5Y+rTcGwwvI4q4U46yP9Ku7wCxRSY
         V6CbwczTGYYGbUILUO5r7fbMP6ebGqBbS2ogvtTEOnATglMFIUAJXBvegdHGKBl/oO0q
         36Ow==
X-Forwarded-Encrypted: i=1; AL+hErFaEdcEh2Qv1Da6SN1mNUU/rUvSmc0+2yV4Nn/AC74o3Cackdf4vuhuPLf8vRhcB4diQXH07rFXHBM7jSA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vbmDv6PJHuS6j7i6F47+PZ2PNKTc9ymBCd2Q1HAGR4TXQ/wDF
	QuSnifQgdaWVheojkKkGRrXGrBklHfe1LIYf0o8VjcI7i+ROvyTeRSNY4w/MZVjik1U=
X-Gm-Gg: AZFdTZckJbAa9qo41gKu/d7+ylkvFAs7hJjRCQKwuV7SOyYNHs1rvVvSLqX07V73UfO
	AgFNLHrb81216Pvi/H4u1oS9DSrN+6pSTq7MHoeRNcA6v7Es8PiHZMjRbS/Zfgwhmlz8Eza7BRA
	sVhXjnFFYfG57hiMgD2nWmjnhYXGtHnVDMBSj/8GW7pwd2oRkRSAzCDVRAqK9i4PV4G3G+Qbzgm
	zGulVO4WgQDO8tvawYG+QPm2siBTLImvxIg2Dn3U79rvPhoalklTY8DzobnIW9uZkChePNs+LSs
	4Ex9/dVFt5e5UUiGi9tLbkLVzmzr+NkiOhF3l+Divz5+t6Ho+EOnklGgw4dK3F5pjEmz3tCdBbs
	r3fELK10QAOtekgmUMGd7BBPTsP00JhkD+Z6Fkv79HqnIM/J3c+GLY5NLGKESvrKWNBj4R9/hSp
	qtpy2A0HC6sE7tAEvjGTU8BqPw6qwfgUYqrctOR+EDd123yAvOCJWT/XiarB3VVopQd/S+CljhJ
	+z+EcRMmib2MwMiiMhCt0B7QZKF3BFTSjcc2RzBQ6Dl00jRzlPNhGvpn9ZilBqf7o7SH5wGMLp2
	Fz8fk5J/QB130kZKr5qHbwv3LmXO/kSRrpqrvfaC2PhagXboUQU0uFvmItqTzPaG3OLIYaLpaD0
	gHgguqUBbnVBQ1RT9jDy1fVwRg8MhNvepeEa3D/lf8849EjnaJdM1tFHNE6aBW7nf7GhGbdM8N7
	49ZU0AqSXi/J1UbqiYG6/OfcRmxFV6OoaIJ6142vvyrpgHHCOiQsOL5J2ffFKhAWwfX5slSbWZG
	2907gSHrQp6mHErgFYK
X-Received: by 2002:a05:690c:ec7:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b735a4623bmr26230217b3.19.1796864183867;
        Wed, 09 Dec 2026 16:56:23 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm17290467b3.17.2026.12.09.16.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:56:22 -0800 (PST)
Date: Wed, 09 Dec 2026 19:56:19 -0500
From: Chris Down <chris@chrisdown.name>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] Documentation: kdump: Mention that the crashkernel
 offset must be aligned
In-Reply-To: <axi45_JXhFJUebL6@fedora>
References: <cover.1796764253.git.chris@chrisdown.name>
 <2eca4e934dd7aabb5f39e80e8f7b2b2f55e76572.1796764253.git.chris@chrisdown.name>
 <axi45_JXhFJUebL6@fedora>
Message-ID: <axn4s516u5zYA5CI@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Baoquan He writes:
>Then it sounds like s390 isn't doing a right thing. crashkernel=x@y is
>supposed to be an expert command, means you know very clearly the memory
>layout and occupation of the current system, and you want to reserve the
>memory region exactly as you see. Rounding up will obviously break the
>semantics. Anyway, it's up to s390 dev.

Yeah, I'd also rather it failed than landed somewhere the admin explicitly
didn't ask for. For what it's worth powerpc does the same thing with
PAGE_SIZE in get_crash_base(), although at least it prints a warning there.

Originally for this series I just wanted the docs to match what happens
today, so I left both alone, but I agree this isn't really ideal.

Let me send a v4 that also gets those not to do that first, then, and then
we can update the docs.

Thanks!

Chris
