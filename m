Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061999;
	b=xTvsaLDsATe07OPJzS/X3NQCWnhRAeECOrvCH0MBe0rJvafnSC7nUGrUC/PFHoXaTOhY
	 v/5Gvz9htmNTW9pyoEQoyawjf8fzMnc7NK7/vADcKRG8PAB9eLu4wgUxpGX86zT9ON1nm
	 TveHv+qhdR/5+NUXEC3onTabQDH2wlbG21XLEk7nKhEAGbNaL1IRIMHHstxa6jvFFsrkc
	 xtST2PN04j9k0e/5OAafTcYPyvBGIX5Cg4R5+LPKWGLq+qgaT8bggWP3Gu9mCN98iRaP5
	 DBywuCSHleHluqLTdF8/x+xJDYSFJr8Qpebj5G6HgzOE/0fKlkCkHUebg2YD2aayZEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061999;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Te07aVz/nNc7AmzJD98b/Pp+wszo2FoFewPTDdFpKiE=;
	b=oqKazwfwDVe0UNeEWIo/7L0NZq2rhntRsuWCys9aCBRkR5VHA8AN/Fx9S6qCwOvkqWF+
	 jBcSlqoBi14toRvZDImM+bd+NujxMsKMuOwlGj+PKYA1T81qgNj5AGBgsQDBqxo7tl8c4
	 1+jREGAOBVmMPMQCBIjNrmsx+xAS2B+pRq7qexUMBSBo9KI7/rqNyTdQUUTUMrCZAxxgt
	 FJpTxdB7MKNIG/aGTtMqzZJnrlqCKBDcZqbXSyGsBvx1nokpdFaR/X0QyChMdOO1YXgxV
	 C5eMusyQFwIR3pit64ka7S+2JFlO3Oz0IgpF8nFiAWd2RfijkIHe0kBD4RJlfWij/YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9KvQDYH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93717606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9KvQDYH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0521F01562;
	Sat, 12 Dec 2026 07:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797061999;
	bh=Te07aVz/nNc7AmzJD98b/Pp+wszo2FoFewPTDdFpKiE=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=e9KvQDYHooRt2prWX47jjcy5xnbD+5xH4XtwtKO+VGbyUGK5JTnKbtkZRYnROf47M
	 S2WMfpdxybm/tjgCa2cTgA/HcbziCZW0MXUJtJQHUDGwXmb5iLPLDwEaVU+ax/kSmW
	 nbD3pUeQyeUEcL6iySnYxTDMrlrvUP0Iu41VeMPt8zS/cr1Is7IV1KoADms3ULeZNg
	 Ke2yMdSQMjZ8sB/YKN71AMuLO9P6U4t/LOvqC7BF3Ucx2lpomWRK2U+674e3DjQSbA
	 QLqr+IpeM/4da1Iw3O05uBgqCwexk0Gt4cxIBZWJKmZHWtMcQyQeWdtJ7RziWHGykE
	 Ey7BFH0ye+NAQ==
Message-ID: <06b21108-6ece-4573-bb2a-8f1a59b6df86@kernel.org>
Date: Sat, 12 Dec 2026 15:53:15 +0800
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
Cc: chao@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, niuzhiguo84@gmail.com, ke.wang@unisoc.com
Subject: Re: [PATCH v2 3/3] f2fs: simplify f2fs_invalidate_folio()
To: Zhiguo Niu <zhiguo.niu@unisoc.com>, jaegeuk@kernel.org
References: <20261211025157.2630393-1-zhiguo.niu@unisoc.com>
 <20261211025157.2630393-3-zhiguo.niu@unisoc.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261211025157.2630393-3-zhiguo.niu@unisoc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:51, Zhiguo Niu wrote:
> f2fs_invalidate_folio() used to be shared by the data, meta, node and
> compress-cache address spaces. The inode number check at the entry
> distinguished data inodes from meta/node inodes, and the
> partial-invalidation guard before folio_cancel_dirty()/ffs_detach_free()
> kept those address spaces from dropping their folio state when only
> parts of a folio were invalidated.
> 
> The meta and node page caches have since been replaced by internal
> block caches, and the compress cache stopped using this callback when
> it switched to the cache implementation. f2fs_dblock_aops is now the
> only caller of the callback. Its folios always belong to regular data
> inodes, so the inode number check is always true, and a partial
> invalidation always returns from the subpage-state branch before
> reaching the tail of the function.
> 
> Drop both stale checks. No behavior changes for the current callers.
> 
> Signed-off-by: Zhiguo Niu <zhiguo.niu@unisoc.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
