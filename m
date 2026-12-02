Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201913;
	b=FKIOVIRIS/csaK8M9ZWACHNu4jN2TvL5MiXNSz/FscM/FSnYpW3OTJT0OJ6foeaIVRyw
	 m7HNzq9OzMtmsYG+gCleI38R88gxzM/7aJ+CpT9LWACcxSI8MZAksav7WF+r5WWTnto/N
	 c5xsNCFDkJ03gxvz/eAo7luu0d5yiWazV9NqXizdDxCemypp0UdZFlcAqeBHUzC5CAGRv
	 IhzeSfqmAes1qWi3W7CriDmOMeQXRC3bdUGs2LjxrSUgDHRuWe500KyKeKfKSFwpkLJ2n
	 awl8sB8HllZcNNjxW3wqdwJ4NOkjpDrQQ0zubPJJOEWj9/I2wvlzqFl5Fhou7P7hyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201913;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=QU9RcjmTodmXPofLOFVFrJXnVAVTihrJmRCqq8aEHO0=;
	b=Qu1K977HQvSOQRBJuEf3tBz+24Z4Iz/D7vdnoX9C2i/lVS7Uv6EgPs84gQeXN0ipqaxT
	 GlCXGn3i8ZEr9S0UIMQ5V7v3y+A449YQjO3W501N045bCbsAKqB2ddu+f4rut+HD6pPZB
	 DyVVypz5GC4gDCWd12NnKEW1lHKojlcY4swz002dvOQlGNRUrqJgO2LTAlHwnvbu/XcE1
	 1N6b5GpDFEiyRjtNrThaz7qNuR8iFy+x+aDtBi7/AQc5BFDmAtg80lpHJJrHDA0ntzEUj
	 ASY9ivM2GS+lsNE8rp+RLQ6nQDXreHP2kEEAzboj37oSxONrVwaxnL9NazoATCahgjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=fgoqL4LE;
	arc=none smtp.remote-ip=95.215.58.137
Received: from mta1.migadu.com (out-137.mta1.migadu.com [95.215.58.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76819606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76819606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=fgoqL4LE
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9bgtRJwN+1eBTZ9u9/c3vaTET+a0Ksw6H3sGJGMd8ho=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796201910; v=1; x=1796806710;
 b=fgoqL4LEdPQYwlYTKmLCZ5mvEURFfd1/zXQsSI9CAAszp/BFGLwDWCSoXzNFMuzn7fLuad1Y
 hzX6Gzuyk2OhBQ593wwSC8vGmQ/fpfJ+V7BcJNJ/pY/3tMA2vRzUSY0EgHJ+jKI1uzT2sOnmkR2
 8hdDauuG+3XJDXgVyJGWbUYkLfbMMbuxuAekOjkRNZ7yefN+RhmpJpmrnRl4odSo6VJr2vM7Ib6
 uKkCD8gnGQUBKkE164Gs6FyD5VWcCHuXUPcweRq0LQ9egGkPVBx9aGsVJ3/5ZlC9MXuD2X6xhHP
 9A+xKnyX2NDOUxCoJfKspdU7msFBDwyXimYHbiN1zb5CQ==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 73671f61460adb54;
	Wed, 02 Dec 2026 08:58:30 +0000
X-Mizu-Trace-ID: 73671f61460adb54
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 16:58:26 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 13/25] docs/zh_TW: process: sync
 kernel-driver-statement.rst with the English original
Message-ID: <aw_dsoKz51m-Es5_@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-14-chenyou910331@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261123110217.170025-14-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:04PM +0800, Chen-Yu Yeh wrote:
> The translation carries no "update to commit" marker.  A comparison
> against the current English text shows the content is complete: the
> signer list matches all 177 names, including Aaro Koskinen from
> commit b13267ba579d ("documentation: add my name to kernel driver
> statement"), and the process_statement_driver label from
> commit edba5eecfd6e ("doc:it_IT: add some process/* translations") is
> referenced. The prose, however, was converted from zh_CN and still reads
> in mainland terminology:
> 
> - localize terminology (內核→核心, 模塊→模組, 驅動程序→驅動程式,
>   用戶→使用者, 社區→社群, 代碼→程式碼, 支持→支援, 靈活性→彈性,
>   封閉源→閉源, 爲→為)
> - render "adopt a policy of supporting their customers" as a policy
>   rather than "taking measures", and make "We speak only for
>   ourselves" read naturally
> - wrap the :Original: line to stay within 80 columns
> 
> update to commit edba5eecfd6e ("doc:it_IT: add some process/*
> translations")

I originally thought my eyes were playing tricks on me: "doc:it_IT".
;-)

> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Nice, thanks.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

> ---
>  .../zh_TW/process/kernel-driver-statement.rst | 24 ++++++++++---------
>  1 file changed, 13 insertions(+), 11 deletions(-)
