Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695790;
	b=Gm/eKaXG2HwIMFkYvKMF6a6sZozB1V6KalJyMTLBmwpX6EjzxhednDYoLH5tArmBS/Ht
	 hPISnaKQi3NzJjDoJpe3iYTRgpDs7/h5ObWLOd8S4/y6kPx9GM/xDYAdHpab9MTld8GLt
	 2nf0rHIXXDYliaUJ7usaRJUTBsHsyBOYxk00n6MTJB9ysA6Zmz9tbV3NeB3LssYTVWVjc
	 jIr/PhaOZP8AwISTz2KPqsYKvGoFO2RZ3/Kfe7PrpWmMoPOCiFCzX+vX3NUWgFnaGdqRK
	 Mrki8/KbOnYtRqJHRNZy7ILLJVHjg3lSGjAO0po7Q5KgywnvQGVHhlzF0gzgr6AYLmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695790;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5OyjtomCxckSN9tndA+VzJkkEyOR1ut9UzAq6DKrvRY=;
	b=du5NJzMzPTTPDMTzxmPR8itqpKLab0vl9q0M4pfoMQU2cJPCzhb43/iHgwrIjnB5Z6Gh
	 81Gyr3hEiWOePDaE2OGT7TFpRZWY1v6PGA/mlhUG6Omn7Enhx25VCUcK1y7Atkd3P+tpB
	 lx4cGJHYfmxTk3Ood1yT03nkWFh4eBLkVnh0aKueisvUouv0xl72qBfXbZavC8TVuURGl
	 lmBPXDnZtfpXgrY9R0plhI5NAedpYkAZr5cDSlX/yh6OIv2vSowwk9ZDprNQM+vn+q2Vq
	 W0C/J+/cfWm9kJHd3v3ZZNjDA2d3fYr4NkR2V68x/RaBiYvGirFMNaBewBbpDBf4nBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gni0dnWQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE7F606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gni0dnWQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7D481F000DA;
	Sat, 19 Dec 2026 15:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695790;
	bh=5OyjtomCxckSN9tndA+VzJkkEyOR1ut9UzAq6DKrvRY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Gni0dnWQn97TC5n5lNU9d1QNPTYAuRCfJAFo8BncXXt7UGVURzLVRGZfqlmKyl726
	 OUJzpsd+bVb2o/CBLygVqOKa8c/IOhD7xWSP87zWeZhZZt4bkniMl+zrcnJMrnxDkB
	 DIe7FSE7QQlabboMeJfp8d6hz191rx7JO5qm5TNWB4jL8Vn/LyBfnS/vBjNFzOdzJo
	 ywWHTK7EDiJEY7tufWwlHFZ8b34r1fKXOaMuR6DXSs7MWgzOiKCtlpq30SSWxoZRut
	 b+TNDDCtD18mCn4+ES8GFAKVg+dleW+5kZiVFEavWk0IiSjF65ZUAUs5hHMu73EjM5
	 Rm0sNtWgko8ZA==
Date: Sat, 19 Dec 2026 05:56:29 -1000
Message-ID: <d582bf1a52a966559dc9b6968fda19bd@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Marco Crivellari <marco.crivellari@suse.com>
Cc: linux-kernel@vger.kernel.org, Lai Jiangshan <jiangshanlai@gmail.com>, Frederic Weisbecker <frederic@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Michal Hocko <mhocko@suse.com>, Breno Leitao <leitao@debian.org>
Subject: Re: [PATCH v2 2/3] workqueue: Avoid CPUs outside wq_unbound_cpumask for WQ_PREFER_PERCPU
In-Reply-To: <20261210170725.895691-3-marco.crivellari@suse.com>
References: <20261210170725.895691-1-marco.crivellari@suse.com> <20261210170725.895691-3-marco.crivellari@suse.com>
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

Hello, Marco.

On Thu, Dec 10, 2026 at 06:07:24PM +0100, Marco Crivellari wrote:
> +	new_cpu = cpumask_any_and_distribute(cpumask_of_node(cpu_to_node(cpu)),
> +					     wq_unbound_cpumask);
> +	if (new_cpu < nr_cpu_ids && cpu_online(new_cpu))
> +		return new_cpu;
> +
> +	new_cpu = cpumask_any_and_distribute(wq_unbound_cpumask, cpu_online_mask);
> +	return new_cpu < nr_cpu_ids ? new_cpu : cpu;

AFAICS, this doesn't select the CPU correctly. The first
cpumask_any_and_distribute() doesn't look at cpu_online_mask, so when it
picks an offline CPU, the selection falls back to the whole mask even when
the local node has other online CPUs in wq_unbound_cpumask.

I don't think it makes sense to calculate the masks on each queueing
either. Maybe cache them? e.g. One cpumask per NUMA node which holds the
node's CPUs which are in wq_unbound_cpumask and online, or all such CPUs
when the node has none, updated on CPU hotplug and when wq_unbound_cpumask
changes.

Selecting at NUMA node granularity is fine for now. We can make it more
complicated in the future if needed.

Thanks.

--
tejun
