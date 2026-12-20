Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782783;
	b=gAi2jrbjEappRBbF0v0v5G+UBfkA8O9vlrkI813xB5pQhumJTJ2SrROpRv1GmyMlP561
	 Dlos98cSqqHGyz3f35qgD4B7vJXAx5/R16m9SxZBquxR7wVAHN+wKr0+dicK07sbv/WWU
	 QnDim612HkckityU6Zn3e85dUnN0wua2aAef6buw+f/VZZ63ojVoDPg/Kqlh1ka6Ui0mv
	 QebqL4Faa8VMYsEjjWHaeXlbDmsW+ZB83fH8jN6Xz81yC7COaOeHF2uMrY48tw7ejBwZZ
	 7tgPTyHYJbmPh/c75lRb2XzhZhyp2dCpNnszmQIAg9ki053BBHozafiMOgBjehxOEXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
	b=5G95H2bHIMJ0YpUvA6Bo9N4kbGYxlxJ8j9FVnVah5gXNxtSaR20iMgS8z66bLnuOh/l9
	 77VWtTsxiUmvFqdl4iJ7O4CQge9BLJOGXSj8Ak7BrbRCbZZLavyCYsWC+7WZ3qI/NTLmW
	 vRUUYW7HcFjglamE57/ufIg7aW8bDjjoVr1kVfAexdOzA/IhKDmhKgOBS6A3OFJFV2IpY
	 uX/g9RycoNiXW9ERO5FgjUQKbU8WIUZz4mp8CYrDxOyqFOPDHGLCCZAlfEo6KmQrnAgff
	 LVNNNN1kGUhMw364OdGQF3fA2nKSue2BjqfxlL/bKJx3VbfD7RCp1aOfYm3K+LUKj4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uU6DiCrp;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED62606A337
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED62606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uU6DiCrp
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so21984375e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782782; x=1798387582; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=uU6DiCrp1cG6nHzsSRtXEJDlMEgJClTPoQ/QeVLQORqLkllaMDUD0j4YU/cN9lB62y
         U0dhCdzFz0a6xGkngD/48gTzt01c4tPK6aEzycW8dXXooGx9bP/iMaw+fe5sYf88KK1f
         lMl7w90T86E44rlTvbLQAi299VIXKW0sJE5X8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782782; x=1798387582;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=oYL3yfBdZV6XSWrwgpV0ebBUdpc3X/sC22ppx7r3tdUM/WB7/R4hOs02LBaL0Uktvv
         GZoLmFhLsXF+9HJDHVnJvhwo1+69kthp9JTec0bSMjmQ2FV0m+PHwPD33SJy36LhTbiK
         EyUbnbfkqKPNcLgzMtCdiGK9+pKWU5dcHDnrCddMQ56/C+xPVkPj3bHkE1sUOEw+tzVP
         Am10CklIR/IOZ5kUsRhSTccJ9JH8Mcmvi/TJifxPQt457IhcniXyRL3EK1/gH41Fmrcg
         xb18AlsLkDNgeOe5GzbqkFNPwKLZNwCWVN0zigim7bDIZZej/tBymuasv41xSXc/jxLT
         eIrw==
X-Forwarded-Encrypted: i=1; AL+hErFeiHv3k30h05BmBCBMMcI9MU7+xaFmLTZ4rffpymXIFw6ihO+qL+xW2EQzk2rW/vGlbjEDpV3gRoFyKtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYxDmhNPcHMZYkoHhBINQTpHwKDXzGFLx5qmhyYmheRfFPvN5V
	mNLZFbaCNZN2QmGL0cVMod8/IC4B3Yfa+X0nhHtlcMIF8nLyOzgdQC9HzRJwcJBis0o=
X-Gm-Gg: AZFdTZeK/npxOn8zktNywjhdGFCrrfc9uSwILukfCmi5xPv9oldqXlFX0u3hoW+qQNf
	pNipCDEhN6ErD8MOruWBF48AuNOE+HLgDBbkLIICk4cqVGonIZvWVnUvuyMziJzGPLQBsbgd4Pv
	Sug4MUXx6tJFMLKkhs0PTwq/iIhKOptQ9fO0KLlkilmsyjAbb42EYFi4X0okaiFNaLb7JGQvfGk
	COesYYxwQau/NATmKL8mMBJlk6baPgYrdTJwthJ4foUmNe267rWKlva7kWXg/z0H2unFYh+U4wt
	g0wcUiWw7h47eL8Tt2O4VBVJ1lSKqQszZnNvUMd9e+htpJeijjXKQuPHfYClr15AGEA+6pz8bq+
	l8mPJTL+hZHWYUcIc6LxfNz/IPJz8+pv/CRtRnCm2cVmLl2962nHQdCz6dZ9ZjQdg5UMP3BRD5V
	o+LX+B5HdsxTY3GHRU92rUMSZ3WP5Y/LZa7uuSm42jHhho7wAzeQ6GM1W1dwIsJ3/Slx1BcqHAl
	FjBuwJtGEpXgVUDhkTIPk3m/B9cFjyjgXiv37Iu6yhT1y4SujsTgHQpG7SUUd9ssQEQxQo50bEJ
	ojcWKEPsE0zWGnAoOA0MrQM48txZBcAia68ZIxZCUXM/WgQqh+TRPCx2rg6dKvcU93dc/qBrk2c
	Oyapq2srh4hgyXi+LKtEv3AZOk0GmbUlQ2Q84ELC0Nd538gOwlt9I4Ce6qs9BYJPTb2JYQGUxhS
	jGVZQbm6DVc826Uh+vISy/etmhAu1py12oDxHsp2vHEDGN0RZgjXytcvib9ZuU0oyByLLQeHVYG
	w6yGU2xhguF2dF6BauZYNifJBsd4n2+VzWtDMZ02mk=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdb25557eemr75968545e9.26.1797782781344;
        Sun, 20 Dec 2026 08:06:21 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm12583395f8f.15.2026.12.20.08.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:20 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:17 -0800
From: Chris Down <chris@chrisdown.name>
To: Jiri Olsa <olsajiri@gmail.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf8-VP1Y2Upjag5@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
 <ax-5e60hEViZVZSn@krava>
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
In-Reply-To: <ax-5e60hEViZVZSn@krava>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Jiri Olsa writes:
>ok, I think it's better to keep unmapping the trampoline when the
>optimization fails.. is there a way we could seal the mapping only
>after the optimization succeeds? from that point on it needs to
>stay mapped anyway

Agreed on keeping the unmap. v5 will leave the trampoline unsealed, as it
is today, so this patch can just go away.

From a quick hacked up version on top of that, sealing it once
swbp_optimize() has succeeded works, since we still hold mmap_lock for
writes there.

It needs a small helper in mm to seal a special mapping which is already
installed, and trampolines aren't sealed today, so I'd rather look at that
separately afterwards than add it to this series.
