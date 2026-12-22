Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963611;
	b=wEJ2XysWUovhptdGYcb3CIX0AU4osqYd8SjgNmGBXyVkGUtlvt5qSt0VbO/LvPZb9gGI
	 THFCOp5QMHiPMYm0mE8UapEix8BZ98ZmDi51x+vUBIKQPsn0yIMnw/Mik+VNin8JcTdpu
	 jxNfYTVPzh5V6iiauma8MtH9+X9SAAlTJpOhHM/zk0o9ZZa3qcLNlvhehsUxK2dFVZqty
	 kU7lMkwfIg6leKkIxz97mQyWUvKn3hBJX2XAl1lIsxRRV3LVFEYN4eKC6ci4dUiaGoKCe
	 kHzfKirerLUF9QizaIsQh/nHWUogt0Ui6W57Tr4YZ5xFGSb9Krf9l1K0iIDjaJe9dlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZhqqmPVa1WWn4L/Ea/PUYYP2Dkkvhg3NHIPT3xYZPog=;
	b=ttjyz6B5quctXNyBAp8nrTR5gCWLF2h3gxXe6KGgCaAtZy5YATpBZFxTK1nDC79LAajh
	 EF4odErA4DYdVtHfJmPK3pFS8XzLRbKH2uxrYUENObky9OaAfCJ5fjiqXZCcwU84yo3K4
	 39sdQ8N30sEtFCdSEMRQA1w5nurG8z3dk+g6WZbmY/4+mnFRFAUAaGwRE3BrVn22b2a1R
	 N0AsFfGJYMUTtHFQ8h0dddCjvK9cDs9cWMpKqOlsxd6yCyT/MjBZC141DzMlTPMnFXiq0
	 KLgTv0hD2ZNPzFCqfn1KatjOZ87u5fncJIAxXSQg1J2iSTFmkiFz10mZkcVpmiUC4iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=voz7EF0s;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9E3606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=voz7EF0s
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so762856f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963609; x=1798568409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZhqqmPVa1WWn4L/Ea/PUYYP2Dkkvhg3NHIPT3xYZPog=;
        b=voz7EF0spYJ/QqQlort9Yrp/NWb3bd6AVhaB9zj3UwpMGaRWH2zzrZCEoXIMjnn+YG
         muKpOMBaEBKkFNi/gUsiYAv4T2g+pnf1d1pDLUmUfNrRXuzACMQRUwxKYIUmY11WH6Ac
         5cDlGi7nRgimLzsvMWRRXrHPUzScVyWX5dwx3y0E8iKKqsO+6y+mXHSVJsfO9qkx9qPA
         TsgEbZLWQCp2j7NicKli/7kZjLGy4AAH7AxlqFBYdgfG6V781UIN9ytDrRtOHd799nl4
         /8grOpfmobSsDw7C7n13S25x1TEQ6Z5RaaVcmFMuKFk3HP5FRvxSOKivC21+xU/wQmd/
         pLPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963609; x=1798568409;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZhqqmPVa1WWn4L/Ea/PUYYP2Dkkvhg3NHIPT3xYZPog=;
        b=Z6O7zPCpL3SVG52pzGmqUwf3TL9PB6Q2e+HNdUgmGlvluKV27RY/p6SCvVPPMsxNpB
         ug22jogXPF/Iww/Tys8ILW3H9c3yU3x8GELO75h5YgPcNk0RkMYvXnCtR5hPTomusIQy
         PVPp5PGZbpFA6kY0wEPYZQq+kHFOFMwR47vJIvrSLPclPmoBLxRRQKMJBI8hMMo9PzeW
         m18Nap4WpPfOqwdZPBc36lg7rjUSZht83u1Z2Ish1dPCTa6yBw7qsZneCDhRlKhoTd8X
         tIeaHtGYx+xoxpudjG6dU0uYsobQqZbX7+GkcxrfVTWqonbYLq4n6CDUXv4s83pWurOt
         Y/fA==
X-Forwarded-Encrypted: i=1; AL+hErFp0GV3fG4j0zGQngCd//cf/1D+P+iJq5VrJujN8SRd9BQ/QgCNLg30FGwpeG6mWymLrl6+t3pHZOfM10Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw/MSGhuMSlROKULKPCfPTWitfXdzViMKNNel1Pp70SODiQhYC
	R35jw0SRBfGjWZ8MiB+VRi5q9YMqW9+UalPNNA0QQ8P3H0yrMicFLIWK
X-Gm-Gg: AZFdTZcXPmo10ZwZamzRa0m27zFYBZ5poaatJmlSWYoy8eh9Zud9S23X/SY1TV99Jn2
	AB8/F4mgaBgKafVms8v/vT9s5tlK35oKwTXHDMKd7WSwIPKl4rb5mWF4JGlGjLEpZm/wTidkoIp
	UbJdUyxFxt1dmIqvZdA7AcnmrRFghnr113AaIUZfe+zVoCDQ33E822Nz7HbE88vlyN8XYjJSn4c
	l+Xwpy+5bFgJg7xn9glAvQFmlrmP/zM/XK6g0jl+MrD+0ZPlkYDeAsyG3EpXrDXdcz1ZW93gXgh
	ZejXePd6oz0Wsnu091p4kzh9aYZqCAGMC7DpLm4hy2BRxxTbh5FFeTbDJWkIinS9h+HYvn2GHDo
	MuYbaxvdO0WDqIL8M9L2B484iKQC51z5V0bTDl1eydHEf8pEIUn0o7DvECrlmxpZvgfJtmxZ4Nu
	a7HbD3ayIEXghMr2ODx82euxBQRPwBq5XQpA6IRbyBYaNCcu/7/wr40TFt82kq8+wN9GXiMBLRC
	Gxyjbvzo4xS3y2jqmBhgnc8IfqjdHT+c3be1For7DE3Ho9opiNsxSLi+gfN+Roqx30/jRM8ohgS
	wTt9ciC5Bbpc/fFJQiVkDpg2uqfmfc1PKJT0P122VzKvTrhKlXawKZ24x5lNN4daxqHBb4m+XHG
	3jlMt
X-Received: by 2002:adf:e013:0:10b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4eff7c29f96mr5889236f8f.25.1797963608725;
        Tue, 22 Dec 2026 10:20:08 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm71752f8f.14.2026.12.22.10.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:20:08 -0800 (PST)
Date: Tue, 22 Dec 2026 18:20:07 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 maple-tree@lists.infradead.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 01/45] tools/testing/shared: take the word size from the
 compiler
Message-ID: <20261222182007.3998be66@pumpkin>
In-Reply-To: <20261222031645.121343-2-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
	<20261222031645.121343-2-liam@infradead.org>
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

On Mon, 21 Dec 2026 22:15:53 -0500
"Liam R. Howlett (Google)" <liam@infradead.org> wrote:

> The harness defines CONFIG_64BIT or CONFIG_32BIT from LONG_BIT, which
> shared.mk reads from getconf when it is not set.  Where getconf is
> missing, the generated header says CONFIG_BIT and nothing selects a word
> size, so a 64-bit build takes the 32-bit slot counts with 8-byte pointers
> and every maple node comes out larger than 256 bytes.  The kernel test
> robot built the vma tests this way.
> 
> Ask the compiler instead: __SIZEOF_LONG__ is what the objects are built
> with, and it already follows -m32 for BUILD=32.  Stop with an error when
> the word size still cannot be determined.
> 
> Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
> ---
>  tools/testing/shared/shared.mk | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/testing/shared/shared.mk b/tools/testing/shared/shared.mk
> index 5bcdf26c8a9d5..4d3c530617856 100644
> --- a/tools/testing/shared/shared.mk
> +++ b/tools/testing/shared/shared.mk
> @@ -34,7 +34,12 @@ LONG_BIT := 32
>  endif
>  
>  ifndef LONG_BIT
> -LONG_BIT := $(shell getconf LONG_BIT)
> +LONG_BIT := $(shell $(CC) $(CFLAGS) -dM -E - </dev/null | \
> +		awk '/__SIZEOF_LONG__/ { print $$3 * 8 }')
> +endif
> +
> +ifeq ($(filter 32 64,$(LONG_BIT)),)
> +$(error cannot determine the word size; set LONG_BIT=32 or LONG_BIT=64)
>  endif

Why not just:
LONG_BIT := $(shell echo __LONG_WIDTH__ | $(CC) $(CFLAGS) -E -P -)
ifeq ($(LONG_BIT),__LONG_WIDTH__)
$(error ....)

Should be a lot faster - even without the awk.

David
>  
>  %.o: ../shared/%.c

