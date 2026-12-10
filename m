Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864809;
	b=e5e8eQvLVcM4imAhHtIQ0uHJ0ldP5B+o68mZBO/AAnwFZxGlHo+0f0qj4HglDlm5lIRC
	 dygsHsnI8bFVNFA/8Hrop2Zf5s5RSGIhzxOWu4xwyIqZypg60Oh/hqRYDxFWdhOlGYQ8M
	 5+H4lpcBvbamAELvOS3HIjz+0d5dZymj9BKVkFV+j7oOqPRDvx15/kjrRkeFHJIhOYfwA
	 tyNSOsVcxH6vMjyYxwqkjfCV/sandGzL96feGLy1F8R0SQ6dFbHlTZNln1q+kzuXG4ys9
	 L4Jc1v280TuzWc92yrGmzyoPjBaeGZLED7L2sAzp3DD/3DkXXm197W8BE6dvyWjbQHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
	b=iAiyCZrFpxIDAhi/lhbREGJNlSAPWPwQD155xLUAJA8DevAt/FT1rEv9cU3lUR2XpXhI
	 Y6vvXFbXkIBMX95NK+R2bCdicpYlaiSuil8oTuX6DF3hboNTJp/Si4G5041B/G2wLmQ7Y
	 L/zcZbiPbEr2E60g17JQRH9APk9JTzJME0fa1OoIsMJyUoHhX+VGbiM5f6kEG7tncuh4E
	 R4kyhYH11IGY//EQElCoYuxUXqKL4HhhG4rjSbBVyks4KTQ6S9RCkzzYLfp1eMzbY6/bs
	 qH6ld3nZBD6CjII4GGUsELahbG7+HoKD7vU5J21yACkQnNJb4nnVcBIGsljAxtOc07g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hf0tY6OY;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3507606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3507606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hf0tY6OY
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-675617e81f9so1586579d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 17:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796864808; x=1797469608; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=hf0tY6OY7P9od2Qi0C1L0DPtT0SQOcccBCNawD2CUhwqpON6W/uXJWy+qrLu3AdSsx
         F2WubRSiu66liaqNNI+dccFMNl6NlqpEdLyKw/8LF7lEKST4z0KFcsUhR4U8vEeQFstq
         Hs0njz29EhkgMcLpGPvE15TxxcW5rqW62wcu8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864808; x=1797469608;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=EoSWlOz1hiWkxk0cZonQVCJ3117D1Ry5arlRkui2ZLLmVADBVHfkvSsqTaCrKPQBjE
         I+Eo6JhHTPFtQU2TkYHp7KfLohAcqFMx0UDQiECg2/vX6XX3jy1wQCls/cJPHbBfn8lh
         whLj1j7lbyVMpBqaV1XBNkYXmVhHMCJaqe+3i0/tQzDOstyzzjgZhEUjjRpWajeujPG0
         ZqtGuVT1d0JCRAQK+kAYVCbPeuQdrCoFAgM14vN7Cw+Xj64Ki5QQ57Me9xiN9fFz6qQa
         CDZ7HTPqMhvNUTGJVtJpaHOyKgHMjcDjG3DQ1FIIiv+zQuMsZsp34ahZxj2MvogtOagw
         cxEQ==
X-Forwarded-Encrypted: i=1; AL+hErF9M0/W3EHgndHfjY8yj4RzMp1InLGEKq1OwMv0WibiNBLeb2LVieeEu1jWBlfl1HAoYYhtmJFWpStP05M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vz0tQQLyULocCHNQsOKeOIpfrqJqBibwENusjbPk4QQt2Hdd3
	WY9vYheWpzTRfrCqrna6Sd+Jn337/l+Hg1OJb9r1CX6Xu+R3Xu+m/rJFO+tN1CBwN6M=
X-Gm-Gg: AZFdTZe7je1EJcIVxP04g8m+nQIJBipUFCs8ZXhGq2nGPl8wd4oVmJbRhcvZi4pTVQe
	xh9kYZZRi4Gp9I5BY8OVexIDJxPZa/SDo8Mjqwbyaq7UiwTCKGV54x1634jHMcGn4VdxjnaTuYu
	DrJhaEXSO7cbFdXWe8XCHtDeeR8lPj+MpXVsxrviSYWs+nt27cEZgXGynZBa6fIdV4A7q8gRagN
	AhMNIQJHiVGGbHQZDbbJH2DUry9j69WR4tnP8GSXQh2gLYIZbXVbDPjOe6IedXAhGspxZc+CySX
	47DB0cvqvco/vNo16TsXB+7RR5tle9TJimhoAnbNe2gGOrHXWtV+Hc2bM681P9YX2DIbQPRX/CZ
	3VPWqcxrGqbuicRevCyQQ5Nv12tTkDHpwye0iosF9Fm2OkNqXgjnzPM+vKAF5ZgLYrEX5O9dokO
	f/99u0dkC5PPp2f5i104sPN5WHFB2jRtVY2yFkVSFT1WokduT5gAAwBv0225zpXkD+jAqPkFUII
	T1RlxSDhLZnpIRq0fX5khX4XHg/QJJOf/W/Ru55LdU7M5WN7wNBk6cFpAGDlaRTYzOGZBeEMTJc
	OSzG62Sfmo+5xWgE5urW42IVUri212OsFAOWeUp0pUYhJWsn8BOdHcVo68u9JOKTnfbp1vRB1z6
	HBvu6eEZLO7Sp6r7ES7ShbzAr26awxlBDsKcMGcCZ7pBGoByxSUDqUPCH4yiHLU6chT/Eke3qP2
	XwNPFonbQxMvbSMRoP0/fSOC1QdrGxhbrBh9HiUAt8d3Bf0yUGY8DUdvjU5nuCRbXhYE7jmo5Ti
	lkZm4ZriaMcaSon1LvS3YjQ0+c98yV4mKKVGdUD
X-Received: by 2002:a05:690e:408b:b0:67d:d7ec:57f with SMTP id 956f58d0204a3-6802d926e7emr2251137d50.6.1796864807646;
        Wed, 09 Dec 2026 17:06:47 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm17392557b3.17.2026.12.09.17.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:06:46 -0800 (PST)
Date: Wed, 09 Dec 2026 20:06:45 -0500
From: Chris Down <chris@chrisdown.name>
To: Borislav Petkov <bp@alien8.de>
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
In-Reply-To: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
Message-ID: <axn7JSK4riZF-vUz@chrisdown.name>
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

Hi Boris,

Borislav Petkov writes:
>Please stop spamming!

Fair enough, sorry about that. v4 only changed one line in patch 1 after
Oleg's review, and I should have held it back until v3 had been out for
a week instead of resending two days later.

I'll leave v4 alone now and won't send anything else for this series
until it has had at least a week of review.

Thanks,
Chris
