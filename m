Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782779;
	b=FwFZJvph39m0C+VEQEockmLPDvIXs5peC1vwJ3xN9+n7PNo72dTPyLnfb0LUIme+alrT
	 pNfdS4Fo1fI6u1iB9qU/JqduKirqcuUZSZ6PITg1VYdVBrycYXoRJ2fPBG4A07WUNnAJx
	 SeVHnLbuw0LbPwf4e1aKgzC3xYx0vs0jkiQ+SCL9sOPSNKq25H/qu2kVhkGDbQzEiKlve
	 a/pcS4wvmr26RvHIV15ni3/J/7UuqCUbqhBglLDK48zKhnd2yVpdOEgQfn/dJrWIeShWo
	 Y0vBG38Obase5lcpdy5gn6uH1MkW4Jl9F4aMElG5FmgIK6mOL0brBGZqSoVqALK/qmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
	b=Yy8duET+Yg7aylFwHui5Hyxn0zjH/7EwHgmz/UPaf8edERsVQyarSjfL1znhIN+eQrtj
	 qBTA+y/PoHSkwttuH+oUgeJ8NFVRNKtjUNasotd191ZzSDDBxEmMVjhb2hk9fHdVkGOdH
	 WRWNlLhdE54G47J1LEFAsW60/yBG29L9IOwvyjjpZi6JxwfYO3rbZP6URJTyi/KjLe1XC
	 eKVtHB1U7Vf9n0FMjK00TVt2cGWs0HY/yn+KuNepgzen4FPLh+vJvbhENrgmP3NzRpKrH
	 maJn4QRlo9ncRzTMvssGFxqmT6Wu9eUbeWRDTltBqqu95lVkpMv2+TEffzcttMF4Gkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=en8Wwtr3;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EAB606A33C
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93EAB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=en8Wwtr3
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so35464745e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782778; x=1798387578; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=en8Wwtr3hJGFsj5RIoWTwy1ALOac6LHgPrf1l1U5Swyasp3PmmYK5VhuwJzc0btsSy
         GBTMjC8Y23Iwlcymoin4TkEN+uG0yyqXDQMwn2dlxpyKFCOgqbLfccm0s9W60DcKWm8E
         ZB0HbrRAM/Uuw7hu7hlmeoZcZDoy7tWoR1p6Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782778; x=1798387578;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=FwIBvY+OTKoW5T8YII8jESbdLFQbzC46JsN4HDpYDuhpLhatZr522obHTzlWscL+Xr
         Yx/TWooLUVNRUnyVo8jsiC+uk95RGvUy9hjQD4gkL5d8brBzckKj18zIIl0YzDLDryNF
         IoT2ssnSZFZYIxOieL4JGg8S+/YBKInJFq/n4Suc3Ys1b934SWfYX0gZLpbpa2eBnokb
         zYzwoSGZYOvr3Um5klrgTCGjoaRSrrXHic9RcOp4bMTonOXe/0fRR5+en6OftVelXYd3
         xb+6YwdcNHUoRFoviTL2Gt9dJWOMx1+X8lxzxWiAqY7geS3qCi63iwK0MyQgG658jMSn
         DmEw==
X-Forwarded-Encrypted: i=1; AL+hErFgiESQeBokQQfcQmFsj3oSZleWkBx5dNTQeAs5YkUSRZQewqz/TYGpeODw0xPnQ2RcoRj5kbWy/IeHkmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPoq3GYiUMdc6irQocZ+DmKUHjxU2Y7dj0WUAXUHPr+IiwhHKq
	Q+dt8dJO5/kEQ6Em8IV4hCy1bt/2yhd4Mk3eHpmpZr2pbM6jBAKK0DPxorPx5DJESYs=
X-Gm-Gg: AZFdTZfbqmk0r2fMSX39cnXiWlSFGufRG1FHZp9sAu/VJBiyqzaSMjcxtIrqTs7Rd5b
	ibyHReJsN/79+C2d12W7cfybg96zlSqfrVDfPZSUv21fgtAqeRrywp7mz+XHBZ1vK1GAvFuHWgd
	btbBYWjNYbWct3tDgQOQZetmsBgslRK+dOKQpwIYxUfE7w6gzQn36TZTWsfm8fckpRav0KbbzQb
	+Qlrbrq1cJwnsprdHTggUlnJ4ymUoJ5Ur4oizr+scMD/uIUwn1JAhqN0TgwVXippZvJriqc8F6u
	oSjeB+VC1hskrcoZj3SQ2AlG1Qp8M0DQ/Jve1EPrAYgF59bDw1OgWvQ6bo53xinfG2YmjoSXAv/
	IlEh7SKT59Ynjyg+ZfgcwZ6NBxEtIgx8qgqZLF24aNm314FUT1PZ500c/t2QY2gCafUMmWeF5R7
	Z13W3Oxm1kploeABZYz9jhunlEFlgOcnR+2ZjhCzodNbauETu3GfvKqapmyfzudpTIDoT7GFjbw
	LHpUSCSCyJrz2SjbBofcHU4lMJqh067OEsweCFNdpmpYjeiWA7mglEzv95YEGu81y9DhgQ6aV2v
	VwtFFX+GqlebIrJw8KVfSXncMaq3yBDNuIHOQGVXLd4JdPLQAwTYKv17C17/QCzYFUq47fuECb0
	0Ghw2L7C2zq1yDevSmhW9lmQS1EU/zMGjr85i9Y807g5G1PCP2jPvyfX87cQ23skaprGJAy1lzs
	NwyCcBTNjzAu7xGImym1j2U6LOJc6bOeuwLJsB/YGvu86LpmMj321jOuYrP1XMSJs5jU+U5VYgP
	3TGCtzDvpKyMbNF60Eze3f0IpPZUchT15ZauZNxVzwrabZW8OTAvXiFyxWVNjTq
X-Received: by 2002:a05:600c:3b95:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdb28d2bd5mr74693415e9.26.1797782777845;
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11317806f8f.31.2026.12.20.08.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:14 -0800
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
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf89obmuvTrW33B@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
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
In-Reply-To: <axrwVvcMM0ROzTFG@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
>("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
>whose whole raison d'etre was to eliminate a leak.

Hmm, what I meant was that the next probe in reach would pick it up again,
but yes, I agree with you that it's not ideal.

>This feels like a lazy fix - honestly I think the series must actually establish
>the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
>to unmap if you really want something sealed, or if it's sensible to unmap, then
>don't seal.

That's fair. Unmapping it is the sensible thing to do there, so for v5 I'll
leave the trampoline unsealed. It isn't sealed today anyway, so.

That does mean __install_special_mapping() needs a way to skip a mapping,
so I guess I'll add something like a no_seal flag in struct
vm_special_mapping.

(Oleg, Jiri, thanks for the acks, and sorry for the back and forth on
this one.)

Chris
