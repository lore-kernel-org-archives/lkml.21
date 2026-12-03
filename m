Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796304293;
	b=lBprmAvywyxyUOR3uSS8seojZ+SHXAGWbOqCsgN9Ayl/QMFuBnaaArGCtrL5x8+z0/Mi
	 Rxz9/BgJ1CYlWtCsfUpIRuzPK0sUVp1/+lBEXGAPx+KqPskkDQiQHT/ST2KRY3obyawey
	 /RG9HXWKpSJJqMHzC2bWgDj+O1Rc7cmYjNSx0iJZyHc3BHpFFewDm+E+HmnsuaYj4MG9j
	 V4LPRTdJ0ZSkwhCZnbmYON6fS09co6Dyk0L7Ap8Wa9Pz6LxvxtYe5Tmfsjng5tEj1CJmU
	 9H+Gf+tbwWKHb5BOfT61CHdKzCXSILSiPys92K5plZ7Pb5YyqopMFyWXbm3BKSiI3AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ref+vBDdTFNTQlkYaDQtra/JOWEWfQblxhbRKjEbgNY=;
	b=cQwrMX4CQdjd3P1vVxs0bzTfpBbg6Uxl3/oJ3aYJBrffFOvJtLwdz8SfK1V5bs4nM6uu
	 J7JCXngB4sUmMZFqWNyhHejFN896Fe0+kzH2xQ8nZsaihH0u/z2FKLe9fcveg/nv/3Zi0
	 27kRvp0qSHu2X6/q66/lS2qoxkTU2xxJX19FesJOWqAiIlwU1qx1KmiS4nVnaxJxVti7t
	 xhKwwbgiuCVPZufamDKJ0EfB8O0Q7CVVQ+siGs8EVygWELfzCaJYXvue/Y+AISB423eCl
	 I59BIcQo2R9EZFjplRC0V2tzCOJIorVDrO7zO49xULCoCTjxbZXfoFPP65U1moMFI/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nY53ZHEr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5F6606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA5F6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nY53ZHEr
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5118deebcfso2161113166b.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:24:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796304291; cv=none;
        d=google.com; s=arc-20260327;
        b=Is26TyuwYlPeKEtkwdv+kQGcLjG2VyJDJROx29y0ihx0XcTknMCl2jG/1TbKKFS8i/
         xQebSkQU7uM5kRtTrA64NW4MKFGj4cr6wY8TYY5T3jwfR9O6m8mmEEyeENl0Va69aDPg
         knSqKKDoaK/KLj9t8dFcBNyx8UFnJ7k5SZlq7SSTRPjGWvi3Z+w2w/aaSG+j96NfGkeM
         J8qflJjXoOBuHkx/pj7cQUZWM5CuuoGyFZhfJEHER0g0WyEod0r0syzq/y5Jqa3kNVmZ
         6Mwr/viNoXyyD62/JWLi0qgKm9KHqTQK/t5Gm7Ir3WwXPL1MAdjWYIV7jEoGSoSIUHzY
         OgEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ref+vBDdTFNTQlkYaDQtra/JOWEWfQblxhbRKjEbgNY=;
        fh=W+6AizYgMJ9wNhLLMu9/dq8V0vNf8JQhhSJcEXPDUEM=;
        b=EmKovwVsGVFC6tYTRmRLpOt5orFRE6lVqDR69rLsqg3bCj9IlnixBz4GXf17pQyprn
         hbB9+3h5YejGdas+humgjcOAh8HjCZ+3IYSuHuJmDwr0hrt9j52+YtFDZBl07VE2h43b
         vJFKdkLrRpLzEtHJWGEOk2YuZYFPHDdvqBTyZISf+3pPBk6zUTgxUsE0JUgl3TDhiIDK
         4vXl8yVQbE5DPcEeUuy7b11FsaGgIQJe9WdpBsFxBK7cfkRtSR5xYwaPsDEuouah1vSZ
         KSK/gOIHzx+eiUv27IJbMh3XUfk59ZxCf0gkST43iU14ft6x89gGJcE8UrAUpmn8rDja
         oyUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796304291; x=1796909091; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ref+vBDdTFNTQlkYaDQtra/JOWEWfQblxhbRKjEbgNY=;
        b=nY53ZHEry/+lHapGICWP2+s1MTYBP/5CJueCUhrHWOvTuqTYhuXmSmBwMg8N25WAVO
         snOFQ2OszcqblCRkpB4ONNVEVnzvpMZ7rPLDtLKdBEfN4dzZRynBro4sPXObzuYgIEEb
         SglyY4mkDYq0dtoZP0fRfkhZup1u8s5AklICoaA4WVBh/Rt2nRyIu7R5a47syZXbSz5W
         MXq4a2qyjMGS08Vr+4FG1VTcgnoIGBmyCAHgiCgsr+6TI6ZQ5WWiB58X5iv9LnbQGj0z
         prFifSQk2eu8SEyuQg0HEQCGrSHqrZyPTJVvWaYEyPTSWswvoonzjhUZEyJ8zTDahdMR
         g/IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304291; x=1796909091;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ref+vBDdTFNTQlkYaDQtra/JOWEWfQblxhbRKjEbgNY=;
        b=yIcxEw/Uk8/JV9hDk39699lktBApwggIl4eflt45kgasLSJbJgn3Ah6CKBUt9evkIM
         fM9rdWQY24XXpOEY1RxbkG0TyUDNBj3qva/2TAL4tp0mG79kWsf6NhtSnDmj+y0C1Cex
         u6uATAoyTGnTfr4hqrgBCM5KdF3qYXtioSsKJtqR/f+II6GRXbFcxasdaQ19O8CPMGGj
         zmS8RlbkOe9DZeAQFzvyX4wNNezoHPfrfwjb+3WZitrsz8JPgdEb17C5tun7TwqglVhl
         av+lkp//eF63GPzhShyBy+js2CviUSTkr6aH9w5K0QErZnRD8z9CtLWwbM36cgYK7QTC
         edmA==
X-Forwarded-Encrypted: i=1; AL+hErFkWi6EUh7LJA9zCLeZMpwgsy2bmjBR3VfDec2etNgldclYKgVjR4YgeepBJfSSLLevG+aRk6IctvBfRX0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hFyIYk6659Qo73E+E0dVMl1rMFaGWd5DpvGF0WoLEjd+o0mnI
	grE5J5jPz91vNTTd3d7R1uphnQmL4+eqwpGxVgeQ/1ChB57mbm3CofMpjhSFKyQRHAKN/NSu//t
	LL8UlZThFQdxCvl6CUvnh8ZFpQ7/7t+/9Dd5GXq6P6g==
X-Gm-Gg: AZFdTZeOx+6ugTo5cG6p5yIR+gSn2WbSa6QaZaFZyhXYaSqt8IoqmnWckifVB5CVBns
	e0dtS4f0G6bt/KZqRs9OEp0L5U2XooA83JPw5VeYgc+7vSYi+wL8wT6qj0yUXZWoAatTroZK/3v
	Z1QYu5V8V1q2paD6pS4r8OynWt4YH9bAkVfN5j36NQPjb13GEIbmDat5I0tXHeRpqqAkS2KDVpV
	dwvbu91/sUX6brgNZVs8p/i3WfKbi2Qb3DVveneuYXWYRDLVOIiK8hYcoinxVhQdTIr9+uHn6sl
	zQMDv3xkK62caUXm8qSyIqcn8oKjktOlkCS6wPQmxBkF1BFAUVa1YHO8M2zajjHPcLw0odXkZAz
	SBOOY9z+b2UzW5mSSE1etURO+FSol6Z+Q2haiJVm+CyYn1/+TM5RedugL27QufbhAKRaLvw+hnj
	q1fnjymEsFDC9zOnDIt0BcFOeJOoQ=
X-Received: by 2002:a17:907:e00b:20b0:c4d:22e2:1a2b with SMTP id
 a640c23a62f3a-c513a47e2ffmr2397588266b.1.1796304290574; Thu, 03 Dec 2026
 05:24:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-b4-libceph-upmap-primary-v1-0-247b0a3d2e13@clyso.com> <20261202131101.582425-1-amarkuze@redhat.com>
In-Reply-To: <20261202131101.582425-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Thu, 3 Dec 2026 14:23:57 +0100
X-Gm-Features: Aa3M54rqqJKbR1nQ8eQY8BdqIBRIDNtk0kC_LDDeWJeuSOhx2QzFlSeYvki8tvM
Message-ID: <CAOJNxRKztW26Ge+hyycvdesoQPnbhm-Yzw1=qv-1JmONdNiRVg@mail.gmail.com>
Subject: Re: [PATCH 0/2] libceph: support pg_upmap_primary (the read balancer)
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks, both points are real.  I reproduced each of them on a 5-OSD
cluster with krbd and fixed them in two new patches that come first in
v2.  Neither is specific to pg_upmap_primary, though; both predate this
series.

> When pg_temp keeps acting [A,B,C] while an upmap-primary update changes
> the up set from [B,A,C] to [C,B,A], even a read correctly identified as
> sent to replica B is not resent.

Right.  PG::can_discard_op() on a replica drops balanced/localized reads
sent before same_interval_since and expects the client to resend on any
interval change, but calc_target() only resends replica reads when the
acting set changes (Objecter does the same).  Any up-only change ends
the interval, so it does not need pg_upmap_primary: with nobackfill set
and pg_upmap_items, a PG had up [4,2,0] and acting [4,2,1]; moving the
up set to [4,2,3] (acting unchanged) and reading the 40 objects of the
PG with read_from_replica=balance before the client had the new map
left 28/40 reads hanging on the two replicas on current testing, until
left 28/40 reads hanging on the two replicas on current testing, until
the acting set changed after nobackfill was unset.  With "libceph:
resend replica reads on a new interval", which checks
ceph_is_new_interval() for requests that went to a replica, 0/40 hang.

> The new incremental decoder adds a fallible allocation after the live
> map's epoch has advanced.

Also right, and new_pg_temp, new_pg_upmap_items and the others already
allocate after the epoch is bumped.  Injecting -ENOMEM into the new
pg_upmap_primary decode showed exactly what you describe: the kernel
map stayed at the new epoch without the entry (also after a later
unrelated incremental), and all 31 reads of the PG went to the old
primary, which dropped them as misdirected.  Making the whole
incremental atomic would mean staging every part of it, so v2 takes
your second option instead ("libceph: get a full osdmap after failing
to apply an incremental"): the map is marked invalid, new requests are
paused as for an epoch barrier, incrementals are ignored, and the
latest full map is requested from the monitor (epoch 0 subscription)
and taken even at the same epoch, after which all requests are
recalculated as after a gap.  With the same injection the full map
arrives right away, the entry is present and 31/31 reads complete.
If the full map cannot be decoded either, it is asked for again from
the timeout work, once per osd_keepalive_timeout, rather than in a
loop.

v2 will be:

  libceph: resend replica reads on a new interval
  libceph: get a full osdmap after failing to apply an incremental
  libceph: decode and apply pg_upmap_primary mappings
  libceph: advertise SERVER_REEF

Thanks,
Xiubo

On Wed, 2 Dec 2026 at 14:11, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> Your separate "don't assume the primary leads the acting set for replica
> reads" patch addresses the non-leading-primary replica identity case.
> Even with that patch applied first, two issues remain in this series:
>
> When pg_temp keeps acting [A,B,C] while an upmap-primary update changes
> the up set from [B,A,C] to [C,B,A], even a read correctly identified as
> sent to replica B is not resent. B can discard it after advancing to the
> new interval. Please resend replica reads on relevant up-set interval
> changes when the acting set is unchanged.
>
> The new incremental decoder adds a fallible allocation after the live
> map's epoch has advanced. On failure it can leave an incomplete map at
> the new epoch; a repeat of that epoch is ignored, and an unrelated later
> incremental need not restore the missing primary. Reads and writes may
> then be sent to the wrong OSD and stall. Please make incremental
> application atomic, or invalidate the partial map and obtain a full map
> before using it to route requests.
>
> Thanks,
> Alex
