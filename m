Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966558;
	b=2zwRX0uuuLFt4tf13XMiSj80Gv896ZG8IgRcQzqKMv9JDbGKGAXQfFIT1dh4gM0NyVIb
	 7t76Qsd7BeRC2TPnGc+/O7MrSl188y4ziRWyi61yt4h7VoHapLaYxQGprUe4YZZ4jhqCm
	 wjlrKrYICjdoFLnxTkFeMX+sBS1ENCG8rJZoC33J+eLexGxrS072TbnVDmFVUlv9wzV+D
	 ZgF5qWZ4CQQHqJFMzSA8L7V9fw6sVMU5h9tCwzXBa2XEyoUK+2Iu3m2bW/DZ4MHQVU/zQ
	 54M3qNjnZzS2REpAuKn0qzCol/d3F1yVju/BMdGc0BMa5c3zAxgitbK6cujcq5EoPHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=MsrtZJrnpRd9GWl+NZRR8jk0HIKOXUqgA7GKj8fMfRs=;
	b=ZyxqaUVurwvxHoNks2i/2NTK9k2dM5AVCeKciPboSRQjhLK7zdB33CTCPd75ct1TekfN
	 tlDXSBva6WGvJrpfkAkSS1LjfpkejH/Z3HssmE2XwH/EyM2b957ojcl6PgQX+ihOTZXXw
	 Ch9BJAeB3QJLAiUXzoHPtA5SQbo2nR0FGGX4hVpicpvOvO9ZUbkDFbH8RXuLr40bjvbi3
	 TxdYBs2b+uYjApLwtgD0Jaa3lE3QK2uTyK30voQ4QRgEfnrTov2M+K+OIVRsa87w1gAGz
	 +QOgNOQ9lgeVjxXWTBcYDNXPv40avDOLWxnm8wm2zwZCxv3Iz+8SMkplATxb+z/uDVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="Y/vqRSic";
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A547B606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A547B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Y/vqRSic
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b3402105b9so3921237b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796966556; x=1797571356; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MsrtZJrnpRd9GWl+NZRR8jk0HIKOXUqgA7GKj8fMfRs=;
        b=Y/vqRSickQcOCforj6D7Ee7e5QyI29jmsRZ7IMXxv/ia85jn6h4F3jhevpUtMK7tUL
         qy0FrVv4NM2cFthrkVgiB6C2IbMNrr7isTizYBJdrL66ceoWZC50GsXxO0edy8TkFCZT
         pPYDnjQIT4THfbI/7f/WmH1Aeug7CEx3vAy7s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966556; x=1797571356;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsrtZJrnpRd9GWl+NZRR8jk0HIKOXUqgA7GKj8fMfRs=;
        b=XGJnfsCWy1YlOVT4TEWVaw7x43NUEIt+WLg6nxwTM91GkOts3dAQYFFkQSrigA8t6m
         eLQDNi9Ej4M4ewtwEFraiDDzRF2F29CBalQfymDf7Jg+9U2lDKDefuwMv9m4c1dsH+mx
         SgspInbnl9VkBjHad7O23A0Jdi3m+EgUkY25pyx1A/cvlddW30HVVBuOwPlx7DMEwjk4
         +jDLCbJ94fgTlZsT86H7VMoQaA2BiK6QJZBzwJSGgLDkEbReMsOhHAGVD/vDk+Lr+xgj
         VpyaXdMoXv62lvOWCfaqFUpgUDNuxEGG0wP90Gs6SS91cOkh//H1tdcsv668FN65vyIV
         q/dw==
X-Forwarded-Encrypted: i=1; AL+hErGfSZJtAldCNZhvaiTLbeZ8n9/cmAZue1/nvuVeKL0/iJugwa5H3hkVKFYjZ7sWo+7/GddL80nW66MDoR8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uAX+W+YAYij31Q8+RFHGdoJqHhz/Dd1ghUMcFzoIAi379aRhv
	mBkmmksa07H3z91bcJgd1yCE3xvoOjsuUXgZDkzkJe6P+lcRncWigMarwd3klkqM7EQ=
X-Gm-Gg: AZFdTZcnrGcew8XpmzLtuQXQYcMBiOyAHUepjF3PWXSHzWEg2dff65wN3xAj4LnWfxa
	Vzrq/cI9sFrmgAzJRCgqHZcNo+o12fcong3CXyihV66yYe9VLkTyQ0ydHPBLG4ya6KN1EvwvjXm
	vaGWar/L9RsCH8IqpxCZ7ZyCWt4cYbdlHK/cd9eLv1QHmP4ywyj1PCks9B1L7UqtQPFcMadtfyc
	5dF2c0s3kHj8ymGTrUzlNl22RFKqrQBY6J/Jmf0qCxeszzunNy/wKy/s2ZR1iZGMVomtpGBZVEO
	YCiMGu5LfQc5DJ8mBZyuS4DnyAeuKG380ZLDfPNYTrg3kajz+XNX77Yyvv2snAZxaUjCdzpi2bC
	DsAnw8VbrISFPP4RHrDfsBYe9R77JPUzvrolGr398j0adH8/C5JJzK4rALlFiQ0QeRyrjOhWQYe
	YAirvxt9hrCYoCjGlnZBQ2sdaIwEBx00HD1e999zlL1Y8eTzsSQ9rSTfUC+wZ31IjtW4as7gQyz
	pwwqWrcorKbK65P3lyrRdZLCsRNeS1d2qOm1WRHuU/Kjn63EjlvEz7YxxjIRRN8O+IhV6gcqwBd
	TquwXIs/uPPtHSfH9DJY4NKTvbNo5A92TzN9Y5U4qZYNyohTNyP9ffEx4X7LabdVbKaAHRfBmOb
	maqH4T0/m54o/2ZMlofgftI5sfc+E4DxQk+SRa8xJv+FxBKAsVHHBHOejAunLwo2G0xDfuz0bXg
	eIsP4L6CG13JjSMoHtCmRZgWrnGIDyPO7R82aL3wP/gvePvUhTX+QL/1vestp9h6xPdlbkn61yR
	809iiepJDazmNsT+K4=
X-Received: by 2002:a05:690c:a41a:10b0:8ae:4420:20ed with SMTP id 00721157ae682-8b75eb01302mr4890967b3.45.1796966556511;
        Thu, 10 Dec 2026 21:22:36 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb683d9sm6008437b3.15.2026.12.10.21.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:22:35 -0800 (PST)
Date: Fri, 11 Dec 2026 00:22:32 -0500
From: Chris Down <chris@chrisdown.name>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>,
 Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>,
 Oscar Salvador <osalvador@suse.de>, Balbir Singh <balbirs@nvidia.com>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 5/7] mm/memcontrol: move memory stock to page
 counters
In-Reply-To: <20261207141943.3506310-6-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-6-joshua.hahnjy@gmail.com>
Message-ID: <axuImGBdCaML7BMY@chrisdown.name>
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

Hi Joshua,

Joshua Hahn writes:
>+	/*
>+	 * With separate stocks, raw memory can exceed raw memsw, so memory can
>+	 * fail first even when equal limits leave no room for swap. Don't swap
>+	 * in that case, as if memsw had failed.
>+	 */
>+	if (READ_ONCE(memcg->memory.max) >= READ_ONCE(memcg->memsw.max))
>+		return 0;

Not that we care much about cgroup v1 any more, but this is another user
visible v1 change from the separate stocks, so it's probably worth
mentioning in the commit message next to the usage_in_bytes one.

But other than that looks good to me, so:

Reviewed-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris
