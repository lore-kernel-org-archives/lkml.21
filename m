Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806728;
	b=zJSjfQOjGBL+v7WrRCXcCkhZ/Kul8sW0gjV/FI0XFSu03J05wbwjPxz/1vCTmROflBl+
	 PZwVxINCVG/6AKbL7NQ9/dvcWK8gOa7Bvz7SP7qX2dR3vstmQMJRhVv/BPP77Y3ydfkhx
	 uyD5pDhFroTHtYotAfhr/imqLrgXe6Il5Ogw06+EZFK3X5YPoXv0pCUjQxiTR630IYi3F
	 1Hz+YqwkZP2otAuwKz9NjQ1BcieE9Ii381WPCyCnaFbakLGrAiyxdhgfKvcSH2u5esRFS
	 SKiSgfAotwcaqJHQCzUrTd7pCO/Hi5oX3CjY/acQ+MNUetSiZFNt+JS6bmblPtZHSQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=F5gRfuEui0oQRU/YdLyEiA+9shyiEun+NngGyvucub4=;
	b=Tt6gJppXS9SqXjzV/tHF3Dve/NQW71YNmjhOR/m3AtZaR2nsiRg63aCr+mW7pdHdgcSV
	 SREhlooeniGRtk8+yRFp5KWYH2AsOQDDx6AA4FBG3utwY4AlcM2gqMwBQbPrtVdG+owll
	 J0A0C0u2ajLgQdHCClEWGOVUDvjsdbIVYTvtI6lQL/4ubFUeamgapFUcsgf97qwrZ8XP/
	 /IFSUIaokn52HGHSBTQweWxpK4ziF12WyxyEPAQ6Eqn/RNzkVfne/U9GDhBVwiZwCaj1o
	 J5BaoMo6YXz+lbG93fbn+L2ksUggmtrYnDSKmnphnLszowms0c4ZFqDDbafnobYXrrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvrWlN7V;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EEB606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48EEB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvrWlN7V
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so361453f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806727; x=1797411527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F5gRfuEui0oQRU/YdLyEiA+9shyiEun+NngGyvucub4=;
        b=EvrWlN7VBlaPBtFv9KsSPnWpoKXtOp0uG+WPzYaiA1pBs0ejrWYisHFi7pa8tq1lPa
         fKbIlXz0UES32B9ld8BscuUnZkq4ilwSKvne6iem8il9KP5i4mCdmlyq7yCv/2WFnG+0
         gkDCNlmAHId88+BPCApJwAYAVpZT8kEnwa/fIhyhVCClERqFrarZSdtdKpysV8u2q7NB
         eZf2dNWvxTvBJEXQTYDT8PPo/BqHNTSwG8yiR2qJurC10pbcN3+zyp4vS1MQjaThX1GS
         y6H4p9fQVRJb4gUaqYp644sJg9r77dzVQrrcWl8Bl3ah1QbiC5KJb0J4zpm9i3eOI36A
         TdpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806727; x=1797411527;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F5gRfuEui0oQRU/YdLyEiA+9shyiEun+NngGyvucub4=;
        b=h4sXxHfJ6jLR2sj9ZJ0jCHzvwR18+zsTQ7mzpQ3JMymvsLBgHkktwt13Nrv0mfm/Fb
         mCgS9NSO7QVhPWl0Sz5ypalRpqlFSYqX6mmcKPTnqsEhNmgP+681kz3KGOGSZGcsuCm6
         +V10UvT6rSINtEngSqx8F+6cwY3HiM16kazdQBexoDWnXhYbLYPCCQw3mHWII8Mr3pPL
         OcoS5Q4XQjY26O5USyHAHbVuQWM6E7o6iKiWMobF5Mcwt3qtkHp2MV95FScjiHmOb4br
         Yrv3qbCZ0dMO+zMwafHBwBlj2T/cSxbVGKa4ZQkLmwk/CnLG+DOjL6wbKB6cJ2sc5QZJ
         7Jng==
X-Forwarded-Encrypted: i=1; AL+hErGnJ2dUxQk+0ctes+9IRIkoko/8d+/VhuisVg+uwbRNg7KxjzcelGdkg5hunMkdUhdXevz/ldijzOvxqnk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kcR/qGaZDbcTqQKGB8i9EFlwr/IdmEwZQlCOqvZ+JS8NNvN0B
	ENXVF3kYvO09dkGFVQlFzPZDyu+zTakBoL0CXgZV3DrGWhwKXFzpVvRR
X-Gm-Gg: AZFdTZe16j3lN97moiUBjjuNCFhASW4F+viBT8lQ6qsdUnGlmj/Od66lik7mj0DJ76D
	wuSKG5cgbtnkjWMYzutcjqi2VUlQK2fSXMFLzXggNfUQl7tsVeF9WhKo51+B+3m9vUorrF99qsk
	f0GrFj4zhPJKnDX6JUl91S2LmCtYVtMn3BXp9i0LWGhvMbEcLp7NHmo4uRxJcKeKtFBAPqosr2I
	EZu3wHG/jG6s0vGFuDVAA5YTblFdAp5r2E8iDEieW5bIeKdQ2l8QWqV0pt5sSEdGrBFEgw+SZ1b
	8xQGOdI4BGpqQZKg91SehmIKOhJNQtv5XPK78UrHVgDNR+UqEaoPn7l4ReRWkSVfBKI5QZ3rLmL
	egiXUXOps0uNm74Wno9WivnuWkGqso9sl7mfuSqIhXhzN/AobNoZfnOtF8Sevs/CsZPXNsAGG/0
	F8N7FRvJ3likjhREjJVsm0ou6JoW36QwQJ6pc8tjX1qizt3HvCZ4idMmFq3ChoWSBg6BX1tlB9U
	GLSteaPEhCCw6PzIyLXCy31+9UatoW0JModpFNn/V5aYkQv5nQow16H/8YRNysMBPdGKeBVYFFe
	zzhwAzJjsy+PpOH+iUHfqIKNNWuUcRrTpT2x4jiDV9QErhd9mtzGWQUjl2qKh05SeXuzHwqgfqT
	L
X-Received: by 2002:a05:600c:1d28:b0:4bb:e92c:f0ec with SMTP id 5b1f17b1804b1-4bc0ed26b15mr35109515e9.19.1796806726492;
        Wed, 09 Dec 2026 00:58:46 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d90bb9sm15814415e9.5.2026.12.09.00.58.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:58:46 -0800 (PST)
Message-ID: <eb32df19-c821-49d0-85c4-12c4840d81cf@gmail.com>
Date: Wed, 9 Dec 2026 09:58:45 +0100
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
Subject: Re: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in
 kvrealloc()
To: Sang-Heon Jeon <ekffu200098@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>,
 David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 5:58 PM, Sang-Heon Jeon wrote:
> If SLAB_STORE_USER is enabled, the requested size is tracked and
> kzalloc() zeroes only the requested size.
> 
> But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> the requested size up to ksize(p), which might be non-zero even if
> __GFP_ZERO is set.
> 
> So factor out realloc_orig_size() from __do_krealloc() and use it in
> kvrealloc(). Since realloc_orig_size() returns the size of big kmalloc
> objects, remove the zero handling of orig_size as well.
> 
> Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> Suggested-by: Harry Yoo <harry@kernel.org>
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
