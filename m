Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451832;
	b=IhQjuHLv47izBhvGG0lfTQcYefUdqGeHs46DApjcppLpdfD4W7DN03NvETtj2VjIX7Hu
	 Dv6YZ7n92QMcoUDgvCJpn8bSdzZfAca21vvMugvd3tCAEqGnz8Aw+srpnbEHT1QsxBWWW
	 PKc8CwlsxppsEaY48yhebP/Y0adT0YPt4oW76mzXb/HTkc1rNsXvzMUwXqX63Fg6Ts5aS
	 CtWp/F2yJtYnH/1XZrmqcrEqGC6owX4h6D0UORDDDpFjgO9fSKAq7t21hrhpUG8MeRz7k
	 k6IDxozHsZl7chFECwkC9Er5cM29FKj5X2jsz2VFCdd46aI6Og69wQY8ejpX8wmeq+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oS/PhhIevRIIuZECRyc7p4rgu3iDDwgHA63yjgj3YAk=;
	b=qGmYHcLKxlWbaAJ3tTnKsQsG/FdJv6ondyNBrUiLc0qkQ+TMoYxrnG0NdExb3CdVv6ov
	 02KU4kwAG3Ra+7HKKp45tgkK+5A36n7rJgmlUHDRsB9NeJ0/D4TxhhAsLMycGlEyoDgoN
	 QSRyPs6vtWCC/29XneoKpizdtnKzc/qO5ygUUYsVHFuvSBzhP82oG8midVn3Dw89M59tj
	 RpttM7XYX0wMRAzXb1ETgIBsfnnx8Odb75LX6vngc54t9IlrBZO0k5Vh3ryrVnsxtV4+n
	 FlIXVYNWLu3Ld2Kv/IHb+M/EdlbZi4WWgGmtJtXl2f1EJGwaa3XB/jvuguWsVpGig0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+tUOHzp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06786606A696
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06786606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+tUOHzp
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94960131b30so5414985a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:10:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797451830; cv=none;
        d=google.com; s=arc-20260327;
        b=GJ01mZfojN3kf9zEnDjHlRljuYeWoZTdt+KA3DIVEjl2GulQYPUt7Tj90k5gEgUEzP
         AVYprQBwBoTDALU1oOzntvRm4tMZmqk28RyWHhSt9I7wOidK6GckWQHYp5eqsb0tvfsd
         DF22s/GttuHeh5DDkcNiOkYf5gW+TYERecpBkD4+78wc4ePhzZV+bEwHhrvZ/OgHjTQf
         rOYsic9LA/w5ADX7gfdgtVolMrd/6JlrWiqAdbcSTHwBLbQN2eEPtQqiLFOAqUz7IFOA
         zSdybIDSUlZHu9DxBOzLT1k+WkOBWFoJIafVQ8tbwDDtT95YC11yiwCLlHx03tX1BetB
         Zr6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oS/PhhIevRIIuZECRyc7p4rgu3iDDwgHA63yjgj3YAk=;
        fh=dwXfev+x5kkJGLE4Y7lazhUK2dkL2pjVHILLjpHkxZM=;
        b=iZS/TNUp178jXKm1w0ZkqaT0N131GorqUR25Pb4eoXo6Dxx+m1Qh8IoUlQlQLCLy1g
         BVwJcuYuiaM9pajhgVL+I7c3M7YgzmdH5lLowfKg9tfIdIEx3FfciRIB4INI56xFrNvn
         06gOaseW5/iQ/pDnL4MR2nz654cwm0RTsJ9XXOBVFSnnksXTGpygDdAjL1xEqCmgxHYO
         8aINkgeTclyUFJYW2QrFmcycxvdN7wj3jzkl8WsaWzPUSYs+pzflWunpMzzVUnTCkJM0
         FWOpaKsMTDvPzmyMtifiYYbZiPHvmw+xVY+Le1D1ZjXqwJpVySyBO7bUVZtxTQo9/gPD
         O1UQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451830; x=1798056630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oS/PhhIevRIIuZECRyc7p4rgu3iDDwgHA63yjgj3YAk=;
        b=q+tUOHzp7k6A8qXFgVVFsDfnKuTX0eqqpp21OjjrfN+din0JCVlGuxmv8HmwCm417i
         agXIs6XpzpHkIouR1NnioW8YR0elaXiI3HPR/dPDF+9h4+jNa0py5oZADuzJWBr366z0
         JLvn2ys/KPlQlU5A5XRsMBCKouFJ5mIGdl/1Qi+TbPCFAgiiYCx9EgEa6DzWF8jLF6r1
         p2OYVn7NarIzBLo5URwFanCwnKThm1+377537J6Ol2e16PJNkhPuKVq+ENLkjmoZalws
         jHIpPN7wcOf8HRNValk7AkoMxl4cUkcjylQimokmcT/tcxBUl16Mo72MfIf8SNOho6Sz
         RQxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451830; x=1798056630;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oS/PhhIevRIIuZECRyc7p4rgu3iDDwgHA63yjgj3YAk=;
        b=oguA75EN4H76/dRnM+L7hlpAYUrCaNDCrez+BUSrx+O5hbVcKebx+y2Y99GEr8+GVl
         s4wgHHt+OfOX7N7Xq/0T2ris9Ng+ZI76FyTrTNO1m7Q+tU8/xFi1EzdGoOPy91aObbrk
         oMrpTSVoMWiHXf7cwOIHH1xA2Jk3kKXpZI+ugG5JOgc6CVO1sF5/jX3VKLKZH/qtNMS4
         jMZX/5Lfpas7gSiC/kDmkPPg+Oo1VBMNM0Al+pdd/GYgchktBCsNLem6/a3Cqbi8/8HD
         8E121MUAY6r6rvj0fTEZL/+8veUtwcSC5Ryv1+LWaLxO287LypNnhT28+bWBVhewCbyH
         nTYw==
X-Forwarded-Encrypted: i=1; AL+hErE19lj8otofz0mUv3Ai9gjxzFFqjtqwADc6ewH5/e4Le5ox3pkHeZj6M0MZa3TRmUppMtsV6Lsw99f5oyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrue1bFGd5LUE/OVKHPvl1brUWA5BzlH5YDFTyBJ2qkSwz7jnk
	tan1IbTL4NPVYAXHYltU2U/8XCpg3VA7s1nQzgHRkuHpKC9LvhPX2bKWXidvL+UH/vppNlLq9wA
	x0VQAcWBAWFRAAN2rJWJQ8c7Y9iiSGus=
X-Gm-Gg: AZFdTZeotkl3BphWIm4IYdgaqNh4fC4/BFeTdyWVdLBWaHGsumh+spdJU0WHcDzTAjL
	1+GA9NYYjXUnEBT3sM43GtSVtNhhsY4Kp4x4AsWba3+Td4P/TuUrKJqtDgU2pDXJ0I5ZgOyFBcn
	LvDcUc/TkCM9rC4U+nKQjzPbgOa3wxicDCiK47C4hNDFNhmZ32RW+4ztGcE8RG58bB2hLQnIjeI
	CyJ//NTTGLcx8hD2ADL//S33r5S7qfP6oLpJlz++ni0/nyM1CcknWhcPhiLhsBaZhUhzCoPBz2d
	Wgup3ZLEg2UHVjH/0hUfmpcCyjv7HcoZy0EeUAdZ4JRaH0i2TUT9xYnr3//5CdoojZrutBGIaV4
	2/lN44ANtVuQ9xjgvb7D+iZRnS4LYeWZyz+mdooLmJVK6FQwcB1LKfKIYXq0HkWn8f2Nrr6OUI3
	QeLRNrHLf1RlQhXfhLQ2VAvuu++e465LVtbPX43nwlX+PAlY3gZXf7wbM6+mG4TbTAzdgEV6tEJ
	PPSeu/AaQ==
X-Received: by 2002:a05:620a:290e:b0:93e:618e:a2d0 with SMTP id
 af79cd13be357-94d80c003d6mr598450885a.60.1797451829702; Wed, 16 Dec 2026
 12:10:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <xNs8NpObr1ypcNaYPpxh6nN48YLbkqoPMwsBTEfkd8I0GTDXHmNfZvWqLn-31juVxTNz1J-p7YjAN3O08czPQFR_aYo1OFT0bWO4D6be4G4=@proton.me>
In-Reply-To: <xNs8NpObr1ypcNaYPpxh6nN48YLbkqoPMwsBTEfkd8I0GTDXHmNfZvWqLn-31juVxTNz1J-p7YjAN3O08czPQFR_aYo1OFT0bWO4D6be4G4=@proton.me>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 15:10:18 -0500
X-Gm-Features: Aa3M54r9IftjKknqqWfMPjIpovr3GhdAR1xJEdPU0aXnU6eNs64msQd71ZY7Tbw
Message-ID: <CAEjxPJ7nfjCkdKNv8rT2vCZ9mk161ypV8U0nOk4kuiN3gj_2Fg@mail.gmail.com>
Subject: Re: [PATCH] selinux: fix memory leak on policydb_read() size_check failure
To: contectforbusiness@proton.me
Cc: "paul@paul-moore.com" <paul@paul-moore.com>, "omosnacek@gmail.com" <omosnacek@gmail.com>, 
	"selinux@vger.kernel.org" <selinux@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:31=E2=80=AFAM <contectforbusiness@proton.me> wrot=
e:
>
> Three error paths in the symbol-table loop of policydb_read()
> jump to "out" instead of "bad" on failure: the size_check()
> on nel, symtab_init() and roles_init(). Every other failure
> in the function goes to "bad", including the analogous
> role-transition size_check() just below and every read_f[]()
> failure inside the loop body.
>
> Jumping to "out" returns without calling policydb_destroy(),
> so everything allocated so far -- the symbol tables (htables,
> entries, keys and datums, including nested structures) built
> in earlier iterations, the current table when roles_init()
> fails, and any pre-loop ebitmaps -- is leaked. The caller,
> security_load_policy(), frees only the sidtab and the
> policydb container on this path, and the policydb is
> embedded in that container, so all of those allocations are
> orphaned. Repeated malformed policy loads therefore leak
> kernel memory without bound, roughly 66 bytes per attempt
> for a single valid commons entry.
>
> Route all three failures to "bad" instead. This is safe at
> each site:
>
> * size_check(): symtab[i] has not been initialised yet for
>   this iteration; earlier tables are complete and
>   destroyable.
> * symtab_init(): hashtab_init() zeroes nel/size/htable
>   before allocating and leaves htable =3D=3D NULL and size =3D=3D 0
>   on -ENOMEM, which hashtab_destroy() handles.
> * roles_init(): it frees its own key and role datum on
>   failure and inserts nothing on failure; symtab_init() has
>   already allocated the roles htable, which
>   policydb_destroy() then frees.
>
> In all three cases rtk and rtd are still NULL (initialised
> so at function entry and first allocated only after the
> loop), so the kfree(rtk)/kfree(rtd) in "bad:" are no-ops.
> "bad:" is already the error label used at the top of this
> function with a fully zeroed policydb, so destroying the
> partially built one here follows the existing design. This
> is the same class of load-error-path leak accepted for MLS
> range category bitmaps in range_read() in Dec 2026, except
> that here cleanup is already centralised in
> policydb_destroy(), so only the jump targets change.
>
> Testing: reproduced in QEMU (GitHub Actions run
> https://github.com/thisisforlearn/kproof/actions/runs/48776777043):
> 100 single-write loads of a crafted 65-byte policy (valid
> commons entry, then classes nel=3D0x10000000 failing
> size_check) each return -EINVAL; on the unpatched kernel
> kmemleak reports the leaked policydb allocations
> (common_read/str_read/hashtab_init + policydb_read stacks),
> with the fix there are no predicted-site hits and the
> -EINVAL result is preserved. checkpatch --strict: 0 errors.
> Harness: https://github.com/thisisforlearn/kproof
>
> Fixes: 9f515660c829 ("selinux: check length fields in policies")
> Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>

See sashiko review at:
https://lore.kernel.org/selinux/sashiko-outbox-268619@kernel.org/

@Paul Moore can we get the sender included on sashiko reviews for
selinux list please?
