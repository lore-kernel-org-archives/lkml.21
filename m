Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929671;
	b=pBWdctbqsFaoKz3zcvV1yu27aRcnvHOKU/E/sUQXcImeQ7s/DvR2kyuBu41MK+QjU3xt
	 3UErRMDmR6TgH+VsElEiXj1bvHz6YSrbmY9g52R7Gs9kyxeIClMi/FWoWp0cuzqQxOREK
	 uVgLp0RKRd0VuyPo1N/73ZzkI9CbrESvkADbhJ3eWNOEzfqkOSHJRRFpSu+CEn3oX3USH
	 UMjjCgmqN1zeLI5fDciVBWTl4C6q0gpAeLrQlXs8BzdfQNg+c3+yM5lx+mrroI1YDRAso
	 3wzC3TKSLjI9b91c0tDr4R26GqCa2Zw38F73HtrfoQvoBSyt07gKMXf1HaFOP3VX7Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=nZu8+QY3dIRf0k0EukvrFUJ2f/GtiKLg8W6LKYkcntU=;
	b=nJjgHJatHmRmF96P4jAKYYS6Qr8hBRUrnUtDTDOjNf8zYBKsWVYWDZScTbGVL4WAZrBB
	 oUd5sI56Vy5h7qxi1yc19XjwBW4O0VQjHZn1OnBp5aAm5dUVTjc5Ve6ppP13CLOOBRPeU
	 ciZOV8AKhNs6KHROJ6hAJCV+fhyEfq/OHoiDY/i7+w2VrkKJTDHwRnKPE8XcvB81ElXvy
	 PzE0KtGqRxx1WHOrX7n6SGelwMuCk69sZBeEV8hQvPETMmMDWCSALILCB/1fUxf1ZaB8e
	 BTR3nvK3cFjWNUstH7vsfy3X0oXMYTVDB91y2gqGambJ7MStBIp1MGWwTLZsW5mMulA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sKSEpmuo;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B775606A324
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B775606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sKSEpmuo
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b0dba37a7fso75817487b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929670; x=1796534470; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nZu8+QY3dIRf0k0EukvrFUJ2f/GtiKLg8W6LKYkcntU=;
        b=sKSEpmuoSFsWKDtGmE/XcZCkv5yxPVs2BlVr8sYHY6CQHB4NQTId9Fnza0zbwAom5z
         8exhETtUsY8rzRvxANJIDaNVs/qVQEv/s9WbFjveIWWXh/qfacGlImoKCcS+q9jahZnv
         4Z/gTB+VZvmeCzlGl0d5dYS6PL5r7MvYn+zaU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929670; x=1796534470;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nZu8+QY3dIRf0k0EukvrFUJ2f/GtiKLg8W6LKYkcntU=;
        b=vUioOA5d6Msz+8EooHbTex+TiUVH2zwDaR+bH/gTbiWWzQraoR1mq+5tgX9McRyAjC
         sme4/ZxdZXJcAQviVbKdeHqk4abflX0eLm9X7SifYEcPpqLWE67+QBaZU3Fz4MBPIyTZ
         6SvV5NN4xrRYZePhGz450cC4F3+agdDjCDhCZbRl1Fq9LLBt5xvUHYdVHHoSQSrkGVVN
         t1+ZokL3nv9eFfruV6+xNy6j3az9zshOZn8MtyGWT9IjW+GeyzZ8q2jgu3WdnNv2Lou1
         vkA8VzMQbnqC9LQIjfhaWQ77UHDTA8SJENKs4MQCtoT7STiL9+MsKTbkwHzuHuDnCx4z
         B01Q==
X-Forwarded-Encrypted: i=1; AL+hErEunLjs5+zeJYnoKzzCASHB1mhYxV8rQWOx8KQe3fu1Nf3Ee424daVznL2eUu8aAmD6NNZkPoLKq6tQRug=@vger.kernel.org
X-Gm-Message-State: APuU4Z82qaEIqNT4ug0ZNjCmcj/UKcyNy78AZLTtGVn5it8jlWDf8Abz
	E4KOsYj+RuiZeMcaPPfLXz5Y+/PH2EdH7I5NLJRNXXi7UHWM8aI+sK9UB6Z76SABTzc=
X-Gm-Gg: AZFdTZctGb1vQu9eKmtOVJuJlGyD9l9LFPPFAyx3bkSGFz6rw75auv/KwbZNv0kcEB0
	zwM9VB6RniRd0ynwlm5DqnQOpqfSsO3Jh5+y9qBdrjBQCqKO7yYHC7xS2Xqzfd9wJ9SMP2T0WYB
	eSw00CpWICBd8LK1X5oYNuCJFUpjrM31WIjBMMxSXJATScpJDG4mFFf3x6W4mLC6BfWidtm1vGO
	mnoZ6WzfN507ZMF64ugoKqV4hOIcbo0548ezf9KQY0e9vTgsn/8mH9Lai4k9Q2owiCmrfeJp4OG
	WcHs8cSRpg3ovkSZ5YreoXxSEOnCsXpEfsL0U4mOXBXk0TMM3/SyKWdRiiepkLLmTerpuz5ZUKf
	xyaeNP0NBmDSbHU1l+TQky1WQTqsuA5K6wR3yeVvyzIngiu+8u+IZV+Gx6mDDMBcWCnzg4RCGMj
	UbORmtAWh9H11LOINLkI14XbSjNj9dt2+VtkAPunLl5EmoMPBYuRT1mLlhKb1d7BBbPEksn6Fnj
	BL8DTum3BFfvQ5Cx1frHYrIwnH/XSNPgL97s70qLrJTX1OxamdpUK4whaxmsiNV6Hy6Or2FPIqG
	LUkIDc6d8Q/oMJpduMQvd1Y0UirrKTFMyz2kbX2P/rWv2ThLoVjwQK+EODQgeXAMNhihthYYefg
	0F3nrB0S0RfJsHCJsePKsP6Qxnj3z8beacZaSdX/XPAlp5hhcVNp5EE07dsdjJQp8Yppfu+qcZl
	vcu54pWqkFlk/8aKZi0xOjjVbkEanZeWQ7j55UoYQL7dA1IVqBTKTLFwk0P0EcR5SjvlVtGvRLO
	V2mYW2+F1fCQOk5Rbu0Gjo=
X-Received: by 2002:a05:690e:4503:10b0:67d:a0e0:1c8 with SMTP id 956f58d0204a3-67df4425b61mr7314888d50.40.1795929670176;
        Sat, 28 Nov 2026 21:21:10 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33a1cddsm13609703d50.18.2026.11.28.21.21.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:21:09 -0800 (PST)
Date: Sat, 28 Nov 2026 21:21:06 -0800
From: Chris Down <chris@chrisdown.name>
To: Marco Elver <elver@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
	GONG Ruiqi <gongruiqi@huaweicloud.com>, Jonathan Corbet <corbet@lwn.net>,
	linux-mm@kvack.org, linux-hardening@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 0/6] mm/slab: Support selecting slab hardening features
	at boot
In-Reply-To: <CANpmjNP0cWB_670hYj7p+Dd=do1qEu4XHeW+c7sTv-MXi0UBTg@mail.gmail.com>
References: <cover.1794506262.git.chris@chrisdown.name>
	<CANpmjNP0cWB_670hYj7p+Dd=do1qEu4XHeW+c7sTv-MXi0UBTg@mail.gmail.com>
Message-ID: <awu2Qux1XD5TsFp_@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Marco,

Marco Elver writes:
>One thing that users may want is an "all off" option, similar to
>mitigations=off, should they wish to get max performance back with a
>single option. So you could consider slab_hardening=off. But at that
>point it may be more consistent to drop slab_buckets= and
>kmalloc_partition= in favor of arguments to slab_hardening=, such as
>slab_hardening=nobuckets,partition. This would mirror mitigations=,
>and should cater to the usecase of slab_hardening=off to get max
>performance with a single option.

That makes sense. In that case, in v4, I will have slab_buckets= and
kmalloc_partition= go away, and slab_hardening= will take "on", "off", and
[no]buckets and [no]partition as a comma separated list.

>But I would not add options such as 'light', 'full'.

Agreed.

Thanks!

Chris
