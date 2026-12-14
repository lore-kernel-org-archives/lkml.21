Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259670;
	b=muLFVqW0i+9fZNWS96yK6kaYZKhWtWppdOJo1NM3jeyXoY0QQgnQE5EsxgeY0yfNbJ00
	 ur5klw18tUl4zUVVeXrrVE6m+fftmxWwRwUY6wCkK9AjnXpwI2d6Ib4pznzoL2ZtIP/R0
	 z7ViZuNwiCbl8LvfZTqosbj7Jos6JPxiYkJ36Z0MUM+VvrQYyySnjOm5qwk2ZtTBS0eyM
	 g57oj1MGrMkhxhVkSud+XC09403Dl08mx1qHMMonlpme1wdlW5BJqE/8DI2UJBkTSEV4o
	 PywkE6ID2pbMyuhw8mgI7yv9bd6g2YhKhNFMzVGqBEshWErxZBpj0m4b5Ji9ovnSwmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0VWs9cMD3dM1h1t9lwWEInwhRJyHNFRoht2iN5GKdq0=;
	b=S4BfkUj1zZvbHW+lQiz4wag2hFpJadUcCtM1nWYLpx6RxF09a4tHcQsAT9c/QvldaCpy
	 lQqcIE8let3bYhvqlwkpliu4dZ6xI70rauujGP99foRWnjEcqwKkHZ2HN6T+58LERzijD
	 Eev32LCwGmRTdukEQDkq9hVvY6JYge8ebzw8HVxtK4K7ffMuqOaYEHfi6A+ETdeov3gkA
	 TVDxTL2WrQfmUxVvSptbyMYibPrbrBU1gFA57QIPn//BNknD3RXbK9mHqO2swJXAJ/DRF
	 /BTvXdrjWN2zpzfpNhdSkabQLsZZzTkhZ1fKmvXfAeFd+i0yW80mQDBFXKpfW9ieGVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mEFXdw1K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E46606B884
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E46606B884
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mEFXdw1K
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so5782134a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:47:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259669; cv=none;
        d=google.com; s=arc-20260327;
        b=YAKL73qIF75CNe/qKyuFWw80ayFL0zv2X8GSNEUuYI9g7qL7Wk/3GnOALEN+RUQT1h
         x+q1QKY/IRC/KmgOsD4d8itYMY2sWKS8Dh3TtXivxf1h2ReSj0fzHygMbh65PllPB39v
         h3VaoDTZm3huyRlOUTU7bOdElJm9M4gt5hLekHkADpibbdA/A5JqY9xmyxfcgtgp+kvC
         PNrgGwO64DivVmBeM9IhfFp7RaSCAZKxs+6uw8A36R1mHYepWD++k+Y3ZAv/q89MCHua
         08559uwJLmLEmA71lM0Ag3UfTKU1SwQFo5nSYhadYcqr5gJKk0SXLkXdsVxojz7rocjA
         D6wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0VWs9cMD3dM1h1t9lwWEInwhRJyHNFRoht2iN5GKdq0=;
        fh=Wz/NILb1H/y3S21XA5H/UzXZflEIhJuH/ELHqZBC1aI=;
        b=QOs3Zje7MpK0ixGHq7LITl+cW3sOnW7yDWWK+7/+8BScIAOt0LwWcEqWzEm/qW4Q1A
         tada4Tgqz0r6WiQdOsIGvGLrdOf+io0+9LnQ881lTxc7uPGM7Z/OlSc9tPhIfCkOS/XS
         /v9OraL7AG77bpOzzrJZ8vp3EMwCPxukIqEB5otAS1tmayMbUekeOQJUgMMwITeaU+13
         P2gRQovYCoQ4rnlz4xyleZJg0GOjJjMPylcXd7WKcdrifmcqIQ89UBF+wnysvxo/sVGw
         /WaVsdf5dnhl+todHceGqcmw4rUPANU2NJuoQqZDKr8mN4pMeGVE5nyyZOsLjGO07dg3
         LhsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797259669; x=1797864469; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0VWs9cMD3dM1h1t9lwWEInwhRJyHNFRoht2iN5GKdq0=;
        b=mEFXdw1K7IPbRqrBZh2aZ7Wn+piKVLDdgiG7T7hNozYZrz+dul9lnyV9B+KORZ/eJo
         B9N+1vV72LWUoWuvaPkUqVnO8CnDVpqxX2dPC3f95v/0PP5fFPMnTaQeZUCTcCWFztKc
         fZmE7qHjvtxH4usLSzYKyPVn/V3vd061Ji0IId8van8hjFN0DnsfsZzoSkRKbW1rISZe
         E8UBpQyUkl/eDv5BHKx9dH/ydjlkWG9gv6gtv44xj0ZS8MvphzEmLXL+bIYa5q/qBZKL
         ti1NGmLq91UUGtMWMqw1zjOJTlCek0/6XN06jRpn0RwGTk5mM/WUULUtCqh9Za31GMrZ
         t+Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259669; x=1797864469;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0VWs9cMD3dM1h1t9lwWEInwhRJyHNFRoht2iN5GKdq0=;
        b=xO9c5bvYsJ9fY6BwBdq2S6y1OC64mp5HNrGwNjxD+5OcoGwu0reOL6HSGg3FDp7SmR
         3ESv9UVwb+A2loU4gJkx1DTcTxKo9EYNqWTlsIEQWXXKbu+ytJbkLuJWh+YeENHWcYYR
         +fZHA94nsDp5DXvI6JfsO9qbUgHpnJfr+b9ynRlME6/MHfaHPIEp0Jqzbqrmz7+ZHlH3
         jWrYih59jUSXR/JmDhhgPd10Y/tr7x30rU0eaC8eRixQoEqQBgXmtyPx02+N5RiEHnSH
         M2C7I7scqTh7H+AA9oBXJ07pq4UsF8s9sTzaAJgvy9AFHGrfJ7ZFbn+dw+0BnN4QbITv
         SfgQ==
X-Forwarded-Encrypted: i=1; AL+hErHKJR2uB4DLjjW/1+w33a7n4iKmVjK/PVH6VxJqOEC8X9tf62G+qce9n+qzRGcRDUq82INELKk9wyC2Wxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTY80smoipIAr2NrDTry/IXmTtMekypWKZlplLYBh6tzb0YLhZ
	4THS6aanh0XAZkHwr2n9x/Vmps9CmmZiMQWHW4GkYzFkpGF09VN/fwRd/M7kXXptOl02lbAHgCk
	Frn2zX5XSZZD5BlBWDQC94lIR5KcKH3kaOj3GXnBWfw==
X-Gm-Gg: AZFdTZfT8FHqxHHuK0UglAVveIEWZZxL/qNb+hblz3XL1SmA7TOx7tqUN6UmGtV8kbC
	iIBp1JW3A55r2CIS0iGmL2ilH95skSIOZ3hboMLONZNZBjC6E1zOgGccbgoB8u8XuOlESiSkJQq
	bHsrlw+Czu56yHtcrRcnI6Al+zn2VMYz9SQa0fFjk5PeL3WIEKbKdCaBkgqGpADXmKcS7DbUQme
	WNR/n/FA1j7wrHdY5JgE/qsR+PBgDwOky3SnZLEvNHf8AzvRaXnKJlDOGnkFFukhzmyntwjbbH6
	Df3d5QsPygD7YCrhJHpoUfbLBOEMxDqYDZBubvbSCtbbwR+1xTcUE2EQ2Y71keqIcPyr0Y602sC
	kRQRVIzxac4SijrT+AxtUZYl5V9rlQ+IcHTwQNGaFu8NnbP5a9+8gNMUCMhTqsKv+DyXM1Z3MWi
	cuO7RIpByfh9jo2JM=
X-Received: by 2002:a05:6402:c4c9:20b0:6b7:d22b:c3ed with SMTP id
 4fb4d7f45d1cf-6c36c952f28mr2689832a12.27.1797259668664; Mon, 14 Dec 2026
 06:47:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-13-vincent.guittot@linaro.org> <179706986197.2893341.108827878066098104@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <179706986197.2893341.108827878066098104@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:47:36 +0100
X-Gm-Features: Aa3M54rQ-u0SuLScCwYCmmJOS_NdyLHdfrvz1rm5XU9BbaQhRQI8DpRrF18ukEU
Message-ID: <CAKfTPtD3otskBWYMVgQMFTNnQNnXxc=niyAJE6+AznKkvyDEyA@mail.gmail.com>
Subject: Re: [PATCH 12/20 v4] sched/fair: Optimize push task mechanism for fair
To: zhidao su <soolaugust@gmail.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 11:04, zhidao su <soolaugust@gmail.com> wrote:
>
> >       new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
> >
> >       /* Task doesn't need to migrate */
> >       if (new_cpu == prev_cpu)
> >               goto no_push;
> >
> >       new_rq = cpu_rq(new_cpu);
> >
> >       deactivate_task(rq, next_task, 0);
> >       set_task_cpu(next_task, new_cpu);
> >       raw_spin_rq_unlock(rq);
> > ...
> >       rq_lock(new_rq, &rf);
> >       WARN_ON_ONCE(task_cpu(next_task) != new_cpu);
>
> p->pi_lock keeps the affinity mask stable across this window, but it
> does not cover cpu_active. Hotplug can clear cpu_active after
> select_task_rq_fair() picked the CPU, and set_task_cpu() only warns on
> !cpu_online, so __set_task_cpu() commits it and the task is activated
> on an rq that sched_cpu_deactivate() has already drained and
> balance_push'ed.
>
> Check cpu_active before committing:
>
>         if (unlikely(!cpu_active(new_cpu)))
>                 goto no_push;

Good catch

>
> is_cpu_allowed() would also do, but it is a static inline in core.c;
> either move it to sched.h or use the check above.
>
> The check above builds on tip/master with the series applied, 0
> warnings. 100 hotplug rounds with 100us slices on 4 vCPUs did reach
> fair_push_task(); no warning was hit. Code argument, not a crash
> report.
