Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372645;
	b=hUYDgg+uNQD7Nf4h+SrtkmN4crnupFBE9i/n1cr0/LeVfJYH8NsDVb0uzqcmpjekHH46
	 LloVeCt2Fix49BgyfFvK540cKnwZMD6T54OEAtC+qbbmLgSHjd9AA7MSL8q+lez5nGIT5
	 FaiLNN1GEsBn1wX//u/Rtt9v+V32zMhRdhsGhfbMq9D5OHnfMbgGV2lvscs31rOskhJF3
	 mkwRtZKtQpz+sgCz1C/wkrLNnf1wCykq+xdEINszR6pq26pByLTVyetzIDBhyvsB+AeRC
	 mOu14BabeV2jXxrnH/Z5+hogqfsNLJ3HCRCkMS4ztz+Y4iQbcwJjbfWmPeGNGaPCXEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=V0RiDhyBHrF92cxe2jRkiUWkoYWHj5/88JZdF0KQQoo=;
	b=hhD2+Ur9VyAYPj9pKP8pn9BK0mUOJn9l263/RZ0DlfdKdZ9AQxiaQffTCgK0dlYBn+Oy
	 5McWh4nCnzb+0Lgm1O7sFxuy4G1C8CBDVYuk5FKwsNOs8HG3iCC1TF7PRSkvu6LGUkguJ
	 0zIICeMcWjzZ09hpNehnf9dXGKxsbG7iX6j7DPK2EQJHL8uf97EsN/DrgloyhGjCtztXf
	 Y6bYkP0rxZPky5L65EqcsxfaXQosE02djIaOkWJed/eb5s3Rp6S46Mhqgbu25xY5gNflp
	 NWzQ5fLWIsXztcqHBnZBv1eEa7VjBr19JjDug+XqDfV3D+IcxzYMEcwFr3It+LpDSCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MG2hgKR6;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9D4606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9D4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MG2hgKR6
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so3742565e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796372644; x=1796977444; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V0RiDhyBHrF92cxe2jRkiUWkoYWHj5/88JZdF0KQQoo=;
        b=MG2hgKR6O4X3PrWUENFNrtPjgHVh6ub5Xum9A+ROXlQ4F4/YTHmaZIerSblKUS1R1s
         /jbx8YtE7fMRMoiOVOC/SS5jg2fZcdL/Ig44g2ZC5LZ6xIUqdzLpGxAb4OGhxJW6Wvku
         hgj3vP/I2ojHeuo30kgfLTbgZJdBp9S/UCmiSufBKJBFnqnQuiB12VDA5CUp0kVddTu7
         biEc2fi8M9warSYV3EU5vFRBxtyoYhHM3tgbQw6/4W2G5lhLC3QuGkXeOw4HMVPOHq/f
         XUPiDMZPGCbRZDoJAi9HNwzJoImKyvGkRVjwZ/t0EFmAUPEv4vyiybvmyokxPKbEZowm
         8mNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372644; x=1796977444;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V0RiDhyBHrF92cxe2jRkiUWkoYWHj5/88JZdF0KQQoo=;
        b=0FgIT9HS9VzBcRnBbOvhgeootMtYa8WbuWgnriASlhNG/ZItvnh4HCiPLGkItrf6j+
         1rkLs9T+CLEFLTdw+03FD+XLGRgIn+MT5zG8OFw32uYsfGL7EeYlpvMWVTPQQo83e7ti
         oUmZh96Zx3qeoeKDdc2FJPoTRhly9NIws+Xy6Vl6NQ2k4Le3Kd+vw10G7wIx7mHwZbez
         j9QRgZOl4uXloCvwcF0iRzug2yBxsEmxbC4PAVf0AdQCSJC8nZQe8+04AFpohV+1F3mW
         mxTomO7rU8nwqaFkgG8lXwXoIuFuYdLI9Fq8VN2Orno9Mf5jWxlZ8gaN3lRQf1bBSyKh
         capg==
X-Forwarded-Encrypted: i=1; AL+hErFmOWbs0bGOgo9BKwNoc2Zqf1sO5/QHaY7Xm/OLzCsrBx3U7TKbHD1OtKllSiKNHr4h2Rx6jrOP9rWNBpQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AZbSJfqG3yglVkApgiZ15qs+eHOZL5xxNLNNbd9zQyGqovLzd
	orw1a+FVh3GD+efLQGDB6NyhCOqgTF3w3FdLeB5UKh9APqXUVLItiQ514eqcoH25O+8=
X-Gm-Gg: AZFdTZfUpCioPc1Lc7+hoas2iggJejR2VpA5yWdX+cv1/J+NNBfTMQg3NMoRJICbzYO
	3POV0NLyzgJE7LtXyGM2HzJxyPExXQocHJ4GI3KfeydBi3jYffMjydnkJmvrb4xNmT1Q1knClKf
	tA8mldDqUBilYHQ7joWFczJYHKixHIAnoXy85rErE9vxs6ApftkQfSzbyXlvq4vkXh04TPbypp3
	aD8pqZwb24SqVgFwzdkJEDWE53qNzkqMvDQYHaTs9Gcy61Mx+YR4yCJz+HolZJNZtmP+9VkXMxj
	Jxb0z1KN2ZWz6gAYZDYrCb6lNd0KSLP3m3eB4DvhQ0k6M6KmLbWX3upAV6UykrdkzJhK0Iyd30d
	yhAtnuay9mZPEmdrVieetohuayjVZZB8FHE2iZc++mce3vEkF/omHF7nRIhydljr8QGF4fdUT7w
	KwCdjdj57mpODzD2xHTaN8crv1rRVgG0YW4bwAURTouX0EH3+GDNU29fe3+UBdhxu/Fi/oASX+W
	r9ePRdB2/RNAQu3MQEbbjnbk9p98oZZaw9R0nrJF4HY/g2kpD3pTKnj1n9ZiOaAUghHBJPH1QwJ
	lpCBjE35R/Ncn6POxi/BLR+SbH3UkVBzgi0gbykmMQ==
X-Received: by 2002:a05:600c:1f8c:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bbeb8ae8cemr23729385e9.13.1796372643832;
        Fri, 04 Dec 2026 00:24:03 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm22004185e9.4.2026.12.04.00.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:24:03 -0800 (PST)
Date: Fri, 4 Dec 2026 09:24:02 +0100
From: Michal Hocko <mhocko@suse.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <axJ4opmpMaWVsIdc@tiehlicka>
References: <20261202095450.296675-10-mhocko@kernel.org>
 <20261202212147.379270-1-mhocko@kernel.org>
 <axE2JCDKYtHkXh0r@gremlin>
 <d67a9553-e1db-47db-b6d2-203617c988cb@paulmck-laptop>
 <axGw2wieU-VXyFdF@tiehlicka>
 <71c575f6-60e6-48cf-9673-2727458733f4@paulmck-laptop>
 <axHUMPDrfaKgT7VR@tiehlicka>
 <ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop>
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
In-Reply-To: <ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop>

On Thu 03-12-26 13:36:50, Paul E. McKenney wrote:
> On Thu, Dec 03, 2026 at 09:42:24PM +0100, Michal Hocko wrote:
> > On Thu 03-12-26 12:02:00, Paul E. McKenney wrote:
[...]
> > > And yes, my concern is that RCU grace periods are blocked on reclaim
> > > while reclaim blocks on an RCU grace period.  But maybe this code is
> > > guaranteed to run in its own kthreads or similar?
> > 
> > Yes, oom_reaper itself is running in a dedicated kernel thread. Is that
> > sufficient? I thought we could have an indirect dependency chain
> > 
> > RCU grace period			oom_reaper		oom_victim
> > allocates memory						[blocked]
> > 	looping in reclaim		rcu_barrier();
> > 					[blocked]
> > 					MMF_OOM_SKIP
> 
> Good point, RCU would need to do non-blocking allocations to avoid
> that dependency chain.

Or pre-allocate so that it doesn't block from inside of the grace
period.

Anyway, thanks for the insight. I will drop the barrier from the
oom_reaper and also the global memory reclaim 
https://lore.kernel.org/all/20261202095450.296675-9-mhocko@kernel.org/T/#u

Thanks!
-- 
Michal Hocko
SUSE Labs
