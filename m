Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434956;
	b=OXhQf8Oo33vCS6WX4tS8IOWw2lwBd4vfqD4rMZENm6OgJ2X3gQOwrz2lnl2odbxIp007
	 muwLyWZEiwmJj048LQb8CxYewXdBuw182OOzYhDbIhntkWffMNFmCFklC8+fDYgvAmY75
	 CZw0mg18vZNxuMTYXsaGKv1hXv0dDBJN7b0TcIs2HHtzGIoIpLU0T9n343bwQJd2XfEKj
	 6JXrpIDGtLVcEIq+0UwtUrd3Slf6NEjTabDyMa2gC7nWrupoGi5U1Sx9aZHxl5DftIKRR
	 UvM82hAybNoSEr1Yt4RAcybLZccd/jnRt+OMHUjQUXjy01VgkY0zgJtAwXDoV6wTvRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u6ek2MDyo88VtOl0aOOwjoFYGNkhF2VcWKLj930rx2Y=;
	b=WHysXWVzI+hITmT5m/EttcKmhGjs9R8/piTwi6uvTgeIaeUlMeJs08O0xkHfmUGsT6Zm
	 0XoaNy/bn5yt+OVofrnvR+nJxAsBk5PYhdVs0+WpLJ7aZ5UgDCygdrGqZLdH4QNuClcQI
	 cezLbMe42/hrB7MCdt6hXOHng/3eiImHnwvw5LwcuVjBtIiKVJndiv9uzsOW7GV7JCmSw
	 th64oF6V7iU5TQkZyGeV2YyhgSoZNaz6mPpKp/f8VermEcMJbceoR0oAN7wtWqPFoRu6Q
	 rmeu1oq6Li1bykOM3cgrSTleBB2V020mj/MK3Upk8N6jk3I6vNk6zXmdO5Nb+N/67uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt0Pha1g;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7552D606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7552D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt0Pha1g
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so21078615e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434955; x=1798039755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u6ek2MDyo88VtOl0aOOwjoFYGNkhF2VcWKLj930rx2Y=;
        b=Lt0Pha1gsHUxWJTMAtf5KemxrB9eos/vvePEF4ZhYF/Rt4xyW9E3OOuJfRfCw1LIXc
         ovkHgTZ/+HrraEekcfo9v7ku50cHQ22R6YcVPPfcz92QlGONNDDC9ETux+0YUZGiWwRK
         2A9A8TNuw4WOWhQxHg5KP5MZ2rOn19QTFs1d+Q0LS8hqWUCp2wHgXineHFFf1pUD0D8W
         1gcX2wsJcaG1JXOhSFsdZ92MRJbthUqD4n4o1AQhlnf9ksN1pRtWMWmKsL1ckdDXlulT
         4k0YVoukZZ2/edIX/yiu23bF0vXkKjdcPN2aK3fc7MXUdDgRgSFE1kB0BbclzX+AdUXK
         QMkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434955; x=1798039755;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u6ek2MDyo88VtOl0aOOwjoFYGNkhF2VcWKLj930rx2Y=;
        b=mEfO2KpHJioLIs2+Chv/jYurrPbUfsnXflZ+b3ogHUj5/1D4S9KdnFr/nPmz3Ij3nJ
         ZpUV/F1wXjhUJauZvwjWUvmuyDR/H0FGGouMXXUajMT6UKgJuVUVEA6TT3xW0dk3QnY0
         B8+bzDu/0JDsmbKNs3XLMhy3a7DaZAHAhAQdlvaXkiqUwmAKrk77yuZjKJaz2QLhqlqK
         U0IOIc3crksf+19QGmA9ZH2eaz3EhDcxife68CGQGN3FUM1ygK4ozfGf4yVy7Zq+Ykv7
         vgQpuu8ndBUYwTxjJHgZEZ/cYJz9yXg0S6FsHKH/Xcidey4zolgGZmBHzvlZeoebmc/a
         JlcQ==
X-Gm-Message-State: AB4q+uElqCzmVSUsexE7xWEeORhbTRDGBEfcxLl9viKOFFFtb8Ne7mhV
	iXDNYbFmmOpx+urCae1ksa47/MXPxwVUKyY6cPeeZFQEiIrCZUwWAg/A+k/jR5I1
X-Gm-Gg: AZFdTZeJfwVTOnRbZdREhHJrD4+OBPVOLE9Jonat+IOhsqcRcAGRkIZz+3wnwQXJasH
	qZmw6IW2CuqVD4zxZP201zenjKRJDP6DTWrMDF0sUSonKgfR5F/Qrv1yr+pySWkjCU2PblIhHd8
	S2Q9/lSYCC+r3eBVqAfweXLRzU4744NCHmCSauRUTWqreANx0A98SbdXKqPKAQQVgU0IM4GFeM0
	w2mEAqc1SB0ZoK/Fog1XLyX6CdX0xf+cdPGxiG1+iMd1ld9mkynmYDK97SXafxViVJ9gl00il5F
	47t4j/Qhuy4AmPX4P7+UPqvAl0SsVtygVr3/m/pkGXgBkFD1YpdlgIKmXSy8bFGdqhUuTcTBno9
	ny7iA9ouFe1+5aeA5suns1Y8SgbGMYWjmeKEzUclXZxjYAbBE7skXF+LEI34b+qMfYvbRjb0VXO
	av+bSrDCfVwHYa9qbYUe6j37MHnqA66NV4RSAYMVvHHWdtgc0/U6PgzqbLjGd60GPC5JDsZAhEv
	VDCo0KZ3aBsPDn5B9Enu/EOGZ1adfC+YqBM6XtASiIZ3swWVdWA0/svdwCBG3z+a2WIRrxrbfQX
	sK9cLcEbepnzgu6wFzSv0FHMK9/wYJyfRlTr2c6NN19q3xg1RbNsIDw5aTUlocIvU95tUMW62oC
	v0gAxM9Tb+og=
X-Received: by 2002:a05:600c:8b08:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bd945ee330mr44913655e9.25.1797434954606;
        Wed, 16 Dec 2026 07:29:14 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm139770645e9.0.2026.12.16.07.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:29:14 -0800 (PST)
Date: Wed, 16 Dec 2026 15:29:13 +0000
From: David Laight <david.laight.linux@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
 <mingo@redhat.com>, Nathan Chancellor <nathan@kernel.org>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 llvm@lists.linux.dev, x86@kernel.org, Alexander Potapenko
 <glider@google.com>, Marco Elver <elver@google.com>, Dmitry Vyukov
 <dvyukov@google.com>, Uros Bizjak <ubizjak@gmail.com>, Nick Desaulniers
 <ndesaulniers@google.com>
Subject: gcc sometimes spills the value of asm "m" constraint arguments to
 stack
Message-ID: <20261216152913.51fb22c6@pumpkin>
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

The kernel contains many functions that access memory from inline asm.
A trivial example:
long f1(long *p)
{
	long v;
	asm ("mov %[p],%[v]" : [v] "=&r" (v) : [p] "m" (*p));
	return v;
}
which generates the expected:
f1:
        mov (%rdi),%rax
        ret

However if you stop gcc using the register that contains the pointer
rather than move the pointer to a different register it can spill
the value to the stack.
So:
long f2(long *p)
{
	register long v asm("rdi");
	asm ("mov %[p],%[v]" : [v] "=&r" (v) : [p] "m" (*p));
	return v;
}
generates the unwanted:
f2:
        movq    (%rdi), %rax
        movq    %rax, -8(%rsp)
        mov -8(%rsp),%rdi
        movq    %rdi, %rax
        ret

This is badly wrong if the intent was to add an exception fixup or to use
a special instruction for the access (eg a register pair for an atomic
access, or a special base register / address space).

I've only seen it happen for input parameters restricted by 'register ... asm()'
variables (ie the above is fine if %rdi is forced with "=&D").
But if the pattern can be generated I suspect there are other places where
it can happen.
In principle it could happen for output (or inout) parameters as well.

For an inline function who knows which registers can safely be used.
Especially if you need to explicitly pick an even/odd pair.

There are plenty of places where an address is passed in a register and a
'fake' "m" argument used to avoid a full "memory" clobber, and I think some
where an input "m" operand is used even though the location is written to.
The above code generation could break any of them.

Marking the pointer volatile doesn't help.
Cast the pointer to struct containing a variable size array and (IIRC)
you get an ICE.

If gcc guarantees not to do the transform for output parameters, all the
"m" inputs can be converted to "+m" (or "+&m") outputs.
Otherwise the addresses have to be passed in registers and a full "memory"
clobber user. But that loses any addressing modes that "m" can use.

David
