Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335567;
	b=Rja/96sFpIw3JJfQ4CbgpEiR21K1JGdzhRbOMitbqgsbAoBPJsYPxZCsNUh1NUDJm8Kb
	 iC3QpT5y42Ww4Zo7Ug5x58LR4aZU68j6g+uD4G6Zy2T8KX5Wl+ZPtxZZOBwbKNDBb78W0
	 0Imm20a/lAhQ6X+P++S0LzfPaifb6P0tDfdnE5EMDY50AeKz3812gDTaBcRHF+ATny3fY
	 T1TvAPmSdP3VF+auCFFsQhQN/H/79WOTVVrPA0eT/0+/I68Axr9uC5BwNe3T6UKu4yC1w
	 5J0ej1CrGlSj5iUMTYFL9NSUXh98NGbK/tGhgFM+4hQEtatv48Wnk08lyAgvkYwt6SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335567;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=KTjS3TVJqgnSWA2UDBrrv5krjlS98OhFVoFyLK03TAM=;
	b=INbvc9J2txI4uHYJS3Ld8Qdh9G44EJP6QyCNb0kCVy7cFhNHFYQVOj0mhGKzoNpb+D5s
	 o9pLdZ7DT8MbvmR8dZsBjy9jc0tX0wCdM7HsyLuoEUijqdnhkBiZmE+/RnWGxllfBFjPg
	 9XpxbYaFCFYGm674Q5wnEkQHKjwC/izZFssIm3Me7OO8ZDVTCRbyXGN4pFTlAYAKBlPxo
	 qh2ZDUMxo5kxthP7Wljl51easHZLIUrJv2+gP2agx+AfAHmrw+0XwBDr+aoOXLuBw5D+u
	 ZV/AavPLvL0TBHaJYtHyoOEEmDDzFT+hGyNkno87cQe2VtKzo3q8PhnvU6o6tVhDx1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J3lSZomt;
	arc=none smtp.remote-ip=95.215.58.201
Received: from mta1.migadu.com (out-201.mta1.migadu.com [95.215.58.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CBF606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J3lSZomt
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BGH6/OL71AcpnkBJHvnpfqnOWURSrmvd+NSkoBmiMsg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797335564; v=1; x=1797940364;
 b=J3lSZomt49LamIiqom/qSMGvPKU8Hk+6c6DsUdNkDEajGTk6bzCqrzeyoX2wkLFLMf2FiKtk
 WY3j5NJskReXQXB0d18ye28XPYQcUAV4S/Z8nH9actrvUoVoCz3ITEQOGHFk+DaPf0084IFVeAU
 uTxZ+Jlf3V/gc2Yzlbg5ASiw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f504dd08898d9a76;
	Tue, 15 Dec 2026 11:52:44 +0000
X-Mizu-Trace-ID: f504dd08898d9a76
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 4/4] mm/shrinker: charge the XArray nodes of the
 per-memcg shrinker units
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-4-3681ba9901b2@virtuozzo.com>
Date: Tue, 15 Dec 2026 19:52:29 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Dave Chinner <david@fromorbit.com>,
 Qi Zheng <qi.zheng@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 cgroups@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <754D5402-C1B0-49CD-B654-FB4E3547EF0E@linux.dev>
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
 <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-4-3681ba9901b2@virtuozzo.com>
To: Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 11, 2026, at 22:55, Konstantin Khorenko =
<khorenko@virtuozzo.com> wrote:
>=20
> The per-memcg shrinker units are charged, but most XArray nodes that
> hold them are not. shrinker_units has no XA_FLAGS_ACCOUNT, so a node
> allocated under the XArray lock gets no __GFP_ACCOUNT, and it lives
> as long as the memcg.
>=20
> Set XA_FLAGS_ACCOUNT for non-root memcgs, as "mm: list_lru: charge
> per-memcg lists and XArray nodes" [1] does for lru->xa.
>=20
> The root memcg stays uncharged: whatever task allocates a shrinker
> installs the root's units, and would pay for the root's nodes.
>=20
> Link: =
https://patch.msgid.link/20261204173929.2355221-2-hannes@cmpxchg.org [1]
> Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
> ---
> mm/memcontrol.c | 9 ++++++---
> 1 file changed, 6 insertions(+), 3 deletions(-)
>=20
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index e3bb4dfb304fa..1fbc7a746576f 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -4240,7 +4240,8 @@ static void free_mem_cgroup_per_node_info(struct =
mem_cgroup_per_node *pn)
> 	kfree(pn);
> }
>=20
> -static bool alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, =
int node)
> +static bool alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, =
int node,
> +					   bool root)
> {
> 	struct mem_cgroup_per_node *pn;
>=20
> @@ -4262,7 +4263,9 @@ static bool =
alloc_mem_cgroup_per_node_info(struct mem_cgroup *memcg, int node)
> 	INIT_LIST_HEAD(&pn->objcg_list);
>=20
> 	lruvec_init(&pn->lruvec);
> -	xa_init_flags(&pn->shrinker_units, XA_FLAGS_LOCK_IRQ);
> +	/* Any task allocating a shrinker installs root's units: no =
charge. */
> +	xa_init_flags(&pn->shrinker_units, root ? XA_FLAGS_LOCK_IRQ :
> +		      XA_FLAGS_LOCK_IRQ | XA_FLAGS_ACCOUNT);

I'd like to rewrite it to:

gfp_t xa_flags =3D XA_FLAGS_LOCK_IRQ;

/*
 * The root memcg's units are installed by whichever task allocates
 * a shrinker.  Charging its XArray nodes would charge that task's
 * memcg for memory that lives as long as the root memcg.
 */
if (!root)
        xa_flags |=3D XA_FLAGS_ACCOUNT;
xa_init_flags(&pn->shrinker_units, xa_flags);

It's clear to me.

Thanks,
Muchun

> 	pn->memcg =3D memcg;
>=20
> 	memcg->nodeinfo[node] =3D pn;
> @@ -4340,7 +4343,7 @@ static struct mem_cgroup =
*mem_cgroup_alloc(struct mem_cgroup *parent)
> 	}
>=20
> 	for_each_node(node)
> -		if (!alloc_mem_cgroup_per_node_info(memcg, node))
> +		if (!alloc_mem_cgroup_per_node_info(memcg, node, =
!parent))
> 			goto fail;
>=20
> 	if (memcg_wb_domain_init(memcg, GFP_KERNEL))
>=20
> --=20
> 2.43.0
>=20

