Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229680;
	b=iFcRaEE8njnJKBJsqo3c0hG9uX3OArM9/eX3M2igFDUuRN5WZHaspa0H6zC1+fKRZKxB
	 ocEQzK2f4tK07wtf8vYRyjSjKrKXOTV59TLa9ZdwKOn7vB7LPoX3S9ktOCvfcuafSIuWN
	 P53fiGeyu1Ik5uCyO+92gaXJevfbcv92DRvNJpZKS8vFzi3X/cDI1nKnxOTcXieq4K2Fy
	 6Hoe25zlDpDaLLV23l7ccvzoprkDusybD5jDIzFJqwyBjsPnZWkC0+mWOAgdQFbTHwTKj
	 J8tycOes2Rf47WHQn6NDduo+o1ngzGHk/nIIr5Gh81sOUzpEUT6T13xxQCZWbXB3rzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
	b=qchFLifOYVSkNwLHb/fDN3S3LM0eLWExKaaIuKts8g+XS5+xCp87GwPOq8djMy/12S6O
	 FWPpn7el5GzPL6F4AZbIqNM4+jSOMmOpvuL9WJ7hIOfRLzNtMROviiYjaK3FkItAhyyvf
	 IXkjJsD+tLitJv8HCFMBCrWPTp/9aJMosLLaOQ9BcDf7qhP9ajBGGGR/gpCNQNjmw3zsw
	 UviMEDJ8MtvM4vnvcHIzazQn2Sxc7i/XmqOAdNBwCckVDjxN+C4cZKeTeP1ItCWGZNg65
	 rc6iF67eXai4YZBb+lrfmCIBrazgxdtzQSji0VvXFwlCcOFl+o3vj1QnViPYxRCJehg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D34606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68D34606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c51d158acc6so910866066b.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229678; cv=none;
        d=google.com; s=arc-20260327;
        b=qow0dHOX75Vl3S89hT4o/R0Yjcp5u+7/adTb0fTGgqmhD1fOCpnvI6Br4Qd/qWK+6m
         O5WdZasaj7SPguQisXgpESFHBMb9FiejrkFl6HcznFZsGkXlSV3hc6Abcyf8f36wWT3+
         oDvDYeEZ1dEjeI/IwbxSkIo/AMw1X5h/PltauynLvglg8/zx7vATdGMnbOaSzUZinM/P
         /Empk5XgpxI/TCBU8i2gTD5gccDQ8hFrClYpqQduaH0kGvuQwapXD/vvIadN3sttMRWb
         GdS0QFaLmzCCZ0pAYMQbgyLLUw2+tJrJQtlL0qpI+GxapqHl6sFSrl0gQSeEbncDNerM
         bgIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        fh=g/ca44yKhQr+05L+y5/i9ocoEJiWkOv9oJ3pWy4ZcNM=;
        b=AMImrTf3mL1xVe4kjbpJAp5yGCS729jsDESJId04UbiJBSxIYtveru12bOIzYKQOik
         4KIreN7fZjR8WN9sIJ+D2OQDO4gCcrX0jdrSB63eDYaVk+ZEmjgwQi0BZEKYmd0b9nop
         NJWt99ZiuKemMD0i3xBQSBfa+jRCSkJBZRooZsaSZq8AY6B0UUhRYJ+h2ppGcpJqovYL
         tx3gaoHvH2Bw7nGAHGbEeP7kALP2q/Skyrw1v9GbzbYd2e+CNpLB+656cqyElPt0FexG
         1HfUlrOHkWjE2p+0CxyxRLQzHtG1ZOTRxizhKjzVOTZtmO8LKtCqE3Wa+46/OtgNbs5M
         iOfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229678; x=1796834478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=YLHuVWcLJQy82n3iq3b7BjtKd8jgtGm65AJL+30twWNAP4WkoU2GHwUMnaoattCgzH
         Fys9xuqvzOcvFsRmRGVoA0F8N4UgBWe/adDD5q2lyxTJFNWLCDYuqAMnjsX6Q8+UdXDu
         ulLIb977cMFjNJdwnK/yUiZHtvl4Ox00UzJ9dCPg0iSXzqtRVqovOm3b7tbV7D98Blk9
         66M/wy2nBJ3y0sfTq04LYmCNI+YbfvAZfZxQqoF6O5MsGm/JLpmPniClL5VoJadXi07m
         eTPYYpHVPedBVtYWreyNJXuSVLL+1bDQGXbk4Ri7UgGXnWHyVhIVac1MSgtZwSYE4pGE
         wbLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229678; x=1796834478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=P9G+OOF+iFzpxE+kr12LKi55WdHfdyiszgk8iYfoIfLOLy0+Tb3NwmhaeYUqMLUAax
         9iWqM/mGFFCJYs/3XjYa7qZoD6tMJ9lv7L3yFFeqNLRlPzMzSaBQmKmDIZlCCH2CmROO
         UZAY+uJa4Tl9GtlQfL7w1coAWU2iEC+B+qinZaHflFmRdfxXwH1DdwX20Cr2IN9xROYK
         4t7U5cwGc4x0eWW3rriy4jykaWlmCnmOMpOmlaZhFLhKzqupNO4SxhbxdDM0B6GWauzb
         uSGdmiwg12uVzApKGLc0kgafWKEpy0X9u8D9PYdhjFYTJAXXsFs0g8AF05Am3+6M5Gyc
         FH9g==
X-Forwarded-Encrypted: i=1; AL+hErHKFa1F77g2uQwlx+mUlzgzAETw2seJfDyuyJVG22hljnnxLwGZ/ax3oipYlqMT6l+ZzSvkSnC9dTWIUZU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3ZBOwaIkLLp+3tkEZn7g57MldLLUaYq0ovwgz1fN5tnp3cQOt
	kzy5UFofSarXpK5EVw4xQoJMwgxYGSdoEMVzuHqQaKdbq2+Vmd2tnhoQ9Mp31IK/RDGd2N1ZLh7
	8FA88D+bN3xGt0ZYyWrs+bNDbfdoQ+qcZg8YDkIDO
X-Gm-Gg: AZFdTZcDRQZKnNaZJxlnK9EyDKcPiH17Bu/PwQbZZUCNeGS/4zkD8LjLf8eYoEWDx86
	LPsmtgZD++3FtsnrzqLD+J42KbnCkIbx1DE66HtDnp0wgIVNP8FLWKtawBNvIvI7WDjvk1K63Yo
	l3vdnUxs/NDEfKaoh4TZXh0OMCGld48Y9xqYk0B+nwfcDm8LhWnOODiplZHVixNIlgAiLOJa4Pw
	5pN3o5KlyTaalTngpIrUqPCCz5kE3pDR+5ypHuP0cVTQ6JP26BijNpm+tl2c6p7fpHAlkT0y4cS
	MER5JOPeiClcdgzJPhddr0GpDAcUic0BTR1fiaRN72Q5rPZV/9uDuN3bhHKainc8Y67BRncEaHJ
	Hr3icA8KiuQylYAMzcSUhsYpgh7jhX0k3oRwwn5rvco+fxR/J/+0HDlU0qvSKE42Eln2G9k1O2j
	hHkCfiGEaED/DHICN4+5ikUbQ496LwfH+cFRuiUTdcyFJXwQ0QiZVwKkzNgmnxBbWoASjqpv6KV
	SZ8ZOdp
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2738356966b.10.1796229677262; Wed, 02 Dec 2026
 08:41:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-7-jthoughton@google.com> <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
 <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:40:39 -0500
X-Gm-Features: Aa3M54qH3Ajv-WFQHf57TkKQIP6_G21Svxuu-7JqNiv_3bwvOqZ9hx-qfTPH_MA
Message-ID: <CADrL8HXNem+4wdiWfbMURp=wLwRaocEwX0PHNEo3ajgPzBkbew@mail.gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
To: Arnd Bergmann <arnd@arndb.de>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:02=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote:
>
> On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> > On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com>=
 wrote:
> >> +    /*
> >> +     * Tracing programs may run in any context, including kernel thre=
ads
> >> +     * and exiting tasks, which have no user memory to read. That's n=
ot a
> >> +     * kernel bug, so fail before the user copy helpers warn about it=
.
> >> +     */
> >> +    if (unlikely(!current->mm))
> >> +            ret =3D -EFAULT;
> >> +    else
> >> +            ret =3D copy_from_user_nofault(dst, unsafe_ptr, size);
> >
> > The nofault helpers exist for callers that run in any context.
> > v1 had the check inside the helpers. That was the right place.
> > Nack to v2.
>
> Looking through it all again, I agree with this now, as it simplifies
> the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
> silently fail on !current->mm, a couple of patches in this series
> are no longer needed, and James has checked the remaining users
> for correctness.

Thanks Alexei, Arnd. I'm happy to go back to how v1 did it (so we can
drop patches 6-8). Here's a WIP of v3 if you want to take a look [1].

[1] https://github.com/48ca/linux uaccess-v3-wip
