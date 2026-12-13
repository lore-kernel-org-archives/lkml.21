Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193002;
	b=aWRQe5xzAoGp7x3LSycTD9Su3wGRTEPN9n4qZo8JlZWkSoeO+ulWapq3l/zhn1Bonwfj
	 KyBVMy6rTW5j+suIwIZD0yPqTGONyyyFme+zJT+KS9qH8ixe5g/Nrpl2OluDE7pJBzQ7q
	 bI9QsKN7WgW9GE3SHoKt6L5S5dWyGXVYIJLkqWePEEg4H30/RBFKcwJNmh9TWuk+2P6NM
	 VgvPb9SjqmzfyTYWLsVi+mVI6bz5Y6pBe0oweHuKi4AjTLGdKkOUgDydNFF3Xpmv5GFk/
	 wnDfu4KdJ7yIuuWpJiEzR7GFPatDWk7bex+w94CokY7TWquGtbUn3tdBoV1ddJnUt7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193002;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sabkpglovQxAsNlDmNv9gcD5aqS8CaBWlP3NYQhdux4=;
	b=2TGWS+gSE2Wfc7dpH1nJ59K3BD2O8mq/DWMew5hfgwMFqh3/QOiJA8LD6pHUmfK2o80n
	 4bIEqa4FUyLncp80VTwjn3LXEU2A7TdHrh66wZnmtJI4SXtjK9MsnJjc6zJ9UyprJnF1l
	 +FKytUkKVg3o3ghT0y7RCsNEsxOZz646WpFatYigLYwJUlIkgl9L+2qcFU2S61ualxmdg
	 mAjwsjALkKTZenjIFp43kNjTZ1dj+J9uJyGETOWIKZtQmJ2Ztss34cxTO18c8lYqs4PmA
	 wJRZEPSa4t65LLK8h6+5bNyRRfbDcaLwWKXdJIRAXEbaXDJe6cpc2jmWI6ntzKmFdkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJiNUJCG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7B6606A32C;
	Sun, 13 Dec 2026 20:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJiNUJCG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9508B1F01567;
	Sun, 13 Dec 2026 20:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193002;
	bh=sabkpglovQxAsNlDmNv9gcD5aqS8CaBWlP3NYQhdux4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EJiNUJCGBdVdoQzc2IQvwz7adMGSo1UB/U0sURBJQyAfRI0UjCC+ikHuBJKSz0W8f
	 nSWpJtN1gPNMVyC+h2IXHq16uyUvCR7WI7PgPmG2oRxxn0NCZefc0NHY292tlxc5PJ
	 eb60NffBKOrLWRyws0qwapG8AfTouph2cdCFV64i3+zMoSlLfl1fW8jk4WhgFnRPfX
	 Y3yn1YIGQ7F3uivhV9SagUd2iQyqMafuveS4fR0eW6f89nkw7RnBvOd/n+JPcdNO7v
	 bDIBtINcjyLOg5UrFdrNLTqNixze49FMS/jL7s9NcWQhSXFYqifsRwk2Mltz4MQwGC
	 AYCdwWmDNB0/g==
Date: Sun, 13 Dec 2026 20:16:33 +0000
From: Will Deacon <will@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	james.morse@arm.com, rppt@kernel.org, arnd@arndb.de,
	kmehltretter@gmail.com, dapeng1.mi@linux.intel.com,
	elver@google.com, enelsonmoore@gmail.com, bp@alien8.de,
	jlayton@kernel.org, catalin.marinas@arm.com, sean@starlabs.systems,
	suzuki.poulose@arm.com, tzungbi@kernel.org, kas@kernel.org,
	wenst@chromium.org, steven.price@arm.com, tzimmermann@suse.de,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, vladimir.murzin@arm.com
Subject: Re: [PATCH v2] arm64: sdei: add sdei_nmi.disabled= to keep the GIC
 NMI path reachable
Message-ID: <ax79IVtfs9Mt3UR8@willie-the-truck>
References: <20261125080812.1225194-1-ruanjinjie@huawei.com>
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
In-Reply-To: <20261125080812.1225194-1-ruanjinjie@huawei.com>

On Wed, Nov 25, 2026 at 04:08:12PM +0800, Jinjie Ruan wrote:
> While the SDEI cross-CPU NMI provider is active it claims every
> cross-CPU backtrace, so on a platform whose firmware exposes SDEI
> event 0 the irqchip NMI path can never be used.  There is no way to
> opt out.
> 
> Add a boot parameter "sdei_nmi.disabled".

Do we have to have a cmdline option for this?

The previous discussion that happened before we merged the SDEI backtrace
support [1] indicated that FEAT_NMI is the better option here. So if we
have FEAT_NMI, we should prefer that without relying on a cmdline option.

If you want a cmdline option, it would be about forcing SDEI backtracing
even when FEAT_NMI is available.

Will

[1] https://lore.kernel.org/all/amiDoZdszC1pB6Z2@willie-the-truck/
