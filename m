Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355873;
	b=QEFYGU9MHDRCEJ1cZT1NzreMZSSm2G7bWRLwmj9ExP6pHnS83YbaOOEsXxseotnoLo2A
	 9Z78YaBJknCHy4o68v7hBNE4Px4dIh298tBanpoVabaJcKFvaIFFYADUx02jibOb7jjya
	 CTdsExQd61Np+daKHg4Ni7BWL4War7WJ8Wn78SOSqntlHHCDEs8tOIYqgVbwH+GshJXhT
	 xzUC2rqBFpwcE/hSXPhnvo84ls5YoLPsgngenC1Qzxt+5i4cexWyN9ih3BZIomSYJhQd9
	 +718QqTZZGo128iJPtICD+X55f27V/ZTXWEnMB/ykmV16NFYW43QRVFpOHYHUusotQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355873;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NJJLO7+C3mHzb0maD00WxOQinbHljiXUOPd1siVqFLQ=;
	b=fpKjsWtvdLCrL7U2Ta6n1IhEzK/8l9pLQOcKaRKAgyRQgG8tJOwvCUYcKlyEDF7eINvS
	 x14gQzfpz1JIUZLBY8KE2Zl9TaclQvZ/i/poOhhtizUrTVgjqv0yPoloXjA1FR1qsyTH8
	 iduFKlnbe8UsZq8JwFjBSEF4ctLEuADxL8j9J9MSDwPxgq0pqMZAJksHtYXKnthKB0fFa
	 3MtiEdjPsmKiibXK0d7bXMCO8yPdk/bEMEZq+q/8D/MvYmaNR8WQ5W5xQX0pdUybPIyQ5
	 FnctGvAZV8ZQaTEYf4zw4g6opBahvk9FxBzpOdXVQHBu+JeIhczVeLHk9/lKrT7ScOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JB+cNqon;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8270606A31D;
	Tue, 15 Dec 2026 17:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JB+cNqon
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 412D81F00936;
	Tue, 15 Dec 2026 17:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355873;
	bh=NJJLO7+C3mHzb0maD00WxOQinbHljiXUOPd1siVqFLQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JB+cNqonoKMLO9tdU4xaSOJfya5Dmb1Ay051z3sE4thJ+QjEzT+yhiuVh4wt3O/SS
	 T8DUJNRVubgG9BDYTmKEh7E0uQuUC2ynM8Th/VWXRhs2NzqPgAtiTIP3rbGW2AJr0v
	 bo2/I51EJD+CMym5C/69Ffxo+Vr57E+NorkRkCmjVFQ0d1N8OuOrML9MYbOeyGZjXF
	 CzafjMvdML74VncrOaowVpBD9IkBfVNDtV/oBKYE9QMFMMJjEfVfRZUkvQzI40HJWY
	 9QLILxCk0PF84cXalmOimu8FAUeRnxCcdhj1fNyorNkusa8P+JErXUwzL1hFBeUNcD
	 ObRHvJei+yywg==
Date: Tue, 15 Dec 2026 07:31:12 -1000
Message-ID: <895a8445ea8494bc2d4e6b18d5382d8e@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mark Brown <broonie@kernel.org>, Hongfu Li <lihongfu@kylinos.cn>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Linux Next Mailing List <linux-next@vger.kernel.org>, Mike Rapoport <rppt@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Wilson Felipe Pereira <wfelipe@google.com>
Subject: Re: linux-next: manual merge of the cgroup tree with the mm tree
In-Reply-To: <3c5b199c-38fa-4460-909c-8cf0b7b17435@kernel.org>
References: <ayAoMsUpNdgoESEg@sirena.org.uk> <20261214095059.bcbdb7160cbcb23f7fb652f3@linux-foundation.org> <3c5b199c-38fa-4460-909c-8cf0b7b17435@kernel.org>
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

Hello, David.

On Mon, Dec 14, 2026 at 08:24:39PM +0100, David Hildenbrand (Arm) wrote:
> Given that this was exposed to -next just today through the cgoup tree, Tejun
> can you maybe defer that one to the next cycle?

Merge conflicts are fine. Let's just resolve it during the merge window.
I'll note the conflict and how to resolve it in the cgroup pull request.

Thanks.

--
tejun
