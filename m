Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108734;
	b=z0TWuEIfvOiGbAyu8GNqrNbPFYN2xLx6CBez7GqS6+jc2AGFqoaZ4DpViWCaVhwI7ddJ
	 UoZ7KIV7QpHhQnwO/5ZHeCnfHOZOlzidzTiyCloPm8az+wI0eXSLGnGugDNSYH5xl4qLZ
	 UzcZtekdY4UfFL9Zvau+Cde5t8U7deVwNnNMvAxBjqWSQwBu6LXhJ8K/BP6Dn/1W+wsrm
	 gEIMq54Ge8XrTqpl79DoPYBqAdjgwTsb7xZcbGLJ/fHw3XpPBv4179rmya+IXTy5ZRXmT
	 5CfJ6cXfglbNaSOnJVoJQe/BbLQJNbUsNuvWOzOovbqthM0rOdKq7z4vFP2SdM0LaiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108734;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Yn2dxzx/8ZUMoNboNjkUlB6RV9N+4n1rD7o9F66tfV8=;
	b=HFErmHwitEQkY4rc2Cjg9Fw4SorvapbBZu9mYnyypKYP4Jd93uHN+XcXeeTcoehuwXpL
	 zO8y1kPhPUNoBNA0TCsUsYcqv1vT8nVGs9XmWH4927leaMB/GT97bfK4K3U2Nja3HyfRn
	 8cqA1KwqBtEe8DkxxnUN8fiROHIU6arw+kbYhD6JYCarxu7WquacxKQi6g0bje0qEUOOG
	 VkCCMwgWZXcOHcn3uMZ3MScVAI7bdv1/yxqGz6y964FVISAxkMFHwVfNH/AxrGNoRaSOG
	 A3renZx2FfNqprAatwScY8qVgMPN2gmCEoR4byUoaPV2aZnTBBVR3edxmhOLHcJ1tww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/zQSwPO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7F1606A31A;
	Thu, 24 Dec 2026 10:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/zQSwPO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A63A1F000D9;
	Thu, 24 Dec 2026 10:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108733;
	bh=Yn2dxzx/8ZUMoNboNjkUlB6RV9N+4n1rD7o9F66tfV8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l/zQSwPO9bZkTgI76qVO04IjvyF1YTqaoMTm5n0+X91OA37upMDvbNKNtsMGs86uH
	 Q/S9W+aFYeMgXqhvHvFWUaMEB+01SC+MWD4J3lKelGVPM4FPKjXzChTAxaluM/7Wf5
	 rujorbbmUOUbtwUdDyN6SibFGdUQdD3uXBlOiLODN/acvgLclAj1k8r3Bk/8w0VNzE
	 VEnkyfk015yR6eDF6YYK3Oy9m+JaOxMasb4sVxY8rf8vJ4JfuyD8kejYPy4xRts/gu
	 XPZnKW8S6hm62VHkOGgVrgI7Gj8PAIX3xN2Hau0Nbi8P4VQs+SWA2lFoyrJQH3tM8W
	 VHUZJRc68h40g==
Date: Thu, 24 Dec 2026 12:38:49 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, pratyush@kernel.org,
	liveupdate@lists.linux.dev
Subject: Re: [PATCH] mm/memfd_luo: snapshot the file position only at freeze
 time
Message-ID: <ayz2OfFCVnN69LoM@kernel.org>
References: <20261223153030.2289743-1-tatashin@kernel.org>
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
In-Reply-To: <20261223153030.2289743-1-tatashin@kernel.org>

Hi Pasha,

On Wed, Dec 23, 2026 at 10:30:29AM -0500, Pasha Tatashin wrote:
> Sashiko flagged an unlocked read of f_pos in memfd_luo_preserve().
> KCSAN confirmed races with concurrent lseek() in both
> memfd_luo_preserve() and memfd_luo_freeze().
> 
> Drop the redundant snapshot in memfd_luo_preserve(), since
> memfd_luo_freeze() always saves the position before handover.
> 
> Userspace can still access the memfd during freeze. Taking f_pos_lock
> would not exclude all position updates, as sendfile(), splice() and
> copy_file_range() can update f_pos without taking that lock. Waiting
> for the lock could also stall kexec behind an ongoing I/O operation.
> 
> Use data_race(READ_ONCE()) to take a best-effort snapshot without
> blocking or failing the update. Userspace must quiesce operations
> that change the file position before freeze if it needs an exact
> offset.
 
I think it makes sense to add something along the lines of the last
sentence to the docs.

> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  mm/memfd_luo.c | 9 +++------
>  1 file changed, 3 insertions(+), 6 deletions(-)

-- 
Sincerely yours,
Mike.
