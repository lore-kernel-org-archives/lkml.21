Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240934;
	b=gKMGU2zaGcA6T1VcO/FsRNdXIgMg2InyJpNoA0UNw1TItOeejL0iFrBV/ot75RpfF9Tk
	 fpJqb6WFWYOU9JRKwu0j27oL5QGmj6wZYYrJGQYLA+0VUaQ9aicgtZV9Jy2ArkDd+wxm/
	 HUJuATpPevMO3G3gHSOFCFchTZJZ1xDt37iI73wqcwaXkxEvWADBbU5A83TV3POyjTmX0
	 nWvJ6U4fM4cSvRp/Uaowt+IJEqS60ORVQ6j/h1lNkxwWzEy3qP6NPosRNqn9BZinMGFgu
	 A9TV0PyrLDhFbkFnkgUWDbQKHg3Q3yodIbXz/eudYgkv0YYm4NrIE99LRzSqYPszOXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=UQU0HDRwxXSmzLL0aUD2BKkkuahs59x3sRJ7BXxwPec=;
	b=V0gPoit0jLoLTmwg24NY7jjp7UjnvqP4Q+nsBtm7LdxBz385TXCc0TU/PGu512XfHha7
	 HVaXp7eif9zvDSIUtAEhTRU1YQYX8KV4ztPiHPhw02L8lTj0PCc7axQtE+Vc+IXyQldj4
	 KNVEoJqMbFDdFDG7pmcbcjC6WOd3/pOLNX/4eIrMpp0yoGrF/q2TE2Cjn7/P+s+JeOe1B
	 09+LQRrFPCqH5+O1G2dhmpooia68eaL807aM1E8HyIx24gvd3HdwjVdnb1Yle72cRIagX
	 WFCk14igw/4fKx3++faMyosvABQe6Skqpbg1m9RupstzGWJezqgtKa+ZJwHEe6df25Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aSnvE/kq";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBFC606A335
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCBFC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSnvE/kq
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0213202fdso69511075ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796240933; x=1796845733; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQU0HDRwxXSmzLL0aUD2BKkkuahs59x3sRJ7BXxwPec=;
        b=aSnvE/kqMSIgBqMOVRCKiplIdKbG3sMI6rM9IW3e7zuRikj3kaPwwfTU+uB4zh3Fre
         UluQgoNOQy0/NKvWtXGC3VTvEnD85i8h1FCmog0S1uIhCei/NxCHq8C5220vYQUPgYYe
         3Qh6/NAtVz61ygHmo2HXr06TW/aHbg9c4O50xq2FkY3yhc20vP54hSGtb5ujeTixjAhT
         qi+X8/Fqy/fILRoTqTXOvzxo7b+kAzSStZo+LL1fn3v7AaeHRuSBeljrxlsvDUu1ugjK
         P9hPLAlUd4V5eAgjQu7dkIE+Bnwgi8jD4TGOs9Wn3kCmSPcYdYBSK4mUR3ZLPQIaF9x/
         koEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240933; x=1796845733;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQU0HDRwxXSmzLL0aUD2BKkkuahs59x3sRJ7BXxwPec=;
        b=kIFgvtQNSrfW0pbArJrB1BiVpr3lK5kOAGMlzrvIl0PDCA/0m5odM1LeTV341FbjZA
         wCmhF1U6yso5+Z8yv5+cxUmJZyyMN745k/TEUNd0Ggv5lpviPHsrISWk3TCyswWi5E66
         UnYDcPsJhYUZKqOlxi9rJpV2GbzWQNKuNXcfwSmE03Y5mqIR4PMVO9gJ/yz4m0yXix87
         TjGSQ+iFzg9XaWW3D92/wmUPoq8GO02O1hHvGr4z8Q1GtZ7+X/B4s+0yfFtwl5B5dN0A
         uxoTw8vNf2YzV1hQxOu15qchrvMjgs6sBVXx0Dlgprr7iCkc+B67+P3bw/5Gh81mF/U2
         7txQ==
X-Forwarded-Encrypted: i=1; AL+hErEzclYh4rLeopstek4ZE74aUNE7XVF0rjPyuf1vpDtBhb37uZE6Ui8zvHgrm+ckyfyfX8Kxp8kh6o+8CFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8apvSFISFq2fF9j6Nu1s39Z4oBJMayrq+USRwihhwj9XKV7fOE
	c6Gx1ppeGCCw51vtcoIsFV6Xo6X8n0Ue0MgnCQrDWQWnUBzhu6SLUA9m
X-Gm-Gg: AZFdTZfKlZfygzKpFxJHFu6DCsgeuP5ge+y2b0zO6LVM3sg8ztijuoVbM3/XvIidSd6
	tjjGlDP7SRPsl/4fhGCn6vuuK4A6xMyIwrtOLfnwxBOiRrvLjCZONy1qIjtEeHqv0UMWO6OlaYN
	lcgCF4ObESh28hldCn68C27k1Mmp4v2xRhDXQY659/nE3ZYI45pFFjLy/O/K/aWWh3XdUXoDQch
	X36ehKB8I5UEbQ0esQv+VBR+OcCtl/N7N/lZSxDKPvPoOMkmObL3dpfE6R0kKgKusFvnfDTy1Ve
	beNgWmSbbf8RqQ4uHUC/dDmtLpfPbJxvnH3KYLX1ZcIv9ms6DaKbuIXPxj56gIRJPUdDUNIOAk0
	rnQeScH0dAI1ZXeN4ndZcKL7I2ccqbRxGf2qI1/Z/2MedSbcMUS60daAsfvLgZIJXsCD/6xzO7k
	hhbXnfwL04IWnHQEeMgYfybONuWEz5wA75T5nCJmtmZZfnw44gu66ZqVCF8P1m+ksyGorsvq0TU
	GQWKFDlvsvu+8wUvhV/e24RvtTOpkJo0/TLiB/FC9EKHu2EglCLK5uh6WYsqiAWfxJ7HZ6YXFKp
	ioV7is4pmiEdnBZ6a2JcWjnyhKPood2eCxApUciuWVuuYjO3kKCAane4WU00mK0p/9eUQ7tqtOK
	81lk88fi95cEGfMbMhPsZCD3uDEGJV3B+CQ==
X-Received: by 2002:a17:902:dacc:b0:2f0:25ea:8fc6 with SMTP id d9443c01a7336-2f03f1a47dbmr417558905ad.28.1796240932811;
        Wed, 02 Dec 2026 11:48:52 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42b1sm206137875ad.17.2026.12.02.11.48.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 11:48:52 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 19:48:51 +0000
Message-Id: <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, "Vineet Gupta"
 <vineet.gupta@linux.dev>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <chris@chrisdown.name>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, <andrii@kernel.org>,
 <daniel@iogearbox.net>, <acme@kernel.org>, <yonghong.song@linux.dev>,
 <eddyz87@gmail.com>, <martin.lau@linux.dev>, <nathan@kernel.org>,
 <ndesaulniers@google.com>, <morbo@google.com>, <justinstitt@google.com>,
 <llvm@lists.linux.dev>
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
 declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
References: <20261117220824.609017-1-vineet.gupta@linux.dev> <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 11:03 AM Andrew Morton <akpm@linux-foundation.org> wrote:
> On Tue, 17 Nov 2026 14:08:24 -0800 Vineet Gupta <vineet.gupta@linux.dev> wrote:
>
>> and GCC warns:
>>
>> 	processor.h:232:36: warning: ignoring attributes applied to
>> 	'struct cpuinfo_x86' after definition [-Wattributes]
>>
>> which -Werror turns into a build failure.

It's a prep for GCC support.

> Sorry, I've been hiding from this patch because I don't understand the
> BTF stuff at all :( Would it be more appropriate for a BPF person to
> handle this?

The BPF side is fine.
It's really GCC behavior. clang does fine as-is.
It's arguable whether it's a gcc bug or correct behavior.
I feel the latter.

> otoh, Chris had a good look at the previous version so that and a few
> weeks of -next exposure is enough.

I think it better fits in Nick's build tree, since it's about GCC
and less about bpf/btf.
But if folks are fine I can take it into bpf-next.
