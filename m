Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735520;
	b=m8zkp39IJhsLoJboKkcASca0imH4EQQpcAel+zA4pOGLFnAJTEgCQDz1TDqECiu5OihR
	 GcuX+GzdsuDLBYEZdeS+VpRqwNXsmbK7WVoNbxK1JmfrS34Xb2afIyd5I0GZgzh6BhvTm
	 6MHFLD61fkLn74zFlESb6vt7GGKxdpu7w6JFyL/LVFNhPWSXfwvHBYtZsgxIMEIhwh5mt
	 SwWV40es+6S6nuJqbQDoZxr6sFT2C92XDMKTuj3kdeXUyWMs8k8w13SLu8C6J/45h2MG2
	 F2zD7Nhw7z8nImAJAQuI7huDsQ3LP45nNOYViaB+vGi34M/8nc6QCbHS6zVRFQMLsMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rnVq55QmWppCTbtqO2pKYU6CBU1/Iwj+EW98jcNcM+o=;
	b=U0j/lOyQbH9Du0cD67AlOAWLlfN0+VNw9Rkjbt2lZAMK9T9dsoNMzns3RKnxPQ//ZCGx
	 g7oR7LP8z2qkZopNy3iq8ZzZ0RODgbZlERsJW+4AnlwYbCfRVS9l4zI1J7RMl7/2ooKLJ
	 7LIE95YrgP32eUYX8VAVBu10n46uJ1d3Wrtxy8IQ78+7evwKGmNoC9SlVdTGPBNkcJrQR
	 Hdk44FLqoPcTui3Tg9y6WcHHStOp8LD5jvDnFYn+pu8Gg0p+pfmIsDrijiKTPJ2njs0jF
	 6QUz+I/OWXlILDOyygW/0J3oyUfsMeMztcRLNtlrGYIU+XbyDX7U+ZpvEEt+DfAFgLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyRSXjn3;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0C6606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0C6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyRSXjn3
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-716b58a4365so2285149eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735518; x=1797340318; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rnVq55QmWppCTbtqO2pKYU6CBU1/Iwj+EW98jcNcM+o=;
        b=YyRSXjn3P/A0o71LLYNbUklLveXWKHbNbu0bIuOenPEghnyrMLLg+kbJdbTK+D4dlb
         zTu4I9210ttH8uD6242nmia8IlgtXmcOM4Lc9dYeURpwJY1PF1+WL2DhvRbtjw5nFhzW
         yWwIA81IP1yKRXAOcvg4GkbuxwTGniKqOHfPHzXfWO7DrFL7uHycNzFLS2Eud3lKK/wq
         3AwtQjjgI6DIcHMAiuRBkpxYUu+ZP+DClz3J00buAMekDU2r44oSJdqTX5gljSuWL3re
         dAl1mmsfnyR23AJCV+CrUG07cRja6Ide1NUkXDiLBGIjN7mnpdO7uZx3uIoIM0h4ZYZj
         KUbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735518; x=1797340318;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rnVq55QmWppCTbtqO2pKYU6CBU1/Iwj+EW98jcNcM+o=;
        b=BJAKy1Mjdm9Q/N29mUMO5GTPFOIT1Sgcu56ZEfoagttDcv3A71b7LMtDC0n5O7NPys
         Q6q53QGEeKnFmgr7RW0nMxUX8g5834H3dUrfK2GVb48gyCFbvDY+kq2wn0NcZT/wZ1Bw
         iOmgxUoc2zjzbfPrTwM6yfd0ZX395GsHrt8HnPw9YfHy9CR1FB4duB/UgGmIvf/G30lV
         WbQ+spmek2RwEDfUNe3X6vSdLlDVGGrWTy0riW+HoXA0Y6Bg2PvcBuq42AOTdAjb9s50
         uFm4XjVIwynje81WcQ1DUAd3Z2h1Ab+7zcIloqVFQNZ368xklJIx+0qYcKv6N8sS02Rg
         9U7A==
X-Forwarded-Encrypted: i=1; AL+hErGo6s9tWE0je2SQ8+2Jifv2E5g36m5YEluBSAOwz0Ct6nUAHYQ0nsbKWP4JY83kGekkqQZjDMwZvKL52Sc=@vger.kernel.org
X-Gm-Message-State: APuU4Z871wVJN0AvDNdyLklZI3shstvVnZfrCViPyc67jqQudBkZKA0c
	UlgmB9roG64ViKh7jGYp3X1fNlX7mwKrFd/e88dQYkm1lP7wjM8EG/1M
X-Gm-Gg: AZFdTZdK5QKrqZXA77kl9MPh4zzhFqe+Yr6/l7QClU+nQa/s7lE5Rp6r4DvkXfwOQQc
	i0AfvoFiE9mVW++87QERK1nXvEmKK6bG0a07o/cqgP/PS1Cq7x1kVH4azK50SAQNstLslx4Mq8Y
	8TObPlapeH/g5NRBfL/WtX05+5hpEOsn9OW23Qt25q+vjnTUGaTgzLoT2SxV6BpWUJyX8xfmyrk
	fGyJi/p2pK/RDIouW9ETNLoyFiU88VDpuyRXlGDX2a5GKMXhAVz0yPpPwI+pNuxmia2cy6BDuhe
	xECQy0o1SiMD6ugHEm7V5kD64dDChGEQliIBGT+j9og2U/e0PcvKkZKckDf9oJdC0cHqqYl3Z0N
	8RxnOgjTAng2CgcCQArnhTF3WbOPK9m6FwAf8qQWGTJIsLloNskSctU5EJ1zx2y/p50aLVfPNYM
	TLGvikE1PwgwrFlBe0wK5ThmL2BunSpTWFVhVLdZEzIm+I9V0PQEPAzZUkl5xSURh5NnpGrcU0u
	pgu0zq/RViKzxLcnh6WrFbrt8VTnocHylB+NL4h5XP1PZREVr4gzslxcEIBUDqPfllQFGRuy5DV
	AUO4GKHu0pVeUsP+N25cCxwp+zN6p/4JxZYPgDv1Oc93ebhGZ89r3vhlYPXqpZw6YC8cn+v9Shq
	FiXQO
X-Received: by 2002:a05:6820:7098:20b0:71a:e798:d31a with SMTP id 006d021491bc7-71bf2071c40mr7475401eaf.18.1796735518528;
        Tue, 08 Dec 2026 05:11:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:2c::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3a6e3dff4sm9627020fac.2.2026.12.08.05.11.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:11:58 -0800 (PST)
Date: Tue, 8 Dec 2026 05:11:57 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com
Subject: Re: [PATCH 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
Message-ID: <20261208125840.3155944-5-joshua.hahnjy@gmail.com>
References: <cover.1796670031.git.chris@chrisdown.name>
 <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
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
In-Reply-To: <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>

On Mon, Dec 07, 2026 at 11:05:08AM -0800, Chris Down wrote:
> A kmem page that is freed with put_page(), such as a pipe buffer, is
> uncharged by mem_cgroup_uncharge() in __folio_put().
> 
> uncharge_folio() has a branch of its own for such pages, and
> uncharge_batch() then uncharges the page counters directly from the
> current point to the root of the hierarchy, whereas other kmem pages are
> uncharged through the (much more efficient) per-CPU charge stock. By
> comparison in our case put_page() uncharges one folio at a time (so
> there's nothing to batch), and tasks in the same cgroup unhelpfully
> contend counters on each page being freed.
> 
> Let's improve this by handing kmem folios to
> __memcg_kmem_uncharge_page() instead, as free_pages_prepare() does.

Hi Chris,

I hope you are doing well, really cool series! I spent a lot of time in
the past few months looking at this path, and it never crossed my mind
that there were two ways to do the kmem uncharge. While I was reading
through the cover letter, I was thinking to myself "wouldn't this all
get batched with the gather struct anyways?" and then realized that they
would all just be batches of size 1 if going through the put_page()
path :p

I also took a look at the history to see why we even had nr_kmem in the
first place then. It seems like it comes from 5e8d35f849b1 ("mm:
memcontrol: teach uncharge_list to deal with kmem pages"), and at that
point page tables were batch-freed throgh release_pages() and could be
batch uncharged.

Page table freeing doesn't go thorugh release_pages() now, so I don't
think we're losing much here.

> A couple of things worth noting:
> 
> 1. These pages no longer count as cgroup v1 page events or call
>    memcg1_oom_recover() when they are uncharged. But that said, no other
>    kmem or slab uncharge does that anyway, so...

I guess this is user-visible, but I think the change is not so big and
seems to make it consistent with the other kmem / slab uncharges. IMHO
this is fine.

> 2. The root's counters are also no longer uncharged for a page whose
>    objcg was reparented to the root, which is how every other kmem
>    uncharge behaved previously anyway.

I left a comment on the Sashiko review, I think this is fine too.

> Here are numbers with gcc 16.2.1 on an i9-14900HX. In my tests I fill a
> pipe with write() and emptying it with read() in a four level deep
> cgroup (numbers in MiB/s):
> 
>                               before  after  root cgroup
>     64K pipe, 1 task            8800   9526        11011
>     1M pipe, 1 task             7052   7758         8527
>     64K pipe, 4 tasks           5999   9597
>     1M pipe, 4 tasks            4822   7426
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Thanks for the patch!! Have a great day Chris, feel free to add:
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/memcontrol.c | 26 +++++++++++---------------
>  1 file changed, 11 insertions(+), 15 deletions(-)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 3d040fea074a..b2bbc1c0fef8 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -5529,7 +5529,6 @@ struct uncharge_gather {
>  	struct obj_cgroup *objcg;
>  	unsigned long nr_memory;
>  	unsigned long pgpgout;
> -	unsigned long nr_kmem;

So awesome
