Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908685;
	b=arB6pkoDUi/WpoA8EgP+7kTSdmwANAxxUDPiM4SjDZ5799RH41zRkG8PkKKd5XTVHXnN
	 y6eJiBOSOXj0EUi/kZEis+tFGaUVyVwmHjzn5jelojpmwzt9c9avMENuyn7bG8BLCCFqu
	 8yWPJFT3GXPeiThHiIEN999Mer2LWla6ObhFH1p5H2Sb1LA4L3tJvzt399sqMNRvVQ5Jk
	 kGL5vYnQUvucBr+qX/3rqlCfiANYhHloOP7BhJ3IvhyzLpMyR9PTlXEtefMviimLmVpJT
	 brVPo85P5L6W2f9B1ak/fFMYS5v6SLb+HVO8xlx8U/DxUYPHK10vBlNm8Vuna3Ivj2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ezi1UImVMve3ejsJnrgmeir5WNK18qNwKzfhd45T52U=;
	b=rFFmPzTQ8TfzFfxlEOGoglnGfUWWFAVk41kBVgIX25WDUCcohdCsRrE8l4EkW8shwdc2
	 xQ9xCd1cAv5G06kcZwJANAueTm2kutyZnVMCqFKBM6PdcH2RwbPBcLUmosv4s0pne8J22
	 kaHZYU6fm8WoPpJlMGglVWOdYKKmkltsexz3gX0xwzcf+bhJCuKrfmGKpfdi23HKtu3i+
	 nox4QK9hCvVVXOISIEh372pQt0IYtuoE/L2kKffx1P9lWIKeDRkkqFBpiYas5nlo1P+Gy
	 7a5aLCfw9L7s5P8WvbvxpaX90j5KHyryuWi+HsRAMwNLmyad6WWhZVRq1/lZLQOznGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=b1x6FV0g;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEFBD606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEFBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=b1x6FV0g
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a32576da88so1303348f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796908683; x=1797513483; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ezi1UImVMve3ejsJnrgmeir5WNK18qNwKzfhd45T52U=;
        b=b1x6FV0gEHjkGIpbTaL2eLXsb4zEr9NLKfNgnoOtt/tAfXDgHOeVRbexr3SVsQp+CG
         9HfX9CLavLujmVJTJo2uIk/s3PVkpLp8Wjgzw+fU3OxtzC1OploFEhIwRQ+EI0Qh7pSi
         V0OU+czu5OXQMV8f5MG9bW2gVfdE4UOFnhdH9unhpjU2XT60F2eqdEY4GNStOMI/AccX
         f4ce3+nqQOqaYyl90tiB6UzgCgiF6pkQ2YYG1ymaStM8VDVW/dYEe1VmnqNuk3Vf7mMq
         WXwDOvMTPV9duWhCRKzfzxN2BU9Rvm0eOemU9+2ayK6KP26YlISpUW+yjCNd92+Wf4JG
         8xUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908683; x=1797513483;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ezi1UImVMve3ejsJnrgmeir5WNK18qNwKzfhd45T52U=;
        b=sy6TK8zYKCoJA5gncnMPXSHlGCPj6oIku/wXgmR7MeZUmNQUnqYjSOPGJrbAZPQUtI
         T45u6hw41r8t0pXC7sUFRqeEofNLBB3emBPKZs+4Hxh3dWJXMzhMA5LYqxpm/lt/z8Bi
         SZ9j0UlNN99IbKFHuKSY/Sg3apvwCDBYvXP9UJYQbniK4KQ7iEAMjAdTiKjROe/33eZs
         eYmS1P1W1SYUU4Pxx2kVgcuIqosSEY6AO2jBd0ew5IRocFlcNdKAtpabdbLFcF2Jqo1D
         QZcQktwyyhXKa6WICDnwlWx9ox57xsGEdriJg5Ms/B6MkXaocyFOSo19wHDgbdmcIrw5
         FH3g==
X-Forwarded-Encrypted: i=1; AL+hErHQtgc2pMSTHxaiJ/ly/QcE7T7D60syWVuQZhv8F7vx7PCFWSuNP+ZMScFCRjJaUsN3zS0N8uhWITApm5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv81LRcy5nU1+ozRU14naLyJjwGf/D4c2kh+oiUgJMW7LV0Fge
	fpAwaPKGcRhYwKuT0DlufLa0bcleUHZQZNKHdYTkaPh/hi6UukuTYRC7mXrjkFGHFn8=
X-Gm-Gg: AZFdTZeLdqFq9p0TYvF+z5SVSY3oXcIQ4YXP63W8Wy09Ga3bp0Jrab+6e8WzmV3GSbN
	X0iGqlXUmbMd/pqiW5a8+DncB3BVzaESignYqtJ7mXTnB5PXrne1+CPCPKJoVLDy+JxXQqgecN1
	Y/CttAOzoCQMQwitSXnAlqWLz73IngeCYw6VqqBlPrJq8S/U5xQny7gSkYJXvmPGnKkFyVLXMHz
	JSkQ5DuaIBRWLIkNiOnnVZBiwZhRyMyAruYZmpigKR2HXe83KmpwBbPgT+QWY6Lhm8J8wW8J9f9
	pAmja4yGE1CGI8Ld3t92C1cCmllJpln8KuzDymNg4khNdDwQroi4AOPHaNUD/AtOnRg0QpOwaaJ
	LS40ufDK3ugXIsp4RQfq5G3oB9LRO4vZCLHUXDa3nY/7U5ueU6nAxIWkvdXJzHFU2kkIdE0mcvx
	qYL28Z/BTwacliOod3M+jG/HKf2exI14Ai+n7CX4U0Q2Rb32suxhxUWEUkCoX6t06KJ/Iws6TF6
	p8Tn+B8E4sMheFF36HdsXp8/pQGfKWj76GJEOl7BiVGGcnHBu3e+Y3z5vxwXQccOglHQ9iuqN/E
	gL91gzY1Xnvv+Q8oxRMb7wRm3n0tAKgQ5eP9K/aC8e0=
X-Received: by 2002:a05:6000:188e:b0:4a8:b60c:e129 with SMTP id ffacd0b85a97d-4e046db9a4cmr11952583f8f.11.1796908683252;
        Thu, 10 Dec 2026 05:18:03 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006a91sm12276251f8f.35.2026.12.10.05.18.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:18:02 -0800 (PST)
Date: Thu, 10 Dec 2026 14:18:01 +0100
From: Michal Hocko <mhocko@suse.com>
To: SJ Park <sj@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] mm, memcg: memcg is tracking changes through a
 dedictated git tree
Message-ID: <axqmiapQMdRk-zYn@tiehlicka>
References: <20261207140755.25489-1-mhocko@kernel.org>
 <20261208013953.94048-1-sj@kernel.org>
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
In-Reply-To: <20261208013953.94048-1-sj@kernel.org>

On Mon 07-12-26 17:39:52, SJ Park wrote:
> On Mon,  7 Dec 2026 15:07:55 +0100 Michal Hocko <mhocko@kernel.org> wrote:
> 
> > From: Michal Hocko <mhocko@suse.com>
> > 
> > memcg related changes (those that are covered by "CONTROL GROUP - MEMORY
> > RESOURCE CONTROLLER (MEMCG)" MAINTAINERS entries) are maintained through
> > a dedicated git (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git)
> > tree. PRs will then be routed through David's mm tree.
> > 
> > This is effective since 7.4 release cycle concludes.
> > 
> > Signed-off-by: Michal Hocko <mhocko@suse.com>
> > ---
> >  MAINTAINERS | 1 +
> >  1 file changed, 1 insertion(+)
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 9b112419e48b..87fd8c40cad4 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -6870,6 +6870,7 @@ R:	Muchun Song <muchun.song@linux.dev>
> >  R:	Harry Yoo <harry@kernel.org>
> >  L:	cgroups@vger.kernel.org
> >  L:	linux-mm@kvack.org
> > +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
> 
> FWIW, I found most other mm component sections have branch names, too.  Would
> it makes sense to add the suggested patch baseline branch here?

Thos are mostly auto-generated branches for linux next. They can be
rebased so I do not see a particular need to mention them. Most of the
development should be either based on the last upstream release or
on top of other changes if there are dependencies.

-- 
Michal Hocko
SUSE Labs
