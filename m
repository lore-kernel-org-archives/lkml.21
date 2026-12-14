Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255964;
	b=4ZPhUKnx5nju5+QuXerXXp7ZvAUOVVA2TcdQqhejUxSsYfAsGoCPfrfk2w5FPGmPZqmQ
	 xuyeGZKdNld4lwHXCygHaaHFGl6AUpde22WmNvdCzL9PDP5UgC9ymOd7Eap1D7ahm5Zbi
	 vJSxhP20ZvQrZjWxFWWHNZXl+eAjs27j8zkwMA/Sn95z2ydi+PlFgPlvf/tpXl7yZyY+M
	 SlZaU2p4sq7M8XKcYvpnsUYWUL8agsXc8OcqfGRCVWezESGkYruMvwUv96y6LO42iOjOr
	 HUhyBo08O8IP8pLOcY06wxjLbhyotK2xoU2b3gn1g12nkDq3bEnyPJm+HHuh771C99Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255964;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2c6EjjSMNFxr8xi2XJySgPP7cZ8LY4gXQ/Efp2h29LM=;
	b=A8Wix2L4B0Ug0afiIPGd8QDRe/5JMx7rFzXMPr06PlGzt+MZ81rlyEn35P5Cf3CyyCLu
	 t0H9w37/1VTZZCRi3JVumJAvzv4fdGfg6u+vVZn83A3RLMC8U24RCl8G6IYJEtutwJCfx
	 NgMnG7/QN9ewWreyohmBAGJk1J/yYsOrW5A2dgajd66AttuyLTAeWHIvFQeDuK5RM4r7Z
	 NarIwlRxHzj7YKDq1BdIiK0TmhPs0gUeewCgp8Xp5bpmhtAHPzNy1bZf5JCWjrHBm5jBx
	 YhiwAIVUKkXsyUY69HIwVQGAyEbdZMfjerXobfV78Ydcmz4qU6WhYqxQCLic/6EzxsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5ZSZcIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB082606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5ZSZcIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24ED91F00936;
	Mon, 14 Dec 2026 13:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255964;
	bh=2c6EjjSMNFxr8xi2XJySgPP7cZ8LY4gXQ/Efp2h29LM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W5ZSZcIxNVk4wUZJGRsgPGVhtufxgGU3RagFzCTEziG+JCWDs5eyGSsYWC0yu1Qy9
	 faGx88FVL4LhXyooqMSabBfS7KfIbnS5l46DilvVfnHfQBnexlYoaX97wsPwoibSmb
	 AMlpSxqZviXae7A5hEfSVeF3/VdjTkF/1BOIX6l8xNJxYQHVNlXM64MDzObbUexxzk
	 C8o3Sf7O30yWAIMtGnfICfgsGmBkaIeYmuhkTY/dxyjLDpO7DjvlbtyXRKFOZREYdm
	 AMh76b7mcwmjBlNAIXeX62KRch6ODX6gH/H0QwAna3xu2WfBGu8nFVmMQSX8P5lYNk
	 vlOpEVMBXA3uQ==
Date: Mon, 14 Dec 2026 13:45:59 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Michal Hocko <mhocko@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, David Rientjes <rientjes@google.com>, 
	Ben Gardon <bgardon@google.com>, Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org, 
	LKML <linux-kernel@vger.kernel.org>, "Paul E . McKenney" <paulmck@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v4] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <ax_zA4uLBLo-SZLO@gremlin>
References: <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
 <20261214134257.37706-1-mhocko@kernel.org>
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
In-Reply-To: <20261214134257.37706-1-mhocko@kernel.org>

On Mon, Dec 14, 2026 at 02:42:57PM +0100, Michal Hocko wrote:
> Lorenzo, I have preserved your r-b because the last change is trivial
> and my crystal ball tells me you would agree. But please let me know
> if you feel otherwise.

Yes that's all good thanks :)

--
Cheers, Lorenzo
