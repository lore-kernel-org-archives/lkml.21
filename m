Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875441;
	b=g6DxGnX6jzceyh1TIQbCwjX7XACsrXoPh6EGos2W/RlIFMSoSonUy0o20ETCwnCiw/lR
	 0gj0zUkWIrwM56iUqkytl/bVyL23tQtKKl2P9TJqkDyQb4Vorg8Oy0TCEJ7e4ArFfzyXz
	 Scv1hfqZBLU+QuHAhD/3OXjc3eEScvrgSmZ8Xed68QNWmTty5aLA/HQXWF2R+yS9xOxmc
	 IlP4XodXv8/g+3uQkVD2v+ctLrWizHn106wR/XFP8/3TITjb3ozmOwtSIseZ0HcfZzSi5
	 jpk3aU9lhr2ssvhaUDXb1tUPCjUY8Ea6JQkSonnUGXTLHmyF1ZnSKoWdubcZOKLp2fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875441;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SNwKy0A8S9rurdXVvqPKSRCUuAulO5d+wfPHGYYMJds=;
	b=BddbW0bllmbbyEOzIbbOk96am/s7WATxq6KDzYalqgAlTo9ZQ4GM1sh/UvuuKOfLfPMV
	 wuT+yk6bFOEnWBdd9lggtSyz46PCkq/yNorBfmguwEuK6ALrqnOKx4NbAfFhx3qkS54hy
	 RmJITzrxHO1W+DSsXubWecVNviKQG/Znhjq6Xl3i8/a3YLvPQPTpuE6C/CQBjgxwBd8q0
	 o10LwLGhcjc3AbRRKsHTOXq+U5ymBQfLFvrpeo4kaakdIefMq+I/7En3nybRHLllZw9gR
	 mZQ4RecNFFYQ8u7Iqr6y3W4xPvNtvCUhgVJGjJlGCHA8gwX0bR27ulPrRu4rTqZ50Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlkBHWJI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30EC60DBD47
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlkBHWJI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ADED1F00AF6;
	Mon, 21 Dec 2026 17:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875441;
	bh=SNwKy0A8S9rurdXVvqPKSRCUuAulO5d+wfPHGYYMJds=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RlkBHWJIS0A/GMIEfqgJmFgrfqMMs/FQPQEwlhypTtqlVpssFEeff9InxfxER09vM
	 vBEkPkatRE2f7Nt9Ux1InS/RVAyfqM4cOXyzwdQVmyVgf9B53kB11FkbNrHpAA5PDJ
	 8hj3N8GmomgHB4hxLhHuz16auuUJoR+U8N3Dig/8d7jv+D3emSEVjt3q/1xDGgbU0D
	 iVxD7mIm0M1qwSqovzlxaQQVTVHOTScPqHRI8FYPTGb0apC7sU2nd2hfG7kpoj+0MW
	 7tU617bHy1FWZw7y5Vp42X/HlAui+57keLohn3B5tnwK6uPyzX5SBUT8k6uLJfdp/F
	 yjoFDhoi2+oUQ==
Date: Mon, 21 Dec 2026 07:50:40 -1000
Message-ID: <7fccf57a334cc90697564c389f698961@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] workqueue: Fix strict pod affinity after CPU hotplug
In-Reply-To: <20261221110420.227055-1-keisuke.nishimura@inria.fr>
References: <20261221110420.227055-1-keisuke.nishimura@inria.fr>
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

Applied to wq/for-7.5-fixes with a stable tag (v6.6+) added.

Thanks.

--
tejun
