Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246918;
	b=swz3WL9PCw8UZ9jrATgpAYpLosMPZR1JjO8OaumDD0BODyxeOozgItA1XLBBxOP5C4Fc
	 KMVAXeoAFx420zI0HLMFnR64CIzEeaRrYsMOT3QsvAc/3Azm7MXCs5+HL658WPmylgtlT
	 +p+3oY1nceU43gjLxzX/JBDZ674mpveNMbkMzSBQsXU5BAEjZFMzaIoLsBcwrQcz9ko2J
	 Q2DLdjvdH0LKuBWIrcsUpZw1IqQvj3TLK4sWq306vg5mzD1EA2iZfCMSams3pzbI77zSn
	 StlFstXNjQpLlaZC2Lsx6jPkGAd+I/3erurEchNderCttybh5kd1BKmnfrey+gD0NLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0kGzKR5c5Y/5hdkPgSTssq5XehHAnfR41JGYw5+5GQA=;
	b=x8V0oGpNlErawJMDWQWI6KCuFLcT2gCrSGN5/zvR6v1Yy4qgFjEIb/PPAdDCud9KS2ty
	 b/lbbuH8Ql/VjZioYQ68T4ygZ4c4KDllYBnWuNuCozlD+DyUjgXLmhsLpI+Uv07gI3Bax
	 4440abZwuOAtY8FGGxtsFIg0eotNynAnK4uadcL1Y0VfPX0uf70klOgYQ10qQnCseQXJV
	 LhP4KANRzaZrLKG1qJCF6tvcw7LlHxvreIEP/h91d5tYacJp3NghKQ4tpbGjei7T+3PNq
	 KBm9zdZEgohCtrHNK95PlCcdtwFDoEk6zW/R8FcwzGW65LdUrrNILZ94e8rzRwaL5BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UXemscwb;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BC6606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45BC6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UXemscwb
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so105836215e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796246917; x=1796851717; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0kGzKR5c5Y/5hdkPgSTssq5XehHAnfR41JGYw5+5GQA=;
        b=UXemscwbq/k/7qSVRTsi3G4E+VT9uLo8IhBRmarztoni76iw/QPrMwUUgJNcuvlBzC
         nRiT0gtu3h7vqip7BNlIzP/07R8eJcOQETzQfu1QUMZoLnE9qIqlmqLaYI5/BvmOUYOP
         O4qDhKq/NLP4uqsFWpefk8h/PQ4Pw7SD2Pc/YHnTKllk7wIynDZ7+m1L1kv06s6m5TUZ
         RLMw4mk5GHrpFIHImse8VdrUG8yCuka4nElqg2lUus+SvviNGZJTzIHna+3XHmc9LB0B
         aJTPX2CBNPc0Kt89U9YNNGifh7Sr3Piipfu94goq63PF6i04GQhopsWKdIAWM3P74LBc
         MJXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246917; x=1796851717;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0kGzKR5c5Y/5hdkPgSTssq5XehHAnfR41JGYw5+5GQA=;
        b=Tezq/hkb8tr2Slmo9CrcnTcAVYrOz4sEACpaST0eTaz7VMxOGaXhzDoYBnTy5gTBh6
         YNDd6WMQI0fA0jCdJswQ/2V1cZgtylQ44DQD1g2y15O0pNOxNEnuSAin4ZJo/tqPAhH/
         ociUfhY44Dx45Uhu/Kd7zBvlWXsex7Q/pgk9yI4oAE4KbfF4SvVn6qxfs02WpsrmoaeF
         7m2XsIXb/x03ApzSUDDAA+bUKj7RRcxR3UxBo0zSVN8FrfoRI8RxEwH6MbfnHTsNh/5I
         M3yz4pUF5yRyoBBGCd3keGLydpYP8QMMPJkj8qESzac9aBpGWxpQU7skeseHFg5LtqD2
         zP5w==
X-Forwarded-Encrypted: i=1; AL+hErFxg0+1iX2Lg4/XjDKz2h57JFRzPV9jZ7ckAkgDwZVZg1CVKC0sJZMlf+OwQKvnMVlfO1au6AyjTyvUbcs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q0JirmwgzTv7Dxe9bBcOtOImXrgtRG6JasLKEWrMO5U+FoSf3
	P/9QZwlFRDYbXdorT4GGUo+nE9EN5/7UYDAgZEqP08L4Fs77iP/SF38GWDBkOtCnBUU=
X-Gm-Gg: AZFdTZeYw0QVfJzgy/pyuTj1z+lzpkpCvnVBQ0eSgkU1gpMO/kNq87ZIJsuGG72Dbsg
	FSoGxDqPXdaXImG6kuhEuKbrXNRSxNGSVyBhtgIXMLg5QKGLTZw1XfOaZ0uehObnrXQghdd+wZc
	joEYRy4GzLEOKxrkyYFYQ20A2OgtzWP5OsI6MSXZCUhLdd9ai5koloTf08MA+BrKjOq/3ed2ObL
	7ZWroui7d7BybfNlrFUY1KDfeayspB/1Jxa4a2IuYRTuQo9gVdxOUyxynp0Ma5IIF+N6vPYWpzD
	2OtNv1hKXNB+xFU7YXThj74dL1ORhyMFf5fCMpXq7ReHTPK1iAK+M94h2n2cpgbCPoY4nrs9v0s
	1HyMny4oXNMegUtDyUPpSlQd4QOJLMPV1dUkAY4U/DhN+/Cp8Y/Vu+oZwvB55l5dbFY1mvXrOVs
	OYO4S/MAEB8joTY/nKFlO0JJJ44YtOUvpK+Mnj/5d4jI9aPEYgoI34gJfqtBezgwoc4su7aen0s
	+qzj4QiMvlg0qcZp7KxChewhd2PLFkLVt+cQVFcr3v/OalO7Tg1Q1SfPAhJWr43EOSzqu+O/dtB
	rIo1URyMzXv/QBeOkXYiPLZjpdpd4QVeJTxJ4c4=
X-Received: by 2002:a05:600c:1d86:b0:4bb:6a5a:7824 with SMTP id 5b1f17b1804b1-4bb8892099amr871415905e9.30.1796246916603;
        Wed, 02 Dec 2026 13:28:36 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm17598715e9.9.2026.12.02.13.28.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:28:36 -0800 (PST)
Date: Wed, 2 Dec 2026 22:28:34 +0100
From: Michal Hocko <mhocko@suse.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 01/10] memcg-v1, oom: do not sleep in worker contexts
Message-ID: <axCNgqe_sdvlbQFk@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-2-mhocko@kernel.org>
 <20261202191536.565275-1-joshua.hahnjy@gmail.com>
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
In-Reply-To: <20261202191536.565275-1-joshua.hahnjy@gmail.com>

On Wed 02-12-26 12:21:55, Joshua Hahn wrote:
> On Wed, Dec 02, 2026 at 10:53:54AM +0100, Michal Hocko wrote:
> > From: Michal Hocko <mhocko@suse.com>
> > 
> > SVA device faults at the limit of a v1 memcg with the OOM killer
> > disabled can leak a css reference, or cause a use-after-free of the
> > memcg.
> > 
> > handle_mm_fault() enables the memcg OOM handling for FAULT_FLAG_USER, so
> > a failed charge can leave a css reference in current->memcg_in_oom. On
> > VM_FAULT_OOM the caller has to drop it in pagefault_out_of_memory(). But
> > iommu_sva_handle_mm() sets the flag for faults that it handles in a
> > kworker, and never makes that call. The pointer stays on the kworker,
> > and fork copies it to usermode helpers without a reference:
> > 
> >     kworker                            usermode helper
> >     =======                            ===============
> >     iommu_sva_handle_mm()
> >       memcg1_oom_prepare()
> >         css_get()
> >         current->memcg_in_oom = memcg
> >     call_usermodehelper_exec_work()
> >       dup_task_struct()
> >                                        handle_mm_fault()
> >                                          css_put()
> >     iommu_sva_handle_mm()
> >       handle_mm_fault()
> >         css_put()
> > 
> > Fix this by explicitly avoid oom_disabled path for workers. This would
> > simply fail the charge and bail out without triggering the oom killer
> > same as if this happened outside of #PF handler.
> 
> Hi Michal, I hope you are doing well. Thank you for the fix!
> 
> This was a fun fix to review because I wasn't entirely familiar with how
> v1 handles OOMs when the killer is disabled, so I got to learn about
> this mechanism.

Thanks for the review. Yes, this feature is quite tricky because it has
loose ends quite far away and a unusual worker context change while
sleeping inside a worker makes this hard to spot.

> The fix looks good to me, thanks!
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> And I also reproduced the issue and saw that I would get a KASAN
> slab-use-after-free before, but no such error with this patch applied.
> I don't have easy access to real IOMMU or SVA devices, so I wrote a
> module to exercise the path that you note in the commit. It just
> mimics iommu_sva_handle_mm().
> Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Yes, this is the most trivial way to trigger that. Thanks for trying.

> > Fixes: fc36479db74e ("iommu: Add a page fault handler")
> > Cc: stable
> > Reported-by: Chris Mason <mason@kernel.org>
> > Signed-off-by: Michal Hocko <mhocko@suse.com>
> > ---
> >  mm/memcontrol-v1.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> > 
> > diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> > index b7f286888507..f2391eea4e0d 100644
> > --- a/mm/memcontrol-v1.c
> > +++ b/mm/memcontrol-v1.c
> > @@ -1100,7 +1100,8 @@ bool memcg1_oom_prepare(struct mem_cgroup *memcg, bool *locked)
> >  	 * victim and then we have to bail out from the charge path.
> >  	 */
> >  	if (READ_ONCE(memcg->oom_kill_disable)) {
> > -		if (current->in_user_fault) {
> > +		if (current->in_user_fault &&
> > +				!(current->flags & (PF_WQ_WORKER|PF_IO_WORKER))) {
> >  			css_get(&memcg->css);
> >  			current->memcg_in_oom = memcg;
> >  		}
> > -- 
> > 2.56.1
> > 
> > 

-- 
Michal Hocko
SUSE Labs
