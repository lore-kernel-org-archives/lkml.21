Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297105;
	b=H4aTWHr5JfBMPEnXbwc+/Ou2CUc6Otc9ebJBr6avssaYfk5+oH4wXRk9QkY+T0eAlxgm
	 eqV3N2jM5dQJFWDyGoOdEULhM+MlBU6N/HBT74ch3MGSKxDilJ3kkz7Q+6ry2UdDH2p99
	 wjxgXyaRrkNSv/pFBsdhspDu2eAByKmtc4YCtcHpZ0v2JwdJ+farDgEurDo614psAVM08
	 wGGpb2h4XETlfyr/qShDiwnunGaLmxW3lCl4JfqowIvVXrgaGZJupiTmsPNpwppx11DfQ
	 xGkg9KE2czmWCkXNvvLYRQaj1jFSTJViiZW3TtQTjonBLQn7ZfnPQ6HNdvpy8Suk5WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297105;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gjRJJJx18cGrTLqIQgysKa1iOiw6V8rV6Ij7VQudaFs=;
	b=cIAuvJo1YZ7iQOTvfwdP1GQBTUiRaCl84kk5slTzLEFmoV5aYoh6EvqwBnTbMikzOX3t
	 WgCMt6B08pGU19Pi+8auJW5yFmJYZnyOTUcp0zXos/NO1y7PbWBogaCE9T94bRQNzr6q1
	 5+oHJMqzmHElKHJKEvRdZ7tcDrqfqFdQEOG6hXvL93aqD+ky4GS9HqVVSw7nXIm0PwSor
	 +HDbhHvJA9bHqH0dY7JzihYNeqWxQQEZfJlkBBI69TCh5NVCYxKvBs9ny14/xB4p1TowV
	 WbLz1CQk5b7QwbXw+N192emzP8k2D5G65vafINq4pCAD9jAye5b/1B4THgYkJW1hTHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=p+3IlJ4b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A201606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=p+3IlJ4b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE9511F00936;
	Tue, 15 Dec 2026 01:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797297105;
	bh=gjRJJJx18cGrTLqIQgysKa1iOiw6V8rV6Ij7VQudaFs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=p+3IlJ4bpjdR0DLTQZakLU0SdL9a/JZrmocqN8qr5ZBmCNJIx/DcjPclyL3RNnzRy
	 G9vt8NY2mydJCt3pHr1KSrPEpG+3A6JMdb4Jjy5Snh9pMe1MfdHv/K6ygPRLiEWcp8
	 03RGME5i3THmTd3CjhtLRskRHodODksN3d6E2z0U=
Date: Mon, 14 Dec 2026 17:11:44 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: lite luna <NicoleBarnes6102@outlook.com>
Cc: "david@kernel.org" <david@kernel.org>, "liam@infradead.org"
 <liam@infradead.org>, "vbabka@kernel.org" <vbabka@kernel.org>,
 "rppt@kernel.org" <rppt@kernel.org>, "mhocko@suse.com" <mhocko@suse.com>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] mm/cma_debug: use debugfs_create_u32() for
 order_per_bit
Message-Id: <20261214171144.686c6938217ebacb28706c4d@linux-foundation.org>
In-Reply-To: <DM5PR20MB2134364ACAA973A2A7A1899ED2502@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB2134364ACAA973A2A7A1899ED2502@DM5PR20MB2134.namprd20.prod.outlook.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 14:46:10 +0000 lite luna <NicoleBarnes6102@outlook.com> wrote:

> From: luna lite <nicolebarnes6102@outlook.com>
> 
> cma_debugfs_add_one() registers the order_per_bit debugfs file with
> cma_debugfs_fops and passes &cma->order_per_bit as private data.
> cma_debugfs_get() casts that pointer to unsigned long * and reads an
> unsigned long, while struct cma defines order_per_bit as unsigned int.
> 
> On 64-bit architectures, reading order_per_bit performs an 8-byte load
> from a 4-byte field and reads 4 bytes past order_per_bit into the
> adjacent spinlock_t lock. Userspace sees corrupted non-zero values that
> change after lock acquisitions on that CMA area.
> 
> Use debugfs_create_u32() for order_per_bit so debugfs performs a 32-bit
> read and keeps the same decimal output format.
> 
> Fixes: 28b24c1fc8c2 ("mm: cma: debugfs interface")

yup, thanks, thats-a-bug.

> Signed-off-by: luna lite <nicolebarnes6102@outlook.com>

Please can we have a real name here and in the From:?  It isn't hard to
figure out what name will be ;)

