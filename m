Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234125;
	b=UPLJK0tNmkA/wI/frnRhoSlG1xJUC91vyiIQN8uzvWrGRfodtglvRLmmaVHVQni0VO2N
	 KHWFJ4YUeDE/WLNh7/8ddSNTIeVLUtUOoUm+KCG15f4rhYjD5WWyq8PqervQQp9qeDxcU
	 XtLiGCevQ5s0x5hUiqDv9X+2DSx9Y28fbygMrVuP7u7LYb9OhmDAfE3vTzD5g6HqmW1p3
	 BL9+nIFiz+uqWtrbwDhLOdDugUme9XO2QKtsJBQTkclmqnGLeyslN67BgvL6A3UVg0lvh
	 cfnYHhsU+bxWCdx1a5IjGwnhpyExWF+p/S1P0D+BdeE/eny6P5i2v+Z4lXN9cZ8OTpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
	b=W+FnAr2Ap43pZVbZKZGYHFpOLMwcckBlOT5FBU2aJd8Kaf593fS8b2GYioOi/sCuYjYI
	 iwzlNcNoyLZPXSUjaugJoMgVcky9Ydc/INsi79czSbe6DverzronVmYOg2EAvPaeJrKn1
	 urDbalJ+UAodHClKe8Er2tLndgi5qaoNvPcjjHAFEXDmVRYsdtDn2K3j8LbB7qfQBB0TK
	 7uYZtK0T0HDlFlt62sxTkC2onQ3XzUXnB//eGMOEgur4rPzsSA5ZPClbYafWJBDY8z2pg
	 yS+wX1U5KpDzRGYYREBm+rFIPB7IGcCvBVs7Gfi7TpO7aTpGwF5kEKvtqRL9gQSjVAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7XbM4F8;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369DD606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369DD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7XbM4F8
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a9be758734so8589668f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234124; x=1796838924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=G7XbM4F8xKXbcBBqy/J/V3uMAjl48/fAW3swAoflcS8O55Xy8ya5eg7+fYE3m6rOd7
         4atpByzLv7DmrjhVdrmRHXaT/0eLGkdFfUqq3dK6ubkaJrqRsAWtEXi7lCZwAsYSIfcb
         x1FpQU/JqeqCYpkk8HNai3MZlgyCQLD+vBDgvvrn4HuNexD1GEu1joS3HwRoP7g7c1lW
         Mgl5Utpb3EgFLYxwZ5MXg9TI8jh2zXIqAsmPb7mCzb+5QoNKuvd01Bkhstr0LI/AOBKp
         iQ77tYUWgA0fhLgekO7zY3WMFiPRUhxVpUdpGWo08tKNWqkj4/83V26PPgH/bEkP+V6A
         mpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234124; x=1796838924;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=qMfLwwOd9yfMh1Pk7vF3EdVCR5g3uBD6f2MjyRJ0zcqNx9uttDANtnMn8KpMKcuXVp
         RpE4yubZdxfieGURunt4c4nZe8Ey08mdZO3IqoXArEN/cT9nQ3u4/zj5mq/aLaokvgAu
         5t8Uk+wfvYzEVxdtf5tnPcZ9ApJfrvNc2AgXkdyUPD1XnLCWR6rmPGwsrOQqi/IwzB/o
         Tx6tEzW54pGJmbEn4zDhL8fz0aoagOhKLzHkDX5ULriRhWQhGajxh1plngKzl0hq4QQd
         0/j2KszD7oRZOXmXHgZmi+PR7JR2WTicbyMccZzD/R3FPTPZBo9TzPVRG9IDOK5iizGD
         TtPg==
X-Forwarded-Encrypted: i=1; AL+hErFziOYHCbmsvXCLaX3aUt3ypR9d+3rm85z89e7FxYt/aGUgUV/DN/ap8qhirW2IuquqNx0Z8BrsgnHVlmg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dHpXQLa8Op6jioY/UO4BpQfhw/W5d9A1YEhh5EVwQKEqa8Fj2
	DvtJ578FP1Op0ODifWB3e0nhJ1JHX4KSmFktlXgJlkNxgnW0Yt0+7rAP
X-Gm-Gg: AZFdTZc2UPcndYgQt9bGTYRnZyqqiPjMU0fLe9YlTQ53UiBlLothwncgUgsR4moGbso
	syEwT4y8PvJjG8p+Ph3Jxef04zTfBRH547iwokQOG/XLmZ/zvPIKJdfGvhldLmxcoUWOMpUrANb
	VJPPCxO098s1KELuGo23R6gMAwN7k/RcpFgYA89iyHacHiiz1HBvxJ2NrvxvNvJfEkpxNzUNGOf
	H6td+JHw1/QAMpOv3U5bnsGaJS/bh6kSgfgvOl4p+ONGEmOpp1qUWiaLtmyBArybDK3lPUShZg7
	bDcsgSUGt18OAPGNhsR+6jrGyKHR2AJlqyowVQ9FI0YmZqMYQbOML+9Xq3GiZRd6st9C5vLrfSn
	huVhuelnCM5EmSsScsgJHpt1iz+9z3vbzKk5P1O9kdUMQnpt+Mw5FbPgBAeLr+l/qQgj0rVVcjQ
	Lho3/W9SvuGxt2JwKzTfhhiEmE9rPofeOA552glMB1sYwDwDQg4MojUNVNW8QsAE58vX/o7zZpx
	G0kgvSmGMVAsU3ZS6VXEF9SKNsKwX5wqGFfWMpcK64JV4IQULBgTIXrwWy/BsltOkEonA+65Xnb
	xZIGO2zeqvSOfc1rNAP2pePfZKN1hEI6GEjbgizUropyN19fN2gw4tTVcN86Jq261k1wgZm5ZES
	cCtGQYbTqIw==
X-Received: by 2002:a5d:5887:0:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4ac085bb48dmr76337620f8f.45.1796234123552;
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm137461f8f.41.2026.12.02.09.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Date: Wed, 2 Dec 2026 17:55:21 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, David
 Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>, Chris
 Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen
 <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user
 accesses without an mm
Message-ID: <20261202175521.7e07b477@pumpkin>
In-Reply-To: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-12-jthoughton@google.com>
	<20261202123552.32c99eef@pumpkin>
	<CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 2 Dec 2026 11:53:43 -0500
James Houghton <jthoughton@google.com> wrote:

> On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > On Wed,  2 Dec 2026 02:39:18 +0000
> > James Houghton <jthoughton@google.com> wrote:
> > =20
> > > With masked user access (x86-64 and powerpc), mask_user_address() and
> > > masked_user_*_access_begin() take the place of access_ok(), so the
> > > NULL current->mm check that the previous patch added to access_ok()
> > > doesn't cover these paths. =20
> >
> > Ugg...
> > This adds a conditional branch to hot code paths that are pretty much
> > carefully arranged to not contain one.
> >
> > The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> > than others).
> > (The same is true for the previous patch.)
> >
> > Adding tests to the unusual call paths is one thing, but not to the
> > normal paths which always run in the context of a system call for a
> > normal user process. =20
>=20
> Thanks David, yeah I think I'll put the checks back into the copying
> routines and leave them out of access_ok() and the masking routines.
> Christophe and Dave had similar concerns[1].
>=20
> The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
> measured it[2]. Let me know if those results concern you.

Try one of the architectures where it ends up being a real call.
IIRC x86 manages to use an undefined instruction and then do all
the work out of line in the trap handler.
The issue with a real call is that it reduces the number of registers
the compiler has for the enclosing function.

David

=20
>=20
> Thanks for the feedback!
>=20
> [1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@inte=
l.com/
> [2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBi=
D4-AcysFkw@mail.gmail.com/

