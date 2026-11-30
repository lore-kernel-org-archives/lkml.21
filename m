Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041274;
	b=kQc9JgJS9SMK9eFi9A9cXKK8aJfQr+lNptznao2KlyzlLPhqPiyNfR3TzcdvYyxgny9P
	 jlgmpzXiOEhRA6aJguM8H14v5Mxco+wsPafH8u/6ztB+nkhEo6AQJeyHYKVaCrcos0ZuH
	 6KB46w0WC8anokV52t1Cswln2mSG0lH4jHePjpGmlxVAo+25a8ypQB/F3TBC1CMsDRl62
	 8HR97p9qKqlW0gavJu0lZWfrbjcxAgmkzGXbqTLrpdj2vudhQMN4iOGidQZ6EUhDK4F5P
	 RvVpV9KzazJVuH1OCsQspeR710nfWAG2NJ3ZkeFGtT6tCz0T4DK0+xwRBxaAGVtdFRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041274;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=0EwkAEJsAlZBWLIeXhZPSjTx+gML6H7O8b/WElmM710=;
	b=IIbZpc7ZGjCNeBHqGvqFsdkFaq3uVoz9CV6fpLLlt6GvY+VtOyWGCXHow+YmgkR/8Ipg
	 jfjfp1INtQINimvwM8TjZFkoLCb9arRlal9IhdFpaE19Aet8ZzHFFdakpxlzlRhpwwEFi
	 dI1v9AxDOl0mOf442FGx7ZgOYgWchQzHlD09tnG8H4+aULAF9I6ymc43yMmX7wJQ0kHe7
	 E8i15I0u1sj3O6flCV4B1saOWjEYkqypB1uBPA8yYWVIa0O+fmgKy2h+vPeKQVfPYc8iz
	 ZZN2j808ua4AhSuLe30g9DRdP5w0q6qPMvzI0PiZ5rm5wm9ZzU0kBjXmweY8eZ8wD7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bADwKhDE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E222606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bADwKhDE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E382D1F008A0;
	Mon, 30 Nov 2026 12:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041273;
	bh=0EwkAEJsAlZBWLIeXhZPSjTx+gML6H7O8b/WElmM710=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=bADwKhDElU7D5zmtOUY7uej3gxDrXqiYXgkC8fTHCCuSHoGtUwMmgZN9fu6EytLzy
	 0Vrew9YVhbY53tGPQfOKxVXlgBZMnrh43Zw9KVIQyuXq7vTsZ4o+PN2qHPTPDJMjj4
	 ZT0vFscJSvRIJ7nYsmMhV1Hm+V2dofxGBxb1tubLG0+Y/7QuSaotv96jf3kFaWdREu
	 WbLs2goNEkYS+HGg1sElIJh9a+9Bi9KOrYzQfIW4fe6IwJSCUel5Uaeok6dQGhMEwr
	 4Ci4jTVxI3KYtWJYohuzo0ml9LgjLt89QXOnAlJDP1I58eUfiOY1/IfWieAFwyScs6
	 T1n2o1FRyTELQ==
From: David Hildenbrand <david@kernel.org>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Yifan Feng <evanfengff@gmail.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Greg Thelen <gthelen@google.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261127230015.30733-1-evanfengff@gmail.com>
References: <20261127230015.30733-1-evanfengff@gmail.com>
Subject: Re: [PATCH] tmpfs: reset the memory policy on remount with
 mpol=default
Message-Id: <179604127062.6633.5931355318618012725.b4-ty@b4>
Date: Mon, 30 Nov 2026 13:21:10 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Fri, 27 Nov 2026 15:00:15 -0800, Yifan Feng wrote:
> mpol_parse_str() returns a NULL policy for "default", and
> shmem_reconfigure() takes a NULL ctx->mpol to mean that no mpol option
> was given.  So a remount with mpol=default succeeds but keeps the old
> policy:
> 
>   # mount -t tmpfs -o mpol=bind:1 none /mnt
>   # mount -o remount,mpol=default /mnt
>   # grep /mnt /proc/mounts
>   none /mnt tmpfs rw,relatime,mpol=bind:1 0 0
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: shmem-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] tmpfs: reset the memory policy on remount with mpol=default
      https://git.kernel.org/mm/core/c/cbd42552

-- 
Cheers,

David

