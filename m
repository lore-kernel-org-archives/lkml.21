Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307859;
	b=iYoPu5nIaequHtKnyhA7rQ05XVEvUooqwaDk+2mEgKZ1Smq58aECG7EHFCajuWdZFhzX
	 GfycJsCfYU1/s4ZJ6poisBhGiZbhGRKwlTtBfkEbhZr8wEQZkKoTT+lNpWmORaS5G0Ugk
	 nD5Oin3X6IUb0YDhd1leVcFZ880T2su/sMkD/enV+AGWGcGGnb1OKdCOkEP1rFjm6bLYK
	 KKM0Q8DDgLaoTvWY+xjWZUeMuLKLnzFh8/Jl4+p8pmXo97SRTgDJHF9saMQVgfHQwmEfV
	 JsLX8Zuk3X1ruuIxlD+1wC99zkBVKYFLdgMxngS114csb/LxVrXFWSv0SSciosJNleQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307859;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gLYOESdoL/cn1EiAYGFvqilMJ7+3aTM2MUKNI1t8sqE=;
	b=x416t/R+OJbe9u5ZA1OJO2uX3blOh3Xx5V6JJE0SxPPErLO5RFNibwqg/LKTH4rRm6dZ
	 HQ0AswTLicXbKpAmhcKzmh1GgbA/o49pbkTNIM3XcpCDbGxT4j05KrzIKZk1PBhqYB4Gs
	 O13mhja1Q3rv6NYTlkZINlZxEfkeU55FfAKqVUXpYT0+ZvM3A8cE+u+VoKhAxcQXlHcHS
	 5j6iQsf+CE2InQWwW2Ew9kWsMINDTgDJakEFmlrC3ep63lkrqifpM8YeU/RdyJdIrXFxr
	 qO8oruYzXholAsYmA869NXePfH7ZXi+HtqBNQ3YKKsfcNZ1u0k8iurcm+t73znJgoAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UuYSWd9t;
	arc=none smtp.remote-ip=95.215.58.5
Received: from mta1.migadu.com (out-5.mta1.migadu.com [95.215.58.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B421606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B421606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UuYSWd9t
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hVHv5lioG+qAM81vcxLTYIzQl+XxNBUKON57kWR4JOw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796307856; v=1; x=1796912656;
 b=UuYSWd9tZKX+faLKNL+egNGEjNykk8Pqy284o4kWzdIEx3VoOBhpYMvLJwpJzqgNfu6XdGKO
 oV85fYKweFdowDx5OQsCsWRfQiRs5q8Wn+fHaFPJ4ufznJK7ZlXFplBrdBwUe8HZrecAlJnw0Cf
 Zr7Dcj2A7ALDEwkl2OzKD2Ow=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 60fb58d5e2863311;
	Thu, 03 Dec 2026 14:24:16 +0000
X-Mizu-Trace-ID: 60fb58d5e2863311
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:23:22 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, Matthew Wilcox <willy@infradead.org>, 
	linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Amir Goldstein <amir73il@gmail.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>
Subject: Re: [PATCH slab/for-next v2 01/14] mm/slab: allow passing
 SLAB_MAY_ACCOUNT to kmem_cache_create()
Message-ID: <axF7BPbiK5sYwJpK@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-1-7c680f02a734@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-1-7c680f02a734@kernel.org>

On Wed, Nov 25, 2026 at 09:37:02PM +0000, Harry Yoo (Meta) wrote:
> Callers will specify SLAB_MAY_ACCOUNT for caches whose objects may be
> allocated with __GFP_ACCOUNT. Accept the flag in SLAB_CORE_FLAGS.
> 
> SLAB_MAY_ACCOUNT prevents merging but is not part of the sysfs ID. This
> was fine while all mergeable caches had the flag. Now that callers may
> specify it, encode it in create_unique_id() to keep the ID unique.
> 
> Define the flag in tools/ as well to avoid breaking the userspace tests.
> 
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  mm/slab.h                  | 2 +-
>  mm/slub.c                  | 2 ++
>  tools/include/linux/slab.h | 3 +++
>  3 files changed, 6 insertions(+), 1 deletion(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
