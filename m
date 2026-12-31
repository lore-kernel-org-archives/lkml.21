Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726285;
	b=dUNOoI7e8j0DFQW1xaOX4qZ+UpbBdSk/5Fml42NRh9aR/mAMDNpYL4khB2M+uKI9yp1g
	 Wk+inExzVc9h3BqnEcTkjTeiLLy2AWRUZqItovdvVtDRkY8z4lFBBbmwJKjqbRJJ/9gGd
	 qSTiHISmf3RbTCcK4mw0+fhmMHT0cEi2RWRzBjm/jJ9QaEu7Rgmnl5Re/JEF1S5ZRB5eA
	 VV0KDMmmftB+8nJnU4vnSKElFT3i77pb/Se2mskgnXeN66uqg32b+FraBXn42UIbS29/a
	 pGCDeNlmunFzwIlyanMOgz5UaOOfADW/t2IKykTRr7Ag5aqam1d5DC2f+y/x71SpYYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZdTtHUpN9quyTgVCV/ILQip6yAswnCAn4DKQ1yjnFOY=;
	b=c763iW4vphVOOLm8LwHV6iuvhs9l6uXSnmmBZeJulisatXimj3npLWApv+Nm4w59INWI
	 FKzj35skncQ714+fU1Zy19Hl+NLujU3EhWoH2GLKIe04Bso7yjCt+HfRmV+3krhnkjPIL
	 FLabFmz/ONGhsvCuqR5ciMV22nSFkew7+sRNvI/iCQeviSawrJiS0J+h3XItszSrYcF/K
	 ZtZUxS8+6/E9SvJYFi3Cjg3nFyYgxXVhRyROcQM+TK1+b0KxpgGQfv6Bzzt/G0vGARPr0
	 QnhVX2VC3FVZiweEe6GHa+/+naDAaBGAZXH5OdRv0zd+5FCixGHRr6h4d+FOJdxMIEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTwF7vN2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A2D606A31F;
	Thu, 31 Dec 2026 14:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTwF7vN2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC8E1F000DA;
	Thu, 31 Dec 2026 14:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798726285;
	bh=ZdTtHUpN9quyTgVCV/ILQip6yAswnCAn4DKQ1yjnFOY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HTwF7vN2WinVZ03z9Wc3ery4QPqwW2GBF3edA1SrDxtWYO/tST1BmjZuyirCd5mHs
	 79LRg80Zo7JoHVykyCVeUGPl3QboN8eWWHSMfwszb5z8p6dXSrESh1IGU/dopUd7Yx
	 1qpOusjhlw7Yio3+C04LMde0YMapMX/ArTUEbVY4Y2aEWmBcFCpxxhmXp5bUvm1fCM
	 QUqZt9qfUtdPBZyz+uZ7B5jVvHVNdHiKA9u5XFIpipeKEspr86OzaA6Wk8KdJd1lci
	 3zJgtN9zjZ28jVfGCmODWPB8+nixSDPUpK/VY33hFPS1zKH915d+9BQBAQAWENUxuk
	 P9obHXMPSaO9g==
Date: Thu, 31 Dec 2026 08:11:19 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: saravanak@kernel.org, akpm@linux-foundation.org, rppt@kernel.org,
	devicetree@vger.kernel.org, linux-mm@kvack.org, pratyush@kernel.org,
	liveupdate@lists.linux.dev, graf@amazon.com,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	baoquan.he@linux.dev
Subject: Re: [PATCH v2 3/3] of: kexec: remove stale kho properties even
 without kho support
Message-ID: <179872627904.370765.14453330656405972955.robh@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-4-tatashin@kernel.org>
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
In-Reply-To: <20261230185325.3308678-4-tatashin@kernel.org>


On Wed, 30 Dec 2026 13:53:25 -0500, Pasha Tatashin wrote:
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
> 
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
>  drivers/of/kexec.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

