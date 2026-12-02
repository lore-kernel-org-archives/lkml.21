Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796176391;
	b=roJz00CfD/R0jKW8pO4A4iA2uhG2IYbMBym1+a2J/oriB4pelJocRmYCiE7f35jG42ED
	 mVTicPm2e0YYbhh/SBpq+Sg/yQoKmXPCUarxPZQGe35BdOtppqg7hRraEZpY4lf3ONz3x
	 F6nLjgMg/pLfj6rtq0XJrUoK1pLKLCSS13jI+apJZdP6ukVRAV590E8uBU3UUA67AIhwF
	 hvcnafkXaC1tuYNAwYqGvY32MjvF8HxCsWtDgRsJHpi2lNjgFiyzNWSdCSFu8KnUM9/p7
	 c6sCAvJypwjp9LpXQ4Wdnn67jCNxk9D8L1WUfsvYmw19xhkwt8Isv/r1BqrUNTvoVww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
	b=Lond+eELFEtGOmSvpsE9fkM6198tZpBUUsf4/AVPD6kvuBmimnT6TaNq3B3xcoyRObR5
	 hZH7D5TQBJmgiF9vukINZqeMADwBPAfjrU8FG0Nxd4L/CVMGcKAYNQi7Hz2R6uxfWxbwr
	 5vwlNd5y0+J3EeTFu/XJOnQh2SZRjDHzFXjRsYlAkNIM/93YX2TaCYrG+ESO56ks1Cncp
	 SlihmOJVtz6FE+ULDIZhSKBSr0J3DZZ02ziCmWTXzr6d1utrKnLAm5Ksb19x/40aAS7I3
	 GL6EtAbc6LSvbTiGhBJeIUoMNAyyJMfTYEg9x7aO8XaPPwTBuyq0duKaOAqTkbWS2Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kyktcp4K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479DE606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 479DE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kyktcp4K
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-78fb1fb9508so9759623137.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:53:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796176390; cv=none;
        d=google.com; s=arc-20260327;
        b=aWS/LBQLSP6F4f4JoIX+dDBKUYH0bTPuFG4nebgpp/nsONwdHWiisTSjMjBnKR3KJi
         1IOH34dmKXXbpDw/hsj61eSAapBX7MO8X0Mh0CMY/40vKpW8cTwPrzgsxr3jE56hKOkZ
         P1+2FEMY/wHDlx/MI38ITD6Ao+OmqKaSLuvkX8nWXDoqjblrvu+gwRP3uK5E79BuXUcQ
         BxhX5rUadzHU4c3RVbaGoWJrnST5BrjWYsnwaSTNTN+sUyiVhoa6xZzHjVlFmFYgvtFD
         GE9+bbk6MCZCX+arvMieNpZmSA8O7uLA6m1/mQyNBjOYn9o+c8wrSt6pht5DDvV04tJj
         yJGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
        fh=ULgemhppC8HrdFFu7B5waLh1feGTGqqIf1GCAIiOKN4=;
        b=cmnQ+3B4JuNgxqnHoYiLQDHD2c2G+v1YDxLo3Y4Juz2Ii2DBEcQEK3trkfO0YqDda0
         NMKbrW2q+dbwEXJW4zsDzadcgvA61fP1TedFa7sQR9e8SKP0sjXErGu1V43qt208AGoR
         3MISysjbGFqsHGNJW7La9n6i3zeJ5UtVzGI4PesBteyYduSGnAXzLRy8GGrI7GkfEJ/I
         5OpmRDnKI23LFovn+pJXvOhtZQDIQGLiZRAh9VknLEM/v0DxMp6dDUwYfekzTOGClU6u
         lDci6gNHzp9THqnblGA3AV2o5XXPROry9uGk8SLxKudMknmL/zmCjGTCtrEkyENFkMNF
         1uMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796176390; x=1796781190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
        b=Kyktcp4KSUWmYE5qNkJNRbPQFAnfElF8p/aHeFj8tJl89+0s/T+BPIjLHguFqV9+6G
         Ub55AC9BguTS4G1Cte1GoV0EgJ1OZSnwCkHE7Kyryg+4wUNfT6guOnN0vIF6sZQcCeDt
         O0jFscRGlyWJsZuQkkosPP9wZUwDiWcR3hunISB9G70kww19StcBQZ7CH9oBD+wFXl8h
         91E+zRtkmfy4NKfhP6yfBeP0iLfMo16Jfwavx9ZZTOKV/SSb8FEoszfVtVUnMkrArWRD
         tP5w43KfghhJhTtBKuzB7BmiTjDWNP1PD0gHIm5QWzZ7ZOB9dz5vceITQoG9bahVmPJ7
         1xCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176390; x=1796781190;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
        b=sY7ouJCD8zW3cWav1YHY/3+hJLJ5Oqifd8HQClPaMb2YSpmCgqUaaanBCQuzXACEs7
         GR/Yij1aMUiZ7lx21NWeNL2mci3cTJxMysuj45AwRTG5Dr27KP1cRn9I4qN5f4KQ/nSW
         3OTqDWez2MXEIn6Jg39P5eKrOaDp6Pd2p6aphPjpClz6hOcs/A7mN3K8mkfqs3mk70oy
         JlZ0DQw+vUoDLXsY0dUlXELKZ0ijAbwoW6+U5zBdx+KO+cdVwV1AG+ZwcFKy5dJiZTUR
         +TlrztGHhSH7ovsNzMwUcJ/2SilVhAVocRUMUM0q6ik0Qgi/SfuBRxbae+WY2TFRAOz0
         Q/5g==
X-Forwarded-Encrypted: i=1; AL+hErEztqvGew9g29WN6JAUv2166yrJuF4Rf7jFN8Ws34WucsJ8CnT1bE7nD+mt3pb/mVp/0rhcqtKHMF97Hfo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XcWxNS1HcsLesaFjTznmH5QeTfKmQOHJWDkkvZ9IVPYMX2LcA
	MfqUoU/j8w2jIQ7qwq41oDB32j3vE8PXZh0FWt4GBdTST322k1mqm4j6OKdOx5yo45jL3CSP5El
	iOFS3HtE6oIy5pXYegTUwl6JSW0kuO7wB6xTNk7rk
X-Gm-Gg: AZFdTZf/M/XBEqrjpQj3iTcvSuPA/jnVBCm82EMmgadOFZA/Q2BSTFrYYVsZ7ngfHEq
	OdzF6PNoWbFWhPb68wtvP1/rUsl69snnL4zKHreYx0UH1J3iB1nqghxZIyNQnOPpad7nS9g1oiu
	728Irc3R7TwFhe7b9zD+gg2QsaWjFgLERNGRh9UlandxtUGSmAKm/bSE2nigXhqKYL1DHKH3VZ2
	o+BesV4fpUfxTGsliIpKaiS51QJ1DZO0+7ht7V3GkCKjSlRr4YlVxQyd1adTrPAWb+CRUcHxAud
	eLlMu2gudL+FouUyyVtBJdSuZh1sKVimS0WKvj/8AXx48vMyt+IfG/C0qk5elgTHXGubpVaDBBe
	MAUHWMN62eF3SYisibx1wQ7ABT4u2sVqkmHFh0dr11FutSQbp8f9ElEtln/FnRhVyWNxvK3g3wS
	ta+4bLiElwFX9h
X-Received: by 2002:a05:6102:c09:b0:7cb:91a5:7cb1 with SMTP id
 ada2fe7eead31-7d6dba425f9mr20886400137.39.1796176389733; Tue, 01 Dec 2026
 17:53:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125221911.1425213-1-elkin@google.com> <6afabd96-1888-43d2-9ccb-73ca6702a004@kernel.org>
 <CAC_6YktVNFdtDLsNHgPEy-8_2YfZ42mUsuXJ6OKkm=T7zFnxHg@mail.gmail.com> <53788190-634b-4766-99ea-92f1b54c0964@kernel.org>
In-Reply-To: <53788190-634b-4766-99ea-92f1b54c0964@kernel.org>
From: Elkin Cruz <elkin@google.com>
Date: Tue, 1 Dec 2026 17:52:58 -0800
X-Gm-Features: Aa3M54oDy7ynyiuZlo810zT2C4ts40GNxIXV3C1nWkcnFAoG6DJTzOupXcdZEWA
Message-ID: <CAC_6Yku6CwKcKVzCskXKVtbzLf1nA8-f+OFZEobyBAriugfa9g@mail.gmail.com>
Subject: Re: [PATCH] mm/huge_memory: check VMA end bounds in insert_pmd() and insert_pud()
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 3:23=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
> For the code here, couldn't we do something like
>
>         if (addr < vma->vm_start ||
>             addr + HPAGE_PMD_SIZE >=3D vma->vm_end )
>
> ... not sure if we'd have to care about overflows.

Sorry for the belated reply.

I have checked with help of an AI agent and they argue that
vma->vm_end is exclusive
(addr + HPAGE_PMD_SIZE =3D=3D vma->vm_end). Thus ">=3D would reject the
last PMD/PUD of every aligned VMA with VM_FAULT_SIGBUS", so it has
to be >.

I can send a new v2 if you want with:

        if (addr < vma->vm_start ||
            addr + HPAGE_PMD_SIZE > vma->vm_end )

Or "addr >=3D vma->vm_end || vma->vm_end - addr < HPAGE_PMD_SIZE"
if you prefer the defensive wraparound fix.

Thanks,
Elkin
