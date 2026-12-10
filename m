Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885121;
	b=vpgvumdnWuTzXxLYwHzZMg/lby9OYymgPoVRPZG9+6dwNMqqkUaqgWZg3gR/ae0Glkvv
	 uVi843PpNbwEy+JtF57bcF1rsP/bMsSM1DthbPBsLneF08XJliGDE4jWCqdOaH1nJ9rks
	 FZc2i04+FloH+ExmhjMwe8oe5bBjBKDTzFeIn5BWOmUx9LqB9d9i9yy3gtULCsAjTVk7l
	 Ey5qsaINLnIicP2pf0hBOG0zn6+C/2wgwhzF9UQNy5oprhICDpQLLh3wRmZg2IOlPhIzw
	 wvWw+AkoGm3BQzEhUK0M2pPJN6lKui9oRx/nhsP/jASJC2lP7lylHRDJdrIBDvQhHVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885121;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SpqeQHgg4k7msT+l8zvv1loGHsAIM2ESCJG3tFxOUD0=;
	b=NB2bWtGcuhNc54thNgtq0mABd/ucPHYg4kIQZtqnzYIT4c4kCUbYMgpcL1l7ZjVQi0Qe
	 bnYZQmlZxh4rCMd2gAbCkpNCjMiEjVFidOUFAZ9mtjX6Gy/YEQqyjqAvi/n0VaLBOYQzq
	 Pg1EG074cXfaQ+bQ3g6tpqv6nUNWcK1cybLDuJ/NqUe89iuKqlPZJwC0Qd3RHhSPfR847
	 aRWM2DXuXfyoeDd1W1fdNcE7wx2hHlL2HE+b37OG6hjvuSjiUNybbTI7u0rHgSsnP8si0
	 ezNmDdYfWRoMbFE4iI0RxM0bWQ+HEFlcH9I4rpX/qALNMXp0mOjIaqirKr1lqtwNa1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rz9IO0nA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4BF606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rz9IO0nA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91E191F0092B;
	Thu, 10 Dec 2026 06:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885120;
	bh=SpqeQHgg4k7msT+l8zvv1loGHsAIM2ESCJG3tFxOUD0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Rz9IO0nAbDqDlNrwuqYSfBKAcvTaSEGBSL/1eAAwO9qcPAoQ04zpTGXqaXE4iUrtQ
	 DVIc1KFq+fWsbguLG5ugxy7XGj0TwuJruAf1Tm+NbDA7ppzPGCOjDjYeKzLzaOAhpn
	 +wFPj6OPUSxE+ubCgPDUB4tt1rOXQCZhtwMuiZ7c/JtnILRRxgE1R3nghyJWr6W+Qw
	 ulxS3V0McfHV7D/7Mo/c/7BKYdeWVV0RWpxStqZCBJh8pfNy8+SfmmAP84nrnziwCQ
	 QAQwfBzEg/Js4uFgXaw1YPayuP9j2wv6KiDvNSA98HLwJtSYFXfArYG3BYXQgHvr28
	 4Sz3iA8uaYSbg==
Date: Wed, 09 Dec 2026 20:43:04 -1000
Message-ID: <74b052ccc6b76dfdac2454ec6e7ef73b@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Chuyi Zhou <zhouchuyi@bytedance.com>
Cc: Ridong Chen <ridong.chen@linux.dev>, longman@redhat.com, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] cgroup/cpuset: Skip v2 sibling checks with an empty exclusive CPU mask
In-Reply-To: <15fdd8ca-f904-42bb-ae63-4c5fef7108a4@bytedance.com>
References: <cover.1796202058.git.zhouchuyi@bytedance.com> <fc2977a8dab92954e1663a161ba6110178f50726.1796202058.git.zhouchuyi@bytedance.com> <d762fc19-1aad-4100-894a-bd7b42c49109@linux.dev> <1f3280f8-e2e5-4668-8db2-11c9579c4ab7@bytedance.com> <15fdd8ca-f904-42bb-ae63-4c5fef7108a4@bytedance.com>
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

Hello, Chuyi.

On Thu, Dec 10, 2026 at 11:16:45AM +0800, Chuyi Zhou wrote:
> If patch 4 stays in cgroup/for-7.5, I'll base v2 on that branch, split
> the v1 and v2 checks first, and then simplify the v2 empty-mask check in
> the second patch.

It's already applied. Can you send incremental patches on top of
cgroup/for-7.5?

Thanks.

--
tejun
