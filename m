Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009585;
	b=R/KdlATNF3IJv99ESK7dDb+UcxtXS86HvewiJjIO93lyxIS4jOPVHFUBQ8pMFsFhYqhw
	 1xUEHNomEM3U91rAApXzo/83lYtDV47gBq8RXHUyhkA+ZAijj385hujDUlcOjbu3QnSI7
	 k2/OEu/Spcyzs9/+UtFTam3paDrecgyf/Se4D2PkrVP5frueEHfNtHkMPNla/lyAA9xq/
	 xk8dTf1YrheMn+ESN0GZvINjoQ6Dqq845/l+uVlhzeYd7Z6oyKCjJUAzuwLgTG9I2nUHi
	 JF6/PpJ4Qsmz7btqq5ruVlKjGMgX+ABpkpZhp6lqRpL2TAFLEBviv2xML2XxhmplJTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009585;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=wlm+gPVSGMliJaOZtzA9TOrCWeuPjL3ZSLphLcL4/xY=;
	b=KgfaSTCA3sCcadCWIQU39EjWmi88KzPBNgCR5N37XLKLIBtSDrgrf2K6TnUCLuyHYxlU
	 ZBHiFniYDbOWSRlU4LLY5IAKoS3+deFiLMb0n92/UsbbqrAm1p5p5pzyPhgFcKV4eiEwO
	 z7BcEWC4RQbTEJy5bFcyjuEyDStv37mWJ2mBLch7AnvU1fbVwbdJKQ/lExbIbMgKCE4io
	 /c7iI85KGvqzHpLw/Oa5zwaMbmT7nDQhQeQRm8moyc4aznhaJAIJHa9nU5UW9pOEpnu8a
	 pXWjP03fMuINNkvYz/E7bVwxirPdtiOwXtOXrOQOt0CdVxDSIUo27G3Z+V0YW1RiQ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I484c8Gx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62602606A31A;
	Fri, 11 Dec 2026 17:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I484c8Gx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C09DC1F01562;
	Fri, 11 Dec 2026 17:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009584;
	bh=wlm+gPVSGMliJaOZtzA9TOrCWeuPjL3ZSLphLcL4/xY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=I484c8GxS2reZoMAIXLQgbnYeu1toJFhs0EofddsjNBBNIM9mkiLwsWZi5bUM6d/L
	 2wSMi7CC9eqYUowAxK+jaGO7JAo9HMpWzCYyOAoMng8qT1aPPRGUvcVyZ+xY5Vuj1e
	 Um/Ri0XvSc0HO7ca4MN9ZsKM566VlvHhTaHqy6Eh576w8d4UPC7ELoaDtPBJbdrDCM
	 m7lFkgyhkFXkoi1Fkmcnv/JCkDth5c3KxgbAuDtIjDRKJVBpX6HBvpFt3Yk2IJrpMM
	 epVz8kFs1ja10iB1qKMXJF6K7OCd/Q+E4MkyZdxO5MjHh2ccmymkkzjuPWwkMofB8P
	 nFWcG7eYnRzhQ==
From: David Hildenbrand <david@kernel.org>
To: david@kernel.org, hughd@google.com, ziy@nvidia.com, 
 Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: liam@infradead.org, nico.pache@linux.dev, ryan.roberts@arm.com, 
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev, 
 usama.arif@linux.dev, kas@kernel.org, ljs@kernel.org, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <786656ca9f7d56905c1fd5c959c511fe27394d8e.1796980847.git.baolin.wang@linux.alibaba.com>
References: <786656ca9f7d56905c1fd5c959c511fe27394d8e.1796980847.git.baolin.wang@linux.alibaba.com>
Subject: Re: [PATCH v2] mm: shmem: don't expose 'deny' and 'force' via the
 kernel command line
Message-Id: <179700958044.2955.8014845645226816767.b4-ty@b4>
Date: Fri, 11 Dec 2026 18:19:40 +0100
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

On Fri, 11 Dec 2026 17:24:07 +0800, Baolin Wang wrote:
> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
> options are testing-only configurations and shouldn't be exposed via the
> shmem kernel command line.
> 
> Additionally, these boot-time settings were already broken: 'deny' was
> reset to 'never' by shmem_init(), while 'force' normally failed validation
> because huge_shmem_orders_inherit had not yet been initialized.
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

[1/1] mm: shmem: don't expose 'deny' and 'force' via the kernel command line
      https://git.kernel.org/mm/core/c/f3fa1ec1

-- 
Cheers,

David

