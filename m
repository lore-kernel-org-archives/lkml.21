Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796856188;
	b=5C72PNwhWbtOt73odBP8JQKwPkMIRpJLwko/PkGw+DiV7dGKvrQASaxyb+E8DD2Uca3I
	 T44rFkHwxEGaoGGhcR51uD0Wrupo0jNdIyqgPPtnL7nUQCl1nomocTFJP2kAm76uDdWVV
	 kl1lhhdJs/VhiiwfOy0b/HgbSj8JPgtHKbEN63M2FFx8aj0qbllsgM7XZt/+4sU7eRHJB
	 3ez+emjkM5jbiJKrCKloqJkSuU+G/cqxw8wNFELx6hBn7mYR0Octj2JGDJwm+2zG7V7bl
	 ZKcbsz7OPVxpzpxNJ7/QdyQ4Rr7R9WCJD2PHcW97ZUl/oz9zPzlKsIFlq6OLs+T6SCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zuzjjqbRp1kKhiq02D8stZ5dEdefzmk1x3SBLK//uVc=;
	b=DfDk9+wsFK2qPubC+peg5l/40c4UvpJTZJEOmCboe3bmHAndHmhsMqI8wAUJWPpHc+km
	 SqJW4bY7KKAhPMNq+6olfs9jjsxgCphTCXRTTPld3jnAFnbejvCCiRY8I8YMFP4mvcyxf
	 MBbOzlSh+DGKxqQlCFQ3VilIwwC3/KMfL0lfY8b2tXMHIu8qNIitJn3cwMOFKDq9G1/bq
	 tmMxan73Gt/KZOuVhhanBw5VEjv/pfsHXPRCQzKDa30n0iPT3Vd4VXMQI/TVkM3DFfXMW
	 3bksQpDrdzjGT9CAK8PLj14UtHRtYMF6TLXyRoxitcVGQ28JbxXYAt+VmBWBGdWbVwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDtSS+RX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1845F606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1845F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDtSS+RX
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67da62357acso1981621d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:43:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796856187; cv=none;
        d=google.com; s=arc-20260327;
        b=cjgwVRVu2ZG34kzXXyxJO4DzW0tl0TmfaNWRBEqFD8EeTNPdR2X3XGmVeQLPn5jfS1
         u+6OJvxkF3LXJ8wjMJdxatC4Sjig+25txStljBKKoDvTNMgvrNRkL68bgH3xxsZVpTY5
         62ToHbL0EIePFhysybYpIufExVPJNOt8BokiBh85xxds29wEXHAzH9BYjEB9GF7usCuv
         oB8sP4uPl/ZenhF0Kzddi2hnnsaL2H86D25D1EcfN31IfbNtMvgw7KH3T7z5ydV/02SY
         qgqL4l0WNeB3HQVvdgVrRB3HGHvJGdfGGPTnJGsgORUxp+ZIfwaS3wwHfWmFDk7FYgcF
         yylg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zuzjjqbRp1kKhiq02D8stZ5dEdefzmk1x3SBLK//uVc=;
        fh=Ln0v2+j5aw0ZcpueYHbpmVJ2XubBGg0m0QD+i4j9200=;
        b=LGEbxTmrpSqB/iMPy7+WuQwDyBqoCBVdJ080trvYcJPLaGozUKyGNgP6EvtTWjO+t/
         oF5OvqPvmmctTpyu6nQqp7+Ql2uHwieY3IgQLHgzMYNBjhlylsuqqtt8lcNSNDtLq9ri
         HIZrfM3/qpwfYI1A0IOBHlDDZ03Ql7Q5WGiAY+hUHx8CSqLcBmZX9/AV1Tr2jb5xoRUb
         kRj2Vubo2vqvMlfv1GoQ4BzzSG6mKLadS2M03NDR1GseSbyLCnhRClbP2aTN7EZ3Qu89
         CXlIUNG8PiUGVa+8WvHy8dGzbyCDrlct/QoE6MdhRYoRleRhGig/o2syJaRDlpyBGsLv
         pQzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796856187; x=1797460987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zuzjjqbRp1kKhiq02D8stZ5dEdefzmk1x3SBLK//uVc=;
        b=PDtSS+RXJ6xpZXpyJGgZNBuXEGB1dj5CUjVnySGJULnb8IIHJE6MICN2sq6hHwO7yS
         klmXcn6BlztHmSTwvND/G5hAa8YO7vW5elP0ikTq1gxYlDEVmtpmYHwWUsoac+33w/80
         QJ/KSRw3ThbAYlw82SMOhGMO7yZGQlMb16cpxonfNH2dK+W98kdSDIVgEJKmxiE1FNCF
         QJCiAwUw9e1vsZ4NXxf2u7W11fz/blLzc41elhBHDLOUYS367o4o34VFER1nFOXKZHbr
         Ps7gRRy1QUiZkeyInHs3fRiPlrKLE0Sx1Ut1UgbcbRBc30jFq3Do+SeeW2BBXfRgFGFq
         Y2kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856187; x=1797460987;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zuzjjqbRp1kKhiq02D8stZ5dEdefzmk1x3SBLK//uVc=;
        b=r+f5LPVzMRueRYBg2Fby/DGfoXiLIHdxKLgaFPqxto+3Z2GzwIzc58pC5y1ZyfNQzz
         mNplpY4DTZGq34OWX5G5zyWyMWbNRWEU/krTA9tR1rjB5FQOsZzlgQnHvol8nn8iZNYO
         n7IBRXq9guKLKJfErhsyAXl6duJU9SV1WatKn7Yr5EsGltPoyw8sQzW2I7RVTLb3mp0T
         yfzU+Yu/KCK/gSuuhoC1d2GfuS05c/rYPOV57YIfbPJnXUUvaGbyJrpHcfdRkkN7kZEh
         jCO8mPF7HSDlNKBMKOREZDOtfFV6eDCs58AF/8Dq6bFFfqxJN2KAqmp09f5vVTnrV9Cd
         VcdQ==
X-Forwarded-Encrypted: i=1; AL+hErFCtB+qoTQhnYOJlVxCw1EPcRhopy4+d86wDRHKQYcjMww+x710XEOp850ILdRg8yzO4eEmCSy6fRAX0rA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Re0sNDSalcdG0AnM6Pe1JCEgkuRZ/2ZFwy4v+pZSNfV93X1z1
	M5dPRWT7XzCbIGzpZzazQDGuUzAA5/d3hn6kg3iuOBiMqrZaVWJFLxbsyDu6scQJPlTAQpTUVgI
	bYbeAqS4H6XrqF/p1lYDmNYoOvkAIccY=
X-Gm-Gg: AZFdTZfcD4rRkFPUjdRsMKu8X/8KwmnR8lUj6SclqT9brwTRCrMwbP7WTuNQyZjx+IW
	LAReCUwMM2a0bbmWzXaeL1hhq0cMPvZ4ZHPu7i2rMVS4uoxocuUS7yE7c5SR6z7I2zJLgUvia1S
	MBX7iJy0IW6aYRKeHky4dnzamjQagueJ435iVVlhqO1nZohCW1y0k3nE4Ui1CzY9xnG386tCqM/
	okcWxgd6UpnIf6MxP3lmY6hfEX/PVSFx6MkFrzG/xpI2oAZHuvoe+nxLahPJ7w+ZdNI+R3cz2Qk
	/Q4tqcN1FcHIYrxefH+O7rYbEVJvc8WDJnANj2cSJt0hGYYMkWLCxBYHZjsQdw6GE0zNjgeEMUF
	p6vTH5eKZqQwygq5vZSALSaPgPEmFRa+cOEhOhg==
X-Received: by 2002:a05:690e:47da:20b0:67c:27cb:b411 with SMTP id
 956f58d0204a3-6802db1d0c8mr1311798d50.89.1796856187029; Wed, 09 Dec 2026
 14:43:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAL57YxZDQFH4cuv+dRbWwN5rv9K-45XbaznSQTQd9xBZLP9Dew@mail.gmail.com>
 <CAL57YxZ5eVuKC6u0uRN96vx7Hr6Pa+2HgE2mLoj4H087ARoOEQ@mail.gmail.com>
 <axPJa1vWTn0MDFPd@google.com> <CAL57YxYkFtsW7adC3WSi5pfLz2FWmsHH4newpmdQ5O-=hwbB9Q@mail.gmail.com>
 <axkBxY4hKwrm6-TQ@google.com>
In-Reply-To: <axkBxY4hKwrm6-TQ@google.com>
From: Tabby <nyanpasu256@gmail.com>
Date: Wed, 9 Dec 2026 14:42:54 -0800
X-Gm-Features: Aa3M54piiVYzh_WSHKwRvl_Wl47b7kRR-IK7-rjuxDeT9fA8H29IEUEA3-nq99Y
Message-ID: <CAL57YxYsV+23Fw6vOZ+XXWv34z0c_pgqwGO4x4KD5V41Ma6KPQ@mail.gmail.com>
Subject: Re: Fwd: Inaccurate unwinding/symbol resolution in `perf report/script`?
To: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:22=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
> I'm just curious why frame-based callchains which are already in the
> samples are different when you use Samply.  The inlined entries are
> added by perf report/script using binary's DWARF data.  But other
> entries should be identical.
>
> Can you run perf script with --no-inline option?
>
> Thanks,
> Namhyung

Hmm for simplicity I'll just paste the `perf script` text output for
the `sched:sched_switch` sample (others probably have different
properties):

(... kernel frames)
ffffffff8240012f entry_SYSCALL_64_after_hwframe+0x76 ([kernel.kallsyms])
   7fee6d511730 __poll+0x90 (/usr/lib/libc.so.6)
   7fee6d8f1da2 [unknown] (/usr/lib/libncursesw.so.6.6)
   7fee6d8f2a9f wgetch+0x3f (/usr/lib/libncursesw.so.6.6)
   55d48a475934 ScreenManager_run+0x264 (/usr/bin/htop)
   55d48a45dada CommandLine_run+0xa4a (/usr/bin/htop)
   7fee6d427781 __libc_start_call_main+0x81 (/usr/lib/libc.so.6)
   7fee6d4278b9 __libc_start_main@@GLIBC_2.34+0x89 (/usr/lib/libc.so.6)
   55d48a453075 _start+0x25 (/usr/bin/htop)

- _start -> __libc_start_main@@GLIBC_2.34 -> __libc_start_call_main is
unchanged. I suspect a system update added the symbol versioning?

- CommandLine_run -> ScreenManager_run no longer has stray inlined
frames in between (but this is just because perf no longer outputs
them?)

- wgetch -> [unknown] -> __poll is still retained, missing nc_wgetch
and similar (in libncursesw.so).

wgetch+0x3f is the return address from calling _nc_wgetch, but the
next frame is [unknown]:
   0x00007f536761ea9a <+58>:    call   0x7f536761dbc0 <_nc_wgetch>
   0x00007f536761ea9f <+63>:    cmp    $0xffffffff,%eax

----

I just tried `samply import` and Firefox Profiler, took a closer look
at the "Call Tree" tab instead of "Stack Chart", and found that Samply
resolves not only symbols, but *filenames* (eg.
`/usr/src/debug/ncurses/ncurses/ncurses/../ncurses/./base/lib_getch.c`,
including the rather messy path operators). I'm not sure how it
achieves this.

----

How does gdb resolve the tricky part of the stack?

#2  __GI___poll (fds=3Dfds@entry=3D0x7fff704df1f0, nfds=3D1,
timeout=3Dtimeout@entry=3D1000) at ../sysdeps/unix/sysv/linux/poll.c:29
#3  0x00007f536764d366 in poll (__fds=3D0x7fff704df1f0,
__nfds=3D<optimized out>, __timeout=3D1000, __fds=3D<optimized out>,
__nfds=3D<optimized out>, __timeout=3D<optimized out>) at
/usr/include/bits/poll2.h:44
#4  _nc_timed_wait (sp=3D0x55dd948a31f0, mode=3D3, milliseconds=3D1000,
timeleft=3D0x0) at ../ncurses/./tty/lib_twait.c:276
#5  0x00007f536761dda2 in check_mouse_activity (sp=3D0x55dd948a31f0,
delay=3D<optimized out>) at ../ncurses/./base/lib_getch.c:171
#6  _nc_wgetch (win=3D0x55dd9492a6f0,
result=3Dresult@entry=3D0x7fff704df354, use_meta=3D1) at
../ncurses/./base/lib_getch.c:510
#7  0x00007f536761ea9f in wgetch (win=3D0x55dd9492a6f0) at
../ncurses/./base/lib_getch.c:670

- gdb resolves source files properly.

- gdb only prints instruction addresses for wgetch,
check_mouse_activity, and poll. In reality, the stack frames were
created by _nc_wgetch (with inlined check_mouse_activity) and
_nc_timed wait (with inlined poll), as typing `disas` on the inner
frames returns the outer frames.

  - poll is a wrapper function defined in poll2.h, which invokes
__glibc_fortify(poll, ...). gdb says the next frame is __GI___poll
with source code __poll.

- Samply resolves _nc_wgetch and the inlined check_mouse_activity, but
only resolves a `poll` frame even though it was inlined into
_nc_timed_wait.

- There are two compiled functions (and likely stack frames) between
wgetch and __poll: _nc_wgetch and _nc_timed_wait. `perf script` only
shows one [unknown].

Do I have any conclusions? Not really.
