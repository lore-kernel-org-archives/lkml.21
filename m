Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797551304;
	b=SU4QWaCelEb+Mh+ybT2nYrKMCTv21d/aDCUoC8tY8EkvHcTnpKC/0ujv3wcTwnug0jlf
	 aUadOa2mwQgKOlJ41nCKSZBXJs5KUge/hzLkpt97i+iXmWbOmrQINyBWl9g4SnuvyV7r8
	 RnVWXlanLxOoPBh3Dih8bEVwNA7+hwMk2JamjSNdSpwLcyzWge4Gx391Uxp6xFmT65bFL
	 3ofpwj+nu+Hxq1oR/Keg4YLABNky6vqi6EY8Nc/Qo7X9EzHrPQijiXbujHUrYAq2Etb2z
	 fD+7E3zhTkj/BdAYzBTf6a4AGB9uChe3nOdug1Nq2VCKs4JySdrFGb3sBNdG42fo3XQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vJBC5cs92m226jLjspe/hNtqWBrH0Hf8GmodX9QBrfE=;
	b=nVjQzbJC/QyCVrefZdPclWGZzSsdm3ztUkNdI19cDqYYjdZjDNB2w9RZgS6Mh2uAJyq0
	 l1kKdDjA46Yc0nDdmsknQF6nxeCZyPzuA/dYrIy7rUBl8TjQk0qkVsO9Y8Yp0TqJQbKvq
	 CaQckkXEjbgqmMBUumH945neCB3LDJ4MR6LAjmAwXDInWwiRRndv5MTfkuLGUQc3rQbEP
	 JtUP/LS7QE3qep9SsnqBDER8x3N2tCjhZdM8ggtmwG9rb5q/JXakwStDA29vMzytr61CD
	 sK9LKwg3O+ZKzaiDc4562s0mmLj+1zp8j+yDA3upkefsIP3ZFL3Food1lIG3qkLN+5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="peJx7/Ak";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87092606A68F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87092606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=peJx7/Ak
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-680c3a138dcso892810d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:48:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797551303; cv=none;
        d=google.com; s=arc-20260327;
        b=BqJu2B+5xW6EJiepXgM7MMmaQIysvb7ZlsoaQF7mO4sV1K+wDwmlLzdOkFuPgWoRnb
         vOfkyymoJWaYKTx+fOKNFpGjVNUqWUm+a4pzZ/8RDsagY7Q1i+3mJvp8oLtJ2YE0mJrp
         zzo8GVGrRAvKAW1fhZZ4leCGgSB5MEzEX6WHe7gqyCTBozutz6E8e0NloAc7ovZkmqlR
         qKGcjyEJawD1OSmAsCPUKleY+CPXL61Ghw2BrnMknJLXC7hK4HtiweAkorku390EXK5m
         /P6tzAs8XwU4COyneyPEQledLCAp07Dcv12DrAaywcjibpnkpEnKr1eT10U/U76Rm0MX
         ZKLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vJBC5cs92m226jLjspe/hNtqWBrH0Hf8GmodX9QBrfE=;
        fh=zmLYr1VqOiitMKOe55zeBILgLLxZhqVtWNzrJv2JOwk=;
        b=PVcfMyrUIDM1P6NMAb3478q8Dvx7/vZG24FfKDanAyeNkGrrUhyYqdoV8/lgvyuKzb
         p1smzDDe/ik06t/jshk1uREhw+VLd1ZW/ZOnGh/9icpTBHxk4NUNid5FMHUjlVWCtq8s
         J/9p5r3k1EcSEbrFfvgsix40j9I/lnw66R0ujP2D+4qiR4813pt5Z5oYCiRPF7hVJSO2
         T4r6OCHVMZhCkPO5cXI5sbmj7bRjmKpcGFyXPrxAnhHbDNTZHcIbFzme3zikUJxRUR3m
         Rc7hAu4VIyZvsqjha/Wp0T3A0yflkkidvVITUy3XlM2vk1dfphXCRjI45q5VyrTYc6l5
         HCJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797551303; x=1798156103; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJBC5cs92m226jLjspe/hNtqWBrH0Hf8GmodX9QBrfE=;
        b=peJx7/AkYQCoojGUtvIRlif6sKxML5RUm6XsKz1nA6QkAuZVu7AiFqsO7kBoRoayE+
         j8b4Kh7TNYIQjYzX+XA8pu2Bld5rw/bRjY/fQwEHJ595jwR66XTaTUkEE2n+iWjSLERg
         BOevnhdm+o+/2FF6Cyb4Owjx0Rpb3Zt6qJ0ANk89CCKMEofDvIh19MNbvCmOo10YQGqf
         c45u9jpRRMGfWMu2zUTXMxOumdznrahYCnpSFlJ5bQjeqJe0lBBjA5RlRcmyQRnu01Hl
         P4jt1NCISEJG7r8fkZaGFUY0UO2jDObE7f8lDx3XFfzdXq6WYT9rai2ZBGH1IL6i1C22
         QM3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551303; x=1798156103;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vJBC5cs92m226jLjspe/hNtqWBrH0Hf8GmodX9QBrfE=;
        b=dKxnvYdzuuJWZeYlr8tLNiKZ9HmQk8rhpbKZdn+qNZAW2RxC/X6KAW7PWQxG+y3qj7
         uvru3NNf/2E8VeVEhjvCtAwUQoYF8fyR2JTwfuFzwt8pVaKsN/YlW9EXQxyY5MGWJlIo
         XdgTnt1boHeytMOLN1gVF/ntqWCmF2Zx8/+yFU3QGr9zWAHRUJUgCF90fR26+7j0gU6A
         KXBJfGurADpO+JwBCQtskRbR7ypwU/2iOZKIqrGEa0hJSwqPpy+F9gDN3EjrEwOjFZA4
         PZqOHlJ8JO7EqnNIQRigtXgxdU8uHofZDbT33JM1ZpvSbV6AFIcHUnTMnBkGJetqKkGH
         Uezg==
X-Forwarded-Encrypted: i=1; AL+hErFpg3l/VZkPnSuu5qgkrMnvt22PIS/vZXybqLU3JdP/XvS8ipQW2p4HZHza9NTNNO0zngZzvihkgp6Dfno=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnzzUJfbTN/JgO8EW0q/IiWzGBKSYJXuVH+jrOBtB4D5F0EYof
	JGeUbthuoqP1zDidvtsMhMr9YEHBphG7kmVTlelEW3ZqDToCb6f9jIC9tl/93hNzZkt7xX4yIKS
	ezV3/hS+TalOFeBXBvi7IXHxm8CGfr2R8wwTmaP35ug==
X-Gm-Gg: AZFdTZcFrwSaighXjuLRk0HWjSCNJaPL+qP5+6oSBVxPCYZgiTlSWzP9X+Xw2/L+ajc
	gn6DB4woggNvNRLo2Fugd4ao/vRlxJn0McopPZDl0+gUy/bmh00rFr3qT36H5T9rbmnEeUkdUXx
	svwK4tdU2r6klP2T4HlEHynGzqGtIAVU/P95CitrGJhE/zYX0GVnII1nTlqhfX0ryxu4wVM06T3
	Q9YdoHwfxKQo9TNiMW+duP0ktDmA+FT46IccfS9NLkJyaDpNxnlUvXysVqKC/3Cwtg9By4vyCax
	ADgD1tXpLwNMkmtqnsJBSC3P5O5YTnyox3QABk6TYPmi6X4A7/PCVBSGe7s9uO08ITsH7/kts2K
	WrBe3WbPM3Vp9aau5FcvzAilahoBh6zbNpn5NsMjHoHqluD2eZJ0PTMxNnlTPHR8+jvxy+PrKCI
	C6j2vXsGk3oEYbig9Ba8FaDKEqgJOSBiSFSvgZHoDpBd3bYn1pvg/q33cXR5z2sDYeF4fyIOcMK
	DYxL/KNbMyqpLF2JopIghSNyMX9jC23SAiIQU56ijXFE0CcJCw=
X-Received: by 2002:a05:690e:4788:20b0:67d:b299:df5c with SMTP id
 956f58d0204a3-680cf883e12mr128357d50.22.1797551303453; Thu, 17 Dec 2026
 15:48:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210091732.4091243-4-omar@blockcast.net> <179724231455.3136.4045464550964859399@kernel.org>
In-Reply-To: <179724231455.3136.4045464550964859399@kernel.org>
From: Omar Ramadan <omar@blockcast.net>
Date: Thu, 17 Dec 2026 15:48:10 -0800
X-Gm-Features: Aa3M54qcAe0uAOF7IsiLvcBRpYUp1wXSVBTu-LLvh5OGwVnvXk700OO207Kwb1A
Message-ID: <CAEx2XGza7T77MoPMO6W7zyYjJ9MBiPVUcqvOs2ZCiuZjkK_L2Q@mail.gmail.com>
Subject: Re: [PATCH net-next v6 3/3] amt: make the per-tunnel group and source
 limits configurable
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org, 
	willemb@google.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 09:58:34 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can this budget drop below the cost of one legitimate group record when
> the new limits are set very low?

Yes. With max_groups 1 and max_sources 1 the budget is 3,628, and a
record for the tunnel's group goes over it from 122 listed sources;
with max_groups 2 it is 7,212, over from 361. The handler then skips
that record and every later one, where without the budget
amt_add_srcs() would have stopped at max_sources and the group timer
would still have been refreshed. The defaults keep 120,320. The fix
belongs in 3/3: before it the limits are fixed at 32 and 128.

> Should the first bound allow for records that list more sources than
> max_sources?

Yes. The next version puts a floor under the budget: the cost of two
records, each listing as many sources as a full-MTU report can carry,
against a group that holds max_sources. At a relay MTU of 1500 that is
14,848 with max_sources 1 and 16,626 with 128. There it only binds
below five groups, so the defaults and the ceilings keep their bounds.

It comes with a test at max_groups 1 and max_sources 1 that sends a
200-source IS_IN record and checks that the group timer is refreshed.
My test notes for v6 also said that a legitimate refresh is never
truncated; that did not cover small limits, and I will correct it.

A gateway on a jumbo link can still send a record listing more sources
than the floor allows for (a 1500-byte report carries about 365), and
at small limits that record is still truncated.

> [Severity: Low]
> With the higher ceilings, does amt_tunnel_expire() now hold amt->lock for
> much longer?

Yes. At the ceilings amt_clear_groups() visits about 16 times as many
buckets as at the defaults (131,328 against 8,448) and takes
source_gc_lock about 29 times as often (4,608 against 160), all under
amt->lock with BHs off. I have not measured how long that takes.

A gateway that goes silent normally leaves little for it: its source
and group timers fire one GMI after its last report and remove that
state under tunnel->lock alone, while the tunnel expires at 3 * GMI.
The exception is AMT_ACT_GT, which passes the group timer's absolute
expiry in jiffies to mod_delayed_work() as a delay, so a source that
TO_EX or BLOCK sets to the group timer in EXCLUDE mode stays until the
tunnel expires. That bug predates this series and is not fixed
upstream yet; I will send a [PATCH net] for it.

> Could amt_tunnel_expire() also call amt_clear_groups() after dropping
> amt->lock, once list_del_rcu() has run and tunnel->dead is set?

Not on its own. amt->lock is what orders the expiry against
amt_dev_stop(), which does not wait for a tunnel that is already
unlinked, so the walk could outlive the device. It would need a
dev_hold() taken under amt->lock and dropped after the walk. I have
left it under the lock.


--
Omar
