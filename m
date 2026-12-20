Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782777;
	b=3f4N+N/ITe/fwxxcUhuZn5dGvqULHzJTPvPwdboyfGA4FzGAmyF3L2PKDJrLQ2SQcYDI
	 oYJIoJ92lWXhuZ1IkMewfY1yPCRv2J9EnWI4/FRtJ0qslm9cutJ6PU63sg0/ZtVFYWZyL
	 aMgFkRMhPTU69BxIhXC4TVyKTsWpK93c0Iw1Xe4mdcse0jd/cpF7rLtqOpYocXFgKm6FJ
	 V2b9BWlRASVt5kCHGZW2KkVuRXKr3rRoXAcs9s/wuxM3RU7UwLAsmOeml7qe6U6Dc9jii
	 XUB2UXVAy7QJjwo7CZzKNH/8lsK1d6Uk1sOIl83mHN33Hmw8/GMSFvogJkRHmjaxD1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
	b=f6BJTQYRam8mjDZR96vZi/4chkKkfFFAbKsGTr+4LXQx20u/awZ3B9xbLdCYnIyvP7mc
	 7dlTNbkeuR4/ZzdtZI+iF4JLtBQXvPErQqzwzTQLO7wh+WOqQxQBbd31FAazVHZVuG5Zm
	 DKMAz31AxShIzU9KK7b5dAaGgtG0FXvoVTS0v9b5TEoiAiFGLrmND1dH+ZSgDmRH96dJI
	 mQG3XPwi2RkXZ8VQP5lkeSx7r9+Udj9NJjj92W2myQgkLAulhZMOKT6brBwDXbxVUGRaf
	 XZtpmAStr74b8rsI/tbWEnCZWCK+bOR0poA6R4KZG1fNjHSHRtXsIGenq2OhBzV/rGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GydHCw82;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99B0606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99B0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GydHCw82
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so26879945e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782775; x=1798387575; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=GydHCw82YDNi73P8CQ5Vg6M1vuqszKCD1iEVNTDPk1F+CJpTJ0XYq7a67qBTMeoHQH
         1e3AKNcG/TI2ucqTAUbOZFAdiiD0xRUzM58lByOJHvwwxq+FKIhTHHzJi7vFqgaRCx11
         rXOBehiayG1IknIMUVR9PZO+qadc9B+8jd7lE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782775; x=1798387575;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=wENJXi1EhxlGETRkdoHis7b44ihvQTPCTvXTo2hndn33Gx5u6RtMCkMU4xJQErmwht
         f0FrqtNgRiieZQcFcwXb53xFGJugqMbl/NWzdrI1ndwrFD4CsKpDD4KC7bX7l1h42fqH
         4134seF59x1tpyIMCIVqYT5SLTXxXT5eCoCdEqkFFK8pzQ/J4xTxIcpdCpvUC0Bcqn5v
         2UleuBI5fftOLb3wdVs5mCIquRbGQsm8DRh1gSGGgj5bMX10tpGJkTbliKlwPKNFmyq4
         aygJBsVmgrEOgcqEBjHyWbNgxKkOuULzuLeLWfVnebB9rtUUSnn9xXELy5T++H+WE50j
         sAPw==
X-Forwarded-Encrypted: i=1; AL+hErHip161hN8WpR7BR8QrNBaqgmMK4am309xUqO3dPLiUOes/Mk6aFWzlS7KvCCLEhpDWccyPr/49DTh4Nt0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrnnyjYt7ZsDNzom0Y49twOtoZ0IOMUnPYQaCixjFv1KTM2eJ5
	iV3Xt9+Sewk/9OYn3oymtYNaLIRgTZXRgRfnxysztVVYolx4++lkaE/LPMno8chpWGs=
X-Gm-Gg: AZFdTZch83dVcUJhglx4jDvbEKvIrlDiH2M6S2c1VoG7+wWN9dWasEekCPoJ5Umanev
	N08SUq+cPdzNFm3rgKZKDhTu0RiWZNGltI3HCNfKZDp+0Jc+WAFb+eP5KmfdUKj+mbdaKxtUr+8
	bdoJNkRjf+0WO4cHSu0tJHKKOHt4ZeiVKNJXYIXEuJinScsZCcZrL2dWB0jpL7+oF2RaQtlr2Sp
	02T3C2mnOQgybqmnKooD3WQxvptpYHbGePCVi/LSatKuuIhSy1tfFvYzSrqubL0dD1lZwmwOa+0
	wFWLViOhtZcbGb8ZWLqmvgHbxy8g1m7laYhF6vO1qg9zVoS1tCwoP7FNUNJWLsa6CDrTGUwN6Ar
	M3ZlDIouHpZPi0AVF1K0G4uCTvwtrVIBK8H4MJpzhjQLkxvv5udmUZaRVlhi+4xPY5eyyX3XGsy
	XFEQ3h48oj/jw8peWfVaczuIFAo1tVDQT+WqF++sLkSpQQDnM+lrTbo2JzLrDkxSRJXhYyUc2GI
	zCLVDn3c2xzpr0p+9LhFlielSXIQLdkX+alZ+gDcdvsdRbFk9k4MWNrnB2YvSpP1PImBsL5Gp+R
	eI2TpDBoZnkzwf3akQBCYzJOUngCfggvKhdhho2b8O/kkT4CW+cj8xaAFS7Dd/kFH8MLcI37Agw
	A5KIq4/ElitARvwSXMZNXe9Tnv9Iu4SCaU1t73RWD5cKJAA8lXZWjBV5dmZsWNzyCdXhoPWXcyL
	oeCCGtYo+jrdVjXwOXLF2np6qsSRQE9zrPSvGvOeI/q+yVtlZNhkNwzk95zkvbLliS/Gh7KALbg
	NYkQSBbqvZxdHwm7zXqbvkk0bLWZefDcgSwLkqzNkiiseR0LfEE4/tZ5BjMgwG05g==
X-Received: by 2002:a05:600c:4e91:b0:4bd:bf11:c3cf with SMTP id 5b1f17b1804b1-4bdbf11cab5mr28171825e9.16.1797782774562;
        Sun, 20 Dec 2026 08:06:14 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm117593885e9.13.2026.12.20.08.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:13 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:10 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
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
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <ayf88sLKTwsm7NuD@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <axrTVeU4vOf4hM33@gremlin>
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
In-Reply-To: <axrTVeU4vOf4hM33@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Andrew? :) I don't see anything on-list about this, so presumably an off-list
>request.

Yes, that one was off-list, sorry for the confusion.

>Can we not just have that change be part of this series?

Sure, I'll put the move back in for v5.

Thanks!

Chris
