Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373560;
	b=AKwPmYh/m7WK3IiNBCicNRm3QnsYxH9Nfj5d+nLaipOwMi0IYdbvlleShXxwLUgW+9QX
	 a02h1PjpHxwNZjOehwKkOO+Lv8YWurN3/T2BUM7Sw/Sr7ef4wNcJzUwQET038CucedZuu
	 XPpTkDx6DRmuZi61frcxw78cvhcrzPVZUD7HXOCB5Y5YlrZQfHKezy6EEg1XQGmye/XfE
	 zB3Cv4XpK0GH4mJNzIzPwin9DVrsAuee3OP2xhxu8BYLXfg4Mf2lGbEUp3h9HZB5R4dUf
	 LSwaqKEJXzwwg6+uJuAy3BMJsWymHghY3UJwTlszYZNGBUWsSU6su6WuNOflhXJ/oGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Mwdf4/pXzR/NCgWjqatfQQbVsx/ybeIbwEN41TLLDnQ=;
	b=0RwVt7Nqq70S4TWaktvLhbI/107poIF+MsKvMEgNPIGgoEOn/XTUL3LOrCDIxaevDjo6
	 9Eyr6ckfKDGbMt07PNG2jn7fs3IOnFUuZbqQEXY1x2cBxd0P/CBkNogAYydtPnO9ft51a
	 kmSvMhxOoxQPbjsbcj0DiNIG52FBljNj8BxfGOOKr3VJRT7uznBLHZI4qOOAqx5SFkJ7l
	 IGLBB+CrV/LFXhlZBr4dJpIDljA9awakOXYOXMg121kbBgh7dajtSZ3uZTpKjseQ5NPWw
	 LBnPSdnE663mHMOSC7TcMW4HiBQUjbIDH/HLepvA+hVwr+yR4TI/gjrIj/R+VFRgopQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Yz1JyvKm;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38F7606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38F7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Yz1JyvKm
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a357b1c649so352281f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796373558; x=1796978358; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mwdf4/pXzR/NCgWjqatfQQbVsx/ybeIbwEN41TLLDnQ=;
        b=Yz1JyvKmI8phDiWPgLujgGUFQdq7IUIuG32t6dRf9+IVH+W3osNwUg5dbBUGoR1pPi
         aUmG2Ub4MQ4D/FUJ+ibm2yOpmHbsZgKSyR1l3yV4Pcbwz/EM26etICuP34TSpCMoT+00
         rPsGbp0+DKJnJBDTz/jILzIY4fqapB6iSLa+jB1rrqaDb7Rkz/Fgl38MUK+02RXTCRyi
         mm+8/CbpODSuPMJa2DZSo19kL2q1nhzU/tnBHnWqKIVQB76/E59G2bVyyLcxCnPGoe2S
         KGDDdTkXhZuF8yRPmcpeDWlbGoR0raosQ2ugkc8m9jRGyJ2/Ll2egONcxGYxPcOll9bf
         No3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373558; x=1796978358;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mwdf4/pXzR/NCgWjqatfQQbVsx/ybeIbwEN41TLLDnQ=;
        b=BJtqM1C6X09Ob4bygKvI2M9dXEB1R7fPsxtGl6w+cTMryMl8BkydhIz3U956Epddyp
         GOhSOY8659SKcNU3s2IrMYE1w+SghQhpxCyb6V9OizBccu9qtN5Y4TUaIA0yfymK9kai
         iqfnqtlPju2tYknCJW+CtONBTPlxmZhCZtJbcaJQeW9CPcRwqa6u/9FZP5DjsbHlbhPv
         gATYFx6pzoTm7PfPzuzorwcL4OPK8aolqTIDig/FoJbaGU9iitC996Gk0l1RYYxNfsvv
         VxwrVwY8A9P1A+l2FUW3knSSgCMIVeUOyX+sdF2FJcHLp7S7MyBtXdQWqytGrEzCrkxV
         UOPQ==
X-Forwarded-Encrypted: i=1; AL+hErGxjpaCrehZ0foz8JbSJht7/GbfQHQQM8uQi1TOwsVRpUYe/+66ss0d5ACScP0zRIyQ6Z0ojPtumDJr8rc=@vger.kernel.org
X-Gm-Message-State: APuU4Z80sBt/Nmx488x2Coomoq/KUNCVyVzheZdKmIiYgfJFA9fLpy+Z
	2t925wCmo8TKsigI1pLqsuD6lElTfz1wiy/I6FYkUkJXqTtk4MaSDpRmrOciI7aJnFI=
X-Gm-Gg: AZFdTZeZCR8X4B9PfB+3+lzmspqqLNwCINmzZa4cLHr0fhb14PzdGGKUZI+oVuEyQHN
	gbz+PtYTS36rS19Q3MvOkN1wE6ulmBOqTHMSR/iij0AvnZptu3z8nRHHCti2m5RsAFx+skWm08T
	PyWPn9tQ9KNJe0hFYsAQv2gdvH8g/ko3m2jryNisTU5ihdp9GeX51676M0vK4fe7eM3uLdMWT6t
	yje+XbNye/NqDsMxqNsjX59DmN0O9Q204jExluv9o3FPlfLtmMQpH9KiFZlhaWvViXiXbIjLH2A
	TyvObFcVtqFJuQCZtoqBIYfywAN7/xfyqgS/041CRfQcODQD6wuETQiUXdqerFl15yHBdcRI8KB
	Lofq/8QOA0QY7zpIEgxCrN/AE5NudtgDxRySYGCZ4EyXYsO60hm1swYdJD+nDkAuVgUYvJDP1PK
	Z6yLlhLG6KcUa9KTNZzUxpEiDGF1AP5oMI7sOU0VWYM3l6piJD3EQup1x5floJCKa7g8m/fOBOl
	TFhnB1NWCOwg/bBNRDIst1eKJXkzB4DuS9mjPtrAO4lh26h3kvSONflFnMATyiyhthSbAuk73SD
	R6Cmb9xqO7PM+/qLHh6PShdUK9IPPvPgOrwfPeapeg==
X-Received: by 2002:a05:6000:990:b0:4a6:c3f:9d22 with SMTP id ffacd0b85a97d-4d1ea4b3773mr2589152f8f.39.1796373558084;
        Fri, 04 Dec 2026 00:39:18 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm4146441f8f.33.2026.12.04.00.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:39:17 -0800 (PST)
Date: Fri, 4 Dec 2026 09:39:16 +0100
From: Michal Hocko <mhocko@suse.com>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>
Subject: Re: [PATCH 08/10] mm, oom: wait for rcu_call callbacks before
 retrying reclaim
Message-ID: <axJ8ND3GiNx5Iicb@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-9-mhocko@kernel.org>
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
In-Reply-To: <20261202095450.296675-9-mhocko@kernel.org>

I am dropping this patch based on discussion with Paul and conclusion
reached in https://lore.kernel.org/all/ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop/T/#u

On Wed 02-12-26 10:54:01, Michal Hocko wrote:
> From: Michal Hocko <mhocko@suse.com>
> 
> Memory reclaim can miss quite a lot of pages freed through call_rcu
> because it itself doen't trigger RCU grace period. cond_resched() is not
> sufficient for that. Call rcu_barrier to wait for those callbacks to
> execute before retrying the reclaim loop again.
> 
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> ---
>  mm/page_alloc.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 6624293e4d78..399a7682b2c9 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -4701,6 +4701,9 @@ should_reclaim_retry(gfp_t gfp_mask, unsigned order,
>  		schedule_timeout_uninterruptible(1);
>  	else
>  		cond_resched();
> +
> +	/* Wait for any potential call_rcu memory freers */
> +	rcu_barrier();
>  out:
>  	/* Before OOM, exhaust highatomic_reserve */
>  	if (!ret)
> -- 
> 2.56.1
> 

-- 
Michal Hocko
SUSE Labs
