Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862787;
	b=Q6zDx7CF8OjpkG80mN8znllJc60LcR2bf9qr4wHkZEhUdhInRBJEjff8PY2ZaaPxIqgG
	 JEG+PXAqdbJc5DLGh7aGjxPSWW8Yrd11+9IfrVyPbyka/6HlFKuYITEWcLeYSk8geGx+d
	 0ia/LBSrYASaykneaZK6iG34vRgk5tD0Wp8xv+loBhwBiftnNrptBRmnnaxOZqP1VzKr2
	 t2hrkAejA5lG0ryn6KBqaD5wwDooEMqQX9wFrFmf9GTAWyTJAGsJ+Q7vKO7vbGchgZOMW
	 DdO1S0a3xo0Hj34ak7q10e15SomYzXPmWgrXk6WtN1ahQwv8hT5UVDl0UuHPG7zjDRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
	b=ioFNm6GLGDeA5FkrEeQ0xShk0TK9GKRkGHONz7cvUihVD3o+aMhT/yR/r5mvXE7jyqED
	 ixP0pNyej/OqBrB5MLDBIfj92b/MbjFLmCtnCjougNTGVirQufGOE6RDjf6QquN0qEES4
	 BTooetZ3RPyT+RgD5Uf/VQaIbs8IJi+YgosUmDA4ZXdmQMZY1eqewA0HD5oCLJ9k3cqtq
	 wXIdMT1E8Q5UwibAj65pjj6I/wpKzUX+fwhsqDTNz0qVXIqGVIoHVv3YV5xb9LcipiPOn
	 G2ndX7uRLoBKyZrDzdIaMAYTwdiPr2Fd5IBCBJ8rgxlGSevavsw/rWsrmXm/xxyMKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YCOXzJzz;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7E7606A682
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC7E7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YCOXzJzz
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso1633402d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862786; x=1797467586; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=YCOXzJzzsJQ8bXrTFNg8GqbG+aU5sSJYx6mMfRA1mL/GPSqCWqdl/vx5hAR1itKVqX
         6aXIR4i37sowEbBoDTy0Jlfm2TMfWMS2+gfxT6Uho84/lQTe9x15vdG8VcubuYb3+TAl
         UZMZ7OQRYsAuZTWYiywlYjEWpTbcT+kGPSNK0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862786; x=1797467586;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=P54g7hjPNtXIKJLyOovlN5d87nHTeW6nHQe52pRFRCuTT9GOw9jfiMmL5jhCz67gNJ
         yOGFU+/dQiMWsvK3LVoZK8lrfz80BGYc7cov3BjKyIaUXZcLN18m3Yl8mCnux+Ooavbr
         VM6SIT0uOzqgKqpLEunLbFWYFDMAlZ0QFGwAMCS9Q8WSl4f83kK8OxIP+RJg1KG+1SGg
         wdjWAOs/nDo7mXpzZvErvO5JlMLseQJkfKkm4exhxcaK0/6wA19Eq6i56pKzwOIMjM3s
         KXQXzyN3zprcXgetlyKGPbXdjRILJIAII3+Ebw5cLMI76UgC8EUrJvoyWB2eF6UmW4jT
         b1gw==
X-Forwarded-Encrypted: i=1; AL+hErFp5BqzDS4/4xyIbQED1UPTDMln2AFLen5z7/aoINAXV+lz2JchwTx9dn13qvHRTE80j6BNPu1J1Oe4moU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+a8xYrsCxA4x6eSRYN5RA1AOeASE1SoWJ56ENIxhN31H9eXuMY
	zYWieB0HN0a5pGfzu4J4u1xCFvGCtNQYWCkkE+j1mVA7aW9uPlbvi1lx6HbSowmiOKg=
X-Gm-Gg: AZFdTZcLV/P7EN7Y/Hwd950vxMpCg41D7qhBtEy7v1BmhSRzjG1LS1t4c4pKQTOGFPC
	Ju7AADrAE4i3Pj9zxYFnLC8JH4FLR73aKaCX7nXpAg2K+4f/B2xWOHZr30SXcEtQtDk+FPzpUcD
	LRFXHKZhcWRz3JAw5LgYVzYARatqGh513B80Qylg51Nk2r/4tvv1zam/iTYIi33Q/LTcuu87Pxq
	9jGU68L/YYuZex2n8s8xM2Gg1lueIkquIY1lx/eN2KOfNfQxhsBA1LOW14ezrtnayhPQsciTvhh
	AJFwK31wbTnAyjLcho49z5ALPTEvKHkncD/tPgrMhcE4YEQL9y65ErjFM2WCJkJbLJ7CY4tBbmY
	RAITr2Kfka/4O68CjHeN8Gc/maabMPgjUb6/ScMk+UzieailzVfAuskv8P1HTjGTGL8ETrnk7d5
	vwPn12qAdEjnrqAYAwGk4dd6G0GJwSfQWO/yAHxODh62not1D6ewfAcUZChOvuB57AJbtyMahPr
	Am0cmGHyc/3RTf0N3M25D0XVZ4sak38fcjs/4AehPomUfN9FXOEj84K7AdHprO1phNNbEFLaxF1
	8M+2ZJgoLNaLJgXtHJi6/WszHcQsJXNVC/yG+Fjwuyc3ktb3igoBE53EV1W7LRMTaSQG8v5gegD
	Ok6ZmTC9/sJLZcDqEvp/9CupFdIBvpS9iPSus6GPOgHTb2edvJL/9TTt5GWp1KwiBNo7Fkei7KY
	hztUHGqHWDeMAjtu//6t5yuXLRYxnTC+A52QI9fTz0bhreOdADsIUKb7mLRWFRT4VXYvrrPZLWr
	x3JQTejNZ+uKVeEr7Y=
X-Received: by 2002:a05:690e:1449:b0:67e:4603:e7c3 with SMTP id 956f58d0204a3-6802d973661mr1950151d50.3.1796862785698;
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ae766sm17445497b3.24.2026.12.09.16.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:02 -0500
From: Chris Down <chris@chrisdown.name>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>,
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
 linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
Message-ID: <axnzPnc58rkIiXyN@chrisdown.name>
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

Hi Oleg,

Oleg Nesterov writes:
>Well, lets remove the 2nd WARN_ON() then? Rather than add a
>not-immediately-clear VMA_SEALED_BIT check.

Sure, that's simpler. I'll do that in v4.

Thanks!

Chris
