Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639047;
	b=iWa2TrpNwDREsQ41jv7OHAbnFjdD3mV2zABDeh+k9XZn/WQc6QlNVbnvnBfBZyiIhcCQ
	 u/N7oYXj6+LSamWeoU2FKZGQF6qQ4hFvGy0rHcV9NwwOUCP3izz18gAZ5ZmpwqgX8d4T5
	 5LGszaaG7jMq7V6RVUG3BAgfhitNL/6X1pFMs/Ud7q88awDl7+u0FFooAzpmjer1sjBXk
	 PGLo0lzY81Zi3fthyYU2B88Q/IkbbDmPWcqpZ2GcmHbm6RMSdisxZ6cdvzo8OUoAF1Z0m
	 YeJ4khEelFGemG27b/gK0edsONK+IeHq+JzL+/aAq5jGRtS8MDyV7dZq1ZrYqmIuM9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Lo57cjm4M6YmQuK4skSDQZxmTCTUdaisvrAIa7XUe7M=;
	b=WA/wg2K/MwPAhc+EjF2WeEJfFYiJOMuytsedpdspxRD0+y88ffCGiKizxzrg3zrv+Ynt
	 6EscW6Hj4qBgeBchwF/YRWgshWkM9ydyy5pdMi6x7v+SzzK4lS7+pc3LOEeY+Mn36EGLd
	 7qCjxshByYk6rEX8Zs+BMsC3gqPMdRxH0MV93baZ+LcZ+mSchGIKilOdsDzwQVzK3hJKM
	 8aIOOKMdBSIaOoh4WyJFTulXgL1yeigP0YLhMRzM81/cefdR3yhSIDj+wDIGHrVTz3FXO
	 1otfy1LXRsn3H3yipAv2TY6fD13Mi8aH4MWAOPRfy3tLRbj+cORZDsSJ8qqNIVrezOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RRN8AqxL;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48F3606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E48F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RRN8AqxL
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492f0a1b685so2750429f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639045; x=1797243845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lo57cjm4M6YmQuK4skSDQZxmTCTUdaisvrAIa7XUe7M=;
        b=RRN8AqxL4Dw4jxkcMD3XKugfVPUqyQxQzFp/7i14jcH2gTUevoaUqyJTKB8vnEpTUJ
         jR7FJUm8zVGx+dncBye/7DNWvxARGOxuke32F/B1UBbo180EWChvnZyIT1ESCQ0vhU3d
         Hm+CZdq1+Uh6DQkYOMXgNgQLPI5d54GdF/LzO9B9Ayjek1G+n1j42TduKWNG88Je35A7
         wdJu3F0b0Z1CQUjkcMcTBfxXQMdN5dWx8Aw5TMJE0QI/fGogZ6wx8gT5WA1/ur/jItZ/
         4Z74A1drHKNRHvUXT0UNm7oUKrsKO/LwNo5qFmhdw4EnTegsoxDuqNBivu8XrjbvZpGu
         /mhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639045; x=1797243845;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lo57cjm4M6YmQuK4skSDQZxmTCTUdaisvrAIa7XUe7M=;
        b=rUL0AHTJEM2UPrIGOf0du3KVkbVj0JJumcBo4y4VRJHH/jwup3gR4Enw9+CmPC/Tem
         Q6z0SjJ1lKC+HDiyA/5Lhvn6i5ntLNhEx9y4Fy5kTJPBEJUoJxseEPezjIyKNjhiDrGP
         rvT6wvXNZpZ28vva4j/JD/okXI04qHe8WE4xd8P4vrSZoN1gvMiscCvC/2ZwS2PbANw/
         DPpyESZ3mQod/ajYNlLR+gKIigEcJ/d0uec9TPGh47fht/I6+nE3dlgPyh8VMXtFgQSL
         pLzubg0JmIQzZrNTSPGTXTDilKe1xDujx3qICDfv5lpQeMbolLjxlEQRBX41gJQzCvF0
         IDUg==
X-Forwarded-Encrypted: i=1; AL+hErE853SgwEE+J7Kp2DsUkLoi86xLcKheMzjbcHNxjh7paLHi/qh+B3wwB1oxz9n6hqty0qfF29oExMNui5s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGURqaLFIJdnG3rPDrap6IxpDDd8r3O5iFASvC1OP0LHEePNEn
	glpaMXfOHphEoxODpZ/+F35tmeK3kv0rKWSoVwNlI7ynrN4EEQDfXL9l
X-Gm-Gg: AZFdTZcFt1gEbq8ZW3bb7Zs/66ty7aP2bTnplQ3L0WEQt/OeAIeFai+gLYKCNbYeL35
	/MO1Xk5P5rLdqEe35xVgyy994V7ZKI8Fu7lIAm5WFqnb0ABMPDE1AODm/I7p6hOO6B8Qjs6guX0
	RbJ/JIhG8K3uKWHcv6tLnImgQ3QQQxc2leIFDre8KL5MGXTnKWW+HPhZeWbwJf68CYT0kfyopDI
	I58BGP6+4X2rZVtdxhlREp19orUD7Bf29DNhyavQ7gYN4YLeSTwzDSFeQJO6TBC2Glgs3bLNhDZ
	0U2svTg7jC82iwcZHuV/yYBS/oQKWhI1oK3sOTOImZUxFDrqr0nkqyYJdA5ZzMT8E+Dam08rsRY
	pR0sYnkEp7rISx2OMvXbkvQ04mDkh+T91gG+2sUPpJhRmHkX9SaYaMENyTsMZg8GlqXYp9G1whz
	ThLAYkP0E42mj4t3F8DcMQ61U5HhcStYGjE42tJ3SpI6cXEZZWQ+rNWmo2X/i5bIOzf5Oq7RRK+
	KRPXTXcaFRiq0YNG5eMmsocKzGW9VQi62Cp2jmgqd7oktPW/X4l+YvylfNB6PC/dp0ObXTneLL5
	hNipulDUhW0oKNjZCxYcwOzI9CZP7Nci4fArR/QJYakeZHsdSivYHB4=
X-Received: by 2002:a5d:5d82:0:b0:493:f3f2:2241 with SMTP id ffacd0b85a97d-4d1e92857c1mr20227562f8f.23.1796639045341;
        Mon, 07 Dec 2026 02:24:05 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e021sm22712243f8f.50.2026.12.07.02.24.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:24:04 -0800 (PST)
Message-ID: <98e3b90e-5e4b-4a25-b106-26611ad39447@gmail.com>
Date: Mon, 7 Dec 2026 11:24:02 +0100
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
Subject: Re: [PATCH v4 3/6] mm/slab: Support selecting SLAB_BUCKETS at boot
To: Chris Down <chris@chrisdown.name>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
 Marco Elver <elver@google.com>, GONG Ruiqi <gongruiqi@huaweicloud.com>,
 Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org
References: <cover.1796415960.git.chris@chrisdown.name>
 <eb48b4b725265420361362019100cabdd1d327fb.1796415960.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <eb48b4b725265420361362019100cabdd1d327fb.1796415960.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 4:09 AM, Chris Down wrote:
> SLAB_BUCKETS gives allocations with user-controlled size and contents,
> like memdup_user() and msg_msg, their own set of kmalloc caches, at the
> cost of the memory for those caches. It can only be chosen at build
> time, so hosts which want it and hosts which would rather not pay for it
> need separate kernels.
> 
> Add a slab_hardening= early parameter which takes a comma separated list
> of options, so that the buckets can be turned on and off at boot with
> slab_hardening=buckets and slab_hardening=nobuckets.
> 
> kmem_buckets_alloc() and friends now have their own entry points, so
> building the buckets code no longer adds a parameter to the
> kmalloc_node() family. So, let's always build it and have
> CONFIG_SLAB_BUCKETS only set the default. Kernels built with
> CONFIG_SLAB_BUCKETS=n still have the buckets off, but can now turn them
> on at boot for the hosts which want them.
> 
> When the buckets are off, kmem_buckets_create() returns NULL, which
> kmalloc_slab() already takes to mean the regular kmalloc caches, so
> nothing on the allocation path has to check the setting. It no longer
> returns ZERO_SIZE_PTR, which was only for kernels built without the
> buckets code. Neither of its callers checks the return value.
> 
> slab_hardening= is intended to dictate every slab hardening feature
> which can be selected at boot rather than only this one, so it also
> takes "on" and "off" to switch all of them at once.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
