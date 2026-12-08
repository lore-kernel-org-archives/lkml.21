Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763610;
	b=2m2iLQsV9JHOV0pGNRGBjb3nbOlkMy4zhLaa0u2PC7vBXtf+wwVQeF05ExkVXI5ZxYsq
	 qMa1Q/mahy+g2i4rwhZME/yN4hFlG5R5x0v5rvHvLZ67LfmjxNmf4+OaFePkk1v+xgTRP
	 TVTuvD1IU6sRzFiaPTh8MNiIFpnnBdINY5NHF4O1ZjGyuz9CXHSQM7JuAxMU4g07wjRXU
	 EfeU2ctoRBC71pG/EjJkRfccuvY/I7A8kVFejFNjLD9YyO3mDBeqHnQ6WJ2TtZ9gwqIAK
	 yBFg3IPlYGFHduTePLaQg4Cvv8g2UzJIdqBmWCNTzoDVQOkP1jsOP79dF+dJ4nRwGOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MtRn6rBj+U4+BK17BA+M6SB0v1+LiASQZUcxfwDxnF4=;
	b=pyp+r5XVL4Sq9BDdw5j+DyLi3KC9SrMma8UFMFSV1Z1kspJd67jy8HxCm8oZmIyOq6hz
	 ckGUaOTsdVBNKlumgtJ58UHO3LhRU3ueQt2pKEASEv+9InNGi7w4z61dVGelbbFu3bpRT
	 FkUUYz4MAOY/u3lSRZZp7qx6vt/oyVPy1PkpS5b9OFJ7CSAfZ/UdkKwiLeUh7370DBqBS
	 u9YxiDHhzS8wawnIeufCy9XzZLKDFYHvBsTzBeIuIpO0q9ZVxesx5vevuJCxsdwSBAwJt
	 DfSy6AS7ZuFj2c6Zkp8U44Lgt61uR1aSgqHsLniIXEYZd4kfmR4uxvxYfnFUwt/D9Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XYPWdw7X;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FCE606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FCE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XYPWdw7X
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c554563b826so51278066b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796763608; x=1797368408; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MtRn6rBj+U4+BK17BA+M6SB0v1+LiASQZUcxfwDxnF4=;
        b=XYPWdw7XKpdvVqLSg53W992zDLG+zGmQvIf5s1XW4mNgk0t+8dMvhaUEnBrD2M94/b
         K72xMbl2ZQAhhbUe+4bkdvcEUgcLQVYWzmYTqfsm0cA/8Qxyes6xiCuxloU/K2yNpAQa
         paP2BAMGjLpGkqgarjnOvkMsbZ+77vwq39vEU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763608; x=1797368408;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MtRn6rBj+U4+BK17BA+M6SB0v1+LiASQZUcxfwDxnF4=;
        b=clRf+kKS+SP0w0Q7IZxeyqtxdw/6PaxYiazaahcg1NtzsSUWwIQruyOBDrQFK1TcRB
         Smhf6qA9BDV4DB5lmXNisjv1OlhbQEE+qxmHLjdE36Kk9ffO27/GYpuOE6+zldmNTg4b
         stMikjsyJTUibPdik1YhqRPpyxsYJNQZmf9AUcZ2x/h22p0wPX8OU0pPoywHxzylg+sE
         16dMw5miwV1O5+V0Xnga3H134gqPyLWLI8knDTR/Byl2egUPrQcZM2l+gdYIS+k90sZp
         PiHmFOhLJDnfbnIQuJNebNtfbsuQfSg8R1efGD0aqZvkNcrI9h3QQHplj5xAxGBgw9ji
         31lg==
X-Forwarded-Encrypted: i=1; AL+hErEq/k4v18I+NiA1R5J1yHOm2SrgDA4ChTVoeAjz2UjY4j0hu5mFVqGzHifahZIGHsNsgQBi0RidyiItEgg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EC0zPRBm0zHYXEvTQy8ENg34UhXcI7UDKDg8YKWvS5wbLVyu+
	nUgPgO7t400W9IvoKj8XLLNp71vINaIgJPov1amwuml/N969Gf20eoGxE+NOXy8YGz2MtIEVL5/
	kreNpklnR
X-Gm-Gg: AZFdTZf2JLDtpu/WElqhDWEwHjsDTWtsfdlwHoLpupBmGsIlCEa0Pcb6NHpv7vznUvC
	AFISDOU4lII9LcpukBgIlPQMKqKweWNK+qfOtMZH84+hOVFPF7NCQrFeXpTnQRILYniHiTJYisX
	lMt++qkS290onB/SIfyZVsr8X1/iPs6MdkbJyPdZxIXTFf6kbY35v0iWuXJfMaRWWpTUaxjVb60
	zFpJ4fbGipcR+aV/bD4OpsW8NU4RB7fgWoGY69mXACjC/rRDkwwd8WK3AXo+92hZg3fhks+l7mi
	VIBYmEREzE+IxYFKOrizF8YKJyDZ7G1v0ww6TTuK3oP9y93QjyC8eWv+vEVkX+y/fiR6epAHksw
	AqeAvxQQecUV6eXiP6MWXimAe0VB5YX5v5rOBeryUBK1vPD3LptjUlnVn8SfQxEdkAB7PACNOKK
	I2UJc4JJmxIqrqQef7f+4cmMXPyrdJNohSmWY6h6mmr9b6HRRwDn49T11TvSeve2v7jBzTosc1O
	j19/84weATh6rFbCpFHhWKJ9ccE0ssJNW8NB8bP/AwMLklYqMFD/HR9vk5Fo2j8WiuntzKTXCgv
	VbOVD5A7z8tHjKt2t7t8NXqj05lmoHcMFRV5zsCmvbJP+zjXzGqpc/NHTf2fJwj28VY=
X-Received: by 2002:a17:906:e088:b0:c2e:62af:b6fe with SMTP id a640c23a62f3a-c5595f82f0fmr50648766b.8.1796763608101;
        Tue, 08 Dec 2026 13:00:08 -0800 (PST)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com. [209.85.128.41])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7f4csm12412566b.19.2026.12.08.13.00.05
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:00:07 -0800 (PST)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so2514285e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:00:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHQHUja/pLloRcTdgVgvhNp5HnMVKTnfMV5WSeiAm7NeWSMOYiIvhbmqcIzOrFUGaFOvJJ7T4ShdnizHXU=@vger.kernel.org
X-Received: by 2002:a05:600c:870c:b0:4bb:6a78:7c42 with SMTP id
 5b1f17b1804b1-4bc0ecc4197mr11803655e9.1.1796763604789; Tue, 08 Dec 2026
 13:00:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207173304.21665-1-fangxy@xiaopeng.com>
In-Reply-To: <20261207173304.21665-1-fangxy@xiaopeng.com>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 12:59:53 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Xa1KgtocDBZ6GE7hsntZo_aKgcNvMh+5uHuhRiXiGVxw@mail.gmail.com>
X-Gm-Features: Aa3M54ovjITkowiIXxATwppQ1Yai-N7CexMnyM3DmOUXEnS9-OxzUB697RBzlns
Message-ID: <CAD=FV=Xa1KgtocDBZ6GE7hsntZo_aKgcNvMh+5uHuhRiXiGVxw@mail.gmail.com>
Subject: Re: [PATCH] kgdb: Fix rejection of zero-length 'M' and 'X' packets
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: jason.wessel@windriver.com, danielt@kernel.org, 
	kgdb-bugreport@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Mon, Dec 7, 2026 at 9:33 AM Fang Xieyan <fangxy@xiaopeng.com> wrote:
>
> The bounds check in write_mem_msg() compares the header cursor with the
> end of the received data:
>
>         if (kgdb_hex2long(&ptr, &addr) > 0 && *(ptr++) == ',' &&
>             kgdb_hex2long(&ptr, &length) > 0 && *(ptr++) == ':') {
>                 ...
>                 if (ptr >= buf_end)
>                         return -EINVAL;
>
> The header of a zero-length packet ends at the last byte received, so for
> "X0,0:" ptr equals buf_end once the ':' is matched and the check returns
> -EINVAL before the declared length is looked at. GDB sends exactly that
> packet when check_binary_download() in gdb/remote.c probes binary
> download support.
>
> Drop the check. Both branches bound the payload against buf_end already,
> and kgdb_ebin2mem() checks every read against buf_end, so a length of
> zero passes the comparisons and leaves the decode loop reading nothing.

Saying that both branches already bound the payload against buf_end is a
bit misleading, since both branches cast (buf_end - ptr) to an unsigned
long. If ptr were ever greater than buf_end, that cast would wrap to a
huge unsigned value and defeat the bounds check.

I saw your note below the tear-off line explaining that ptr <= buf_end
currently holds because get_packet() NUL-terminates at buf_end. Even so,
wouldn't it be safer to change the check to "if (ptr > buf_end)" rather
than dropping it completely? That keeps the unsigned long cast locally
safe without relying on a non-local invariant across get_packet() and
kgdb_hex2long(), protects against future changes where remcom_in_len
could get out of sync, and avoids static analyzer complaints, all for
essentially zero cost in a debugger stub.

> ---
>
> A zero-length write still calls flush_icache_range(addr, addr), which
> predates the guard and costs at most one cache line op where the loops
> are line-rounded. Skipping it for a zero length is a separate change.

AI-generated note:

FWIW, calling flush_icache_range(addr, addr) on a zero-length write can
actually be worse than one cache line op when addr is unmapped (such as
"X0,0:"). For length > 0, copy_to_kernel_nofault() fails with -EFAULT
before flush_icache_range() is reached; for length == 0, it touches
nothing and returns 0, leaving flush_icache_range() to run on an
unvalidated address:

* On arm64, caches_clean_inval_pou(0, 0) uses do-while loops with no
  exception table fixup, so on CPUs without both ARM64_HAS_CACHE_IDC
  and ARM64_HAS_CACHE_DIC it executes dc cvau / ic ivau on VA 0 and
  takes an unhandled EL1 translation fault.
* On hexagon, spanlines(start, end - 1) underflows when start == end at
  a cache-line-aligned address (including 0) and loops over the entire
  32-bit address space.
* On arc, flush_icache_range(0, 0) hits WARN(kstart < TASK_SIZE, ...).

I agree that this predates commit 13962ef7021e ("kgdb: Fix buffer
overflow in the 'M' and 'X' packet handlers"), so fixing it in a
separate patch (e.g., guarding with "if (length && CACHE_FLUSH_IS_SAFE)"
or returning early on !length) makes sense, but it is worth fixing
rather than treating as a harmless extra cache line op.

-Doug
