Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798014997;
	b=c+rZeF4Lr3ivS+IfnNRyK4QlInWmNb15p0NrdUPKXp7oIlDyXvb28HLUGETctpCjAtMY
	 LS+/dos2Tvqp1mzljE35gaclGKr1P+cjiRsxavb6sn84PQS26LK0TjapWMuiBpaIGVwue
	 UmPJencCkQs6Sl2raHtyGywewLpM5Q1VpHB28rtgwNV3wBStXkZQWkU7YOdPFTsAWg4LK
	 eMIHGkjK7UtMNEbskql0J0aBkP9IphiVk6XSaftyXUhvukDG9XM/9wUn/fwJDFv3iLDTT
	 rJ71x7/xLUgkv7qkdc0JFOvdNWe5JnCMWmm0U5xOivg4r6HRQtR++V15+7wQbUZbJdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9PHGWB/kgwXQ/23ogCDwujfhto3oqqpzBYcpp3wnuH8=;
	b=0lV3bHcJLhHjop+b3mVCle4OW8IM9JeMbB52tEEHJuOB6HaH22FGhz4VhSbdeWMYDTdj
	 Wxe+CcyQKQlwkWKjc3qodmc+g6+Rn4rIuRFzxJ3IkKCM/3qDAx2SWPx3Lk+hREDGwA65Q
	 I6Z0s5jUeAHpkKE05RROu7qxl8mZaJ3gUCb+atc9fT598mvhaKzCdNDZni+HJrGCx6CL9
	 GCBC6dEVxpBdMwqvCAgRGpIi9xfh/JPJTgB6Ta92/14U3CnfAIBlUVLXq8qrifMEewuwf
	 JkPnPN+zCpRT1hL/gamdvYbT9o+03iwIxfvLhIxpXo+6Mh7qGZm41Yv1KmbuUujGo7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWGZa46U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4125A606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4125A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWGZa46U
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef23c94113so1296739f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:36:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798014995; cv=none;
        d=google.com; s=arc-20260327;
        b=oIxXa5LhkeeEs5xQmUnSiqlzFbugz94cuI3v9jLGip4lLOSdS+tfyCcZvDQzCOvsNV
         K2u0Vc7j1YvtL/9sl822riKzwHkQxaJGe4y3pdIZ6eK7w1VIAYqnTfc5H4U9C2aTNvkh
         QyiiiZqL4lTqwyYQV3cE0H/nv29ppx46gAl35yfs15+Q9RygX2YY3QnvR2KPjLZO6T3n
         ABjT/8nHj9UjQ/+mO6jvvDIjkcyIY1CJMNETIyjH23aaQZohmavdlG0YOwvSkLpiZhfJ
         V6S4vXBhF+MrnZqpg4LJwVoh+vKo2U8DEealvpIVpcETqLH//afYh7jljHSVyz1xMPF0
         acXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9PHGWB/kgwXQ/23ogCDwujfhto3oqqpzBYcpp3wnuH8=;
        fh=SXGX7gy/e6zLK2sf8/AUR6ra4uXxo+fmQzuzQ/exChY=;
        b=gEDT1xNjZdPzkNT00iy/tV8mvDaQLkfCrK9hM5ZHy014WSoh5bTYe/VzeBES7LGBcl
         F3U44FAOQWTWWbxEjTegvdEbSDENEzsZCuVHExwMpWS3qMlCqKg/+BlQ9Kov2Lw9t7hc
         aOYHqVmQeAADnYXuVrn7IYHoVLP8US0bv/G55WxaVTNXASnRIlPoMNA6pt5baH/higib
         NgT6jKxNuXtgD7qtfW5KvEauKMebpOHB74cNW8w/Nw1qtZA1sO4bXznMQ5/hgW26u6HF
         gHdRnrx8DPVs1tDSHKJh1gLicAcz4BPfX2oNtun81rV0YFRIurr/9qGjtXTCrDaNmSto
         wCDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014995; x=1798619795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9PHGWB/kgwXQ/23ogCDwujfhto3oqqpzBYcpp3wnuH8=;
        b=kWGZa46UKP4b3o7bx7tlM5zngS7bKkMVXYuxmwB9cjrka4nPdQm6EX+t4EYo/NHm4b
         /aS3L+V+lRKpz9wmC/MCwm4a9TsLsf9Xo3ocEH/s0PMrdEV87UdPXgGne/0RslK0Blow
         1M7mn7UF75k45GNtVF/a1neStlsJhNfkGSDi9vPjB4EXkaeEr2rFe0MgSFz8CJgs5aYz
         GGIz5CxevuNVAc1bQPHpN7LCIbags22mCJHjf0cgSkEbgWm9WL5a/TpInJWJySNQSQYv
         5tUSX7rRMJGv4PxIS0NPPP0vipYAQ0QE295E+bpB6tlSr35aLf9Iumyo6L5F7DMmkb0g
         TnuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014995; x=1798619795;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PHGWB/kgwXQ/23ogCDwujfhto3oqqpzBYcpp3wnuH8=;
        b=vGfB7CMiXabWYnB6C7xvZfCxIN1GYyNKCKlu6moTRlQi8PIN1Jj/xIebuk3OBn1pBr
         HcpLkSY8IabvCBLJvz0e/MADAoC4+rYYWIWO53BqEosq5dFfe3CToeLS2Rz6zwtNDlYF
         Kkovq2HLN4jrdCFxI8SJVsjIs2BySQXPa9iRpYgXYRKp1hXrdfWHjwR2zvzXfjxaQzeh
         1B1DE2PWP6H3xWfHzJPyPa6Jhuo8/2JsQeMngnpnVy8D7rl2d2S8FYXE45U9QTbBrqxe
         5kevEHEIR9LRJED1TLv0BwUptooyIP+2hCvgm42jC2/8Gl6DtBmuEnijCJdoFrUayPvY
         tSlA==
X-Forwarded-Encrypted: i=1; AL+hErHEt/VxUbkwsN1AlknCUwaSCDaceCp+tOQ0KYq8QJjb01jshiLFJtDrKMH9V+JuLWFp3xaRmcwQJK1FLjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe8vxvG1kKkDRospr0u/sQv1s8Rhjn/+TrKEn43P2vc0Svvjqm
	w7ntUKNGb4dV8sRJwxV7xop/hxiJzOCkB7747ZsHtK5ZnwJJMnrLPczIl4RKQbl1PUL16sbc/6W
	rCNOvjcr3H0kemhDJe5XdVpnRE1lLI5Y=
X-Gm-Gg: AZFdTZexaiO+H38l4cakieabU+JN+wFU7arA/RUBt2wDMwoQA+TybekQdgwXREEq9J7
	5il/nTiwAMh5A90Zb6oGP27n/jnW7Gkl2bFpudCukJlZg/gc+9W08twafkl3yodM2z3przg7avm
	QM6BA7B60dCmEawd01sfInR8QOg+DUox6GviH9w/44Rex2BgyvWE7oyeSAm7w0vaEoyovnGZQJB
	hN1vjBZSZfATviGH8kAp8MjYg8Bkti+Ta+cs/TVep9Re+GlIs95D7r+UXkyXINfDuaxfySQv8Lb
	6sc+vYVmdmTrhO03nyCtSddtT4Bwqj1Dz7ykkf2qMWpB0IghdjeTUai9SEo6U0vTJi0Ps27OEBC
	LMZK0ZzlqR48R/aGg4jo/e9cD2FNzlgAJOl5bljtSdf1zxHjjqMWgf+SBmzwptieqdZ2S7XcWCv
	1jIXLHRdHLfLuZrchYvcTyU71cIHAIUdnluOk3ddJr9BV5VCFf3IHYP0EyjF1lv5MYaOEEJjBa+
	JKe6crfOna/a0mu625EBrcOLQ==
X-Received: by 2002:a5d:5d0d:0:b0:4f1:3c58:4a6a with SMTP id
 ffacd0b85a97d-4f13c584b0cmr5548189f8f.28.1798014995408; Wed, 23 Dec 2026
 00:36:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
In-Reply-To: <20261217141511.3973653-1-usama.arif@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Wed, 23 Dec 2026 15:36:23 +0700
X-Gm-Features: Aa3M54o-_BFBRN_v5e89gnKY7odoLSRCWUbxPoSDgeYbTsY9Ck_X4YSFWIIPGTw
Message-ID: <CAKEwX=M+czr9p_v9wmfiU8qpEJfTsNFx_N8-K=3e0QE0rPpp3Q@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, baoquan.he@linux.dev, baohua@kernel.org, 
	youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:15=E2=80=AFPM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> synchronous devices") made the allocator take free clusters before
> nonfull ones on non-synchronous devices, so that the slots of a reclaim
> batch are contiguous and their writes can be merged.
>
> With zswap, swapout normally doesn't write to the device, so there is
> nothing to merge. But slots still pin metadata: a cluster keeps its
> swap and memcg tables until all of its slots are free, and the zswap
> xarray needs a node for every 64-slot range with an entry. Preferring
> free clusters spreads long-lived entries across the device, so the
> metadata grows with the device size rather than with the amount of
> swapped memory.
>
> On a Meta production host with a 256G swapfile behind zswap, replaying
> two hours of swap slot allocations and frees with free-first populates
> more than twice as many clusters as nonfull-first, ~180M of extra
> metadata, and it is still taking fresh clusters at the end. Left
> running, it would populate the whole swapfile, for 640M of swap and
> memcg tables alone.
>
> Let's fill nonfull clusters first for folios that swapout is unlikely
> to write to the device: zswap is enabled and either writeback is
> disabled for the folio's cgroup, or the zswap pool isn't full, the zswap
> shrinker is off, and memory.zswap.max isn't 0 for the cgroup or an
> ancestor. Checking writeback alone would miss the host above, whose
> workload has writeback enabled but writes nothing to the device. With
> the shrinker on, most stored pages can end up written back to the slots
> allocated at swapout, so keep free-first there. Everything else keeps
> free-first too, including cgroups that swap to the device with
> memory.zswap.max=3D0, and hibernation, which has no folio. Discard
> devices keep spreading their writes. Pages that zswap rejects, or
> writes back when a cgroup hits its memory.zswap.max limit, may merge
> less well.
>
> This is best effort: the current cluster is shared by all folios
> swapped out on that CPU, or on the device for rotational disks, so the
> check only decides where the next cluster comes from.
>
> zswap's state and the cgroup settings can change at runtime, so
> evaluate the policy once per allocation attempt. Otherwise, a change
> between the two checks in cluster_alloc_swap_entry() could skip the
> free list entirely.
>
> Suggested-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

[...]

>
> +/**
> + * folio_swap_to_device_likely - check if a folio likely goes to the swa=
p device
> + * @folio: folio about to be swapped out
> + *
> + * This is a hint: zswap_store() can still store or reject the folio for
> + * other reasons.
> + *
> + * Context: @folio must be locked. Does not sleep.
> + * Return: true if zswap is disabled, or if writeback is enabled for the
> + * folio's cgroup and the zswap pool is full, the zswap shrinker is enab=
led,
> + * or memory.zswap.max is 0 for the cgroup or an ancestor.
> + */
> +bool folio_swap_to_device_likely(const struct folio *folio)
> +{
> +       struct mem_cgroup *memcg;
> +       bool ret;
> +
> +       if (!zswap_enabled)
> +               return true;

I don't feel too strongly about your proposed rearrangement of these
predicates, as I feel the function's documentation makes the intention
plenty clear. But either way LGTM, so feel free to add this tag in the
next version:

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

> +
> +       rcu_read_lock();
> +       memcg =3D folio_memcg(folio);
> +       ret =3D (READ_ONCE(zswap_pool_reached_full) ||
> +              READ_ONCE(zswap_shrinker_enabled) ||
> +              !mem_cgroup_zswap_enabled(memcg)) &&

The only thing I'm wondering is zswap_shrinker_enabled. Yes, I
understand theoretically we're getting some batching benefits at
writeback time if we do free-first for these zswap pages, but seems
like we're just praying refaults will not punch holes...

Anyway, seems rather minor. Vswap will fix this all :)

> +             mem_cgroup_zswap_writeback_enabled(memcg);
> +       rcu_read_unlock();
> +       return ret;
> +}
> +
>  bool zswap_never_enabled(void)
>  {
>         return !static_branch_maybe(CONFIG_ZSWAP_DEFAULT_ON, &zswap_ever_=
enabled);
> --
> 2.53.1-Meta
>
