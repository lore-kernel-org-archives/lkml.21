Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695289;
	b=j7nxZdhEoMCSP6E8P464j48Y+M0J5CuSAG/spFSBJ84kcjJKMeWNDnSiW1MKY495JlPS
	 CowlBPtO0JlfdFUPoYlQzYGfFg4uZl5Ug6EAXBXHqFSTr5QwFqUL94I5NpA2HhLG9WOXq
	 NPejMS4IAndW8PYZwcJLUVBdSY095vh9K33jmjWucPvs4xeptD2IAommpNXMVuNqEN771
	 SGcyJumXq2NQVqgRF1HdhjQoNdXHmjN2Rdbk/ndyuAN/tJQ4RsLLa12/e2FyJYyWe0hyw
	 DHNu35lb4T/Fywm+o1MrAM8VH6EmEcMTTY77w5T+x1N9BgCwSVUugakZ2CCJFNXQBwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695289;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RNFHT6jOkQ760TQLw2e/ftJUS61EG1TA3QT5U/OxyFU=;
	b=cH7f5W3BtdttXVxqoK8Zgt7Ae2NLbYosyWr3Mq4t3QCgOavMtL+BgFhHAbko8kLsyQcm
	 flw5uta0aY585abzjSBCCDgjw90RBzdcS9alXvXhGWfS4zbwatWH4AfEcJQYbI0dPJi0I
	 QJUt6YfERRrAzpuMhwGAnturhv1/vKg2w6s79J+DBVCuEYYcOsYqRyP9WSn6RgkwWbJNR
	 d0zmEaaR8MIFtlqXTn7KzTzSKg9tg3452WNZu4HFVvp/gpbM8OC7LGTloPgXjyK2QtiHN
	 D4zpdq0OsAusZcLpLOEVGPXiajnX9APvqm4lUSGITpWfDEgFIlCBRdodgqjqclC+Yfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wb5c8INy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E82E606A681
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wb5c8INy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 329F71F00A04;
	Tue,  8 Dec 2026 02:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695289;
	bh=RNFHT6jOkQ760TQLw2e/ftJUS61EG1TA3QT5U/OxyFU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Wb5c8INyb7sif7W4GSA7aHLK59HyHYilVoO6GRvX3Jn5baj1r/EDhAyjBIAugDNqy
	 +IhXkPUHhy+mwWn+EYE7nuP9BSBVz4XfLYnfqsZ8UPLut/jDZhwRJmjHpIe08NwHWI
	 lUWBg6DoQqPjsBWmbtxniMTuvLCLB/MkYaGXTGXMF3w1G+hu/t29xueom/PuSHMt9Y
	 3lk3QlbRNxzdVMOYRzKH1rCTmPx/hL6+yz2nbtssvEr2SnTO1kmkl/DMtcRmCo3nCk
	 Cm61XvVzIQtqwMvE3/mv1xO+q6O3Zs4a1vk5LxRytmHz237vWM4UjFoSvWEiT5dHhy
	 MFG3/6SdOeVjA==
Date: Mon, 07 Dec 2026 16:01:28 -1000
Message-ID: <54345130f4dde1222e277e5c0818afef@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Saurabh Sengar <ssengar@linux.microsoft.com>
Cc: jiangshanlai@gmail.com, linux-kernel@vger.kernel.org, ssengar@microsoft.com
Subject: Re: [PATCH] workqueue: Skip unrelated pools in workqueue_online_cpu()
In-Reply-To: <20261206174405.427455-1-ssengar@linux.microsoft.com>
References: <20261206174405.427455-1-ssengar@linux.microsoft.com>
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
Content-Transfer-Encoding: 7bit

Hello, Saurabh.

On Sun, Dec 06, 2026 at 09:44:05AM -0800, Saurabh Sengar wrote:
> +	for_each_cpu_worker_pool(pool, cpu) {
> +		mutex_lock(&wq_pool_attach_mutex);
> +		rebind_workers(pool);
> +		mutex_unlock(&wq_pool_attach_mutex);
> +	}
>
> +	hash_for_each(unbound_pool_hash, bkt, pool, hash_node) {
>  		mutex_lock(&wq_pool_attach_mutex);
> -		if (pool->cpu == cpu)
> -			rebind_workers(pool);
> -		else if (pool->cpu < 0)
> -			restore_unbound_workers_cpumask(pool, cpu);
> +		restore_unbound_workers_cpumask(pool, cpu);
>  		mutex_unlock(&wq_pool_attach_mutex);
>  	}

With only a handful of pools left to walk, there isn't much point in
dropping and retaking wq_pool_attach_mutex for each pool. Can you grab it
once across both loops with scoped_guard()?

Thanks.

--
tejun
