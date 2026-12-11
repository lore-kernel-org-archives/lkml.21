Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975317;
	b=CfmA4RWShTjArmp/J/C3ug+lqUUvWMXTnbSfrOXz70U//lhcjLUgUyeszbw42T4z+Jwv
	 zpETU5zw1agdHdvvvlPR6XihBAifHoK1hfWZ18UCexk1jcE6o6J1K5v+6Uh+UyvprscxT
	 ew9VaQV/U9NXo4cu30aUSplNkY8DrAg56DdjzHnhV0eBiyTG/aPpmy226rwZg5NHeIofX
	 dC2TeI7bxizYCWM5e1dYJT3NUC9OdMj4J2437cr1Kij8g3cTL8huiwZN99vKe3JrKADWH
	 hBu7Ywy4wwmkMoGpBkxsf9VOO/zvtQfG5QG40vpXCwJ4G4pMFmbE7Z5tDkZDE9HA62A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8GGy5SmN4wuFFeGKU7VzSNgflJJc8MM0qwy5Eaj0AWQ=;
	b=2IfE6Ra88j9rO7Et0cikL5jKEcNixbSawnjpfFwSiL7pSUPRoxoQq/12xKloP9tnclu1
	 AaJpWvEtDhDzB0MK50r5Swa5SYUpaMAPaxLqP44A4yM0UOnAKhelXBo0yce3wxXSc5drv
	 FZVqkMWej+TeG6j5VU/IjwARCgnWEeI+3qb7tFfOl7BlzxvzJ+l9+Tw3y4jVSH3XPy/mz
	 tdYyBVazw9GcCAaA/5jP77yLak/jC3Vrmnp0dRchpEMACyqPoCj3Ys2g8JF1E9CmYW8+w
	 vKpwS93GMhpEtyHRAzVPpQMMtlmdQlevSVj+FQxgSxRFtJSwuJ2kY4MPywBaFfTIRRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXH2+Rzw;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05479606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05479606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXH2+Rzw
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso361565f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975315; x=1797580115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GGy5SmN4wuFFeGKU7VzSNgflJJc8MM0qwy5Eaj0AWQ=;
        b=LXH2+RzweAQEjwVECPFe5uBA2g5jugb7gC6xgTCkLlWO0593ibolP9Xjy3duMH+nux
         HGLPRHPMfFIecIuGeVCgQjmtcAwa8JUjVxD9tHL9Pvc1QeVBPorS7aKNws9W/Hzp/HDG
         cuHA98N9DtHg3K6U2XOYzoQrS8u436lihtCB/RKmaQzFF0imclrc4SGvW9IYe1RfN+1b
         TqoGjF+zWK4ELDwNbkyxbixVuPTn4GArRIxljVv7GlCmIy2k2rG4D4BOs8MMvStfP6x1
         mzVg8bqqgQgPmmQ8pusMJ7jbDdG3U6HXIzUwkUCguVR4/u1I5bj8G4ud96ft6Np2zgUq
         G7XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975315; x=1797580115;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8GGy5SmN4wuFFeGKU7VzSNgflJJc8MM0qwy5Eaj0AWQ=;
        b=idz/cJandqDVhekVI/jCS1i3GDFV3ogdfnAoTXNUjWWKEcf9cp+tGzeFIZWEhFAw34
         d2DurRsUJMufweNmT+QKfJvbLJy4MesIBT2qPdstmHLjf+8SewWqLa5F0DJgUUIoArNT
         tnRUcxKbLSaA+1GDzANSQgoqkpgZUXzrqiAY9tAkPdwV0GgTlBXPgQGInpzSj4sxomBf
         P8+lEE1AK94V6aYCCS9ANpbIt7k91ZHB9AkR/VMPSdv3+f2Nm5BPvh8aA913wisCNmJv
         Kfy62oPPtUEGsQ2KWK5cyEDPcb6/KMKL9JH2T+tag1U11nxSV5nimKu9dT572VVcvbMI
         W5Ug==
X-Forwarded-Encrypted: i=1; AL+hErFWqxdToos7ZxFNLlZ4GN5eb0dErqCfLGXzbMOcnFzdLtcht2lTs8pAAPSuRZ7Rub0g+JoHdATcZqhhK/s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uK/h8jqIZDoOrEy3hVOkHKZAKMl8fSfLPcXJ48tdkAjxP9fm3
	rz6Zu+XwadkgUDoc9cpS4O/cHJIWv61TFEGPzLgmCr3WkR3Fk15f5U/l
X-Gm-Gg: AZFdTZdzp44+GIjbyEtinCNtAgj5WRS8sIGawO1MjjMU4ma9eAmA0D+K6PnzhfKsHV7
	aSI0T5p6QTaTH5fgBSzPRtv4BiorztqwwM4hOs5lhV/6Za3F4/5LuL9YGAOHsWotVcj6FtN9+B+
	JTEyNr4+eY7UEKfzWxlXwJMjc8Q1hVKBlw96LImxyVOUeoOj8XTh4SM9SuIq0a7gjUnRXp+H8A9
	+DNhOWMm2MSuxSolLZBgcVc1Tfju2w2UPlBPu0kidr7/rYfS2FLrbAaQnR01fCQu3AYOwgwcLtM
	lVcu3DvL6UnSUOk6jo2XcGtg4CRQpbhNMg9+XXMwh/i1JADm7d3nDPqKvwhlqODdQb+oaeNOpUX
	1C0ofv0wddfIxK0SHJtkVCNkb08fG9P5XzAxSZyMqokhy5iPdOnZnTKz/hq8HRxsPb2266OpCsx
	Kj0102U/ldIOtephbAoBnUH/y6W8ftdxEbVUysUXldwrhX8TtHXeZ6kCh9wc0CsGa003vVDqXCu
	ZcoQBJesIg7BlcoLOWU/lCXlA0oIPUVT39SD7SLgRulwh9VONVbou8QBv+69tuCepSw4Vy42iM8
	QTsra3ZmgbGFoWEEblmc+/d03Os4DwxaPor0GIIRyRz1mphLxRUb2VG8iNjdjxUK44Gx+UMkh0K
	j8w==
X-Received: by 2002:a05:600c:3ba0:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc279f8cfdmr38071865e9.7.1796975315147;
        Thu, 10 Dec 2026 23:48:35 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7836f4sm29089795e9.8.2026.12.10.23.48.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:48:34 -0800 (PST)
Message-ID: <688ed3f1-f752-4f08-94cd-44d65927ef2d@gmail.com>
Date: Fri, 11 Dec 2026 08:48:33 +0100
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
Subject: Re: [PATCH] memblock: keep KHO preserved memory out of free range
 walks
To: Chris Down <chris@chrisdown.name>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Suseendran Bhaskaran <suseendranb@google.com>,
 Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <tatashin@kernel.org>,
 Mukesh Pilaniya <mpilaniy@redhat.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
References: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 6:18 AM, Chris Down wrote:
> After a KHO kexec, the memory that the previous kernel preserved isn't
> reserved in memblock until kho_memory_init(). Until then memblock only
> allocates MEMBLOCK_KHO_NOPRSRV memory. for_each_free_mem_range() and co
> are not constrained to that however, so code walking free memory also
> gets this listed.
> 
> This happens for example in cma_declare_contiguous_multi(), which
> Suseendran found [0]. When the hugetlb_cma area doesn't fit in one
> range, the fallback can build it on top of preserved memory, and the
> pages are then handed out as HugeTLB or movable pages. For example with
> a 2G reservation and test_kho's test ranges:
> 
>     hugetlb_cma: reserve 2048 MiB, up to 2048 MiB per node
>     cma: Reserved 2048 MiB in 2 ranges
>     hugetlb_cma: reserved 2048 MiB on node 0
>     [...]
>     WARNING: kernel/liveupdate/kexec_handover.c:529 at kho_restore_page+0x137/0x150, CPU#0: swapper/0/1
>     test_kho: KHO restore failed
> 
> early_memtest() is another such case, and with memtest= it writes its
> patterns over the preserved memory before any of it has been restored.
> 
> Let's try to fix this more systemically than previous patches by having
> both iterators only walk what memblock considers allocatable.
> 
> Note that calc_nr_kernel_pages() is an exception since it needs the
> whole list of ranges, otherwise the hash tables will come out too small.
> 
> With this applied the reservation above correctly fails (because the
> fallback no longer finds 2G free), and test_kho restores its data.
> 
> Link: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@google.com [0]
> Fixes: d59f43b57480 ("memblock: add support for scratch memory")
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
