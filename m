Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782792;
	b=Tkiv9eZKk6Z8snnpaOHQNLPc/Dg5JEIXLmwVASbincpS4iYEKGg38Tg2lmiFXp/wzZaD
	 VHFK7qyByqJCrEcZLCtJGc0wqMwr236uohPbVgJP9XFtkTisBGwQv4Y7clTrlk81slki3
	 DupukAxuB3yQQpvf1SK535ZCC7TEoRDeKVOkC8MIvAKdIC1bh8CtMHHii6EFxf2hURY+J
	 CBxI+qPdJw/8z0lIG+j5uHxjX9IHQzKkfuHKgAiEWu2pFUPPUkC59JPqqTnj7G5TcFfjM
	 VaTB5ux628f/qLhJQWo6NLVqEiwmwEztyF4WjciG4vcPoW/GekYgN/WIglv2rFfrm7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
	b=KwZ3Oh2F+ZnxxalugbG/w5PinkVtDlrcoIukoZT2hfHE0je4mKOUXmIuF9e0ZoeEYPYE
	 RUBLMFEp6p3K3xbERN8yfHQEfAHt8BeaYQT7NVipdjnZ0c58dzaZ1Q/7/hVOaEy77nUkD
	 MMgNfo+nqfOxh3FtVZ7J9Ij/YCVF/d0/OPhfp+NvW9YM1XOavL9dsRHmMzN6ash5M8v/n
	 yuCc6RBZbOf8dZrx+GpDD5YagATnTqyHHidenWL0EKa4P6W7pMLkKDIHGFfpvVKGl3Ot4
	 W+rrMSR5qVvKHOg3aIxOGqnb54/Yd2zFQZLM6C5n3ma6Tzg1stVJN1i5wqBMF2FwpZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eZEhvzse;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F93606A334
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24F93606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eZEhvzse
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso8046515e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782791; x=1798387591; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
        b=eZEhvzse4VfPQlqaHq32tWFgdE3d9dRoXPibTPzt9qPhTmbOtSAVRwC2BNJDQZ65ge
         32shf8kHVZg+wck+UKqvXP34NBqlPiAfxch6S1CnfFiaNdQHcFIqT3t6vgiwWrbX4EtO
         dRFn7UTixRJd4B1x9BUX6uJxN469xbxHZ8mzU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782791; x=1798387591;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
        b=IRxd2pm/Gpeo4e/lyqMq7O3v/NyPVLNb2Zwgq5ewZPTZEaxXiNtfhMoD2UO8gohsUg
         Drxp9okMcx9wsEwm9QEy2m4e/dMzdKyEA6xipFpAfjbJP1EaUgZRFJ5C6mJS7GCyrbXq
         YTKMuWFXB0YjaZW33UZa9+ggHNeqprERhWpIOCIFHCo0Jphxcaos3313AEpwNWvHV2fN
         cxOdCQVnQo0J9w7gCKvMorKyFkJ3EQxbuhGbhogQumw8+ZZWp0xHysufnmrE5suY+bEQ
         2gXw5qPomykUASGtuyqURwZzIXA6hpZxAs6OdbAph8nLkq5epdv1HMS1Xm/kpBqS+iXv
         wscQ==
X-Forwarded-Encrypted: i=1; AL+hErFUg+MufZj31OwamyZJvthXbPLGG44Wq0BiQBdvlZpcLoRo5d7VJRC//Jvs/BV7B2G+bmeRgMe46jL33vQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8A2OZ+FpzUZ1a/ESUJo7DDgQtjCwFRweOmcLnhDkqA8Vv9Fzh
	389lQwDN8EczQQW6RzMokuslEeF1AKNiBTkklMWnr6Uo/L2vdRtDWYjIM06YEPk4bUg=
X-Gm-Gg: AZFdTZcz3Xef0FcF87SDlrtiX69szaY6FCoHWFhyBZNdF/y2IHQ5GZanpPOwl0n5Rhf
	KJVVUvF2M0oGRSw6bQugZAIns7mUw4V8a36t9BSSGmSc+AoDnbjzxQEjNrLQ7hVfAW8JjqMfj/n
	iR8rBNYG5qlgm4UEIMF9vyBHLKSj5rW7hRpdzES0ED4nWJlvcFSTR6irEZFfC8aesbnw1meOoJo
	u83IQXZYlXYqGfzXgKjmR7Vj8+bZWN1otixxmen76TS/6hSsr0zZKCprf9SYKIahyj9rrsPNrhr
	rhEDSSjFaJ+c4l6a+goJq7rpzUWXaa4jUNsL4nnSAaaZNxfNdBQjrISaPiMkb0+aJaVN3DnNbnI
	gi0CAzMVcllhoKUxMcdR/l7LmoHKp5CI9gpm0rSQFQbfTYvTJzp2yErFybGGH5cisl0VoP0stoV
	nWSvvtZiOye51E38F9AcZSiv1RVizCsh/lAcGRBiMgcSMBT6cett9n1Gz67KiUusk4tt7KHXkSw
	UpERd8xMBQV9+degO6CXR+bzYbyLH7UqlJ5ZieaqaFIT8IidgylVJk2BWUtc2p5z+2UnLR8TSXp
	UEWNFnr05ohPx6kwzHD00zFIEVnVGOrbrj0bYSqJIxlXUGHGDE42mRe9vA63eZIB6/FlYDwWE8m
	QwdZ3NaUYdrvWvMXjgXrfkX/R52zjsR47KvSvVLmU2R7/b0la0ucw8RWYC8QV1/EKZtiDZvshsV
	G/adQ6Q3G7rKczjQETSGNbjjW3pGMLXWpi7o2eaZZ2dWhCYCKPzBQ3q6rbbkiqmtEJHruBlWDc3
	bb+BkVWBcIz1TtFdMxNxZ8F5zPwcR8pZJEfDAvAn7Y=
X-Received: by 2002:a05:600c:6290:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bdb28c28e4mr82823415e9.22.1797782790704;
        Sun, 20 Dec 2026 08:06:30 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm11897858f8f.26.2026.12.20.08.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:30 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:27 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrei Vagin <avagin@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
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
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9A_FuQW7nn3Lc@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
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
In-Reply-To: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Andrei,

Andrei Vagin writes:
>If CONFIG_MSEAL_SYSTEM_MAPPINGS=y defaults to enabled at boot (with only
>an opt-out via no_mseal_sys_mappings), major distributions will not be
>able to enable it in their kernels, because they can't break existing
>userspace tools (CRIU, gVisor, UML, rr, etc.).

The last paragraph of that commit message (dropping !CHECKPOINT_RESTORE)
will be gone in v5 per Lorenzo's mail [0].

>I think you need to add another config option to specify whether sysmap
>sealing is enabled or disabled by default. The default value of this
>option should be 'n'. In that case, we could even change the default for
>CONFIG_MSEAL_SYSTEM_MAPPINGS to y or remove it completely.
>
>no_mseal_sys_mapping should be converted to a boolean option
>mseal_sys_mapping=[yn].

That's more or less what v1 had, with mseal_system_mappings= and
MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON [1]. Lorenzo found the second option too
complex [2] and asked for the parameter to be negated [3]. An opt-out is
enough for what we need, so the series has had that since v2.

I agree that the series doesn't get a distro kernel any closer to turning
sealing on. But for that, sealing has to be allowed with
CHECKPOINT_RESTORE=y first, which means fixing the map_vdso() unwind, so I
let's please look at that separately instead of as part of this series.

Thanks!

Chris

[0]: https://lore.kernel.org/r/axrjE_5ZiEKI-twA@gremlin
[1]: https://lore.kernel.org/r/7ff59c2ab6c234ca4d799f862eb7c3f22d671f99.1793094611.git.chris@chrisdown.name
[2]: https://lore.kernel.org/r/auC7SFhV_qj-agQp@gremlin
[3]: https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin
