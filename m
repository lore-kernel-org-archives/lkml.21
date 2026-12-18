Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631216;
	b=AU2dW2WyOy5N3c5nXZkZdPAlysmdr3lMATB1ZdfkdLPpwMLAlI1MJmrBpZdO58a/vd81
	 +XuE0c11X2MpJgBi7x/3Npt8En1sax6b8BiB2cvmU818gXmSpB/PLk0NKZjdbTvWn27T3
	 ei7i/eR5XeDI/VCFxvUBWR7RmwruO0SbRWlj/SfFK3Co03E+JTLjhwCOA+oHVyCZYN/9s
	 T+3jQYRAjfbq05byRxiIj7M3WyasCNuLKxpphDYc+7ai1i8QrrgJqMPkrbezuW+nQfttp
	 0P3nOlxLEESvFTgI5gvIl1pNWXg5SvAHcF4Yw/eBenjb95CK2zcmTkWkHDQGR8d6UPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631216;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cqpk/mzLpDd6JPQ5+p+pq6oN87bBKKJkiORnxEh4lV0=;
	b=jwXQKn7qxTJjyK89ATYvIU0jrSfE8hABf06xpTY62MOhlrAaIrtQJUz6PCCzm5Edfi8B
	 EVVS1wxl2qZT5Hy2t+5OgphpwOpq02/nhOsjiSVOjKBgqqL33CSaQ7IR8WrOkfnOjNcEl
	 Rn0BaIu47RPphykrT4ztzi+TrpF3WCbezqg93NJB+5KU1uOBWtS7ZAKkBxbuPKakRCP87
	 1P8gO0h0GuSuSIadyR31QcKgM4z0AmXSdWXEMD9Kh932PW8utQ1pauLiui3k6MpL4XhQn
	 GVMcQCEUPC+sDuXwHp2EDSeJvNRwqL1tP+BgfYg7y/tlr/VIaTOyWnX0aes+EKSweKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nviSEI1i;
	arc=none smtp.remote-ip=95.215.58.99
Received: from mta1.migadu.com (out-99.mta1.migadu.com [95.215.58.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B425606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B425606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nviSEI1i
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3QgXrBfdm6mxhNB/YJFCxGhOw+uCEeibYJw1e5K1oek=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797631213; v=1; x=1798236013;
 b=nviSEI1i8Q2T7FRwSml9NasOeFDCKbbhgWqg94xx8/X727Bk3WK8BWCWnjoaFlgEE6NxlqcB
 0fjUyeD24ovI7mh5gzucNE5RGgh7k7U3IOjmibDwMGKGsM/J0HAs8yW4c2LIxuRRYS3SVzhATpG
 1+fnbYfGlmHg0Lt9CL25fF88=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2c52fc4992cc7439;
	Fri, 18 Dec 2026 22:00:08 +0000
X-Mizu-Trace-ID: 2c52fc4992cc7439
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 14:00:01 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>
Subject: Re: [PATCH 01/13] sched/signal: Add helpers for using signal_struct
 to refer to a process
Message-ID: <ayWsz7ZLXFtQz3vN@linux.dev>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-2-tj@kernel.org>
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
In-Reply-To: <20261215205342.1042564-2-tj@kernel.org>

On Tue, Dec 15, 2026 at 10:53:30AM -1000, Tejun Heo wrote:
> signal_struct is shared by all threads of a process and lasts as long as the
> thread group does, but nothing uses it to refer to a process. Only the tasks
> of the thread group hold references on it, put_signal_struct() is static to
> fork.c, and there is no way to get from one to the leader.
> 
> cgroup is going to track which cgroup a process is in through its
> signal_struct and walk the processes of a cgroup through them. Prepare for
> it by adding the helpers it needs.
> 
> - get_signal_struct() and put_signal_struct(), now available outside fork.c,
>   to pin the signal_struct a walk is at.
> 
> - signal_get_leader() for the leader with a reference, or NULL if it was
>   reaped.
> 
> v2: Use get_pid_task() in signal_get_leader() (Oleg).
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Acked-by: Oleg Nesterov <oleg@redhat.com>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
