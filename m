Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955173;
	b=I/sVeRpX+Wm8TVaA/Xf/iOdv+glm3tCgjPnOZoyPZsr1DwRUFSK/K2v0tcfzA2ulUZMq
	 n24XBYz86fh8ChWkPYJ4x69/BHyAyBX8nWLi7QUwoFX/C28RePZvYBcj8crI6NaFv38l1
	 bt3zuLzBlsrnrBMcMP6+nmFNddvieGtFZlSR5PnFM87lBL4DCTwdnYqQxX4k4nvQCf9Al
	 10/mB+xywsSxtFp4tFY3amiLW48MUAyXWewn83eojlKn9LmKQKDbgK2+hsdkrNXCVwK1M
	 pJwDWH4BB8QiURjuJFiNal9KcTKaVxyrWsBKeQb61U3qlnHlN2fPFQA9gbmyfOEBrQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955173;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xrRtowTEDgQEeGclMxGKg6CYoYwxkEB9eKRHJ5J/5Po=;
	b=yhF31JgPAMyS8dvlciu5LobfEhR7EVn8eyhizthSdXVU3+aTNzNW2ib43qNH3HAJ2BOY
	 tkz1zeeBwWOJ0uTfoYa+ZKjZB+peC3kycf54tMEmzL/DwBn3wU7VXLR2iHnRfXmDyTR/O
	 +ZaGod/jld870+qPRVuot8oBGidLxjTIHI2JHl+0cHKiuNiNNKWcREv4EAPbGQjdz66W0
	 CNQ56tz+vMO5HO+leV8YsXH7s6/d0j0qElPHwLzsiq2xsbvVQnZMAyofOcEiZdn6VU+Nq
	 C4nuMiUDqoffVHzPCXoCHmG11ffFPRtrb5x2jpuHw6+Nu9ywLft+NTj6WMkeNxuFfnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A1cSjEvF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DD5606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A1cSjEvF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F32C41F000DB;
	Tue, 22 Dec 2026 15:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955173;
	bh=xrRtowTEDgQEeGclMxGKg6CYoYwxkEB9eKRHJ5J/5Po=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=A1cSjEvFZhmmhgF5LyB1vm96iNyXSaqH2qUbDsyAHRi3n+kOeqRoBMOFS5UVDeVzw
	 4+f5vzjyacadv0ZyB4rvfIPPtY4R5z8VPitQ5GlNxeG57A7lfo6fyHZnL5HmnJbdEh
	 53jKRPo2eWpUGHVLoDIdtU9v8UZ0TjNI3y86j5nTSOg0irYXcMBJGbJ37B0LFT0U3o
	 AzNk1oF5mgAjeNTfPAf1DhlBsl58RV22uwpiG+Su8+gxDOd5K4AqcpFeYGD4os6ux7
	 /axl9wkBydCLp7J477Ptf3zvpTHDbBjglgvxEM0q9XfJ3u6GiyCC8DGu0lOKao9UCg
	 31w9ji+eXMdPw==
Date: Tue, 22 Dec 2026 05:59:32 -1000
Message-ID: <5414d093328948e4b4765ba99bbc409b@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Juri Lelli <juri.lelli@redhat.com>, Waiman Long <longman@redhat.com>, Lai Jiangshan <jiangshan.ljs@antgroup.com>, Lai Jiangshan <jiangshanlai@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] workqueue: Fix use-after-free of wq->rescuer in destroy_workqueue()
In-Reply-To: <20261222143857.389204-1-keisuke.nishimura@inria.fr>
References: <20261222143857.389204-1-keisuke.nishimura@inria.fr>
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

Applied 1/2 to wq/for-7.5-fixes with the wq_pool_mutex locking converted to
scoped_guard() and a stable tag for v6.9+ added.

Thanks.

--
tejun
