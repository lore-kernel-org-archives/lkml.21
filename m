Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295397;
	b=vp6+wbQMznAKk9QIuIJOBnD0LqEbZZ+ObEo78z7+sGvAAeoU55pvDuYuIDUFr6d0ZpQX
	 f7aAKa4s3ZX7FgxaByzNkPTJ6WmjR9REc6BV51tW3aNYlST7hWPgF2VMw4Cayn+HVSVRR
	 p5jR1piATY9jgrQbjDb52TNtIbHYnMSt8E77QhzyBdAI+UU4mFjX9nV7+eZCB2wrSYqW7
	 tPj2pZbBUmm3NTLL8CngtQ+au9+YSPRuznNrpkjllzf3QLgBAnOKl7a3lublRWEPt/HH3
	 tiDRyE2mQ72dvWfCRyePqbyOCwfk+T1+G2SWrRE74/FlDu2PC2grDc8boLVHWtV9Ttw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295397;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Wym+Q+ad2xuNB3vTFDWXDTBiKyRMJn43BdkLQ1MwahY=;
	b=OlAQkEIbQ1C4hJOQ0x7F8q7QkExE2fGU/sP1Q/kIyfwCRBBGX/RRkls1uwmlQIn3wZ2D
	 NfsD039rVggfSSt4zIu5qzCg2jJNxTM8hY0dwerTp51AKG5cCmMC/hzJoaqmPJHLA5ioh
	 mEY7D1wTQXt3S20H2I7pcayZy3wN0npYpBcewiB5N2/CrjYoeeTfR16sf+M+/czgXoh7H
	 Vw1w3fsEr8MhM7nBUDKXO9/f2w0Xcky3VJob+KUVHVA/oJ/FyQvG6s0R9dzkjxaKuKE/0
	 DTMfR3csj2FudT7ScDqr61KJW0ErNg723Ys5OBSuNKNn53xvGBMAUbn54rE5734sbzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMYZUCGs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A82606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMYZUCGs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 794F01F00899;
	Thu,  3 Dec 2026 10:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295396;
	bh=Wym+Q+ad2xuNB3vTFDWXDTBiKyRMJn43BdkLQ1MwahY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QMYZUCGsJiinLgrsGcUiWRFREBC5Tnumx0bEnb35tspjaSzeQnWvHLfVklJuaD+HO
	 /mO9dVv/2fQ677oQ/u563hPGwZlTrXjfNsSGZbrn3Cw62Av1OAGaqieV1qOE0tc82v
	 fpIISXjGkQiU+ndPZNCT90+tTypgrqTa0LZbM08KSJE6Hhfo8oGpXrGaf73o2LqgPJ
	 nJdNMabUIkJq1xHTQYqJX6sF/K34Xd17Y5HzUSvWAhTr17mCM6dSS8fNqtFUr5E+OE
	 iGk1BhlSEsaXr2ktF/iiURKqycgHo+OGSQHCd7KaY74x0JVUk5mxR6pfTbvkvhlHkB
	 6w+pI3MT2u4fQ==
From: David Hildenbrand <david@kernel.org>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Yifan Feng <evanfengff@gmail.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202001843.71256-1-evanfengff@gmail.com>
References: <20261202001843.71256-1-evanfengff@gmail.com>
Subject: Re: [PATCH v2] tmpfs: escape the space in the mpol mount option
Message-Id: <179629539418.5195.107896185020069228.b4-ty@b4>
Date: Thu, 03 Dec 2026 11:56:34 +0100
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

On Tue, 01 Dec 2026 16:18:43 -0800, Yifan Feng wrote:
> The policy names "weighted interleave" and "prefer (many)" contain a
> space, and shmem_show_mpol() prints the name as it is.  Readers of
> /proc/mounts take the space as the end of the options field, so
> mount(8) reads back mpol=prefer and an unrelated remount replaces the
> policy:
> 
>   # mount -t tmpfs -o 'mpol=prefer (many):0-1' none /mnt
>   # grep /mnt /proc/mounts
>   none /mnt tmpfs rw,relatime,inode64,mpol=prefer (many):0-1 0 0
>   # mount -o remount,size=128M /mnt
>   # grep /mnt /proc/mounts
>   none /mnt tmpfs rw,relatime,size=131072k,inode64,mpol=local 0 0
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

[1/1] tmpfs: escape the space in the mpol mount option
      https://git.kernel.org/mm/core/c/a17c1034

-- 
Cheers,

David

