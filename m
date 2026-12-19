Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668109;
	b=zmINoM4M9zgX/9UqGFN9M72kGtLxE3mpoaNUZvd1Sb2KX59u6bvfK2Q5WC1z2K7E/wab
	 UU9bing+Aehjq4dVC2s6QveLsGRrQtdx5glV0YZvQ6WFY56KqN+i6hs529qGyCKwvQmNx
	 CwTQWWn6R8cwcdVsZeWq0n8853HdRutt+/I0BymRkKvaa2RDBmgzQIYSelMqBttnzKDJj
	 6rgZKZskMkvggrkp2jv0hqDTihUVQ5u0gUV+xyd0VxSCQxrrE0m1+YK2t3jBfh1fOfLCP
	 ltmQ2kHrgoaawgY4sKPsvXgfJfsS52Vw7r9je0nuniOBYwgsa0RROn4ZdpO1zjOpSWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668109;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=raloO+zjbO+y65qvX21mNSTnTUk317zhCEn5K5eg9rI=;
	b=Gq7ecL+Ck++HnIXwwjcwT8silUVqCrOqwd+NNG4kf0Ybm9R9xDDi5UZZlO13FV/SNfps
	 YdWCVQKb7mMV9gFaObYbJqHiv5pCVum4gPQiVuGcULBA/BTWTa7dY+Ry2X2IMPLM3T6yl
	 0GsBfXfajNmJdkBVICoe7PJx6tcm6+Qtn1fvUsT7r15xzphZtCPkjDY5rfX+yZo9I4qmS
	 +v39nokQHkKnFa8PBgPo83/fpKGIl2EA2yBTpdQ+lUhIorG0VLZBvkZLG66lVhajUDAIT
	 NGxAZccQWBl4jBGlZ9SRawdfnZDXz49oNCPHPfxRzJaJoU7O4SBRCBCmr9aDgW7PR0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYJzWQT8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E2C606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYJzWQT8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38B181F000D9;
	Sat, 19 Dec 2026 08:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797668108;
	bh=raloO+zjbO+y65qvX21mNSTnTUk317zhCEn5K5eg9rI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bYJzWQT8GOlyw9JYEc70nJiR8kOFDeC1RzFiWit3pf6DTpADyfYmyWBbYHN4KMvf4
	 beLYsImnYDKG8KKzEJtu1x/8pBdud1fPwQ9uIvUtfpA57xwaO3FRR9Mw8T7pYz0Jj0
	 EHT1ZBJT2tKO96UMLEZlBV3zzMJv1zCQqN5Xwe3aGiMlG+7APenjgK+GW7qDjL3zEQ
	 1ut+onxxvaxOUE0KoCEvgbbbvjDaMVIJ12QXb6HlMavvanOkHs2cdDQI+aPwVPtnbF
	 G63gh4a9qWpNSE2jeNa+UG2Xp5223j9ENkTT/m/u0gTsMoADF9ilVKIUBPGnLcG63d
	 0kLpnNKUmxKyg==
Date: Fri, 18 Dec 2026 22:15:07 -1000
Message-ID: <4873003904bb67b94f3512f09c98e25f@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Evangelos Petrongonas <epetron@amazon.de>
Cc: Saurabh Sengar <ssengar@linux.microsoft.com>, Breno Leitao <leitao@debian.org>, nh-open-source@amazon.com, Lai Jiangshan <jiangshanlai@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] workqueue: Skip repeated pwq updates within a pod on CPU hotplug
In-Reply-To: <20261210095755.18596-1-epetron@amazon.de>
References: <20261210095755.18596-1-epetron@amazon.de>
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

Hello, Evangelos.

On Thu, Dec 10, 2026 at 09:57:53AM +0000, Evangelos Petrongonas wrote:
> A hotplug event now makes one call per workqueue instead of one per
> CPU of the pod, unless it takes offline the last CPU of the pod that
> the workqueue may use, or brings the first one back. In tests with
> pods of 8 to 192 CPUs, a pass that offlined and onlined all CPUs but
> one made 80% to 99% fewer calls.

Does this make a practical difference? I can see that it's faster but the
difference doesn't seem that big. If it does, can you describe how and
why?

> +	for_each_cpu(tcpu, pt->pod_cpus[pt->cpu_pod[cpu]]) {
> +		struct worker_pool *pool = installed_pwq(wq, tcpu)->pool;
> +
> +		if (pool != match && unbound_wq_update_pwq(wq, tcpu))
> +			match = pool;
> +	}

If it does, this feels too hacky to me. If the operating theory is that
the updates are per-pod, can the code structure follow that - ie. iterate
pods and go into a pod to update it only when necessary?

Thanks.

--
tejun
