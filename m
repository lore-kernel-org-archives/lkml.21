Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176707;
	b=vXOGbtheOn3CDc+1ZtQKVcCmKuqAAuDs+a98dPSJ83WkeV5zJkiqUaglwH0Izap3fV63
	 Wv5l+4UvgjVB7fd376BKim33ffBPWksO7UJPs2MoeccR3RYqQ9PdvltPZJwSMX+Zdf4aW
	 L4vyDP5gIC66FtarIj1O0QtZokPTF+46NHFmpoSJfobUrJLH6juX3J8MDZnvOWKT2MKU/
	 hVxoykgAtJ4zc6iUm1qNdNZ8F1POt2olorMrUeHpl+rUTn0ClxdKfCM9RwXSbr92IZZyl
	 lf2nKxf7sbv/HrXFJ2jaivqH99FkWKb5PAZoYuuC5B6js92E7gyW+dJxIh5pQhTAKrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
	b=4tHxW53xMRT9R7JbkPG76WoK1njOHbUtA9PuCkhn0n5x7lrJdhL8KE03DT9dIWU5Qamz
	 og2VoaHyxGdhWicfW5kkxWY/O/eTFfgLuZ0eJCC4FiRt/y5DijmquX8UJetyfx/RzvWfu
	 mJwdwAm2ylq9prE7NUCfIkrOcNw5CiDeod9kynjDZUcrhMJqV7Pq0InSXUqJJqKp9i7km
	 R6NLbeWLZuV8mZRaIiVr1KHtQuA1T5g503iFxbJQCWiSxvwE8P62xDEEsQkkS2tCHaYgW
	 x9wGr93pT+xukdlwX2xDjjO0O4o2ZfAeTIO9axPTKraM6ZRoCdfX7Kzi+WN/1eYdRug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="HJ3/uIiW";
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A49C3606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A49C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HJ3/uIiW
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67be1e468a8so12130916d50.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796176706; x=1796781506; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=HJ3/uIiW8Hm3AGWD5Wa8iM6y70SDU0U2nf7AF2XP5fE327AOZHzwvCOWyEjuXgL7qA
         +/9xeQzqfyMPv+3+/etbT/q0swasoQnviNh7+8cwbXi+XQLHzQt5Dt7uWQK+5Oe3WiSg
         QrV5cFDDE2ZxbiZEwwy8hORuZ78//UkVw8WZk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176706; x=1796781506;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=2zi0S+Q8EprYRFlDbBaFQwxAkAUjCWsYBQShJ/dBP96Ixx297C0RCBgDp5PTr4py2K
         3kqTFBsRcyUq00MD4U8+gCVaTgpMCrItotjp49ASmRR5sD0K1bX7iatlfD0NGWcJ9pGx
         dcFVk05idFAc9j1VOr3YJV0nBXBykG42ZdNaJ+y+vsF5k5mG1m+oRuGzr+I3YuQDoxOj
         j386GLuLzjWxsGFGa6zO4If9DKG124EJku91mfceh423JoNRrbtK2hLQIgqpiUL8KuvK
         y4p4jkikmNt5wQV55HJPg3udGm2eMgbBgS/19eEwjX+enSFIsWG9ouHAPWtU4X2ymnfU
         I9Ow==
X-Forwarded-Encrypted: i=1; AL+hErFZW5SSKYLERmTDxU2MXWY9HLevZN1BdArOIyj1Z7mL5O62xU1ZrKbdK23r4M39DiTbduUEXrpLW8y9KvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aHklbv1U2aYqce5WLJrbq6up3BX9G0l3O7tDfMfdkxsQcfZVK
	ynKo5J8rnfKf8JWThyk+Smub6z5d8cxFY5drCc4S1b77Ys53gd9fKYNZBXvnKWyOUBQ=
X-Gm-Gg: AZFdTZc2S/7JBkE+BY2Exfr3mWDFq4o5+n1wiEVbmmMLzkBuXy58rqA4kBkhrTObde7
	JnFc0eRWZcmxnP0QcTu0MB9SRJXWm0CAzEjwpV/ob/0E/k28jyiM7tmxYmZPSId6aRVg2KVIvvl
	vmVLaqqKAEPohWT7h0EV6nhYsMo1XDcaGGiisrFcanNicjulxaMhiycrnfDKm0Wp1YviDQaHyiW
	2saQTHc3ue1154kaDoDYE9DqY+DMPMR03/yce87lPmkMadToTMLb7yhDts3GdOVARNRt7v9WXTY
	37eVxKyY9zwXwAPbCGl5EFG9/0m+G8YjJyhvlzsNqf34AxRY57cOEbv2pPiQMT/n7wFMtZO02/J
	utqsYTo6fVSlN3PVfxramew6hY+LwaKJV9Tn9IiubtZF7v0jiSNpIahbUk+xuB+Q6DYVPk5kATM
	dXsxl/Du23Soni2mVg2W9VH7Ld3d8K1Wo4Ffpy2SRCJvO4QnnMGIAKhy5qsFG4Eh+xk3pKa9Byy
	5zBN9SokJuA9ghz7SCRKuAHHpUFDuUMPbUoWcIptW2aJunt8C2AmO260sj8KmwL9Tp38oVvfQnn
	Ji/vCaAkTqNVgJuDU4xCch6nxXQijuaBmYkMgh6RLOb3x1M/K5xc9cCdMM1qoiUQHINQUhCH24K
	3udU1iR4xfXFkHEr7GiaoeOnkX6ofTrry6gP/jp0IejrCYMbNx5aBoWDAaq6XZJZ2ANza1B+7Pt
	q7svtb2Iy4/mEfw4eyrPc5cHPPbvHpjG3y/fkvj6yw3xjoDq+WrHQqPR8tlQdvWlFYMbUnOYob7
	71GAx7fzzgJ08llFjZ195o=
X-Received: by 2002:a05:690e:408e:b0:67d:b16a:d97f with SMTP id 956f58d0204a3-67df43cf2e9mr19984330d50.16.1796176705692;
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b8352sm17207683d50.21.2026.12.01.17.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Date: Tue, 01 Dec 2026 17:58:23 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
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
Subject: Re: [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at
	boot
In-Reply-To: <aw7kfyJGeLQft7Hj@gremlin>
References: <cover.1793718940.git.chris@chrisdown.name>
	<aw7kfyJGeLQft7Hj@gremlin>
Message-ID: <aw97PxiftNHJG413@chrisdown.name>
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

Hi Lorenzo,

No problem, that's fine, and thanks for taking a look at it.

I'll trim the series down to the core, with the cleanups and the
selftest rework separately, so there is less to read when you get to it.
No rush.

Cheers,
Chris
