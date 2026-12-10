Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898593;
	b=xgXGOrTysl3qvR+0v7n6LoGJsZ/D6md8V23bPOW0o7IKU85CGxuv7evHfK9XlleRyCyi
	 zEiFJ9PXxaAeprY7Z3w4ZWWFDjTT6A76PYpe6fNoxVr4mqWcr2/2csfXv/TwXP9fVKrrh
	 c+GadQc2wcBofsI8nGdWVLlwkHbWCj7JjNDDGXThWFgoqMzohW2+oaKpfy+F9BQv2cOqp
	 aCMYUKieTvr2LzBwLoa34FpAhXfarJqlyqNkWukMj5MgQhrHNQJ7MsUYf+9dIShx8Vh/5
	 yiSTzSDBO7rNTGhoGG7gUTj0Dr33mcSxJn8skYEpVyvUYkWNagMKl6v8U+x1zY36EHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
	b=3vNMoVHkaF2lnN+X/nWylR1qAS9dU7viSdG78puxTPCnUZHhMGP4RgA+D8hzqe3w83pC
	 X0EAGHjAAYFDW6UjLd3ym5msMegDG4K4bz7evHnII0hy6zX5feqyOO2IYoMgSCZ3aCd9n
	 Re7X+QsT0R25KTVxsbU7WRpQJP8gFgnCsinLyCyX862Pm2OBBkS8vmod6n4QLuPmU9lFD
	 8N/4XagutIXKi+PI5Y6+/c1CHUxLBEzhW38FfyWkqV2veGj8wxy4PYwc1FBjn0B7P/Cf0
	 70VJCj0H6scZn8AnvZt76yurVF+dbl3VHuyoqisqpUO7DhF/vX92iKAugl6DH8pxU1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=x3pP77o4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05E8606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05E8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=x3pP77o4
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99e1babd683so213476241.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:29:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796898591; cv=none;
        d=google.com; s=arc-20260327;
        b=gl367hs2n618Z1R39i2ZoPL6+hdR7TWFnVhzFgXXIZi/1AG1KTDqG3EYLP2HnMlfYA
         TRXJdq9FWZWdnbVSOdq3A8E69nN1+LPvtY3BPzu5BeQboRTwWgZvfSrw2UTjeTWMuhpe
         UopvraOmlFUisYvK6K7tb5b+ZCJ0Tvvwy4eWtJVcNU2ikRDdUDqT1WoqzRAZWMDYDq0b
         Uyb2JwAuReGFQgajwT9Kkbus5llGHz5DvM+jBw7BM2FdBVhL4qg2kDnoivbeDrqCNqrT
         1/Z7lP6q9PdJuelXs8sZj6cYFulnXTxB3xAa7yhYB+Zp6M2h+JI9ZIVAI82eV7tZ3Nqk
         2XLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        fh=XZyx89lyNCIrum4OUcZkgRInYSuy/sbTWWuKlE7cohU=;
        b=b692Ta5ONBfTc69kkVNq1imT6tQH/+tlFbDM5Vyy9AjYD1xzp+FmhEWzkrGf1WuL5R
         4SDWoZvq+49zonZSYizRUXASwihz9TiYjmqBqTr1cAypX0RCtDt1M9ovTproDibMYIbi
         Bw4v1UYmGIzjmErtgmFIoIpiNqO2VKV3jP2URmIX2dpfG/qOuAL1R9oUS9qQsLMk8uqg
         B9JsXSjNg3xtElBvp80HzpnO8LiTlhRyaZi4RPOVlDe/MY0NwHiDrv3XJKa1SDDYlQFg
         Ub/E3+8fG8nv4rYSfiXwd1neK7nNSh/4g+saBS5M9KMBILX9TbYrwcPUlQ3AErvtqqIU
         XTog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796898591; x=1797503391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        b=x3pP77o4rp6nATuPJQdrj9Z70r2F/ViYu9sKzGYTelPcV5zS5+mwVpN++oDeFo83Ir
         lWYn0f1J+68UeUX10aPLBfOcPjzhnovtBpgAFH85bfMql0lEzef4QmvRn5b5Is4VW/JK
         LmIjZhm5Hjb3T6fwN187utEPgZTamMysidfVA5hsZBMrcjsLncxj3mHgdHTNFIS4FmpL
         zw5LzQTN7zx96+SRVLNnx7XiRvLcLn9hqqo6Hu3uFwWcf+GoHhc9I08N52sm2OrTD5hQ
         xR146W2xYI6uq+kDT5AaiVumOynVXnxyNoyhoP+SXN0Bv+fzz+C49Yasku4K4nUv3AJX
         I7Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898591; x=1797503391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        b=eW9BmiLopIRzZGYe7kGZ5/HoTMykrrNo7DlVza2jJa4KVRgtt/bDGOAar3ug1RDRNc
         SjKMgmWG8cvnWq96EOBl7/jg2An9YvCbrqRvdPlyOxjfS6zexKPHoxdi7Z/u/53FlTAv
         lW9+7xnVBohtZ4jzWPuknfjQSviib779JsuUFJdZAvA/j0wYsAXrhUHh1Fqp5xmO58BE
         aVm1MT3DZYa5yb4e3g+u5vfcDXhVRZXJfhIkAQHA/qqNgAB7WQ8xfkVXkoyAMhUTAlPl
         QoivZGkcv73hVm2UcJdqoIYQlxC6iqWRlUNwXycWOQ2zRd08TB2O3Q9kFh52zs+bPO0j
         bIXA==
X-Forwarded-Encrypted: i=1; AL+hErHJoff+RAt+k5Lj+SsGxN8gvWIg06vqFs7VkG0abny22wkR6u6uY8xNQVMaMKORhWWNTr4H4MCnHYOxEYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHm2m0ze48ytsRA0DbN/Wq5kZjvD+Hsz4IF5mpoWpFaAFJyeYdQ
	eJusuWeK9QMFmHapPmwMfj+ZqViIRMFrIjYtFKO85PraYtsiu7F5EqFDEW8VPPnYP4aSFwvlZ73
	NTIGCQEJ2I06/MFzdWwAuhbivB/fynfqcKvriw38gcw==
X-Gm-Gg: AZFdTZeBiJWJ7oMl3wvSm3NmR+p/VdhEw5SNeYQ2RwIYfLhhP5Iw3ZSeQo4paOte67e
	qnNMIxvnMSveUt9QK0kBowDNlGB2cncL7e/Xlq4WfcrRe3kZugCI5bKjq4UAZyTnhwcOUTlhv1f
	TP4Z8RRhcNFuxxeyQcWoQ5K3ssC681VeGgBQjisalgcUzDlly3GjZqTaOG5h3GZzjKpSRNvXXXB
	oSSlk1uIPmxNt2f7FfY5m1qRFyqw+8TpYuYp1yRtddP2HbVnqA7cLZeZ8vvh1322NwQskdMYcvh
	m5to2q2cPle/9fO+nlZdVYnjlLpIxicoj5HIo/7VIY2Uik8P8YK0g588BisbABWMO8QIS42+J1C
	uh/JMT7P/gJMmOXwMK6udTCJH/1hniMa83Dr14EXkggZQMxunsJixgSp+5QZj3JKrKB3OwnilQX
	FjB44sw5HHFA==
X-Received: by 2002:a05:6102:604c:b0:79e:373e:8216 with SMTP id
 ada2fe7eead31-7db488720cdmr2713409137.0.1796898591662; Thu, 10 Dec 2026
 02:29:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
 <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com> <axoQRC56lORtFIO3@chrisdown.name>
In-Reply-To: <axoQRC56lORtFIO3@chrisdown.name>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 12:29:40 +0200
X-Gm-Features: Aa3M54qN3Tstp3qRunNy1hl6Ou61XqeUkKQNvxdJGbYF_NbjylcLgylRjAhf9Zc
Message-ID: <CAF950WKMTpNP7avSL5atBUHw5civm0erp=viMsQCAzRkpXMX0A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] kho: allow disabling KHO at runtime
To: Chris Down <chris@chrisdown.name>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:36=E2=80=AFAM Chris Down <chris@chrisdown.name> w=
rote:
>
> Hi Avi,
>
> This doesn't apply to the liveupdate tree, since 19640f652acd ("kho: use
> acronym for KHO .c files") renamed kexec_handover.c to kho_core.c there.
> Could you rebase for v3?
>

Rebased.

> Avi Kivity writes:
> >+      for (i =3D 0; i < cnt; i++) {
> >+              unsigned long start =3D PHYS_PFN(kho_bootmem[i].addr);
> >+              unsigned long end =3D start + PHYS_PFN(kho_bootmem[i].siz=
e);
> >+
> >+              release_cma_pageblocks(start, end);
> >+      }
>
> 13bc8f5913b1 ("kho: count bootmem in CmaTotal") in that tree adds bootmem
> to totalcma_pages, so this needs to take it back out.



>
> >+      if (is_kho_boot()) {
> >+              err =3D -EOPNOTSUPP;
> >+              goto out_unlock;
> >+      }
>
> While KHO is on, kho_fill_kimage() gives every kexec_file_load() image
> the KHO FDT, and kexec-tools uses kexec_file_load() by default. So after
> any kexec reboot, this always fails.
>
> d5c7c18635fc ("kho: count bootmem in zoneinfo's cma after a KHO kexec")
> already fixes the zone->cma_pages part. It looks like skipping the chunks
> that intersect a CMA area would cover the rest, no?


Will be in v3.

>
> Thanks,
>
> Chris
