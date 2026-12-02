Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233310;
	b=v9cSTT0deFJFmugTPkUPt5MiZAk7K3a0UYJr1MMeE8d0VTRdJ/XBw3pGgmRCFsy/Ajd7
	 TeQT4REo92n+SuTLQhn4HbkrWTaP2milxo8qKLC2yjP9loIpjIFzVTSx47Lov/tzgwbwP
	 eUZQs17iXCtqgTDv0pVyUudSt6KhmTjM/C5RiwAYFFRBNjNeGPaYBF51G9FEdlYJ5m8Fs
	 54fNKXgczeC0/HnIwzVTiFFxi0cUFEhXrKkF2JU3H/oOhRsvajZ8Urhg9qowJMWQVorqv
	 FgwGjkkYyR9e88/MmfQrqUfeqDUyqJh0v/v/Qvk3LwMHX4MVMz/c02DQT0LoCd7p4vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pM28KMoe8Q0tPhUdyP4mXyIlBNFtRGaB+TycHkrIdF4=;
	b=WxWM8tfZn205VGnPPSMTUtCoMxTL5EdMvglvuVWWtbz/fcZ4Ii5mV8+XNZSXkEPTGfCv
	 C/oaULQUyZERZ1Kr9QmrDaVU75qubp6FN2XNwNI6ts1LNckogqWDZfDT01+OipOY0LCey
	 pfYWhNSMkAW1xdrdqq/0RTxiNVmKuOJyzFDNzFLn/51WY7G3gvyZLBQyjtyC1fENTc7n9
	 0sRJDlL62H7GgzCM/60F2KozEJ8F2Un+IPlEVVP9aTF3MxfFPMcVk4PTx3ZJTmwNTNJq0
	 HzvUs7UesrKaftH5yP9ISAj7ZpCVvZgUv6bMpsQTDdDu0QmQdLqDSHFyNWBaTr8sVMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pouGG28L;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D66606A697
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D66606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pouGG28L
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49412eb1474so9009194f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233308; x=1796838108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pM28KMoe8Q0tPhUdyP4mXyIlBNFtRGaB+TycHkrIdF4=;
        b=pouGG28L4llvZhZpZFwbwAnKCVGvhAS9ealHSHVtZlXhbZONQ8cEZuxEqnQvBCP/8D
         /c04xjiho7d8XiUBsXmq0cYwPinr7IXjdDY7shazKRsFi2eaFpY2ggKmfE6HGbPWWsTR
         m0TMBeRg2Vo167MsW+7f37srM0ur1P+A65exiXVyyA0RUD2ONqZJuSc17f+58idfP4dm
         diXDcMgemMlPafTwGBsDwmI0F/6q5Qxs5F0ddvGAGc9773AThP3lL7ptyAbl4tgOMa8D
         TIpxOPF1Vx5UwDffoKLQOaZnu5UIuyv/jD4WZ6ijwdc39bEKSeX6skplvrmqZM+Hx1Nj
         eQUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233308; x=1796838108;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pM28KMoe8Q0tPhUdyP4mXyIlBNFtRGaB+TycHkrIdF4=;
        b=UlTaGZw5INbi+/8nBhI2Yawq7BzWpzGvWIOdWxab8HegnkNyC7plQtwRzZ7v7i9H63
         CUfUQJp24LKdbPck1OBjZsDBkGoF3tT8BMGn//HSH7KYWkz8JWYbo+xKt1y7BSvkXqaQ
         56bf32UddLSR6IHVhsR9I3T+bE8XLmGW2sNLi653+p7GCo4vqK87Lr5L7sZnVtATiGjc
         onicXPWO2n53Vm3Ot0tpJwn0ky8R5RVy2U9lU/70B4iudS0ZdnRGOJwMMHZqIF0zHfmp
         /fKNrG3lJ77+cfo8KKYrl3ugeipAxmf6UKOiPHgR4aCcHT9/EJd4IVnQtXWo2ajakN2a
         CmFA==
X-Forwarded-Encrypted: i=1; AL+hErE2Wn3lOFO4tSySyvZzTP4MQBf0IC9pNJM47gt5wk18q6nG/CJcEOKh8BJKI80TDcGTvXhztfIF8LhmJ98=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Yg/wUS9/hWWaRdRZCn1rvKznQfnNkuem7dSD31eF5bXWtPK6b
	73RzKcrpoEEZBecF5ROWLF4uz1QlWvJYh4P9M+x9IoD1tdZna+zlARNI
X-Gm-Gg: AZFdTZdI49ukAL32zCDRhoBD2O2kmOI8yC9v0Yv5nrtSXthUi/6LNwlUQPj51atuGuM
	reqcizestoSEQZIb+GdRJJT0lhBte+5hZ6mYJstJF9+ULZ3gnG4e6rzt6d6JFeFc3T30hYwNpRo
	ggl+hllE5sCbrz29P+HwLYyK8meQmVGtVrPpp1aalEM9UXSuiGJjltLSSZXz1FLhhK89YxwBCUn
	9FmUPAxyWWEVuMPtO13PEO8hM+LKchrosSwfQLLrkOlgqavMpgx250lrF2eQfSZHmTOE9hxupFz
	/gHTT2fZG7gSGbz9d9CSYodtSJLiC9V9m6gPUE8AmN5KDqFMkPmHkubj2AoZpWIRTJE/Y+/Z4Ke
	pca6rSSG8NyiN7KYn5EJZRmtqL+lY11rzrcnbbk6qzu8czGE6e6gSqVxhqlRYHJNuZr7NLunjpM
	p/jWPs3cio0HZ0jzmOqldxco0dIQBfPnpkTzQo/nzbrA07ElD7tlb8TKU3w+PEuvcq/z5CGj7r7
	D35tpR6fDV4iheQAe1NEt2n57c50AXEn+K6N0UokIZgUl+zdFcpmAaiL4AjJr4/LM0PueImsVLK
	xzBrmD3hLv+G8wx0+qAMVjqWiflLGVL5S+Br8LbDMGV4vwxi+iKItrjn4G4nD27z
X-Received: by 2002:a5d:64ef:0:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4b3e60516a7mr66762343f8f.55.1796233308128;
        Wed, 02 Dec 2026 09:41:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm54842436f8f.54.2026.12.02.09.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:41:47 -0800 (PST)
Date: Wed, 2 Dec 2026 17:41:46 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, James Houghton
 <jthoughton@google.com>, Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe
 <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Steven Rostedt
 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
Message-ID: <20261202174146.2a41aabb@pumpkin>
In-Reply-To: <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org>
	<b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 2 Dec 2026 07:24:13 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:
> > Also about the masked user access path, the principle of that path is to
> > be branch-less, the whole purpose was the remove the test/branch from
> > access_ok(). With your new check it is not anymore branch-less  
> 
> Branches themselves are OK.

Sort of - unless they get mispredicted.
They then cost ~40 cycles on my zen-5, and I suspect that is typical.
Even without the spectre v1 issues the 'masked' variants are so much better.

Oh, and then there is the cost of reading current->mm to consider.
That might be a cache-line miss.

> The problem branches are around access
> checks because they potentially allow transient execution paths to skip
> the checking.
> 
> In this case, the new check forces a return before any accesses happen
> or any bounds checks are done. If the new check was incorrectly
> speculated, we'd just have transient execution doing what the
> *architectural* path is allowed to do today.
> 
> I _think_ that's OK, at least from a spectre v1 perspective. But it
> could definitely use some more eyeballs on it.

I think you'd need a user-controllable address that passes the access_ok()
check but then reads from somewhere the user isn't allowed to access.
Unlikely to be possible.

David
 
> 
> I do agree with you about the code size concerns.
> 

