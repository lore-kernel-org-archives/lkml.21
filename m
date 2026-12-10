Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902870;
	b=xlZiTY+lh7oL4dBukswW36udTsedLCAmlg37D3k1uI0ulKAcXqW/B9BmSr/6WmPSdxyG
	 1Kk8FwbLL1E/IFde3FoDiIac1GdPeYbVavAxKnHcBs0PyssWYVPS3niTGsK9cc5gtbxbr
	 cbRelFOOOT5UVVN89xSUEa4vFKH6u/bDBH4Mh8f2oiDB7H9GEkWjj5dzEa6EPsziRYFI3
	 gBSug1/hyFCqHR9d9PbZbd2s3c1Sc9Eq2hB74kGRGU1opTTVnT4GnPq6vRzgQ+r9MozlE
	 cgtsl2Fm9/xqzslCdmWkOlhw8mj4vE2nk6QKe1IxxRqC1IaHswBvA3PwjgSMKmw8bYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902870;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=/BwP4XuxhyTPf5m0wAzkdZAFWEdpqyWxyulxwqTePMs=;
	b=4Psvnv6rT6lEyhEqMp1xgufDC0Shr8fPS/PlBSf1GyxbdurVZ3/Si4T0yfzlkt0s6BZG
	 P+LyYXlHAlwVr3PMAORFlCaVwkaRHqgxcxqYN+n7ZWvs+6pkI91eH09hcRazl32+bOvkx
	 +Wu7fX8lzYVX0OBmL4qfd06cfkWlcxmsTqqDhRVt0CZKCMTF6/WCpV4AjDhevq+7ci2wc
	 0WXfdPwMf4VTgOFCLFv2MRWWpTy9uod0hqGIunJ0bNIoIGlCYcjs1NjBMeex2ltDNznDN
	 6WBJBmpEnaMD/h6562y0SKlRJgrZTE5XgqIrSy0OF7vZcNdt7EYOILpI5kAbcR6oOLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQc8xBVC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB71606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQc8xBVC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2CCC1F00A06;
	Thu, 10 Dec 2026 11:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902869;
	bh=/BwP4XuxhyTPf5m0wAzkdZAFWEdpqyWxyulxwqTePMs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lQc8xBVCGzmrv90eF/EmV5T6/55cq8VsyjGtH+f1ry3ip5uCDKm8qZzCKM/4yn7D9
	 atAeAViehcFMd6vfYGHKzt0c3JTMVG+rK47TV8faiU62NfDujRmAu0+M6n4XRnb6ql
	 qq4HLE9mNwHH8+0etbdSYFaCfbcVAL62988DTLW6ENN4uwic1jfkwoGwurQfJBMUKe
	 ag+L4t2yXE8D9X0zDH+kjuU4eiHDuKadHDWz7Qc2//ZrXhvcEOdBuNkdv3TaDGOqts
	 G6j9SCUJvNe81FZVqNYG5S8abuBcAOHSsAlq0qtj8CraETmbMASU4m12D2iinQF10R
	 XH96NcrpYTvBQ==
From: David Hildenbrand <david@kernel.org>
To: akpm@linux-foundation.org, david@kernel.org, hughd@google.com, 
 Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com, 
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, 
 azpijr@gmail.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
In-Reply-To: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
References: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
Subject: Re: [PATCH v3 0/4] various fixes for shmem
Message-Id: <179690286546.3251.8054669947982483342.b4-ty@b4>
Date: Thu, 10 Dec 2026 12:41:05 +0100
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

On Thu, 10 Dec 2026 09:36:33 +0800, Baolin Wang wrote:
> These are various fixes for shmem reported by sashiko, and most are hard
> to hit in practice, so there is no urgency. Please see the details in
> each patch. Thanks.
> 
> Did various shmem testing: swapin, swapout, swapin-error injection, and
> the mm selftests. No issues found.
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

[1/4] mm: shmem: exclude swapin-error markers from swap usage
      https://git.kernel.org/mm/core/c/97afa077
[2/4] mm: shmem: poison the full folio range on swapin error
      https://git.kernel.org/mm/core/c/1a933536
[3/4] mm: shmem: retry swapin when the swap slot disappears
      https://git.kernel.org/mm/core/c/4f219eae
[4/4] mm: shmem: avoid NULL pointer arithmetic for casefold flag
      https://git.kernel.org/mm/core/c/affd6d6d

-- 
Cheers,

David

