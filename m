Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852716;
	b=RZxV/t8RP0L1J/5Sq6ir32AX9/caSBb0g1/tGdx1H7d29TGyZn+oo67kljTdeWTgGJ8o
	 OW973CV+iStQ1sFDFG2NhXfEfvQ5/grrfya33+htkGfA4mDoBCwlRq+1+eHyGcywX0htd
	 9XVuHTR7JbkLfbVtJU2EuhSIomh+maVB11eSsZSE9/WHRpt+XmmMksFWDnS3kIg7vzPxa
	 IL/CPdTe4vrA3BQU6wnO/M5Ink19Z2IKM90dHRSh/373Hf5yWSUN3TFsNsUUmQmky5/pK
	 kH0SdY+6xtNO+Q9+Vrq2Wf//ff6zdFbgPFcuxwRMj1qPsRT9hYU6vnbqz4CZqoWiynQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=2spvMWuUKu2hQlOs8cP/95NdOuEvMB4H3QygIr8bXko=;
	b=nbfM4SPDlEk+OY/luGXzXvM1JluvY6tBarwnC4iKXv4KAYYoXqE2O+knRFlGQt5NVKjc
	 M1+mylWUrj3b3yHTbZeYLVRp3xMmogTCVs8jHC6OwpxkkFUitVcCF4tSsFwj0PqMQep7I
	 2xX2TJaHB+vefJjSiJMvUFfkNbQvEriAegCVlHe7hzqRmLogDgs1rc8dnElqgjnzRb+wy
	 fuxcwA8/RCo0hyo8KeRbb6ilmIa0bG8WQdwiLgOoqtvc8WVtlnhscXluDaqLtwulQf/Hm
	 98SGd8KgWJmbnZ0mbPcBRcYWGu3OX3Tat98wFPsfIMxPFH6ECTaDnD+JdqvyzSevzYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EPS7ZoFW;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0668E606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0668E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EPS7ZoFW
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4cd576f2aso10311167b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796852715; x=1797457515; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2spvMWuUKu2hQlOs8cP/95NdOuEvMB4H3QygIr8bXko=;
        b=EPS7ZoFWVx/Sk2pstERjTQRfxDfby45TwoQN+c7QyHo7WZtquQE0QLhCganGeSxqE4
         T6/4jJbZOGFxLRKx4BfWdpIqMoQoqFDBqurjZxi4xhiCUPCiIyFPgjLxAxqtrVsUJbr4
         7DrBmPwU131ixi9fQLXVVDsiMqXas+FXZR3pc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852715; x=1797457515;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2spvMWuUKu2hQlOs8cP/95NdOuEvMB4H3QygIr8bXko=;
        b=y5MBkfVrp52daC3I+bC3bcCO68rpI7er/hx8CmM8NosB+vD/9/ZA9bLzn7WIg8bC5m
         e2rJ7SkQfV0GGOYe4UfFod6HuQGiDbbXYwoclllFK0WYfOjB+jL362snTQdJc01/dGvW
         Svccj00C2Yijv+wONfv5mAFouZHh1J+zNQVawL5lcHkS2LE4FTPZNsiRdEGzaqT6BI9c
         e6N8eMFXlmWm4DGECAdAapw3IhYjikYqN4jx1SBz5ecXWc8WHGIR7oQ4Pz579SyQ5LmU
         eeSA6DFCiHgNbRHd5a4sdBrqqh71/kOsR4rVxOebPqSX+V6Z7TQBanm73JI8oorHQeB+
         mJeA==
X-Forwarded-Encrypted: i=1; AL+hErEBNpL0ZpcIyQd+65AkzGUEis4wJWep/MFFMq3TwR7K2Zpx5idIhp6EgKTHVzKdw/6AA1uV82GXixxJeZs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uKfiRS6eTU/bk7QH8ItUrxs/urCDWCw/nsprVlTuXa9PYX5f5
	YA98+XKjGT3WUMATYi2mN4WNI3POH/WiiwSfE4nA6Q6rABvrJakzWXN1pwQuxUZ9xr0=
X-Gm-Gg: AZFdTZeLrdMZVqKKcLzP81XqekZ6f4loM9AkhTnF2h19DUvVdcJ+NRf08uXIGbMkvlM
	Te2WO7FY7rzb63bQF245ljUQ415yClS9F68+lqioX+fRS4kXvPNNpqQWG5vy7/Gl7g7nwLh8OpO
	lqJDOldpOmGsKnjqFp+9tdZx5hvksSM2HTPACmpWCDOxpPhuGg8/Ya5kknOWZN5ccssaGMYHNKs
	73VDSyH++A5wq4s8IQSkLxzaBFTx17fUPXFVYMB9pfbLfWDZdF1yun6iL7SKfrpr/tWxQ185plx
	wRMlt+pvWRyXTKNcc/+84yRXwNBoGJvMgmvWM8EhodhkG2SXMyBdQTRtL0e4ddx+ps+hwEiggG/
	gtomAxmVw7DsUg+voakLdkGr/rMLz+bTs6/O9y12KSRmJRx//jy1tvJhtc+qEnvN6wM240Bhpm9
	QEK3RYmyi/I1ImP8NokJJ4eKyHQ0oDT6kvgvSgligNHjg3Mx2jlcZYN0dQnL94WwHsvQ5hR9pn8
	NCXvWjjfabKSIjziFJHXEe65xY0SZK+xnh5WdGE82h+EaMDpmBAia5j1T3TkG0BhQWmF68BEa1N
	xxCzLapOzhQJClQHc7SzbNmKcevdWgOOv9R90P8SVFf0GkQhCevEmQPmWIORbW5vQvws3zh4dP4
	ZcxEJ6GwXAqFt+frwi6we0HgnPwFDgn6vhDanRMJKvItlxTUWvDjMxB4tc+cRVpWTG6ivfyz+AW
	+QMCJY1Lym8utEOv9mSC4Zm1LvXJIa/hknlvWimDcG9hYzZ+vhlbxk3A90L7QFFEKIprRnLSWPu
	T6KXl82ROtcNL4MIyc=
X-Received: by 2002:a05:690c:e3e7:b0:8b4:fa71:acaa with SMTP id 00721157ae682-8b735a461e9mr22545727b3.17.1796852714795;
        Wed, 09 Dec 2026 13:45:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364eb5fbsm15674747b3.6.2026.12.09.13.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:45:14 -0800 (PST)
Date: Wed, 09 Dec 2026 16:45:12 -0500
From: Chris Down <chris@chrisdown.name>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>,
 kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] selftests/cgroup: wait for removed cgroups in
 test_kmem_memcg_deletion
In-Reply-To: <20261209105519.3155944-6-joshua.hahnjy@gmail.com>
References: <cover.1796765403.git.chris@chrisdown.name>
 <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>
 <20261209105519.3155944-6-joshua.hahnjy@gmail.com>
Message-ID: <axnL6JvXz9-1dVEX@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Joshua Hahn writes:
>You probably already did test for this, but I was wondering if you still
>saw any failures at all with this fix, but also with the remainder of
>the series (I guess they are kind of competing forces?)

I did indeed, and it doesn't fail at all with this fix. From another quick
run in a 2 CPU guest since I seem to have misplaced my old results:

                                         mm-new  with the series
    old test failed                        5/32             2/40
    new test failed                        0/32             0/40
    new test passed on its second look     5/32             2/40
    pages over at first look, median        104               90

Thanks again for the review!

Chris
