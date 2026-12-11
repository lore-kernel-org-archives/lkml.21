Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013451;
	b=m8NF+ixbFlSmfFYv9tL8dd7O5ZWN/Nvbj2syGZGqbyqf1Jyzp+bcc81LiNlQJEk7hceo
	 G2R6+yJAixtk7aOWK2+N3rw+e4zVUa5gItrCxqkw8S5eCgYC2Sk0s2ViBE0vM9/g1SP6F
	 eEIkhBqDcRG8IMJJkpREHvPa53tiafJsW6+hY0LOGvWGl4fXkhVVafLksIXIBqGP9R2z0
	 yxsaSVbYbXIF4nm6EwEH8EZdU/xxlXahIpRjNj0iXDzNYLQaAv5vkj1b8iXLIi2iSK6iJ
	 nCzC/bV/67kjI0c7DLI2B1CQizZBUYDXTTFPGOrmMMBM91RjJizPbFlNr4YAPiWfkZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
	b=ZDmgPLseCypi5rsHlLB1ZQqTg+mVWogU5sOI4wIxscYAirVcKapzPflGwTB7hEGhT/Wf
	 3ReBALTvNyuWkzGkaXT0L62SRSTjESY9LWo/gU9gHxoETyVzMN1zaKVoj2b3UBbPT4IId
	 Tyqo77niGmavslB0GvdYmh07qe0ZRPQNHKAsUw4dvJWWKzE5g+Rzvqrlu92+xBVgmLibd
	 iBrC8pDsUUG0CKe8hWQzqvJQC84yP9hpgRT1r0x4J4FXhHFy1/PhRo8tptLtfMZ2bXSHL
	 3Ph/9CmDomBghnJl0Rsuhjkf5BfE3k1nB/b1+jvX4pNXgLbudoAT1JDKMTuqIeBGmZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B4E606A69C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B4E606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso11030875e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013450; cv=none;
        d=google.com; s=arc-20260327;
        b=G2DADNonW/SgyjHdEiR9pHwHyGM8FC4TA7taRMqm+ovFVt29BuY7JkE7sDAH3QSZFu
         3zi6nKeQM5LjkrYtDneSctOrgvE0uUhdMTJovseKDoDq4yOxydbRtigZf+Y8BnyFbIlg
         3ZMq2H1IqGCHl7nhz4wSckV7oxCtjTq1GlzFLyZ9rTzZ8NTiUHoQrY2mlsAFazMDh4+m
         72IvBXjyBq2nXyBOx1vi62t3cGp/JT3jjad1Ryk51/kpMO2LDVQYrOCHPCGaatCSyZMp
         o1Ya49P8KHRXD4xCYz5t7PEIq3O81pszlI/lJXP7GJvsGd9spltlTV+dvzm7dXmRjP9/
         HgbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        fh=b+M/1GPkNoY2PpgxvbD3SpCAXUWzMXCHTNUnPjnC3eE=;
        b=Twl8ZysCT+EeSfZzwTdFleQ7WglQfNJPRDD9Ku+QSEhLd/z1FWt7mmxefhDDYBF8lD
         kZUcHVnDF64mu3ULNJnSlsjNO1lLPom9p0+oxFxDuSYHOh8Tk+VgP+yRFbR5XAAPFlm8
         HGstzNvgIgHNRN7hV/rBJ8KPE1G+T85cT5ENON9Pyf+O93TGc0lUIaJwdU68I8ju8owj
         1Gc+sdznQLaEwhCPYbwxFlZAj4siyyNsHC76qRdVX+nMiA/MN/O7n/FX4kGLyBxw6nD+
         f4jv67rGzqQUpjpYgW1gWigDXtdwiZcsSUZ1VzRnZQST/z5iNwZRA4z05zGJivVmuzkn
         Z2Dw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013450; x=1797618250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=UEjFI4dOmpxc0wkKH4aiIC98WN4PjVCBbkMf8zjTlxAX7wIQnaIuUgFjGz97FygRp/
         f5m3NONbezlWXRcUfFt5ZrPkrNEmCf++9epZRJ+2wRVXlIrre9NEFhOGTWXe5URi4+er
         n3+Q7ujcZw/9cVANPITqlzNeiwauWIHGXm2LK/7XTYm9c4j9i1rcUKP3Bics5KrGZI4q
         6xKaXtUkbet40wU+yyoT0/vGeFQXLq3+OLeR2VAovaUX07N1yR8W4JmbidwUidUNOkzQ
         el+lb9CVl8h/wSN3GyQ2bDJzV3b3mY+COkWVj/B5UMB5Dm38fuDym6a6sfBjdojqQc6M
         jXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013450; x=1797618250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=gdpNaJPI03bXe3obT7WhT26BWTj+aQHV3lcniMxRUPNyZUbBm32FtNiHuntoC7Jvgb
         dZdqawwzBlv7hhMPLdE2a3W4VsBDOSJBuEkXXbypRcIzphFx3GEYhd0xZH89lFnmbVm3
         iokg+r4shpq1O+h97ZHBDSYvJZfhfZ8+Bqqb8sI++D5OCDqDZO9pVs3Ul5dE7pnnXTZc
         5qH6P9P5T/vH70xy+miQx6+ocg10mcyl+y4UXT56+gVt5nSXzup2uQLkkePe5IJkud1m
         U9WelsjaGX1mvbdAmT+/IiIV+idjQrbaYQAEPRi/DM5fybzuR26YJ8vE0OrG4UoZx45c
         jONw==
X-Forwarded-Encrypted: i=1; AL+hErEBdr7yX797j+5wDW9fs73bbsq67LAFkvqXylefyYreH0/LmCTNMnHdjqIlUFHr8zwaprP0a3ZlsvCX+Fg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+206c7a1wZEVVHDh2fOpp86NHM+XQ5CdfJyIBg6acrTM2HuWp9
	QEudryLgMOXi1G0BBUuBMQ0mKqIo9NA8i9f+7OWOGmiDJKmWCscSn1aIEZWc8F3S803HiMU7kg+
	u5YFqFjQmxBLMWwXs4ThszH/ALPl52ck=
X-Gm-Gg: AZFdTZeJj3coHBgkHR/I7i5df7kVIXto5F6nsPudiZSqCQvlsFsYRxWfP7hBRjIuA2z
	y/TuoJbnk+0NLEgTwcyfWU3qWgA8scPfH2Q1robfzYvDqb4vnol4cTzcrZDkyoIitsiBGQTAjfG
	Itzf8RlnAl/7jBERXD29Gm643EzavxwHCPqeQNtO3a+SheKy0cintKzhGU9js3qmzw/DhXP3pCn
	ZjDVOQUpPW3lHk1vciQeLspl+U4kxF8qOU1zspkhptsQGbGMoAIIOCuAeJZj3YqnYWhznPj8MUd
	pcuC1VtN9O+Gz9iFUXtIvgU3D76v26OblwtJqk32HbeGH8jtvUNgihksSkPIAAHKnlz4+eA9iKj
	S/nNVW3wBYw9C2GPpO2nuBgTLH/vHdidjG4mnvMJa3rjKrrGsAB7Y7F3rdMQSc6mWiXCydFel0J
	71ChCowCdCRYGq+D2dCtDNNHP+8d6X3zqmpbki6lc=
X-Received: by 2002:a05:600c:e548:10b0:4bc:4a5:e2de with SMTP id
 5b1f17b1804b1-4bc279c5d34mr49221935e9.1.1797013449296; Fri, 11 Dec 2026
 10:24:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
In-Reply-To: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:23:58 -0800
X-Gm-Features: Aa3M54pWX4OkEKbadh8JtyyLOCxabT0tB4F0K5q5Bm9PmU0ByLwffAl9_VPXOCA
Message-ID: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:23=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.c=
om> wrote:
> >> Let's put the VARs into .BTF.inline instead.
> >
> > two different data sets for two different use cases, is it really a
> > good idea to lump them together? I'm trying to understand what's the
> > really disadvantage to separate vmlinux.global set of BTFs, and I
> > don't see much. why not?
>
> In my mind BTF for inline and for globals is for user space debuggers
> or in case of inline for libbpf re: Jiri's series.
>
> The kernel doesn't use them.
> So I don't buy size concern of combining two together.
> 2Mbyte or 13Mbyte mmaped is the same thing for user space.

I agree about kernel doesn't use it, but I think it's two different
use cases. Inlines (and any extras we'll include later on), is mostly
for tracers/profilers. Global variables might be useful, but certainly
isn't something that is assumed to be understood by tracers today, it
seems.

Seems like Omar and Stephen would really benefit from having ability
to have global variables embedded, while keeping much larger "tracing
extras" BTF separately, so that's just another vote for a separation.

But I do agree that maybe we should generalize vmlinux.inlines into
vmlinux.extras or something, so the naming makes more sense.

>
> Also if we start forking such inline vs global now it won't scale.
> resolve_btfid, sysfs, build system even packaing would need
> to be aware of such things.
> Then CI test matrix and kconfig multipliers
> I'd rather rename vmlinux.inline to .extra of whatever name
> and keep adding all future things to it.
>

+1 on rename and keeping proliferation of vmlinux.X to a minimum, but
some unbundling might be necessary and ok, perhaps?..

>
> >> Also drop DATASECs. kallsyms has the addresses.
> >> Without the offsets there is nothing to dedup, nothing overlaps, and
> >> kallsyms can stay where it is.
> >
> > for static globals name is not unique, so having offset/address would
> > allow to disambiguate them, no?
>
> idead of encoding file/CU in BTF makes sense to me.
>
> I mainly didn't like datasec because of dedup special cases.
> If you feel dedup concerns are overblown, then sure.

tbh, I haven't looked at the code and what extra complexity was added,
but I think we should start with what representation makes the most
sense, and then deal with implementation complexities. so let's settle
the former, and then we'll deal with the latter

>
> but vmlinux.global, vmlinux.macros (I'd love if we could store
> #defines into BTF somehow), and all other future BTF extensions
> for debugging and for userspace should go into one.
>
