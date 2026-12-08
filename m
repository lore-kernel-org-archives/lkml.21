Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694000;
	b=W4Py6p19CwCem2jTPkRvpg5vJKEDxT/hZZvGkhtZkjdaaj6T80M9yq+ddnGR/ICtKcdY
	 4Wtua2VmjaFrz9kO3C1DVBkGGx/rB/exjx4XScpPYqXv1gpP3O8zYdQzNceBb6t4nmYdn
	 XfTIJpNQFLGcLpqK+Ts6pDK4ys9gfvqxzlouQPnfbgN2dT3lKIAbowQKveLogM4etlGCA
	 ENE4p2225juWN8jaQhdH39BR5+pg63K5xipkRWQVc8HOB2uRHrBt3tM5ZXqw+FI9BKSLR
	 xg6iCheGjKpDWgPXkI7A/PaX0QhNYbWTMRQvdvdO9E0HEAjqre/RkahATkg4Nt2rrWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=L6SmUbajo5IBeGOoSX2IuODKkVW6iOsvALkH2wqpT3I=;
	b=2/8JiW0M9DT1vwNSVKOrd33G9nyu7+sdL8jFj0Qs4PcLYXJ1WiLK/A1FcYTFdW/wEnee
	 pTVLnCnHEoQfX2WPMSk1bVIS7VnJMMdDgwWKFwE5GTwu7767Z91mXeemcayYcEuifJf5v
	 veZLtvoMIRcok8Le6DLi5YEOQBZrV9NhrjHwFifq/3zj2YZNQTFmBifsTYPKltxxHgn7a
	 bn+mKQei5IYylqdz7SE2ajvG4dgLD2zByVlPhTF82yjNDNgelqf0ylxNdCeVOjNK9C1WH
	 nOboshwiQu3rqdq2WNS8AETsB9W548ADKVTvD6J0I5D5o3C957yQ2elmRyFyM2CSVkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iolAfM9g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1277606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iolAfM9g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA801F0092B;
	Tue,  8 Dec 2026 01:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694000;
	bh=L6SmUbajo5IBeGOoSX2IuODKkVW6iOsvALkH2wqpT3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iolAfM9g8kTmGmM/kIh8i70yg2EULlTZOf19lnAdSnBJyomY5IRfLfI0ZfLFjHI3W
	 XhgbwUHYXakg2BGQHxZrYKWLHKRAJl7sYQdTBGFqf7DmR9tquPYQLNmts6yPcjWX70
	 I6Nt3d6Nu+d99+5iqSqhpBKSGsMzQBxN69ckmyTmxQDOCWsbmftlyyLfymeEOCMFsl
	 Jl3jd7uJRiqrDa6aigFnDEoPCc33Mvu/Id+Cd/eDfluZ37daIMkiotVb6srYzn8bnf
	 Ct4jJPYPN7ZvDf4wlZ3iQ6JlroBOj/PvvGKt1+pdkpxwzu2INmomPsSovdH504oGSt
	 PO2S0bSOb1+jw==
From: SJ Park <sj@kernel.org>
To: Michal Hocko <mhocko@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH] mm, memcg: memcg is tracking changes through a dedictated git tree
Date: Mon,  7 Dec 2026 17:39:52 -0800
Message-ID: <20261208013953.94048-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207140755.25489-1-mhocko@kernel.org>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon,  7 Dec 2026 15:07:55 +0100 Michal Hocko <mhocko@kernel.org> wrote:

> From: Michal Hocko <mhocko@suse.com>
> 
> memcg related changes (those that are covered by "CONTROL GROUP - MEMORY
> RESOURCE CONTROLLER (MEMCG)" MAINTAINERS entries) are maintained through
> a dedicated git (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git)
> tree. PRs will then be routed through David's mm tree.
> 
> This is effective since 7.4 release cycle concludes.
> 
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9b112419e48b..87fd8c40cad4 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -6870,6 +6870,7 @@ R:	Muchun Song <muchun.song@linux.dev>
>  R:	Harry Yoo <harry@kernel.org>
>  L:	cgroups@vger.kernel.org
>  L:	linux-mm@kvack.org
> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git

FWIW, I found most other mm component sections have branch names, too.  Would
it makes sense to add the suggested patch baseline branch here?

'''
$ git grep "\/git\/mm\/" MAINTAINERS
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memblock.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memblock.git fixes
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/damon.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc.git page_alloc/for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/vma.git for-next
'''

I don't really care that, just was curious.  Please feel free to ignore.  So,
regardless of the answer,

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
