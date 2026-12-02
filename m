Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200882;
	b=0qSHv/ijnExRsPYmBZg/qVmeG2PPGlOAhXnhgfPEEDSoXRw2880MqUuR/x9Ms7VxYIGv
	 XJkTB4LNDlWkNnGb9D1w2EhtP9+qF8Q/6fAoN1P/t+UbT3WrKw1J1tafmu2JALB/UKSVd
	 ETEV5X1IZanMGEItojk3ySr/u7UGr9bgwaUqQmclUnB2XiAkk5w4nfzcezcaTsRiSfg/u
	 VYV1714noJBM5Bc1eJy1DikHmCrFLZhatw5VPn6OELwF849KBEk2ZbnmEe12zCRH/JZdK
	 V5hRl3149tRuEETcx9XJLMe2lw+NM5zhu4m7hXms2qqmpzkUPahei5iBR9The3F/6Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200882;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=LE1MoOqD1bPBOB1PsiSMzkE5uV0FwBOCp5uwH58wo0M=;
	b=Sn5XDY4gUPdVBmguyAQspS4+csNma/QaKrJTchNP/2htt5DYM4DUFNHNe8DU0ItMWLB0
	 Ly9OIBR5AVZl3iODO6KIGELCiFj+H0i4dkahgBQjkV8yFHPNkT1qXhDFkV3tLAYoL4SOL
	 UsWCA8qJKuNSWnbGTKPfgOsTv1FzCoesYw0pcj6DtQeS10mIS5++89Y1hhiJ6jS586SXA
	 9vkeWkL2uiKlknUQ4wYSsizsrHPsV+OImlcc1qAqC0zkFHfs9gkLt9a7Q1FsKSMBoUUM4
	 5GMaP1E7rNRvTmRlp0WcZDm4ts/n7BKOlKenWuRGXMF2RyodYrbHkMSBR/4UlMsuM+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=mtGETMzX;
	arc=none smtp.remote-ip=91.218.175.127
Received: from mta0.migadu.com (out-127.mta0.migadu.com [91.218.175.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F5C606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96F5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=mtGETMzX
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4fb/Zi4t+S1MdG9+KhhHXFdicWsV7vR7qJyoKTsCIiM=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796200878; v=1; x=1796805678;
 b=mtGETMzXhHQxeKEShy9MbTGj3cRc+fGrlHHNCcqw91gJhn815bUlhxqVkCrBRvxx5o6GXpal
 X9frYgac+1wMAKtUmGx+UvA5nl9S76bgKrVtVihXJCiSbttKVzyGu2LSyXXlZTO5WDk8q/wacfO
 q6+u5GbJ9fmE4CDdxtlyNUa4TFuDURS/48L0Py24uKqms3CsM85MrmJrNWHBCoWSSAfkIsk+gz7
 KrdZFvNyfh3RgVIwBSOfzxVhn5ptmI5A21SdzgIsmnX8H/EI8f1pcznHKwCq/4oTt934FMW9vwS
 GDaiSfiFn3fs/qgxraRyP4CW0+x0nvwwLF1bVk5SMb+aw==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f6238328a1a38812;
	Wed, 02 Dec 2026 08:41:18 +0000
X-Mizu-Trace-ID: f6238328a1a38812
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 16:41:14 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 11/25] docs/zh_TW: process: sync
 development-process.rst with the English original
Message-ID: <aw_ZqoCPhC1by2-l@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-12-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-12-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:02PM +0800, Chen-Yu Yeh wrote:
> The translation carried no "update to commit" marker.
> commit 2b7703e15a55 ("docs: use toctree :caption: and move
> introduction") moved the introductory paragraph above the table of
> contents, but the zh_TW file now has that paragraph twice: once above
> the toctree, as in the English text, and a second, older copy left below
> it in simplified-style characters (軟件, 裏, 瞭解).  A comparison
> against the current English text brings it in line with the full current
> original:
> 
> - drop the stale copy of the introduction below the toctree
> - retranslate the introduction and the title with zh_TW terminology
>   (內核→核心, 文檔→文件, 社區→社群, 編程→程式設計), and rephrase "in a
>   way which is accessible to" instead of the literal "可以訪問"
> - wrap the :Original: line and the introduction to keep them within
>   80 columns, as in 8.Conclusion.rst
> 
> update to commit 2b7703e15a55 ("docs: use toctree :caption: and move
> introduction")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../zh_TW/process/development-process.rst            | 12 +++++++-----
>  1 file changed, 7 insertions(+), 5 deletions(-)
