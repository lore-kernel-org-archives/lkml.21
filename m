Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898623;
	b=uGB0umoz0gAeQa3FSQiNiCFFIJPjqnr+EwnrO0Hqgbb8NVGTYvv305/CEBVKBf2Juqjc
	 zmjFJ+X73I65VvbMtl4HUtbcVRWxK0e3zdmX51pIekOf4MAw75gsAUkLEgu0Kv6t6Yfv7
	 p6VVDGYmXyZJSIbjHAFo1hFU8mp0YfWxDiAWooVGtSFOZCl1yUFPW5FsdNvocFm9fWe17
	 woT8Qf2OhU41GV75KZwZc9VO0nB55JcN46v5HX5XfDACVwKTq4zadk2RlyqtxhXd0diLn
	 dIhqg9r2RIvgLTwC9QKDFqn0rJ8h8fUJoy39Ogjy8epEgUZpEDFy8LzoRcrf30P/jmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mz3Pdr1GEFFDc5qlO7h7RSuYA9+5n3I+8Wp2pmAmcyE=;
	b=BzFceeOo0eF71XoQI6BNn0nkf921Thwe4DCFfObFHDabC1D6Q5FIMIzPEKGaS1w8mDOo
	 8EAZQJgLZWBLOlbw/x+u8TGlRQAoCOBk4Ec7nWErqnZkvg44Bnq2DVzmVh24uaSaZTIdD
	 lSW7fqzv1MjRrW1eeVPS12768EUpFbIJCTVOnspA0yZnzJActhjTyHcriGX5h8qqBOoDu
	 643c4J9NpiT9xooTn8yvfdLIs62uSdHZzp0VPnFBhK4YjTpdyYYsilK31IZxcufqHVcJx
	 xolhpZIGXQNULu4fxU6LAnVkz9CsWvKDp0rkmj1iYtb2csQCZOwznmWjpov+DqnPD4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOXWxM57;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816D1606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816D1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOXWxM57
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so12167425e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898621; x=1797503421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mz3Pdr1GEFFDc5qlO7h7RSuYA9+5n3I+8Wp2pmAmcyE=;
        b=MOXWxM57YoK1ZdAyhbBTfqwVcrAJa/ZnnMDj/i7VX0NbbnwI5WmefSquprYg21S1Q4
         A655VU36gaY8zVaZPwdM5tw9lxwMgXm6V8qs8tTnlk4iVJCu9qJZ+JpA1u+hzTZmRXJ3
         I6pIvoKJijLU96RIfHP/kDKqJBUyP9oiGvUWP8KQBwt+lBpdc3p3LE04ZyA3PtoSaLRP
         2har5Hv/WMYqwNYLLrA14wVkkjKlQOIkS6RDrei2n5BiM3IEnNm5QsJSdSLWILZJQaQU
         hAtXngAo+uyPq8CRyA7vwXSuuPUvOgLQ5BelIuccYUUi3mxmVSSZcIruISkkzStElm2j
         YB7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898621; x=1797503421;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mz3Pdr1GEFFDc5qlO7h7RSuYA9+5n3I+8Wp2pmAmcyE=;
        b=Y9D9jaSCu3nAqWqT6ryaAaqIi35upzXrDEf+e8nQA4PGAdTVztmu8tjTf/G/bnmJyB
         OGyQef2BDVT6PpJKaPIew8us3zScF/GMKnKvPhUnq866l8ymzVHvFu8Q+XwBFvndyyxI
         q893wVgQRBFzhPbJCkbSYadmtYzY0rmjEn3+tWGCg08clHLul6z7EaO/d8Kn1Q/yoKoF
         KW6lDukTikuAfo466/t0HqoIFxYCOJBHGrVgzMMcefWDf+HaVZ5SZ3BKvYxYnf4rrQ52
         W7RZGk0pZjKHAUiajxIOOcI6HbjtfcsUFxq+8JPCrK1mBIl3rDR0zb411LQFyn/Q2j8b
         dvkA==
X-Forwarded-Encrypted: i=1; AL+hErEx0nJtOZh6p+mM75uLCCvZKErWB5x9TNhSmgaK5D8uh56iA8ngB7urQINA2iRuWDKV1s1Bo4caRoRfeio=@vger.kernel.org
X-Gm-Message-State: APuU4Z9I/iQG9o05WRXmASXipH08ukzGsp+JFH5xHyf5VQq+LDMnFN6g
	Ceu6pDEgp/TRdqDb2EoFPKj6tylqvTUESIcd4NcBPM2BBl3TzKxEd9J2
X-Gm-Gg: AZFdTZeedwlJuBTKup9NGMYjfE2wICb2bUN5S2o736FC1wscA8RvW1NwcmRoAX2sMBS
	cnEBsBCv5sXhjh4Kv+f0V0N6397GMbjZ53JDYi0E4hHTz+JGToYobG7vvr+ixJ+wwzxTi3GCWgU
	ZpT8xFTFagY8gvBlm0eNzKm3N8c7lkjMbSNG1RJ5hz1WaSdbSkuPVreLwdhDmuUA50r3Ndw0sJv
	FyzX2fikI3JnBNuDmIOcAccttOdfMCH2JBhySnmo0triR6DerNhYfkgNSLnn9jfU8HyVY9fHeNU
	4wCHcAJBLlJreMDzGoC7ndFDEL8ORlP5L2Qxg9hty4HqxcnKwBRR5CeAU0tEQH7Ag+Nr0mdV7CM
	9Sc6BaKceaeb4ryBCVAmhgdNqP12rBWLBmirINu/0Fis8Lk2vOH4jf5yOz3UcKZgnZM01sqhNvv
	IxZ7HUq6dx92cra0a9p52qH6ShoUVSfjWT+3hfWhv5ju37qSrO7RDJ+BqFc58G39K6Aq+JAVv5g
	Fd9msgfNwaa4kwzODdRf5GSTGa0KXjK9QQaOw8RN3c+S79mNVo9wEXvoAAegI78iVl0BQYScwfb
	ygzXoQUrlhrpHrJl/GKlBTNwmV1VnVytN/XlXF8e9k3ePekFQ55dP1TTAN7RkmVoXyHMPPAkGom
	PLwLR4N2C7Qs=
X-Received: by 2002:a05:600c:1da9:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bc0ed27661mr105503585e9.23.1796898620850;
        Thu, 10 Dec 2026 02:30:20 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a9041eesm36230825e9.0.2026.12.10.02.30.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:30:20 -0800 (PST)
Date: Thu, 10 Dec 2026 10:30:19 +0000
From: David Laight <david.laight.linux@gmail.com>
To: wen.yang@linux.dev
Cc: Joel Granados <joel.granados@kernel.org>, Kees Cook <kees@kernel.org>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6/6] scripts/coccinelle: add check for ctl_table context
 in extra1/extra2
Message-ID: <20261210103019.402fd306@pumpkin>
In-Reply-To: <ec70e8d14112e603d61928db2b0c7a8c65290f72.1796838508.git.wen.yang@linux.dev>
References: <cover.1796838508.git.wen.yang@linux.dev>
	<ec70e8d14112e603d61928db2b0c7a8c65290f72.1796838508.git.wen.yang@linux.dev>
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

On Thu, 10 Dec 2026 02:10:49 +0800
wen.yang@linux.dev wrote:

> From: Wen Yang <wen.yang@linux.dev>
> 
> Add a context mode script that reports struct ctl_table users keeping
> handler context in extra1 or extra2. It reports only forms that cannot
> be a range limit:

Is there any need to commit this?
Once your conversions are complete it won't be needed again.

David

> 
>  - reads that yield a struct pointer or an index
>  - writes of an identifier or of a call result
>  - initializers of the form &array[i], in files that already read
>    context, as an address in an initializer can also be a range limit
> 
> Reads that are passed on or stored in a void pointer, and writes of an
> address, are not reported for the same reason.
> 
> Suggested-by: Joel Granados <joel.granados@kernel.org>
> Signed-off-by: Wen Yang <wen.yang@linux.dev>
> ---
>  .../api/sysctl/sysctl_priv_context.cocci      | 117 ++++++++++++++++++
>  1 file changed, 117 insertions(+)
>  create mode 100644 scripts/coccinelle/api/sysctl/sysctl_priv_context.cocci
> 
> diff --git a/scripts/coccinelle/api/sysctl/sysctl_priv_context.cocci b/scripts/coccinelle/api/sysctl/sysctl_priv_context.cocci
> new file mode 100644
> index 000000000000..6e3bd4dbcdde
> --- /dev/null
> +++ b/scripts/coccinelle/api/sysctl/sysctl_priv_context.cocci
> @@ -0,0 +1,117 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/// Find struct ctl_table users that keep handler context in extra1/extra2
> +/// instead of priv.  Context and range limits share these fields, so the
> +/// reads and writes of one table must be converted together.
> +///
> +/// Only forms that cannot be a range limit are reported: reads that yield a
> +/// struct pointer or an index, and writes of an identifier or a call result.
> +/// Initializers are checked only in files that already read context, as an
> +/// address in an initializer can also be a range limit.
> +///
> +// Confidence: Moderate
> +// Options: --no-includes --include-headers
> +// Keywords: sysctl, ctl_table, extra1, extra2, priv
> +//
> +// Usage: make coccicheck MODE=context COCCI=<absolute path of this script>
> +
> +virtual context
> +
> +@read_cast depends on context@
> +const struct ctl_table *C;
> +identifier S;
> +@@
> +
> +(
> +* (struct S *)C->extra1
> +|
> +* (struct S *)C->extra2
> +|
> +* (unsigned long)C->extra1
> +|
> +* (unsigned long)C->extra2
> +)
> +
> +@read_decl depends on context@
> +const struct ctl_table *C;
> +identifier S, v;
> +@@
> +
> +(
> +* struct S *v = C->extra1;
> +|
> +* struct S *v = C->extra2;
> +)
> +
> +@write_idx depends on context@
> +expression E, i;
> +identifier V !~ "^SYSCTL_";
> +@@
> +
> +(
> +* E[i].extra1 = V;
> +|
> +* E[i].extra2 = V;
> +)
> +
> +@write_call depends on context@
> +expression E, i;
> +identifier fn;
> +@@
> +
> +(
> +* E[i].extra1 = fn(...);
> +|
> +* E[i].extra2 = fn(...);
> +)
> +
> +@write_ptr depends on context@
> +struct ctl_table *C;
> +identifier V !~ "^SYSCTL_";
> +@@
> +
> +(
> +* C->extra1 = V;
> +|
> +* C->extra2 = V;
> +)
> +
> +@write_val depends on context@
> +struct ctl_table T;
> +identifier V !~ "^SYSCTL_";
> +@@
> +
> +(
> +* T.extra1 = V;
> +|
> +* T.extra2 = V;
> +)
> +
> +@init1 depends on read_cast || read_decl@
> +identifier T;
> +expression A, i;
> +@@
> +
> +struct ctl_table T[] = {
> +	...,
> +	{
> +		...,
> +*		.extra1 = &A[i],
> +		...
> +	},
> +	...
> +};
> +
> +@init2 depends on read_cast || read_decl@
> +identifier T;
> +expression A, i;
> +@@
> +
> +struct ctl_table T[] = {
> +	...,
> +	{
> +		...,
> +*		.extra2 = &A[i],
> +		...
> +	},
> +	...
> +};

