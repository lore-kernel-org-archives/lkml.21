Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966560;
	b=LjJpiOpJzo2Lf6sMRjNyZYREk+wLTodTJxzHYIMPEZefprmreIc9Ol6SMunTnUYkXcqi
	 SoESKk6U4Yaks8ns6Xx/J0HNboYt2ULsDB2mzhCeqVgihGYQ9jc0Pb1xkZtgP22qmzPfI
	 LmQ0oDG3xqpiVkB93FG1ks3m6T+cYyEsbiinxFHajQsj4j14W8ISLU3IfeGdVHOfGocpT
	 VRChzgj42WfL7rJFGi2Dz+DV+zB3yFDEnRz0rLcIZEfrSMMSUJ3RL2iI6ZZR6XMQENxDt
	 FjzznlXcIr9L3ie0eAdGY4p1Yf3+/tGa2omrWLuV3gQrqEuWqIhLMu2hMrrOarCzYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=lku2NV491hD0ac93EsqqeUSOPZ8VHF0w0+rKgMfc9Ek=;
	b=TRaSyby8Vnrg1JDz7hLcrGNmYbbRPxt+Vuv7Is9QYyKpxSsQgUfYVEx0ioMcltGgmlWc
	 fw4CwTEUzS78mfTeSkES+thncTGYk7kPhhNpS+lIiCeSVF+71/7piVtw+nJm2UT8tvTHU
	 ltZ6LPW9IL2tuIIwbbZ1keHBFDADWgAwfqtwnLE4FSJErvyP5/30t+dra/YoqLhqUsD6i
	 aDCSHLSPWb1goyUXlYdwTrWMUQqdIFx2Hd9M4mQsWiciU4wiugL55WGw36MOaQ9/tcRXr
	 aDdMUb5HByXivV7B0yAcs/UFKchHXPy11t7h3SxAU60SkWtlp30SvDXHCJ4nJgu2ewg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jD1QuF5V;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7CD606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7CD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jD1QuF5V
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b0d126f631so4949847b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796966559; x=1797571359; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lku2NV491hD0ac93EsqqeUSOPZ8VHF0w0+rKgMfc9Ek=;
        b=jD1QuF5VABg6rc76Aa7GsuwBwB0Vi49f1BLOAXj3zLH90+mgrykW4KpnhaxZPm5wug
         6QlKjXtHYNjlD8MmT2ArgcpROfRwyAFhwUiQOXG06h7MK+niqU9rOSX3368il4O1PMhu
         TduLMSVQyWDvECNOksrvOriG8QKYq7OtAM+sg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966559; x=1797571359;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lku2NV491hD0ac93EsqqeUSOPZ8VHF0w0+rKgMfc9Ek=;
        b=ecWoXEzzoDnICyF9NBBxZU7XL54+P5V19FDUdbLqY1eyYPrblJ7oRe9N+CqZgYTuE/
         jR7J+nWqRxN16v2BM2xZTXewHcAyQDV+5SC0KbnEL0Erzxn3yE8v5jwjxXV/NIUMmPNy
         1XLginu8VtZL/pAblhOD76LArF8nq0Va0Q3jCHXOkkgCwcZ90Ley1gxHv0dRGrq0umaw
         oknAbR5LGxqnNOW8Bjpgq5bbd56BwLpEVULXhCQVxjIO7VyxeWEaFzRVsHbBDk4Kd8hI
         SW+LxWL6TxQADGPmMgeNiwMsVZaferM3X9cQ0Xz+cD6gA0G7T067DONRaEOqxfc/KFvT
         fDMg==
X-Forwarded-Encrypted: i=1; AL+hErHR+RJPEPOCku16x5NBAvRe1xF4a4Fa/WH2JkkvbxkiupRiDaHNIXVbwC5mdjJHjh4mjZVsAeEVdUbFMNg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IOKtrIT9gV1u/HI6qTlkOAkcLZu2TMzdNh9vQ6FEJ2gyfkizF
	JQHPo+LmJVVMINWTQ2JhVSr7yMjdHzdDUa+VzmxYxfzSABnBvyp9anVOPdfF0WYdcvM=
X-Gm-Gg: AZFdTZeHdmnoYXrUwmQPyH0OYNkHgP+fFjP5L59jAulnsa2GWpbkMuehpolp9/oWE8/
	v7cvm6WQE1HorB5pmTCpi2cjaROBnZo6Z0pw4RK4Boindp8b72foPnowf9o7dm0eyTAUZn4wrrT
	9ZN0t9jBzTB/zkIh6xxLaJWsQsxwGsXb73x1ZvlIIE7joKNG3Gm/8iVDezLcDa2k1x94ax5zEOn
	oAc+gSMfdFtqdYqqBiY7VGtquMxEs+eMXXXRe6GdV7DCwsV0+k69nQzw0tnCFu5v75B7pFpUORn
	3IXXuiynFOf2Xg/GtMIZOcJlmW/KcrOzPicsvQZxQcEFBY4sRD00DFQhPhmq6gVODLa6GMU5LVS
	Puh38uJKc46jEanYVbDgu92jg9RSf9CkSZyD09IaYAtfg/sfKF+Nk4RiaWP6vY2VQQFqpD6+Bxl
	YIC0XbUxsXrPH8IxIYNbH6NFDlP5/+aDS2X/esWkbGUAUMpOSyHZIcoxCfJ/nKQAMbdUaQOIjPj
	fY1ISz6+E0qaHFa21T6Z/r6/qrdqDcLH98jSW82Tg6qVmN4yLXegvXmN9W6m6zQZXaiEELj+AB4
	+GFGAcU0KWM2kvIfy0uTz0BNzDPmldNvgkDSpE+JcLHfE0tuI9vKHnspTa71fZkddadiCwhnFTL
	wRq6BlH+edms2rT6c7q8V5V/drbnbm2d4wrnNqRDl4rlcFfWI9mw/bQziEopQ4YkzoMAX5bG4R/
	Oyo+pu+78XJKFl8lGWnXIwfx+DsercUJBpac1MyowIzWYPQSAasctcUOfdLcUKWRj6w8R7Mq8HG
	OtuxDWBqqfCfVEoBlI=
X-Received: by 2002:a05:690c:e28d:20b0:8b4:b5e4:e776 with SMTP id 00721157ae682-8b75eafed5fmr6000957b3.51.1796966559027;
        Thu, 10 Dec 2026 21:22:39 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea6053csm6206637b3.2.2026.12.10.21.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:22:37 -0800 (PST)
Date: Fri, 11 Dec 2026 00:22:35 -0500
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
Subject: Re: [PATCH v9 RESEND 7/7] mm/memcontrol: restrict memory stock to
 leaf cgroups on v2
In-Reply-To: <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
Message-ID: <axuIm4UC2XZLBcc0@chrisdown.name>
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

Thanks, this looks cracking. I tested the semantics under KASAN and lockdep
and all looks good.

As such feel free to add:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris
