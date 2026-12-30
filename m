Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636383;
	b=XJYXtEcBL9AjILyeoCJKKeUnEGkKrQ+SIlEhlFNvfQzvHvkXHs39nRDkC28UcPIuo0g/
	 AsID9GTZBXJwrH6tKkHnbrVS/6uyHX3MwQbXJ3EtmF23aK1DC31SL6DwVczTcLXPBn6MZ
	 iPrg4ssZoQacQD3X9i3CWCw3+3gLuPujUioELQGYVnbLNJ2YIIrYWzBJbh9IyTU8lyCuw
	 DdzhyjCRyj4UeugWzslJCvCPZY5f99Dg8haPcNiFG8xVFtmlZZzonYq5xHJobJnd/YfSl
	 ID0M50xRnlPnifHOX5wybsw7llzvXXUeXmCuX53rvQnJaE9c6uaB/VSrlqwlXNImEtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bJLylIIYLGBh4+GGMRGYwqLuA5TOs91I/pHa203UAE0=;
	b=F3/JUHd35jtRZGMNbGP+KZCQqwTlTPOPSjxlUpbBjzVz87dbkbTyEPQh5aP0mmC+lHSF
	 FSBIUpWn+56ggp8fXv2ccNhok6Q/6Ocf1Qb+jVD0wFRzH+KHJbJxWNQc4Bko7/tJ7QgS5
	 MexoKAQDdENVx01jpNDbEYP23Xr52fwz95bL63SFLoIKQ90nddHERjtoWakWRLvlXpSvU
	 AKuHOZuTgXwK2oSnDlm0YAOTnIIGCgmAQGOp1+DSAnUO9I+wUKyG4anYhyJVSeZQiUBzW
	 cGQpzerFGPWBz/1BxesKS4+KTQxNHjDVLso1XdoFJKIMq6KKZK9aTCTRRzQNBVA3aQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UpjCM8nI;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93798606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93798606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UpjCM8nI
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso21770885e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798636381; x=1799241181; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bJLylIIYLGBh4+GGMRGYwqLuA5TOs91I/pHa203UAE0=;
        b=UpjCM8nIjglzewkO9WBRjfzx2yST0eJEB+maZLUSsTWavh20o+EdoTH1gYr/Qi7vue
         M9EyTWbVRmadoeuu1XSRYx5XMrGvotkzTBZ6t/OoU3S9XSYY7188YufcGP9tJoFItmWP
         xfcv0vjcdVecvDzPEMEK35CzG9IYvKPDU30Z7NvrwFxgZhXZ+etSVZzh4TlQO/RenwAr
         S/+EFbWme0+XjVwScLMLU566BlNAmDjsTbRlyVSpxTU/nHcmmczPAdxM46NUZ2f2leHf
         iYLfV0lYmatupEx9HD2IUwtERVV0hq5cWtopqBXIbYgCS/KpT/m7Fw7ZX974tWtLQuui
         jbzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636381; x=1799241181;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bJLylIIYLGBh4+GGMRGYwqLuA5TOs91I/pHa203UAE0=;
        b=SD2M7HIPbstqAKD+2AeM4e3BpvLcYgb8WHmIfW77v4MYmp4m75yo6404h/4tjpQpU6
         c8pkWqlFgy8ckLX2XCypZUBYJ5EywqAeo+K5RQBTJaGllYJoR4RIckjQ+NzlleCj3A3J
         2QfaRKXu/dsw+h/Z/isxVP2NIu8b8fAQJNnh/rNn5tTuqwzyJuOeOewMFhDYP4gX/8m+
         SsCJmSgFQuzikZ6KWMcKZ2tsiVwwVPI276PcQQ0w156vQxSeEKjUcu+LYArv6Qyun9Vw
         SJ9QlcWoIB8XdrkwjzlnwqIV4vs1bUNOtUsBANw3SZMRSO+ONb+EHAVad5csgIkgxTbP
         z+Tw==
X-Forwarded-Encrypted: i=1; AL+hErH6sIl0UwFEToNFfLKtno5xUsHcYdt/L/72nuFrqEHzaCH3aZzBd2R/SCLYRsx+hbiyDjOddW7XW2SZtds=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxlP3ywKXGNpQOXf9tm5ZE4J3DIF3NmJrJAVRJit378iNu+1bF
	qkrT40iW8O7evWESAVrYXVLZaIKfvVanyTO8SwvOeG0uPlxMkmE6PLE3bWgPcoViQHY=
X-Gm-Gg: AZFdTZeRDQK1e22G4vRIdzmWpJX7ima88j+Q0m2OvnHaCrOnr69dNh81osmy8B/gb14
	ygh+B8FSf3OD4UzUMbhF5ZOY2xKH5bUA22iS7CLMmA5sFFioaYXCyG5nFiokL2zyJsmveC2tC6w
	wzBcyHTUM+qDmCQ4BoBhEVJbSJVDFAFwIsRvHmdtaqE09KgHCCSgU8hsyTDfkWfW0TAUPmVz+lP
	NM1nU9FKCufUcUwziGEgzQ5JNDJ4FG8ad/tvEkGN2C6Gieb0aegWLrXNn1zfDvYeLcCZi675LI9
	nf/q2yRG4Teq9jMAIt9GmAUaGgJ+raXFJLj/WIo6izeF/3kwzaXIKyTHHRRHSWGHfM39tfUG0EL
	U8IFsAsgncQIvSkQDocMOHkhDf8Mr9ZhkI8Jp0FlL1071zrUeUxcesSOQP+6b+aK2Ho5NeM54hY
	hbQePaE/TRFAr0mvqQO4zCMgRVUiCqBnMCmXs8RQYEV6Yy8YQ3p8UDXdPEe6Qn7pfjyK8XFvGpH
	SawHgIRG3EY0VAbeT9OTlty0mJWjlYk8x7MierosQ08updt29Do9YEqqHYYVy1SAVPNadMS7F+j
	17nbBNDbNqiGVY8fZeZErJ4JKQwvy8oRaIULSUabfPuiLZKtAsFPqfGc6UK/vos=
X-Received: by 2002:a05:600c:5246:b0:4bd:c0ee:2050 with SMTP id 5b1f17b1804b1-4bdcf8e35ffmr404519775e9.28.1798636380869;
        Wed, 30 Dec 2026 05:13:00 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm71464148f8f.9.2026.12.30.05.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:13:00 -0800 (PST)
Date: Wed, 30 Dec 2026 14:12:59 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Message-ID: <azUDW5FXYgqZIZiS@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
 <20261230023057.7c87a621dae0c664ae272de7@linux-foundation.org>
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
In-Reply-To: <20261230023057.7c87a621dae0c664ae272de7@linux-foundation.org>

On Wed 30-12-26 02:30:57, Andrew Morton wrote:
> On Wed, 30 Dec 2026 10:59:25 +0100 Michal Hocko <mhocko@kernel.org> wrote:
> 
> > From: Michal Hocko <mhocko@suse.com>
> > 
> > Robert has noticed that their arm64 systems with many cpus cache
> > excessively and this is especially noticeable with smaller memcgs. This
> > causes a bigger discrepancies between memory.current and memory.stat as
> > well as cause early OOMs.
> > 
> > There is no specific reason to cache 64 pages. This turned out to work
> > quite well on typical 4kB page size systems. With 64kB pages this is 4MB
> > which is a lot even for systems with moderate number of CPUs.
> > 
> > Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
> > current 256kB size so there is no difference on 4kB page size systems.
> > Long term we likely want to make this more dynamic.
> 
> Converging!
> 
> 1/3: I'd still prefer to restrict the 256kB change to charge
>      caching, for the reasons mentioned earlier.  I also see that
>      changing MEMCG_CHARGE_BATCH will alter the behaviour of
>      bpf_proactive_reclaim().

Dunno, it feels we are adding more arbitrary scaling for different
usecases which will be harder to reason about in the future. Especially
when this is not backed by any real life data. My general take is that
whoever uses MEMCG_CHARGE_BATCH is basing their heuristics to scale with
batching. So they should stay in sync.

What do you think Johannes, Shakeel, Roman?

> 2/3: lgtm
> 
> 3/3: lgtm also.  I like that it also handles the limit writers and
>      avoids the unbounded reclaim loop which I was concerned about.
> 
>      We can still exhaust the reclaim retries without ever
>      acquiring percpu_charge_mutex, or before the queued workers have
>      run.
> 
>      There's also the possibility that a charge initially fails at
>      a child's limit and subsequently fails at an ancestor's limit. 
>      We've set drained=true, so we never attempt to drain the
>      ancestor's other descendants' stocks.

Yes, quite possible but also something we should be able to deal with
when pcp caching moves to page_counter so that we avoid this potential
false sharing problem altogether.
-- 
Michal Hocko
SUSE Labs
