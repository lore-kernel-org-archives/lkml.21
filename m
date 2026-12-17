Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511412;
	b=BEwlNpESEF9TKIbMBdZjQBzB2F0yA4HKKQjF1R/XWHbPhxnzTyGNqg3OIV+ZuRaSoMOJ
	 TbziB/R+vAZs2UwKR6w899UBQcW5Hxdl/G8GCJsDr9HC9PJ3+KT98ksyXPj5rWk1eF8Ay
	 y/54yXIeEJzj5P9Qxp5q64hvSK/6wkX9xgSsBZ/7WeZeOQRm42t4UIDlK4W3vXpdc9pL/
	 BBo6KMNXchCyyFamURNTxjhxlWp42IhEZhBlI1ZbX4o6492GAGaVsUM4mFc8aMReF4FQT
	 I/m2fIBWNOTrWgkgN1798xGNqLLgWhYj/bVxt7uv/OfjxgXhneTB17KbomMjmzXjKQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Yo0qiwl/x71UHhzp4QTN8BttZ/chUgAfzgFs32KO3dA=;
	b=fVK9Zy6CQtV6hzAcNbrTi49ZEMOmmCmED/gcEtuGbkLRqjjQyUGbAooM/LKd9uFQxL8+
	 FswIfOC3sDpL4CjDcdhM0LR/fZeF0Invypuxxz+rJyHaY9sgM8R45FqLTaJn+gbxy4dQF
	 DE2RojFgXnOiJuCyZSaUq08xhtUEAdU2+VgUldIvTpx5SZhr9+6ML7ONl6vT1YyhA9kMG
	 LpDsvJEntMFBNy69w6iAwOxAPr4H3sOpcHNDhXBa6Z3aPnx0v+wdtU7HX/Eq+QVU5x/04
	 g+R2K9nBySdmM3EYXPVvdeAAtAbU1tQU8c5cxTIhtJdNDBeqopN3DFlD1qwJDm29sWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qp+kN0cc;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A431606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A431606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qp+kN0cc
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-923f3cc84f5so4335696d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511411; x=1798116211; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yo0qiwl/x71UHhzp4QTN8BttZ/chUgAfzgFs32KO3dA=;
        b=Qp+kN0ccB/zP9Lp0NlrLW3CwDtU9XDfv1vh4cmwgEZbODFsbuZ9R78qKN/O7ELL1ih
         1E9lmrHxK0ojvLR2yCJZaHtTfxdWEVAyTlXlpt4e24eS8kQgW+gMZVaQpoccB30b4orJ
         9zGL0Sf3hJG9xAR6rNKcXeWyy1R3YgJuoZ51MxezcYYgZ3kpkpxL3QCW+HDgeYFhDMfk
         WxbHP41q0ohwfD18yfdbvy44UMaiDGrKy1+gywHQbqWJ8Q+Kz5il3Ta1p59/+oTQQp3a
         3Ue+f4zV+dr09Qmq0o7Oe5ajOM+aOR/d3ZiWkIDTV/YVDbfjq9btu1gZF8iBH0DPZfxt
         TbFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511411; x=1798116211;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yo0qiwl/x71UHhzp4QTN8BttZ/chUgAfzgFs32KO3dA=;
        b=KZVoZI0cSJhjSave51wRzVYEKow28jEfzp0b7eRT+GtVPA8okSHNwl1ZI/gusQgMw4
         No+8x6xkqmLjdeVqhmzXJTMkF/A9HTqifa3IGonbPolBHo4pO5okMMJUfe9aBpHiVXv1
         0tklQ1fuMNouoK8QgMTOZY+xkbc8l8p1PvXmZIIDEYDbr/sjAzpFn16JdLTMoJyW7W56
         Hk7mKJQsvFCizS7CPRYDwbP194gGX3AYLGPHkO54ESpmphfFKxLGhp+kqdq/UEC35vdd
         Ao+wk1xqm7N3GWNHg8x7uiaJIbTHgfnG+HH035IAEloU0o9dxqegU/Iarr3rRmMWwlZE
         sMRQ==
X-Forwarded-Encrypted: i=1; AL+hErFh8R+IvPxaxdKXwAoVemCsTPnyamSHh/ryzU4XnapRKdZ/z9AXUxtM6awCXfSXWvAw/MufXCQKuaGpIU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6+140/VYFmsExqSWW5JEERhmkppap4uhPALfFm55SQERARoA7
	lXai3Vs+sm7OQvGNgXwQU/MpYVXwWOjG/fWkZZI7b9UQsL4+bNg2mW6j
X-Gm-Gg: AZFdTZfu0CPrVd/GQg1cGdmkSE0g9JTRN6ZxJ/yzwe0zAE7A9YdVRSX3k6L54ui78mt
	IqNynhP+1zR2GPjh6/Ig/B3A5s73euV1iA8XnDL/7TGWb7bxnL2sp8Ime5HQBi2KY/xjaB8iowX
	OoEvm2e9rqEKUev2/fHijHOr16CHxUGpEgqbUiva4O0Mmid9AykBfzxrTHVHor+hGbkkMxv4jID
	qR3TwK66nKhmZvNTFZtUXxtGBmcwAEIaKRFk0kRxiJyVxRjrRKSa9yNJ8uvcWw6nmfFojAjLsvf
	1GDrHtseYttQ/yHMmQqumh0Gb8fWZYU44w392gkerwvXd237UFJirdNjqKzxr6cqtb2hD743hko
	PubXNVz52vU8a7dcCKZIO78vSjdUphjOnawXtD/wQirkynCjQt5aSuHza+72chKBzNY7BTWGp8m
	AbWX/VJtm6OIQSeb+7F0FG4GqedJp0H3grnsRpu+5OIipoAOPghpgB5yVQNPN5vgWU/rXbCOAMX
	mQExHI/BiLYykWVBVP7uDbdKeitSX0++QuprsqXACLI3GmgaagIkvTVN4qeLu+Sj/o71qYhnrWI
	GJ3ye0fmuSnocACigCZb6sJ6gpj2ECWO6IvIeMkKX6UtorB1d1T7whm75rd0oeO0d+HKh5oXXr1
	zTd6IQXMSNYLGULRCcvyOoPYQVmY=
X-Received: by 2002:a05:6214:e85:b0:923:c228:f9b5 with SMTP id 6a1803df08f44-9245335e902mr31112156d6.10.1797511410899;
        Thu, 17 Dec 2026 04:43:30 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581c88bsm43233406d6.26.2026.12.17.04.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:43:30 -0800 (PST)
Date: Thu, 17 Dec 2026 04:43:29 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, Wei Xu <weixugc@google.com>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 2/6] mm/mempolicy: preserve the user mask when rebinding
 preferred policies
Message-ID: <20261217124227.500509-11-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>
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
In-Reply-To: <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>

On Fri, Dec 11, 2026 at 11:38:38AM -0500, Gregory Price (Meta) wrote:
> After cpuset.mems changes, get_mempolicy() returns the cpuset mask
> instead of the application's saved mask for MPOL_PREFERRED and
> MPOL_PREFERRED_MANY with MPOL_F_STATIC_NODES or MPOL_F_RELATIVE_NODES.
> Rebinding overwrites the union containing that saved mask.

Wow, compared to the other fixes this ones seems to be pretty easy to
reproduce and also dangerous.

> Update the cpuset snapshot only for policies that store one, preserving
> the user mask and the existing preferred-placement hints.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-d2dfc928-c826-4137-bdde-085c94c24f79
> Fixes: 7858d7bca7fb ("mm/mempolicy: don't handle MPOL_LOCAL like a fake MPOL_PREFERRED policy")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

I reproduced this in a VM and verified that the fix works.
Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/mempolicy.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 3e751ebe1337..a126c3292727 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -549,7 +549,8 @@ static void mpol_rebind_nodemask(struct mempolicy *pol, const nodemask_t *nodes)
>  static void mpol_rebind_preferred(struct mempolicy *pol,
>  						const nodemask_t *nodes)
>  {
> -	pol->w.cpuset_mems_allowed = *nodes;
> +	if (!mpol_store_user_nodemask(pol))
> +		pol->w.cpuset_mems_allowed = *nodes;
>  }
>  
>  /*
> 
> -- 
> 2.56.1
> 
