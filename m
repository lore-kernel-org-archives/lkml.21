Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924392;
	b=F3UD9oCKubLdQXjdfz3+tg4UMLuX/ZiVo6Ivzf1Zn4FHlUFOhNHCe75RUYE+5726q90e
	 e7/ldzRj1T3+v3fh3WnW5rDyVpAw01Z6+KYafwsnHXWeIxOqQaRjGhbFLrVsBPPPlnxTU
	 nuIRtrNSro1cDf1bWH0hM6sAWX7dnXKlg4qEHMLGOiZD/aJmwSGbhQsIwaf07HN461bSi
	 jVuP+wGWeHa+e50GD8rP60H0GYTY0D+M7XMyiYmSXwWLa8nNyxkhF7vx/AD/0iA5Tia2B
	 KG3IzC9ceIq/5V0wkNhI28xGP5K/bBN3/HuKYWIiNXvPmJKP670hRpd5nrPhHxsJiRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XNPFK1XJnO1DMCH4f2CtJR27vKa2I9oaTkq468cQp6I=;
	b=Znbh/BULpJSJ81UwEP7DctPJ1SWUA6TcYtfxg9Z2aO7q/5t8ehG66VQrm6ZHPnSD97b/
	 X1jFVRgIxpG4D6s2UXIeqEB5M6BA//m9FWr5CboInki10n/ff43oKZwVZxXvAYsgJdZNP
	 UN1qI+sWlJk1j1Qu4o21Sy6YysYaxZ40TOWF/uIGwUIIgVh2niiw8TiiOCOVEQv1dtHEb
	 GY8i41MhlMuZD2Ky1xSH7dSYLkm+UQMkngVBpzjUeV9744lbFTOFMWeRenojHH7MuUz78
	 8Yj34VV65SKirwM9W54A8UiHA2l2BPsuLsYJk2XgqMOJwsIyfTBeyr/BOi3bJuAhySg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="U/Fj8WvG";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9282F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9282F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=U/Fj8WvG
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so22830f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796924390; x=1797529190; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XNPFK1XJnO1DMCH4f2CtJR27vKa2I9oaTkq468cQp6I=;
        b=U/Fj8WvGFY6ujGYr+UfKh9RfX5glyRMszpMKzw/KVbkf26FdOA6Ec0bVrL05vz1xTB
         E0/E/M9xc8BJnFFWkicVuzfKi3snD8XyKUv/4i2b05vQ6r2IHwjEOm9Gn/IzQsIGbEwz
         odScUJm3sOdndCpTiRU2Hy/0WCPnmMch88Wopy2qTNHbdj6iauOAPQNgo51MliwHi8oQ
         d5QF1edUVitYPQhsrYS6kFOR8I3zqCttmYZCfcQGkOJ68oaWrvoxi54Q6N0547LK1kIx
         IRXGW3VTceKOdBqSGI1ZLQ7DQB2TL51MZEaMoSz83qjNVUIYxElh7hQpZnZiDB0YjEvA
         X0ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924390; x=1797529190;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XNPFK1XJnO1DMCH4f2CtJR27vKa2I9oaTkq468cQp6I=;
        b=HpZAGexr240uaO0A1KChH7/XWuY1rAVSSiK3/C0C8JdunFj7r0qROjJX4o0Cvn6Hop
         MlJ+eylvQQKF0s4yh1mqMCBWO/WkDzUBrV8qAkn7oyL5tXFJ8qNOrZuSDtOfCDa6lC2Z
         yOq9BDiwO8SI848dej+qOlm2BJPCkMPDruMfMCiQ5y72QsHDWl51ZsQEVYnbZJccfWLF
         OV4SFmyGHG8ONO/OojUhxvCGe2phcQ91EFNkE+anSVhAoKS4rGX7ZcHPXzk7c/WaUBdI
         T88VbhWqhYI2NMZTVR1XHUijDxjC3VbiVrnKezo6edwpcB5rRazMCjsAUqJP28Mxb8d4
         GewA==
X-Forwarded-Encrypted: i=1; AL+hErHBGgb8CQJKsEUEPKyTSEp8DYj4WsdSJqKUehDCm2YLVa5szLn+ibFuUBKImK98XQ9AHXRc7WuSZAddDyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsANrzS1UXcfs6ByIlTfFA5jziGc4IlKScvid5Z87EIKia1m7x
	92SRwEyU5xIQmXCVlzereRMxEMt7CfCxx56NXrRxxY8YmJtnAjUIRdVhNROP3vZ05rA=
X-Gm-Gg: AZFdTZfdiNcGVVPtAyaTtHBL5V98yRIfkMYRpJ/ZIiHjHyxYATUvj2KJpPBug4HY+d5
	6Uc3FsMJqwfnZ2qBdz5CLsEh4RWdwkZaoXFaZA63Ide1secBY30bCIVlf5/hbiYDJRgilhBDv2t
	eBJb/EKavP/rr5KH6X087u2J+az4D7YfBZSLarC/wDFRoBDEAjGkRkLXOKcwSX83fiFU7CHkVE9
	+PgQK7MgMwV4ihJVWrMja/0hZaFu0XkgsV7Q8mfOrFOVBnPwXaIcO1u6kpmq9xylhakTmxyKhK/
	TaMF2CAKmBtxl+j0REWX+CvJRf8ysWL7wttASCzx1xJOa7QgIFU1CCiWUVMvyldj/ez9MvQwmX4
	dHWrtM5Bi92okz6m6uShWgv+eQ5ENAMZb/kjscV8DqktNKAPh01oQAh2amz1kqOombp51Sy+pZD
	8DywZXjqa+vzhX40yb2WT8Q4L8ilQ+GipFdHoPxV0eBaNxuNMMPBTEbIo2HmCU7VqFwiWquVHsD
	J6Ne0LaKs3CobEpiIPuZRA99bNlQPadQsdgMShq+PbJEZnHfpLAIM4Mj9EFTqYaZ/IfM4JWkOn8
	pPUYaPnb47xkmkCDN8IpDxVvv8Zdc7P7SOgBX2HAcgdQNKv7yuoRIdSlyzXqlZV3
X-Received: by 2002:a05:6000:258a:b0:4a4:7328:21f1 with SMTP id ffacd0b85a97d-4e047fedd30mr11862827f8f.24.1796924389928;
        Thu, 10 Dec 2026 09:39:49 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e192e12b29sm8059890f8f.8.2026.12.10.09.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:39:49 -0800 (PST)
Date: Thu, 10 Dec 2026 18:39:48 +0100
From: Michal Hocko <mhocko@suse.com>
To: Roman Gushchin <roman@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	David Hildenbrand <david@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Xu Xin <xu.xin@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	David Rientjes <rientjes@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Message-ID: <axrj5JJbBDtYRdjU@tiehlicka>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev>
 <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com>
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
In-Reply-To: <7ia4cxrcizu4.fsf@castle.c.googlers.com>

On Mon 07-12-26 20:46:11, Roman Gushchin wrote:
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:
> 
> > On Thu, Dec 03, 2026 at 12:14:12PM -0800, Shakeel Butt wrote:
> >> Please drop this patch as Roman will continue to help in maintaining memcg.
> >
> > Hi Shakeel, sorry for taking so long to get back to you on this.
> >
> > As per other responses, this is really only about bandwidth.
> >
> > 16 responses over the year and 4 over the past 6 months, for a component
> > this busy, suggests the bandwidth isn't there at the moment.
> >
> > As David said ([0]) there's no shame whatsoever in this, we're just trying
> > to ensure MAINTAINERS reflects those with the time available to do the
> > work:
> >
> > 	"A maintainer that is unable to keep up with the responsibilities, for whatever
> > 	reason, is in fact no longer maintaining that code.
> >
> > 	...
> >
> > 	It happens to the best of us and there is nothing shameful about that.
> >
> > 	But that person will be listed in the file and contributors will have the
> > 	expectation that people listed as M will actually take ownership of their entry
> > 	for code submissions, reported fixes, high level guidance, conflict resolution,
> > 	community work ...
> >
> > 	This gets even more important as we delegate more responsibility to MM component
> > 	maintainers."
> >
> > So I think it's a question of whether this is likely to change - Roman, do
> > you expect to have more bandwidth for memcg maintainership moving forwards?
> > If not, would an R: entry be a better reflection of things?
> 
> I hope so, but obviously it's hard to predict anything now. This year
> was really busy with Sashiko. So if you/David feel strongly about it,
> feel free to drop me. R makes not much sense to me.

I do agree it is hard to predict anything at this stage. I can say just
one thing. It is better to have a committed (even if not active
recently) maintainer than not having one.

Now that memcg is moving to a dedicated git tree we will see how things
work out. If we are not keeping up we might need to reconsider our M
entries on our own.

That being said, I do back up Roman as a co-maintainer and I am not a
huge fan of stats based nominations and more imporatantly
de-nominations. Stats might be good to start discussion but it should be
a personal decision of anybody involved.

Thanks!
-- 
Michal Hocko
SUSE Labs
