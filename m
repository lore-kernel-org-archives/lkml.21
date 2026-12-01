Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162715;
	b=mybmpvPCdDUrlxqpNSuu1SvkUVX+kViwr3y0s4FwTuAV4gNm4zlv1eQ5W24BXAeRNqCh
	 cVmDPOjkY+Fr8f5ItjyyvM4Ackq9rzJSOr2kGb+Mh1d93I7nTpuoRAC8zAE9H61d4LkFo
	 DV4ToyBdIwuL7swRd2/O4GagWRRnVuN1xk/TRUNKFGhf031JJJp/ttwDXPw+u5bDxFwLC
	 mZ+Pi+2B4X5WU0mURvIUj9mwbGRqMSrnBPqV9FTOJqhhykmu4oXbUDplV0XS4HvJCUQgN
	 z+JAkPjRzJB33IW38BKriW4w/8If3EgZlSOSO5ua5no8/N+XgBvgFBC9CWWr38xvb8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=j6QnrqtAQ3eYjA2AUyhdpf6gSoRTuECQ75lLkX8af7o=;
	b=wN8PbQt8carc7mttpGqRc2omyBlCuuuQI/LTdDtsnu/PRnEXkyM8FS5ar3wohC2kqUD4
	 iMbQJkF7WrhSM8ErXbnNGN7c1PiRS2ZXVNKF9w55x5Dw+0ZPFB6LB2W4JLG+HuMpDJaWn
	 OC/xrfuvdLQbYHrh0kMxtls9zHO+N9YlZ+muuN/gEDdjA864Td+/j+YQ6RDcTS7aHNYwd
	 lqQKxcDsgQahyVC9dBBWLr2GBlDNZwHLiIWekzSUh64fxRDeuBgsmbPYT+rGFas3KT/1J
	 cc4gLDuDPbNX8llG3Qt5lgHGUuw1uWeraOXr4mxoyQTQ6H3itr/J86QfcQMquOUtNFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ad8US7dh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF54606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF54606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ad8US7dh
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e47347279so7558265f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:05:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162714; cv=none;
        d=google.com; s=arc-20260327;
        b=N/zn4nXLNWgYfB5YUj/3caYj3oCDMS/pP5kzJr1CodJv0BbRolHXMnmagSYpuM+FrI
         uTuuavjHKk73X0zgI3FXhG6V0blOieRtVi4fKvgHgtDq2Sf+TDLBQUUMUOer2e0bqpGy
         N7SVf7L2r1lDyGN56uAaR11HVTBCHLtqU5xs4+GPM+0IQj9Snk8SOEgjM14rSqPmRbpy
         fOwbXeQAXP00qqkeXkEhfW+T386V3tXWugk42SHYAxLizIIZej4smS0PV6QZUpnJbWe9
         MhHLfbbov19zC5qcbcj0LxZ/N/A2bnsL+tzwpiX7wqX3KS0sIif4sGiUZwROmIzfoR8F
         kXGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=j6QnrqtAQ3eYjA2AUyhdpf6gSoRTuECQ75lLkX8af7o=;
        fh=gfW7d6hG4i/l0TjdiJA/2jQ7om2ip9tPy3rUaoBwxVc=;
        b=Edg4avxio9DOQnS++0nue1agUtygpThdIw0+1oijybK11Jt33ZUsLeRLsL6eaJBik1
         BCEV6O9v2VF/MDJtH0BeNitDc3jCTVcCBokLqoABmgJBNPqRGAA47RbV30KV1vJQ7gHf
         T3nYUtKqRMom+fbwRLN0m59+ejTEq/EcRrgx6GuXXJwoh01s8w/9MyanO1n7MjDN9bqh
         Bubv5nWYGgntLUV5iCDJJbaqagEavvFu43pNHf3i7coqxuwdLJMfNcM/9BDhI9lpAdNt
         5MrvJ6IXwCZlQ4X6KyLft/bS1t/pNJ6UMwzXYTWiMkaFwHOs2YjvnXwcqUGS2HuZaG7/
         DddQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796162714; x=1796767514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j6QnrqtAQ3eYjA2AUyhdpf6gSoRTuECQ75lLkX8af7o=;
        b=Ad8US7dh2fcmw57ROlI371rz+dga/nSXAYp/xdsp+5CUse9D1atcFkZHzUWhKZxiuj
         dQWz/JweCgJe3WDCDQNa+E0P8I1MDlxxXWhdiQQP+L+bIo4R6Ar6FOqHI9d4O0KWZKkv
         Bm9g8tAC9kiZ9AzpVH9hTZac3AXkSLTUFWvGu9FpI6yiTSERPfllCqUKlUtD7mb5JmRC
         kSGWZxB0xtPKXlGtmT4w3/8IVBM1CFw/EG299UYw3L+FOVImiSn8tdRiqzRYV7nfS3Fr
         6xOJbibKPDAb/NPWWTet+9WStZxawQrxquYbsDJugvMOtgrR99IsrvRc73f+JKu/52hy
         JQsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162714; x=1796767514;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j6QnrqtAQ3eYjA2AUyhdpf6gSoRTuECQ75lLkX8af7o=;
        b=VbQ9lYbpevv5s1L/m48xkkN/yZY2KtnI3besMk6H3PUko3A8P7AptM/TG9n0Jzp1jD
         zvBS+X4nHyL4Pwxsj22ksgsbXMAay+XE5qxfXnM2w0TIh0ckiRS+0DaMbY7dqrEoOScZ
         cCqcOEDZ8maTL5/5ocVurop80dyrJrM+XzRSDWlEnyqWAskW9CBj6hUUaD1Tv0XkGnHL
         M7m2jafwBvBGB/5HxAs9Zd5+nT4qoTdwe1jnYRbPTDZrxuWUINJfhBajTz+j1NIrxK42
         oLBxR6lKt8PkYgkG1u53v9ORBMXPO4sb89OTEqIwKHFZBc6KnzfX5zvHzP9JrLVtymsY
         gsZw==
X-Forwarded-Encrypted: i=1; AL+hErF2ivpNi+ILHD0tdTHV3JBHn/OvEHA0r8z7dVoIsHX4QmBP4CW5ch/zG4+h49my8PPu5Ew7qmbTu6UdGkE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1vUGKLYFupaWLs9I8c7xn6X6A1oPcqwNqL/OcwLzWMRS0jF96
	VMYC20wh6Gh4uSe3urWc4Ji1M74lqo2FNZR+7SVqwHk8uYSGM6ig6VRuBymKe1rYVfLy51pACdC
	Lj6ovr4UxgfieyfPQbFscuHEYD/RuVexIfxiwrxfy
X-Gm-Gg: AZFdTZfpt7lXObaU8ZR9PRSkDQmLrBrxXtS+u8bx0+tb4Y3DO5fJZxms9/h6IzzMFKM
	odiC3GKuBP3RetA9FeVG2KW2B5T4j77zSJGvXpk2Rt3QvUUiRaTs4JivtSegq76nKxFgirz7T3a
	z2MooZ84iQ+tHx/AiEl5fKJaFxehqOaFEz8araHViVFaEk1JTflUDJpMGkRLTXEDeBvqQy9ObQ5
	+XhldEFMad0PRG+OlGuVOeaZD+br+QttbXzkj+e6sEj3FTjVSUdTiiBMJJtftjUVrWoscirocog
	fVLKbg8uN3RT2GAIgeQKbhPUZo9I6LGlsLOBqLn/PDeWwjB9vUfO4UrnGu7kv7LI6yttsGEvxvD
	QAtFlUK1QkENVMsJHrbTaDXGL81uzXgfuswXrx0EPDZAbL8ccSsg6UDfJw7Jkrp5TI7/RNdtohp
	21pUJnzVIwu2NO0pbYxJwQ1fREVoiA9xZW9yMkrcBhgjqURinGMwflnHbE/UUjbyJX2dtmVSAbV
	QYTldCTm4fw2G/5PWE/SzCtvW2Ev4feO9Zhwg==
X-Received: by 2002:a05:6000:22ca:b0:487:1662:cf4c with SMTP id
 ffacd0b85a97d-4abacfea532mr80270541f8f.7.1796162713125; Tue, 01 Dec 2026
 14:05:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201090627.699022-1-arnd@kernel.org> <20261201101314.233335f6@gandalf.local.home>
 <23f85d0b-5d9e-4728-a969-5c083a1b33f2@app.fastmail.com>
In-Reply-To: <23f85d0b-5d9e-4728-a969-5c083a1b33f2@app.fastmail.com>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Tue, 1 Dec 2026 14:05:00 -0800
X-Gm-Features: Aa3M54rakTvJE16I-cEhYNgDbWu0lHfuuzOQgROZo7oSWeowYqaNtQj4hhnoJbk
Message-ID: <CAKwvOd=iZDq83GPddPLQSf6nxOaDORnAtrkxzn-BA_Nyv-3S-Q@mail.gmail.com>
Subject: Re: [PATCH] seq_buf: avoid clang section mismatch from
 seq_buf_terminate optimization
To: Arnd Bergmann <arnd@arndb.de>
Cc: Steven Rostedt <rostedt@goodmis.org>, Arnd Bergmann <arnd@kernel.org>, Kees Cook <kees@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Randy Dunlap <rdunlap@infradead.org>, 
	Alexei Starovoitov <ast@kernel.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:54=E2=80=AFPM Arnd Bergmann <arnd@arndb.de> wrote:
>
> On Tue, Dec 1, 2026, at 16:13, Steven Rostedt wrote:
> > On Tue,  1 Dec 2026 10:06:16 +0100 Arnd Bergmann <arnd@kernel.org> wrot=
e:
> >>
> >> I'm unsure whether this should be considered a bug in clang or the
> >> kernel, or what the best workaround is. The two options I considered
> >> are:
> >
> > It's definitely a bug in clang. If it created a specialized version of =
a

I saw this thread earlier and rolled my eyes. This wasn't a compiler
bug back during the countless other modpost warnings we've fixed in
kernel sources.  It's still not.

commit 2780860eddec ("include/linux/list.h: mark list_add and
__list_add as __always_inline")

commit f9d2ee3f51d6 ("riscv: Always inline bitops")

commit d5fd042bf4cf ("x86/resctrl: Annotate get_mem_config() functions
as __init")

commit 1ec2362084a0 ("ARM: imx: Annotate imx7d_enet_init() as __init")

> > function and that version is now causing section mismatches, that's a b=
ug
> > in the compiler. The kernel did nothing wrong.
>
> Not sure I understand, do you mean clang should skip the FunctionSpeciali=
zation
> in interprocedural constant propagation altogether when building the kern=
el,
> or do you think we should teach clang about the kernel's concept of what
> functions are allowed to reference .initdata?
>
> Is the clang behavior fundamentally different from gcc here? It seems to
> me that gcc just didn't hit this issue because unlike clang it does
> inline across sections.

Asserting "clang does not inline across sections" is a _false_
assertion: https://godbolt.org/z/7TTnxo9Wb (i.e. observe baz jmp'ing
to bar because foo was inlined, despite being in .woof rather than
.text).
--=20
Thanks,
~Nick Desaulniers
