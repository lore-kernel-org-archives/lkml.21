Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871435;
	b=wa9gaZN4e5u8tIjgdTzoTTiikl4NY+hJynDyEa4U+R1mt3dWqReFty240fWCxOAdAhBs
	 gRcv1owfwNWTCZCT8TLk2qas2cwO1hl5g3SVtqRM3dhSGPR6RFHQ+EvfCAdg0icisyM/m
	 SXZ81yfjysNWOF0VUI2WTMs9jYYY00pZMov9TDxO4xVv10Oq2CvHIqSqy6w0ttTBNZENK
	 neZrhKKKd5/ISENvRiVngpux+3n1ErD4+yfAx4fbTOI4qcTxfdl2Zm23u4EESXtZjTpfL
	 rGi9G0UZLUaDKFoUAPxhEayJj4+hDB/C1Tmzk7A9ryfyeO3zc56xu794yeXhCCQsE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
	b=pnGpkI24zkI6mwTpHDpmPIYJzeSco+mGAR+qd7tCN9A33duF6gTud9vgpKJz0lOUMcEs
	 M78vcRov/0cZrUyrMshMg/itKll2W5Gc1QotvmDO6EfRPI5oOlwOSoYxtYtWqLVj5C4AO
	 DV8SaaD0qryBM4G4EhcvMWuk7R+Bj0QMhPYJq2suxqtMJz4ly+q51qclld2Oxp8nxUw75
	 vI26jy8euPwW7yY2rqTIU4Z5yFFgX+0N2lrld3J+OaJyfUxr/yToCgf1YKAaGXzCnOdk7
	 xsWLGyzpYIa3NPoh0IFaPlXFC/aNv4b8bdweCrChTwBn1pMKGZI6quvmclhfhB1EpMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gGhz7cH7;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28DB8606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28DB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gGhz7cH7
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b315dd057bso8540597b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796871434; x=1797476234; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=gGhz7cH74RGO9IIu9qT9DDLYInq1Lz9ISFkDhPHzz91YfPRISX4ctsThrv62lK5xvx
         Itee9jgZuEYBaz6jtXVoPByo7AAq8hOdD/Kdp4ckZrwJhQ1wZ/kPII5ByoWmjgAkNgf9
         EktEFe6bPji/S1dfScPF03VwW3AokACugLf/0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871434; x=1797476234;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=AAbOiq3NKJiPX/sbzOxtekTrdWi7SKCcSuF2RHDxPBoLqbSWTimZgFW8UfXSrmbzj6
         gB3z9xdDNxrlhC00ly8r3q7rNGaVi2y66d0fLzT1Qa/FOD6Yz5mJG2GK+uLPdy4b0ne0
         qvM65r7QojFeG54DWX+Gp9G09U/0sMkz+k1KRbvJEFIqvSu9OWBpiWDCfw7bNlQVvsjI
         yPnNWs/T1KNRRr0pGGYRC5FkLHq+nuBMJKtGWkNeCphlG8KxVNOnaRVpQpkEJbIptGEm
         IBaF9Pbf3GN/3FokU6WuAVVIwj0vfDw/WzdiQDPY3WjZGhxzEP3OPDNuiIIUHChG7Iew
         PynA==
X-Forwarded-Encrypted: i=1; AL+hErGaL5qO4dhpIRA9c9Tem/IcBeARijYdn+JJIaWMz/iTDW9q41F0FpvO992naPeqzD42zFzLFXmHX3QeRL4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bYC4gd7J8aSdx8sFOZmr5v35LmNTJ3FzrqFu7MXza5a4qvjba
	GrAVIA4KVFepkVEbHB+wnGkNvKFTc89flmgtzjo2ZCM8u1Q3LyZS39VsFXbYJysBeC0=
X-Gm-Gg: AZFdTZdIcIHEYU7ScQXbRV8edw4BXgBgRMgDa6qbPlXABQWRts8QDyCAccf6LHbNwkm
	Tg+XjLHeK08giWzNz96egONZg01Dal3n+I2L4D5G8mDD8h1QA12V8M5VAZVOOvfU2XcG64Isuyg
	6sC2Eu1pVmaYrkaIXdNMFjNjfZcEcV5jHynCDRgXzylsGq6g8HKs7/yBsVkUECiu/tIaeNazVSA
	sISnNEZ9MTLfSFr7vQuoBx22neXyzRDLfg8cFry98PlyCt66VVBnXUiA9DW2L8/cnd7LvBef/Cw
	qWKdFLld0z51fEZ5+pjztjgAZSpggf3gzPaCoyRCLvqOawpuKTAD4jLIsGhIJZhVYFKoCTUBxeh
	gFt68T/pqgXuOIbNQdc7gXmupEmvIcLXex4uT+ySNopQ5G04dNsmMEJIgceA9ynVnEnNGBGSMSB
	stJr2mnF+UvNa12hgMIZt2rJcs88OSnDbjWVLfOvzz+qn5ixa2PiceowGg3gPuB9OWUyxu4uUNg
	5L5Pi8RHTdMujf79I/QHIP1gjdZoeBdHBEynacFdqN5jA5iQIetbIjurs06lHE/8aPKqF4ScW/x
	EFtMp6vbBY/AZyNYQJHBmCKFYwvbsGsuBunyx/u/PeF+KgYKRHwQsFlJIPgQxJyeqqplkV/WCJz
	RFpqGgZmnyCqvwUXtZLFvWsfTt2ALx8cqjkgvufYsXVQTmjsv49md5zL9ZGkJe5FhrBvDa6c6HQ
	k21iVpgOuf8nDrF2As+AS56XYfgbafts4sC90xXVkb52eAcfVsdBoF/gJqWTDwEZgsx88/qjksY
	ghZx3KgIjgl6sZi0j6u
X-Received: by 2002:a05:690c:ec7:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b735a4623bmr27603167b3.19.1796871434104;
        Wed, 09 Dec 2026 18:57:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73668b017sm18876757b3.21.2026.12.09.18.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:57:12 -0800 (PST)
Date: Wed, 09 Dec 2026 21:57:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Borislav Petkov <bp@alien8.de>, Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
In-Reply-To: <20261209203133.6942f991@robin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
Message-ID: <axoVBuk0ugHqkcgv@chrisdown.name>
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

Steven Rostedt writes:
>Sashiko review! After it comes in, you just submit the next series to
>get the next update from Sashiko. :-p

Please don't give me ideas, I've only just promised Boris a week of good
behaviour!

Anyway I think I've found my first kata, and it mostly involves sitting on
my hands for a week and staying away from the send button :-P
