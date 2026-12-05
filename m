Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796493051;
	b=SGiiW0TwGUpwH/Txvf4LiQg8EDFqBWjsV1R0CpgTh5mOvC55Z8Xn+gfTP7si2F/Stiqs
	 bJLaFgzh3F6tB3w7dBMQ4ihJEwJ9tN10BsFFTDjcoezs4Py+iJ4ojcI4IXVnm3vgSyZGt
	 mFP2F4tY/hFle888ErrXypBRR8zBsotkbjqHOUctVhGMeAP0LW93kmclw/ekyBV3qwexf
	 KWVZu2X3oqoRru6DNfCueUNbwsHlSJ39b1SS9djRIoOtpZ0AkOse1yu4f6sIgCFzrfH79
	 gToGzr31DnGNeh3JxXYHWoR8tJ7y0nWoFpdFIsrxDX7ZTfGmfy2ogl8g0k8M7FyFh9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493051;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=kylmOl14byM5MWBfcDtL92+gIFtHX/qfmW5YjGb3bJM=;
	b=eXBgGcwGXUD1f6d3fyNMiOnkwFDm8Y0TzffqfmNH1lO3XYQWuKq+mWI0bvluaD405x0M
	 0s/gMVm3yLVnyF5B18WsQz1o31VzMjImdG8BBqn9wWAshRqF43mKLkfpM+G8rcCC6OiJk
	 hKlwLmPUWl3jzLoG7g/gAeou1Y+Hrrd0n89K+v31jb4PCGs6L6Ww7aUJ31vRvKqDq7Xgm
	 7e6wB3+GTKfMXx3rqaYq1mvIEbbKOeN8SwhguRq3PnZkbYdF0l+BbJrOyGFcgAtHrRAi4
	 qWq/8xf7UckHlExE4Ob+qHfxGelfeZ2IqEDnJvgWGC5tG0FSGpL6I/bhBvYwDojKZSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtfi12sD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092C1606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtfi12sD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A89D1F0092B;
	Sat,  5 Dec 2026 17:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796493050;
	bh=kylmOl14byM5MWBfcDtL92+gIFtHX/qfmW5YjGb3bJM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dtfi12sD/UcdGB3l5BDqYfpzfBVVyxsKpFb4Tp4QHGSoWnM4p5DxJxludEsODJJQ4
	 b+u4lw/7xjR/TklrxSdGviPMVv/u9qIBGluSe9tWSoQT2QF5cbbwd97xkMIuahGp3G
	 +pAYEPzhdvwHUgHcJ0fz07fAefV9Tc/POUBSphO/D6pnciUBLmcAnZVSN0iFHc+Hzb
	 r0eQhYHE8fzPqrNpN3nKDdt4YMU8PaOUxofzFnR+klyNCy9facq2q/qpKEdW42e2J+
	 WLgHPDRE5XDuPw+TqeMjZ3SWJZ9YegJ9s5Bikis2mOU75MSSUj/qJ//XVC3iDpqzsi
	 v7DqwdzyAM81g==
From: David Hildenbrand <david@kernel.org>
To: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Nico Pache (Red Hat)" <nico.pache@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Yu Zhao <yuzhao@google.com>, 
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Usama Arif <usamaarif642@gmail.com>, 
 aarcange@redhat.com
In-Reply-To: <20261204-b4-ksm_fixv2-v4-1-c5053d804e00@linux.dev>
References: <20261204-b4-ksm_fixv2-v4-1-c5053d804e00@linux.dev>
Subject: Re: [PATCH v4] mm/ksm: prevent zero-page remapping during
 ksmd-triggered THP splits
Message-Id: <179649304313.16922.7821244475773235500.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:50:43 +0100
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

On Fri, 04 Dec 2026 19:57:24 -0700, Nico Pache (Red Hat) wrote:
> Since commit b1f202060afe ("mm: remap unused subpages to shared zeropage
> when splitting isolated thp"), splitting an anonymous THP remaps all
> zero-filled subpages to the shared zeropage via TTU_USE_SHARED_ZEROPAGE.
> This flag is set unconditionally for every anonymous folio split,
> including splits triggered by KSM.
> 
> When KSM is enabled with THP=always, this causes two regressions:
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: ksm-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/ksm: prevent zero-page remapping during ksmd-triggered THP splits
      https://git.kernel.org/mm/core/c/cc37f689

-- 
Cheers,

David

