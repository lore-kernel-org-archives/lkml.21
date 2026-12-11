Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989460;
	b=mRxQFKq6EC9nBhuXKYSieoB+d/o5pxwg65kxcrd9Qr+5Tl3HpI6gDMBJ2Fw4I7yMJNTN
	 iouumNw0p1sEow2fob9WPiRMVHNtCVzEbS9tFZsyHo4fKv80Xp1f/hOnlpyQ3L0sPdn1y
	 3NAeGbdkfQoaJemC7ym9hHaiZTNyZR8RbK9+9umrszMpD0dQGD65afd1WZxpqNmvIebys
	 GaoApKqLcSFYkoA1pH38E3xa/kUiJcsAmPs3kuO4DbApZl0aTRPqSAgO+xegJTVuqO5zp
	 WNc55KSnf6rm07vyK1ofrGNIzgkWtUQgVYiuZ8EDtcl7tveEYmBhWFhhuEKC6rxGxMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MEmUZ15bndFxktT1DRp/CGFifDT6JN9RGs/91UboRLg=;
	b=jL9Gkdooe7jyyaikA7639CyRUzIaABkGfZWEGVAw5UWkJnUh+vk4wwbAgkxQYzFf9ZxE
	 GV+TMBwD/vafQBqnbHC3AmsYmWgPaA6vg2PBCtNSk10nhvAhNmOJWYqIT5yqERid8I74+
	 2he7Q0R1+lwFlOUztL7HL6xS7D5wlyGLvzMFm/6pGZwuYhxK3fhZouhDBqTWE0woYYzMM
	 GjKBZ+Q+gYjeQlx9+LRg/j7OCTVAgPzTJRA1uy2VXrU/ZHU1SeXegQNAuSEuiBNrsWxav
	 XUq2rKIcxMvKEXFTHkD0CouDTngvuY2IEIVw+FjXPcBswzaXxhH5L31kFO96oCzHNtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KjWlpe2N;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71477606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71477606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KjWlpe2N
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so8148005e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796989459; x=1797594259; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEmUZ15bndFxktT1DRp/CGFifDT6JN9RGs/91UboRLg=;
        b=KjWlpe2N5+ww7rlWYFWHZJtAiTqgWL7l2YmhOlMyrS1KKlKq9xs0NK1ufX7LPukVjG
         EeJvG5sGV7+Rg8LOKIlDCziOrPEj7HlC4M0RFgwUelsxzuOYtWvXiUgFeTCwkRM4Euj8
         m5+qO80ot5zr+55j8MnlDH+iHz3fjyE0Lp+YO7KPCj5Lj0RuKXa+WLVX/x4tE10KcABi
         M0Ng/t0CAp9f2EC3YQu0H0mDegeMUwlMizV2IXELgX0FhDzuh+VHz3Ea000gacS+L/IF
         AUdDFx0GBCILdqFOI24ZShicsWYPTfk4qtSPSKmO7V2iunupjIQ3NZFvq4QyOm3K9zi7
         w23Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989459; x=1797594259;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEmUZ15bndFxktT1DRp/CGFifDT6JN9RGs/91UboRLg=;
        b=Vqr9k28jfgoiJS4ZzBeQqesLzOH1iZV+LVukY5Pc/QXvQ/VtkQVoEQVdm8hxiJ9cbJ
         gh2uqbjL8G5QX7rPg7jPtMbqswPHx9IPS0zOcVEQoCvT8eTjtPQ+DVPIso7JvKlb6KPR
         48aA/ERQmgzp906Ynr3L/ybADO+J82OvJfYEwTfiynUoauUnFjrAMI2hQYQoDoZJWKuF
         60YPnTB43GTV1ELLBolXoVHzLniJX7q4+JM2tPQU88RERI/5A9IKT9cSVF0Hw9AlHBaU
         3WwgnPpCiF7X1K0bSc+dkL+ZerLoD82EUaLf/iR0s7UlShmlAKiQXSsM/561DEI99tTI
         o+Ow==
X-Forwarded-Encrypted: i=1; AL+hErEGUfUE3YnMN6YBjIuhqgaCRl7LN4ALA2BXN0jKqEBNmC4T9O7ls67tXDSj1yIRw9iC8bOsZ+cPsLsfznw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+G2vP02qwuR+LLLp9b242a4oIKdAkmR5viPkdksmp7BfLDaXIV
	KLPSFLwZ4Ql74QGrM1MF5L9jbPcaucFw3ZSsHy6vUeq938CKWG1i6HYIcifdyAoLweQ=
X-Gm-Gg: AZFdTZfbVAaEfUdlJSO29hWZmnkHsDSQWKOlRE9Uo/QLsakHC+XRTEVUfB+4bWO4GOx
	LVYClamFJc9GxWY2GtHGA5J5L1R3WkBqVEY7fkBQYxFgiXJHO3a9avGWi7bg9UkHjNCRt5M2uqY
	/AXLtxYwdFYH0tXxqqRuCRkD2OmZgw0zNk/GyL9e9doOk/fXKKZDhOPNRNgGM/SNzt1knnB0bdF
	5H0WsWkcM1jeaXiJ6wwmt7LzOsVNTbnwHh+QrTA4oyBFWYDA64p7i54HGCmBVhhS0CVZEaw8du1
	4Bz0GojCkjBIUpgo3LivuX/piIHBsYN2GKYJdueUkLROPQm6hqLM9dS3BWVu6l86GWww1CSYQNQ
	sYElLjdDEDLwYCJ/Zgsgsasxt3fzLK0nyzfqBHP/MLBY7wckNd2rGNfxSvzsQCdU+cznkcg14Hc
	cG9djDGuqp9i/T61iATRse7giFm1GMfJuuBfovFE8c4AZKzcKiS5ReoltCwolnzey1Z4WPF3Z/F
	KuP4kYb5KXh7Wwbk0kCVebRlOcc3LSboIymBVwPGiTiD7HREmegFBDNITrjqETObBhWBDxWSpSP
	udaAh5TmK4E/9Tt/+olG4Pw+0LLlWUTvofXSYVQ=
X-Received: by 2002:a05:600c:c0c9:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bc27a20122mr36262265e9.12.1796989458794;
        Fri, 11 Dec 2026 03:44:18 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bf1a3asm41071955e9.1.2026.12.11.03.44.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:44:18 -0800 (PST)
Message-ID: <67456838-60e7-4789-877c-fde9e922c621@linaro.org>
Date: Fri, 11 Dec 2026 13:44:16 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] dt-bindings: mailbox: Add Google Laguna MailBox
 Array
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Joonwon Kang <joonwonkang@google.com>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Brian Norris <briannorris@chromium.org>,
 Peter Griffin <peter.griffin@linaro.org>, Conor Dooley
 <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-samsung-soc@vger.kernel.org
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


Thanks for addressing all the v3 comments!

On 12/11/26 4:56 AM, Douglas Anderson wrote:

cut

> +  Conventions will be supported with a small number of properties specified
> +  for each mailbox.

Nit: a short mapping from the conventions to the properties would help
DT writers, e.g.:
  1 (RX):            google,rx-payload-words = <N>
  2 (TX):            no property
  3 (half-duplex):   google,rx-payload-words = <N>
  4 (queued RX):     google,rx-queue-payload-words = <N>
  5 (queued TX):     google,tx-queue-payload-words = <N>


cut

> +    properties:
> +      reg:
> +        items:
> +          - items:
> +              - multipleOf: 0x1000
> +                description:
> +                  0x1000-byte aligned offset of this mailbox's client register
> +                  window within the region mapped by `ranges`, matching the
> +                  mailbox's index in the array.
> +              - description:
> +                  Size of this mailbox's client register window.

Nit: since the windows are 0x1000 apart, "maximum: 0x1000" here would
catch an oversized window in the schema rather than at probe time.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
