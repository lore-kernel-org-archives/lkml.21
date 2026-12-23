Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007309;
	b=BpWgNm7jz4lhXjkisw7Z8uGo7udPVhNG3eYNTo/tgHE4iVdu7lAFA8lu1D6s75BJ9QVW
	 yDZ17qCmwButDawEH8dpbNTwp0TKot4D0QXU5pI3oBFmr1ruYkqu7iAlCVLsTyg8md3+X
	 PxHdIf5qNS4yGe7UkdFbeIJr2fUtcuerxtpMJvWz9cAG5ziKReZItrviaxgY/NoUCegzv
	 vwp3cLQ3Dsd/uI0sSBik09T7ogmzEIg5bI2vrKM7ZmuVlY6LJVk6Q9imJXsBpCR7bPF1s
	 +57xgcFMYO4hgt/sh3API6h5hCNP7m8XQfBE6sUY6/P/1LVtpzEOqs6cD1kflvBV6mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007309;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cQyLOPeE0LHtAa6ZspGa67aKRoRvsOKK4qGS8BiFn6U=;
	b=g8Ak9lCw1AZ+8+S4lMbO2Kb8YRs8AhLRBZH8CfQGweHysUYH0Lerhf204Z9NklQPL7T3
	 c/WH6MNg6aMntv1AIE+U+6T7PvQCkFOhCy9X4vgt+O9QY3M9TfUOM9oL/H255tF3D89f+
	 5k0RMGzXAbI9B63lt+i9ravB5h7WWKpx22ZySLfT9kJ6hApGkROB35YgX8mwyeGe/7yWv
	 OsOqgaLoOT7+FzHMbBzVqxzbeRpwt9Wy6RUJLsSPG+kwu0slHwgJ2zT7kJPt1udmTZCYY
	 rFcU0/RpTqUoKLoBOpop3ib7RHG8ee+kkvtEXupnsUF96MP4cYLpPQdeCaguSwl4UXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Un1BfGZc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CFD606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Un1BfGZc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C425E1F000D9;
	Wed, 23 Dec 2026 06:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007309;
	bh=cQyLOPeE0LHtAa6ZspGa67aKRoRvsOKK4qGS8BiFn6U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Un1BfGZcNTwRbFqet/jUxHKiLsKqJbextJaro7Dimvrjmqvx/VXY78nOB03PqqtbV
	 Cs93AAiKZHXw+Mqz3jFAJTgCpNgGv4wi4AJvA7YUYhKdKGbBOCePI7V4SdpOBtr6Yb
	 VQZTdaXmzsEez7XFp/2uyqBEe+e/takgIzEvVczcFT7+S6BBkJYCDrCXs7TCGcFHio
	 H+EdQ5Z5RjqTzBZZ5lcQti3CL5SMj/q06BZe1Qn34PWo2beUoajYXk2mr1mtR0r5YO
	 k0lGHNW4Cpfo9q27RtItY7lQkwB++TFRfbX4rrftyuv7HQ/7zEsXqN+ZO/F+TNI/Qb
	 vLe1JQ3jgwx5Q==
Message-ID: <ac466baf-460e-4292-ac33-1965a9b58aa6@kernel.org>
Date: Wed, 23 Dec 2026 07:28:23 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/shmem: avoid false sharing in struct shmem_sb_info
To: Wangyang Guo <wangyang.guo@intel.com>, Hugh Dickins <hughd@google.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, tim.c.chen@linux.intel.com,
 tianyou.li@intel.com, pan.deng@intel.com
References: <20261222062535.39013-1-wangyang.guo@intel.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261222062535.39013-1-wangyang.guo@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 07:25, Wangyang Guo wrote:
> Under concurrent tmpfs metadata workloads, struct shmem_sb_info suffers
> heavy false sharing across its first two cachelines:
> 
> - Read-only limits (max_blocks, max_inodes) share the first cacheline
>   with used_blocks and free_ispace. Every inode create/unlink updates
>   free_ispace under stat_lock, bouncing the line away from readers in
>   shmem_inode_acct_blocks() and shmem_statfs(), and contending with
>   used_blocks.lock during percpu_counter_sum() and batch flushes.
> - Read-only mount options (notably huge and noswap) share the second
>   cacheline with stat_lock and next_ino, causing heavy HITM stalls in
>   shmem_huge_global_enabled().
> 
> Place the read-mostly fields, used_blocks, and the stat_lock fields on
> separate cachelines. Although used_blocks keeps per-CPU deltas
> out-of-line, its inline lock and counters pointer are still hot on
> statfs and batch flushes. Move the rarely accessed qlimits into the tail
> of the stat_lock cacheline to keep struct shmem_sb_info within 256 bytes.
> 
> On a Granite Rapids system running 64-client dbench on tmpfs (mount and
> clients pinned to one 64-core socket, 5 iterations), throughput improves
> by 15.5%, with no single-thread regression.
> 
> Reproduce:
> 
>   numactl -N 0 -m 0 mount -t tmpfs -o size=4G tmpfs /mnt
>   taskset -c 0-63 dbench -t 20 -c client.txt -D /mnt 64

Hi,

note that anything non-urgent will be ignored during the holiday season:

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David
