Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200447;
	b=f1KTHy8hkyBhKEJzvALE17IZEdUAsqJdQJqZxR10LI6Ed1tyGqLdZwOKKnSZqL6yHHtE
	 i30rRqMKS9z90KlhExFowHxUnOMqQBMkFATZEgxr287eZlnNIICE7j6qdJam724UHfah+
	 VTjWH5CPWtb+5RxGHExChttSrB5rHEwxpxRUreyhMQXN6iNpudjsla9SZz6Crjd5SUOtm
	 Nq1M/fcB7E2MwpkyiT5nafIHPIJrMSTqEKT7CzOBElrN8CsZH9rYA8oMB01dB7UWm0N7f
	 FasJWJjWkiw4Cw6G8SMN1WXyVMw/6Sf4qMZvKRM/FHxdEyPtbuc4TI3BTtw2EHo6jZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200447;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vlhkaC/IpSVxzffUykw5oLhQFdA+0YXMgyAg27/iMDk=;
	b=0KQ/9rk48XiimgvlQUl88omG+kSF7fjxKo3HF72vsUY4wgTQ1xaQqkvtNHbq5ZEVozcb
	 1Iu3eAcynhJWs4dqrxH0sGQMXzw8g/pyzQc07O7rnX1+xgWhGa45x6VS9eEzGvw43MVEY
	 iVkx2HZgTrLg3S3cAYj/hnrRfOG/KV8JY5YKzBCzU+jtQHDULqGEVU8EIKIpzdxJ9lAYM
	 4VhaUQFoy9lfsCuYsPkgKYcpK6Z+3IKMvgTKqHoMmEfsbnQN1psaWI5pd2Sub0KvWiX7p
	 3aki2SVw9/qjULOrdeNW175KLze3abbwC1CQ1hRAazSMNJBFi+CKSB4eSvNZ+RG6Jdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=LOYazMng;
	arc=none smtp.remote-ip=91.218.175.211
Received: from mta0.migadu.com (out-211.mta0.migadu.com [91.218.175.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A18606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=LOYazMng
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sNuv7uOKiKHUAm73SflExIXbmmtwhzrKZz7lvHHv/EY=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796200445; v=1; x=1796805245;
 b=LOYazMngGmF9TdoGfbiyVJkMRiwIsuTtN1d9ld6UTr0UG9zYfzQ+GGwpwxPIC7TEztHMJDZh
 Z2QnMGfRrC5wu38NKcdSltoDmWMDS6gbZgGdsWK+xcKhJGEwENsN4cEAuYQ9uk6bc7WlQVQI1RH
 ib5gsRAV/rwqnv3kR53xjYrcaLVtHgfmPeNImcWZjy786DjVwchzAHHzr3SNNpbnJALghJG1dxz
 UEGDoRuJ+hUMTZJQecRY3un1URcdzXKM0b1w3jY8No68ouQl/DIIealaAZMTSf2nzx1v0R7CB5a
 IUsh4q/PAi+WQtx5Idj/aPJkMPyIKTyXCAjVJ2pnAjlkA==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e8683548d11aee63;
	Wed, 02 Dec 2026 08:34:05 +0000
X-Mizu-Trace-ID: e8683548d11aee63
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 16:34:00 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 07/25] docs/zh_TW: process: sync 8.Conclusion.rst with
 the English original
Message-ID: <aw_X-Jq9s5TAzoXH@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-8-chenyou910331@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123110217.170025-8-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:01:58PM +0800, Chen-Yu Yeh wrote:
> The translation carried no "update to commit" marker.  Its first
> paragraph still followed the wording from before
> commit 9db370de2780 ("docs: process: remove outdated
> submitting-drivers.rst"): it called howto.rst "an important starting
> point" and described submitting-patches.rst as "something which all
> kernel developers should read", while the English text now simply says
> to start with howto.rst and also read submitting-patches.rst.  A
> section-by-section comparison against the current English text brings it
> in line with the full current original:
> 
> - retranslate the opening paragraph to match the current wording, and
>   write TeX as in the original
> - retranslate the sentence on why the kernel has progressed as quickly
>   and as well as it has, which had been rendered as "as fast as before"
> - wrap the :Original: line, the cross-references and the LDD3 entry to
>   keep them within 80 columns, as in 7.AdvancedTopics.rst and
>   5.Posting.rst
> 
> update to commit 9db370de2780 ("docs: process: remove outdated
> submitting-drivers.rst")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Looks good.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../zh_TW/process/8.Conclusion.rst            | 25 ++++++++++---------
>  1 file changed, 13 insertions(+), 12 deletions(-)
