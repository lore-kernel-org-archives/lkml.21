Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662889;
	b=RO8INye7J/jTx3Ol/2zEEJp6EAHDAaSBVcFpeN8Tv5XS51oui5SjQTIAfVVL8blKS3+J
	 PhSLz+8bJtBtjE/+Mqop4hj5eJgPgnawSB62hzFxjsPBwPf5Lvwmgi0woY0di6EPQGa2w
	 tCaq0eskcsp9fBhpsig1tjWERpTNmQhd1mutY6VmyrpcD8uUoramjVXfxAbXBNO2Gr6n/
	 1RX9AFPlXEXt5Bn2Oa6h2d+3JFG2mftzQAklg/NfNUOc5JVB01G6wKBMsFJSR91JClKn7
	 +ISHOOSmVQUX7RHeu6j+HrDHGMSBsl6Z5bCAq1etOPeRWnEiIwue1jPz/a0jsH6MGiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XfBUnZne6K3ajRfVUFU3oPkBAitKUGXugQqWSa8CZW0=;
	b=C5RL0WEzEIxwX+4WdxzQF5r+VN4zBDpRq48xNRiIC6Fw+mrqwaJi35eNplkNijJurovn
	 QVbu+f4TidyF7WFdt6JQXCWsfwiiNOLXDoZJm+bczZEbqVXV54GLf0jLDivWTkDoAWy0/
	 RBp5LgeKvPeuv4vLF5oJrRYlgYxGPYTe4DE1mjGpHkeKEaDBHsUBHegN5XztitgF8WebP
	 8RATThod2S2FbJKawMvQ15/z3xKV6ub26Y3PdTm6B6vBM0JDa5cCog1s9C6kvigbQgPPZ
	 021jNx5Jkr6bCOBL6LhCtJb/ZQMJXxiiPtxvbPk+gydrrX3Al+R3Qx5p3HUIsA6K60w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=2BB6F9Za;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B7E606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=2BB6F9Za
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67dabd38cdfso3266875d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:01:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796662888; cv=none;
        d=google.com; s=arc-20260327;
        b=jza0Yj+/IL9sjITM33Abs3OH7l/Ew1ioyTJrUKAdUrPGiFpqOEvzVVZBrK3oGEJ62G
         GdjIds7LvnNjSIX9yDQ0f6lsGv7wzeHxrwlNbM7P17PL0fQLLpzgxqARfDDCmWVl8anW
         r460eCji7p9jLl4U+l6vjA8Dd3oHXmA84KBAZcG+B2Uon7KTtqq/WCzQVRS9lHfPd5Sj
         9yzweUM05eq6UpQ2A/Av20OImGqp07Nwa+fR0ennDmxdF2Z730KTTWwfqViDW1vJVE0g
         kVhLRnfTLjdN//2BtkBk4Fqc6srSku8UDNm7bB0mlJuu5IXbFLCdzy5JBKf19tLZVE/A
         Swww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XfBUnZne6K3ajRfVUFU3oPkBAitKUGXugQqWSa8CZW0=;
        fh=tW1IUvlHV6GBCZ3VsQCRyuqzaslmvL8B0JiyeogXAeY=;
        b=Rj7GThSf3wKRQzyAAmToX+Rl0AnDrIyJrka2D94zpM+hPHjnLW9c18CaXJ+Fldd3JO
         QUOzt0xcr6ydOZTHpF1I9Qy7+9xdqDZEa8kJzrNj4hoShFqu80D6Pg0hJywZ3bwxBQaR
         ZBMFyV4bdnfflomZWT2VbB3Ki+J7EMkq2UGmfnek855rDegWkr2q6FzWd6ZCctjMn9no
         0cx0Z9c1d394e2ZDIMtU5+U9Dx6WUvbUWFVf1j4zOZ7a77ia5oLXR+w9W3hGUZvmlYDx
         ZRYlx6ypoHNcc95hgvb5t8CJdkQk2IUrhw8v0cOPimEevEKEHfK53LYoQXgGKiL4hk8e
         y+Iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796662888; x=1797267688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XfBUnZne6K3ajRfVUFU3oPkBAitKUGXugQqWSa8CZW0=;
        b=2BB6F9ZaRFLI9YO3iLshDOMc1dw5Z7lfCltE9qRiCVEfB7IoBe9YqKiEH/VAf5aqat
         w+GQ6K/PtEJ3bieUMZuQp05Cr7JfRv9ax+JwbWZG79EmfXOUc5uun0s7nEjoNfsxm21S
         WC0Ns+yEFEFo8BgoyyXtAxWWnpKwF2DLyCzCY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662888; x=1797267688;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XfBUnZne6K3ajRfVUFU3oPkBAitKUGXugQqWSa8CZW0=;
        b=Cl5U6GuJLojrkGHCcVTN91xT7FRQmZWwIEWRSEj+EYqIz4DCQXDeF59glnQEgL6s/x
         gY10oqmprQh6mRBFRW1WDTpRrO3/4JSaMxiwIXHQHpJUKv6c9o9v510kLm0CAipxeSzN
         zBBAKGrJwKzxdQgKNh4uKdMamiE2wShkZtFrTuWVLkIbxc4WhyFBAygfH0xJckST/XqY
         vx8a/hRQ9ZOoE+02s/bS809oq5YKGqqHg74DTuvcyBKDnXEQWIVpRfIyHNKySmMRToK6
         BifckjRADkZ5+q6fvWPOLdFQtrrm1bswauG57HCPsxzjRFwTcJfif6yvqEJxqSy5jOMy
         hE/w==
X-Forwarded-Encrypted: i=1; AL+hErEbxIWtZdcK4A1foAhOhlnEASnMjfD46jvNe2ooyfo6w4HLcS/8aWNkt3bW/2w8MruIL6M6KSYNPydrBbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzL2AfmZ+kOg1IqzKH8EUzIB4uLG1sdGPXNo0QlIVbOQfK7J9o
	YiGlD3Xhe7Q5GQJLAGaINyVIoJPOiPZXHvZnnVdg2aWIBbIA4SB4o0xTV5H+xAMB1NKFTrPy4OR
	gB4vl6k8c2ITHCH2STakL4+P3iBg0oDdhwTHf8IYdLw==
X-Gm-Gg: AZFdTZcJdoTM32mloe/2uIlKs6rvB6ogkruNoINdeAigeukLgE0U1I26PSqwN8l1c/y
	SV6VU3IElw9GTCHM8RqIzl9w5hDGZQvTbIKwtxTNHz9zxoutODY0JD7axLUv4VTq5C38yCnDG/f
	iR0vCLo9jdaOhGLp1GigAJiEPhjhNIZEezBLRhK2shvYCffD2A4YWhpJEZbFHOmrjVpAAsspmYu
	i8s9NsOjHxSB+OLurfDmLGydcsdFmLRppnc7t9Yv3CUz9CYzw7LgQ+0vlZSvPSGialh49agG4kU
	WAKLi8JLFktlEp+l6LBZY0MP1WUIgX2axtE9rmiao+qBSmJ7Urd3ncaTcKU/dFQIATpoA+pJP5p
	TFi0sSpNSLZv46LRL1EvpJ7xC3rR3J9duvXpNTnKmOWnVTFIg2zTnBmgHW6CE6hVbB6SWug==
X-Received: by 2002:a05:690e:128e:b0:677:d419:3a54 with SMTP id
 956f58d0204a3-67f6ec4c6f1mr5528869d50.28.1796662887769; Mon, 07 Dec 2026
 09:01:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-2-irogers@google.com>
In-Reply-To: <20261206190053.3584-2-irogers@google.com>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Mon, 7 Dec 2026 09:01:11 -0800
X-Gm-Features: Aa3M54okk_nOJPD94HYB_pfhqyOl9agWsHSyy2ySOSAYkJAN4PSMSGLJ8enyDR8
Message-ID: <CA+w=M=Q0k8srO8UV=gdr9Y89ASEU3gbC9AOGoLJfDLKRp7cgoA@mail.gmail.com>
Subject: Re: [PATCH v12 01/12] perf symbol: Use dso__named_symbols() in dso__next_symbol_by_name()
To: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ian

On Sun, Dec 6, 2026 at 11:01=E2=80=AFAM Ian Rogers <irogers@google.com> wro=
te:
>
> -       symbols =3D dso__symbols(dso);
> +       symbols =3D dso__named_symbols(dso);
>         if (!symbols__sort_by_name_read_lock(symbols) &&

The code change looks fine, but I don't think any case mentioned in the com=
mit
message can happen today.

The only caller is map__for_each_symbol_by_name(). It first calls
map__find_symbol_by_name_idx(), which calls dso__find_symbol_by_name()
and loads all the lazy names.

Freeing symbols_by_name doesn't unload the names. dso__shrink() only
drops the symbol table when nothing else holds a reference to the DSO.
The loop holds the map, which in turn holds a reference to the DSO.


If you respin, it might be clearer to describe the change as being for
consistency with dso__find_symbol_by_name() and dso__sort_by_name().
Either way:

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
