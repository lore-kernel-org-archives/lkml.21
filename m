Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836057;
	b=xDy7ZxvE8jUKwtTJUus9NAZ+ZQYC+++yGiSx7TALXl00HINiob1UubXhnKuQJiEeZwWY
	 THw1m2d+m6XDuL1NqO8fzkdNqs5DvR1PNqxOxXEPK96dZYlBHK4wAfryDfcVAnxqY/k0N
	 eoeoPC7H5/b8NJGAfRe+7THdhjJrmc9lzaHlFsY2AAxq5vKeWN4bgXvgIswYnuR7ACkSa
	 OeDRt982XDOzsRZ7CdrOJkWrxsVF52vSC8PdErm/wPyBcqzgsZNAYTCml9A9fGm3iKBzo
	 pCx/I+Ju3TzL7X704dEk8AosPP53Sv5e26HhI4mKN1EE1GgUcKIw6xY5uGs8YIt6WaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836057;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QP0GgGmN0SJvjas9GRSj2W6zCyBnXf2HWAUVrZtxwsA=;
	b=v66d/Dmh9cVAkIv/KKSJLmSRv8LLFL1fu+4uajUldrL33Izd0HLkCUtGxDvFmJmWbYPx
	 zxWjwi3IssN3LMc3/Yhtk6BUG2wZhdACkv1LGCNQV5qDHpSU5m2IwVD2WC6TQRbqLgLqH
	 ieUOeM0zhUsjYkbren9zvrJMU7k3hNGcOrdt9ihJkXiLnEPTMVAauffdQxfIyO7ClPcGI
	 s0h0IAtnynvJ3Ylw72X3dik3kwPS1/nhgD5SIMnGCgJ/ViyJUkcyonuUt+p6LDott+iNp
	 cYHlOXZk1HbkOyzBhQdpfe211H/gJJNW8uFT7vLuVS3m9k+HZ9v+nfwxga/cUin6KoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tds+h8/s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559CE606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tds+h8/s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9E3F1F00A11;
	Wed,  9 Dec 2026 17:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836057;
	bh=QP0GgGmN0SJvjas9GRSj2W6zCyBnXf2HWAUVrZtxwsA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Tds+h8/sNdr8LAfAK4LX7KCW0hn4O+nOFREPwRR3LfjugXRX8qbZLu1Z3XleUwel9
	 4i1+J/JMBoSk/1rhVcV+0Aw/ZrUQz7bZCmtFmgSeAlejVHb+yOeEExu2Hpk+G5L4eY
	 rN4KoUXxVl52176zemRwModYuhp8w/mm6BbioDwugTnkMkLiM3j4/dGGl3JHYDGOn5
	 V0xWRWNqknbEpyQPTjm05KZMNmlHcsuLisji5VARWcausTYJZPN3TsVCpjrKEHDKF2
	 2WK92i4BmSBfcw8CTqpqF+7sOZsuYLyX97hHSC9pGsvcyfvPOBYyA9vQ12dMS6o3nk
	 EJ/AXOXTgLAjA==
Date: Wed, 9 Dec 2026 18:07:31 +0100
From: Thorsten Blum <blum@kernel.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Subject: Re: [PATCH v2] macintosh: ans-lcd: add missing MODULE_DESCRIPTION()
Message-ID: <axmK04TTnxtU0PtQ@kernel.org>
References: <20261124180642.2867269-1-rdunlap@infradead.org>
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
In-Reply-To: <20261124180642.2867269-1-rdunlap@infradead.org>

On Tue, Nov 24, 2026 at 10:06:42AM -0800, Randy Dunlap wrote:
> Add missing MODULE_DESCRIPTION() that is now required since
> 6c6c1fc09de3 ("modpost: require a MODULE_DESCRIPTION()").
> 
> WARNING: modpost: drivers/macintosh/ans-lcd.ko: missing MODULE_DESCRIPTION()
> 
> Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
> ---
> v2: add commit that requires MODULE_DESCRIPTION (Christophe)

Reviewed-by: Thorsten Blum <blum@kernel.org>
