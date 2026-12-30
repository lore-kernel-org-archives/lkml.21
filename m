Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598729;
	b=wTgYM4BP6x+JG0/b6J92QtOeilThKQlKh+1q8UkSuNclUU5dsK0B1H6EOQq4doMzrTaO
	 K7xUsmgg7VPfpnm9Uc5fyv7BxVjQbzuJL6bE7HMnm01lCotj3sIDsIDbIt4ynxkTxAVbB
	 gtSNwtMy4XkUmwybLq4KnTzEGlV3xzhfZVg/hqHeQ8qgnf0LHAsSx18gHX+nhHxp2F+G8
	 q1Wo00CAam95trVrD1Fyp9fTO0vkUPnJSv3hslg8Ajsws6nNfwyNtqSuoj69em8GVwpLk
	 boCoJZgNd72mPv9jlt8w3fTaztfCx5ZGYVGVB7eR57/bSGQWDBzb+DfCp5hqqMGdcKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598729;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TKq5wQKfiLgEpG247ZtdHfEluEFu3IE09AjnxzAz3DU=;
	b=ZICfd0CBeejF5epN+k7JV5MVdGfzfIX3jrO5qEWXku2jXHDPRbOOrnvOmmCnHhLH1Z3j
	 dLWkV1NcH3Lyb741vxHY5EOmeUYXn+PmfrwtGHSLjIwUxmY7AYKUDJwlnkQf6HfELegn9
	 sOMNaiAxvfXN/faSKLUEXVzD6TIH1kHE93U5ZAm1a25yWpz0V7ytPYLgnqWPO1XWbFCSQ
	 9ZTFV1C4kIUZjjNJmT5RVKB4Hno54NzLJkZVlJhJn2ymZGniw5aZNd7xtM/AQ9jubHrjW
	 88W8ja6W4+EbFj95rbHvqQ93txnoFjjIjX+z5OtclrbvPDBEKZanchBYcSbsp5znbtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BA51qhHG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCC5606A682;
	Wed, 30 Dec 2026 02:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BA51qhHG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D45971F000DE;
	Wed, 30 Dec 2026 02:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598729;
	bh=TKq5wQKfiLgEpG247ZtdHfEluEFu3IE09AjnxzAz3DU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BA51qhHG2/TjgWoFivwFtMcA8Fg9LW3veWdnDlIaX98ng4ZXQCYp/E9Qs2gt6gncp
	 nwdIMnGV3ooB/vOmIRjACgWMxXcPzoqDNLN9KS44YLGKXXjUIpdTiel+2VnqNmvbWD
	 sJecjzKcVKQY9QoaKY/v2juHUTJFd8Rq1IF1RG6jOoAo7cz0NIxW0HDBqetQgkHJS/
	 XqF3b0DshvDhJRT3vRHZS3nR0wxT5INgyBEldFlQBRBrrvpeH/ycJcyStNA6Be5MrK
	 cn00oWv7UOXVfYraeWsiJJIqV8VD8tboA6oueaXI/IbUTy3oJJTxXqRDPWTfnPP60T
	 5V9O+VpTKrFmg==
Date: Tue, 29 Dec 2026 18:45:28 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Nishok A <na@marvell.com>
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <pabeni@redhat.com>, <sgoutham@marvell.com>, <rkannoth@marvell.com>,
 <gakula@marvell.com>, <bbhushan2@marvell.com>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, Subbaraya Sundeep <sbhatta@marvell.com>
Subject: Re: [net-next PATCH v7 0/4] octeontx2: CN20K NPA Halo context
 support
Message-ID: <20261229184528.1cc112fd@kernel.org>
In-Reply-To: <20261223141607.2146054-1-na@marvell.com>
References: <20261223141607.2146054-1-na@marvell.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 19:45:57 +0530 Nishok A wrote:
> This series adds NPA Halo support for CN20K in the octeontx2 AF and
> PF drivers. On CN20K, NPA supports a unified "Halo" context that combines
> aura and pool contexts in a single structure. This is a simplification
> in hardware so that there is no need to initialize both Aura and Pool
> contexts for queues. Separate Aura and Pool contexts are needed say if
> we have to point many Auras to a single pool but we always use 1:1 Aura
> and Pool map in Octeontx2 netdev driver. Hence for CN20K use Halo
> context for netdevs.

## Form letter - net-next-closed

net-next pull request for v7.5 has already been merged, and therefore
the net-next tree is closed for new drivers, features, code refactoring
and optimizations. We are currently accepting bug fixes only.

Please repost when net-next reopens after January 4th.

See: https://www.kernel.org/doc/html/next/process/maintainer-netdev.html#development-cycle
-- 
pw-bot: defer
pv-bot: closed
