Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820793;
	b=Rrt+Xy5PrJ6CswqzSKZcHWzYFdxGpKdU/2pmtT4A+5bMBdM2t6lduIrUGL1Aqy0OfgJY
	 +KR7c74ca6rmlppw348gZenVZftqY93VBIecANXkZFOj2H+93qgGjLrM1/1HVjb19cgQ1
	 YYv23yj3aALCBroeZz64oyK07+0pCMouvvtZJ+QV7a+CJY1OYuPZ60KjQIVXpsfKy2HbO
	 MIwN3db7FoP1fJu2jh5B6k7gdkIr4Z3JWsXQN8CR0wuG3mkE1iHVXCeRaHO4ob63BTjHt
	 GoHgMA5ZNf2Rnt61qesNKWRYFz56ObVNcnSOr+sVAgqPHH18YF4IrrJlVL9JoDCvpzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820793;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=T3BEPg1ZaGAyP3Z7CD0Y0fuVhjlbQ0cl6/QaA/E+Uzs=;
	b=Szk6ZTs0mYxRQWEVQvqAljsOBRSWsEUM/IIP+z5RrTeiSaVaC3KGvIwl4HDbSWSsYDwx
	 +xahB/RcekuFfcULau02NWFU1jwvM+/S4mntIWfC0bhzMPJJs8wcEneufeZeAplYZJbAu
	 MGoaq7Wax9EMeiCkXB+jCQ1aGwFjL9to5tT7vsgQB1v9mP1E0fTklxIWQbPHPBCsHR54e
	 puScglfJalyK+EReTXJxaUbLLrBjTEEjlOMpTYLnBGL7rlKwYMnliFufHx4VcQknLJckV
	 Zpt5dd0vwJI+xa068ZqVT+MRTme7swG6kL+5zbm6onkd8khlIW5Qs14KUUxmrysqQhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WGPP+MUr;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D3C606A687
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D3C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WGPP+MUr
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796820787; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=T3BEPg1ZaGAyP3Z7CD0Y0fuVhjlbQ0cl6/QaA/E+Uzs=;
	b=WGPP+MUrEf4jc2Q75S9rIxv69ifoTcUwVO19FwZidnXf8eyiTenHSk61tEKDn79R8jl/FdWa7NFkqi1gL4yS0QCam3ma4we8wBd+vJnuTow9px6scvGaYU3m834iky0JEBAtS73hUN+z+20aXVMm2jgoNmADEURSxpC2TjbvBRs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R341e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtfe3u_1796820786;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGtfe3u_1796820786 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 20:53:06 +0800
Message-ID: <e0c02e35-7e43-4848-8c0b-70486ab74c05@linux.alibaba.com>
Date: Wed, 9 Dec 2026 20:53:06 +0800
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
Subject: Re: [PATCH v6 00/12] Sashiko inspired OCFS2 fixes
To: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>, Heming Zhao <heming.zhao@suse.com>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <cover.1796639284.git.siddh.raman.pant@oracle.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <cover.1796639284.git.siddh.raman.pant@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,
Minor comments on patch 04/06/11, see separate replies for each.
Others look fine and I've given my Reviewed-by.

Thanks,
Joseph

On 12/7/26 6:28 PM, Siddh Raman Pant wrote:
> Initially had posted the last commit (== v1), but Sashiko review loop
> led to a rabbit hole with AI fun.
> 
> Thanks,
> Siddh
> 
> Siddh Raman Pant (12):
>   ocfs2: reject local xattrs with both an empty name and an empty value
>   ocfs2: reject xattr names that overlap the header or entries
>   ocfs2: reject xattr bucket entries that overlap the header
>   ocfs2: check the layout of cached xattr blocks
>   ocfs2: check the space used by xattr values and value roots
>   ocfs2: validate the extent list in external xattr value roots
>   ocfs2: reject invalid short external xattr values
>   ocfs2: reject misaligned xattr name offsets
>   ocfs2: reject overlapping entries in xattr blocks
>   ocfs2: copy all xattr names and values when converting a block
>   ocfs2: exclude holes from the xattr bucket's name/value length
>   ocfs2: use the bucket accessor when restoring xattr search
> 
>  fs/ocfs2/xattr.c | 255 ++++++++++++++++++++++++++++++++++++-----------
>  1 file changed, 195 insertions(+), 60 deletions(-)
> 

