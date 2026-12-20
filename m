Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782786;
	b=y4ZvAraXCYlEZTGJW6rqFLQgvdn1OZnBIZbgjR3xooHTZnrUNkOMQ9aYQkNbf5yB8GeC
	 R8jGWC053S5R9weHLu9Qt7zikeSpFs/ixsHKl1ZP0jUeSKfgNLsDHOoPZkhcODQGuLzWx
	 4cYob/pPL3VOpiW1f0Y1iWpChPhqZQTmk6Kcu59vxcUFiWD2QQVtnhR7Ye7PlX7ucMERT
	 wuQpCcPjkQSb34IzLwnkXKtcSW3Bu4aFiVHEjB2n7ApersNhDRyqbzMMkFSSQBtvN2QJH
	 xABSsV0VoKS020+ss/7Kobl+RgKRsFpW4ZNSc/XWv7qvKDGubPVYD8eNOZvlw2pKapQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
	b=Pk4ew4HmXY4CtgzDFi8Gfp8svzNFSJxxE61dj3by6MmhcSNu07pl3HrRL1w6u4uzSbeg
	 5nMJ22Rg2CZNnpBGUaM+aSxBgogd9AbHx5UOIxOiSH4vRwBz6yDacVCv0rA1XCIQPRXsR
	 V0/hXATfcTe9zagsAVROQXhN5xib882zxRq42hkSvqIgi2wfAMnFzM2T13juUmyNNVrK6
	 PrzeSqvXTpyqMTT3YI3edOUwqizh0Sa+1TsXuOIQ4ZY+3knWHzUUCCCzsaOq3ITcbN0bj
	 5Vo1YOA1CZ34qaa0d1PjrQMDEIFcCa6t61ojCZfYbQAUO+3bJS/fTdDSvrvW5b7xUWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RFrL0ESe;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D63A606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D63A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RFrL0ESe
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso30030785e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782785; x=1798387585; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=RFrL0ESeHP7sMYupKvtOc3y0ICr97F40iVHvM48pPFfqjkM2BDdcPyUjftW5Gd5oh3
         N+1Qo52qn/iGxd/oU9xQRvIi+uvwTOaSv6iUJcPH2wi61Hf01S95hM+q1GS1k/h5gqnk
         77MQ8SUOsgIvOIp+KtlHsDfS62o5j+5bzVMQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782785; x=1798387585;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=AUQOcBd/ox8xr0hAzo4DbV/4fJd9ESuSqqoc53V3rj24Ft79hZd4d8rndjHu904Ll5
         QXTg1c9m9AUbJ/ISC4euYMicuyeZgHnoQxYhJCJL5jhSBeatngj/tfmp+3g4VJ8k+24z
         N7arNq8tP0eHUHxTH3GlNuZzkal/3WPXOuT3sjarBQJRi7k5vABVzktgut7bVYSse85M
         RHdSKsde9kew2RINXDCbSJ+yujwCPb0xF4rm/2H54hv37GxJm6L7OEzJElTHJkmdtOyU
         pv0cNDjryrm3lTVu4Y7UY2gJ+0nQNEn+oHU65UCqGQQMchZe2oCo2AZLqryJ4DBsYIU6
         cRqQ==
X-Forwarded-Encrypted: i=1; AL+hErFAWIvd5UEWwf8A1Yf6VRv1Pe6mTN6Z56vofIOxMRuyzfBpOUjwNdXwRoUOtIiL9ze5Uj0c+FSo9+QIoR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8bz0kTML0Ar52DBPn5Rg1d2un7rHG2PmIqnrPzAaaGA8kCVcF
	DdmQ7JFABE5GTvHmo3ziMUhvRqxj2k200xr+4CLD166antn/s1rK/ZWqaYfMVZW26KA=
X-Gm-Gg: AZFdTZdBtm3aSJxftHCjIt9F5RP5UQBkESrhRphQPmOzGqyH6CSTvCZelJwr+JaKWdP
	1oPhc4oMBtQgMAo6f2CvGxwq5DrXojGXp5XGE9hmaV3UPaIGbZUBLbeMChEbS4KNVD0SSSf8YR9
	l4CiGODFgsuajlBeJ5rZl21k0dzPRDSyBQJWMTcr5f7x6jhnljJI0lkAztbBjzChLpKRYQG/I8I
	GUS2SsJIcYXA0GnKv8d2vtpOuEwn3RYepQbOytseQgiw0kbG0VTUFk62zXdK2nnHW+sELvXMfCJ
	/dD6WWOEBmW7FOEv5fJ5ixXFscieLPflcOKtoxNvFDpa4STlFpbK7Gz/wZlNG3iMt1QO8y+vbGI
	crRcS9jon/+S2pwJMb9eBr4CaY2u/hCLNajmQU/IGhn/cOHDySIw4NW8VCdbn7TrbEhvWDAHL1i
	Oct6KZ+AUaLt82O16v40KuYZUOZHl/EaAeACsUwvmV0j/JN1wXKsbNeaThmohuutJIWLJXap+7k
	yAeZQmX7cSkkzzfieeP6uIWDF2rGVjA8ph7CYgGE9LwxOlUvYk9WZbELu/Z6MzC491/neu1uf68
	rhluGONN+5Ht4ssgJeWZKwcqos3PUZHMUo0/B95Qiv0Q7lgClQL/ikYXU6jtl3btMbFhHn1Ta0G
	/8ifV7Wh404/bZoO3JNzaWjKL01wPyuGB0/BKNZJgFq6L6sEHBlK3c3ELycRWa7Nf8hlcz15b+n
	Ik1D1QQaljxZ22b9ZBdrai7OHQWS2e0VAPctSHmwyvQKfIGX7P023g5J69E4OthDIFqOTqELEfE
	pk7pTh0YSt1+vjqx7zRta8ElQgQhR1CmtO5YVjR9tA=
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr80963235e9.8.1797782785006;
        Sun, 20 Dec 2026 08:06:25 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40bdsm86353205e9.2.2026.12.20.08.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:23 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:21 -0800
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
Subject: Re: [PATCH v4 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <ayf8_bweOgjTTgUG@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
 <axrVWOMUjMfyyoLi@gremlin>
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
In-Reply-To: <axrVWOMUjMfyyoLi@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>Maybe worth saying instead that VM_SEALED_SYSMAP uses the legacy flags API
>and this patch avoid sthat?

That's much better, thanks.

>For x86 though,your series changes things, it removes the
>!CONFIG_CHECKPOINT_RESTORE conditional, which then makes this reachable
>dynamically via map_vdso_once(), and then you do have a problem.
>
>So you need to figure something out for this or reinstate the
>!CHECKPOINT_RESTORE requirement.

Good catch, thank you!

I'll put the dependency back in v5, so that those unwinds can still only
run when exec is failing anyway.

For the help text, I'll go back to the current wording about system
mappings and take out the part about passing the flag.
