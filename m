Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716375;
	b=RaPYRQGrhyxXE/JgdQSKDSOrAf5+JQk6kv0tP1elhP3ygn2voFd3eMURSPYpAkvD6IEd
	 ASKHyl29wQxiQEz3bwWPEHJbq8K64jgswSGEmZn4fSpLTD8tTeIi5hDvgI3YU52qhlZ9K
	 mcQtL24W+k7m+57Od8xqehKg5gONo8K8zlnxj5aYQXIIYZEdLvPO/XV278djVTrPY/IQx
	 YLc6leCi3YgA8hP55O7Wq0V6giq6XzaOwfQb6rWAbY9wRcW8f0DeNrkO2SN+xJzJWrqh5
	 iRpDKjKlWQ+nircdr9DCaYHM2Xdj5CGn/9qUWVUkjrRU5EvkYpat+VOme4pKZQaJiwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716375;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zdEZ9M8UCdN5P6HM6zT/X9qTN/5GXIEwzCNuQBY0uSQ=;
	b=VOTNj4SajB+W0TT/YKl5Ny/opRg56FPdQu3icUmjKVh4iszxCqA9ey19rGMl60qj3VFg
	 4xJDfQltZ92afy4lJlp6n1vDG1sBVzOiWjxHtyM2mQlIut8V2sSb5LZsUCS0RYF5aH525
	 OnPF8eKGfgaO7MbOEsrM7avml7Jx/4BwXtMT2CfqkjUuojSEQO6T99Mbmm1OERUk34XO5
	 Fz7myT6jMq2qO6IFG+m16pjgXBJHQxgW1s86SSvrAZvJncpU+g+odw87y2qb02UsN35XH
	 0YKr19WaLh1bZEa9Ewua4vrYetlpH1V63pKMP7wRStnMtpY+G3+SiwPx4I/Ypj1CCug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G02xc0Sj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F92606A33F;
	Sat, 19 Dec 2026 21:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G02xc0Sj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A2DD1F000DE;
	Sat, 19 Dec 2026 21:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716374;
	bh=zdEZ9M8UCdN5P6HM6zT/X9qTN/5GXIEwzCNuQBY0uSQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=G02xc0SjAHC/UGimCiUXadhvBPlfz2+PkcpvVcnIw5dgjdyVWP8GvOxPa3rBjqUvF
	 xV4gUcQbYKhg0tNkRqpwUm7aFt63MxbicIU9iUVjgV20ohakqk3qTdRYK81O9rOMQb
	 NXnCwOJxGOSK9Y5vEWM9zoTxqFdJr0bGzuXMx4OXkiU190fa1lTNpYM0Mth5btLDI0
	 x00b+sX0OpAQF09H85QAmGRu41cxRRimxdozqdQC8KnSLD1xEPHIFTGM05E7nVNCUF
	 pS3swiq85bvKqYjq7fhV8ZQimZfTI/j8DscLY7zCN/MVNk8dXMIowiUCPNp0ldutru
	 wG90YzqtQFDIQ==
Date: Sat, 19 Dec 2026 13:39:33 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: <nshettyj@marvell.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next 0/2] octeontx2-pf: allow XDP prog and XSK pool
 setup in any order
Message-ID: <20261219133933.216e95ec@kernel.org>
In-Reply-To: <20261215001650.323570-1-nshettyj@marvell.com>
References: <20261215001650.323570-1-nshettyj@marvell.com>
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

On Tue, 15 Dec 2026 05:46:47 +0530 nshettyj@marvell.com wrote:
> This series lets the octeontx2 PF driver attach an XDP program and
> enable or disable an AF_XDP pool in any order. A queue runs in
> zero-copy mode only when an AF_XDP pool is bound to it and an XDP
> program is loaded.
> 
> Patch 1 adds a helper to check whether AF_XDP zero-copy is active on a
> queue and uses it in place of the open-coded bitmap checks. No
> functional change intended.
> 
> Patch 2 restarts the interface on pool enable and disable when it is up
> and a program is loaded, so the pools, auras, RQs and XDP send queues
> are set up again for the new pool type. It also lets NAPI refill RX
> buffers when the fill ring is not full at open time, and makes
> ndo_xsk_wakeup() return -EINVAL while a pool is bound but no program is
> loaded. This replaces the per-queue RQ cleanup that was done on pool
> enable and disable.

Let's wait for your fixes to end up in net-next, so we don't have to
investigate which of the clashiko issues are fixed there
-- 
pw-bot: defer
