Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144631;
	b=OpgXBvBHrrf75AiPwpMFij2mUQ4BWhnQPiIrRjKaUvJInn6ywvZ9r2u5tB4+E4PHoj7Z
	 ToV6WMueHL28fIH+anxO3hO/t2AZc8k8xgpoxL+BCoWUauDYROkHSVovw1CgfdlQVNs2H
	 aWn7d+lNGIGo/bBOG6weK+CxxAR5z4Wxx5NQ2FluL4b8nJoz0KQMqhlGBvCAb9DtqukM4
	 PU5IPLVcl17SIYdgOf5hTh7zN8gzF2z2YZmhkUJRhRNlRXhP7pPGKeB0D2MWZ20iQxf/2
	 7vK6IGWlj6rZsJmfrbSd9SFNUBPHvwG2d/kkWYPeeNhmUDR723IllyuZksuBVby5RvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144631;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=9PMrNpyjCG7VxGKKOSUKVtwb0v1kyZz2ixMmUUTtGaY=;
	b=ywBd0rt9zjACWP4YIWCYvNai0ru9telIdivqn6mtzQ/HZcDqGhHiPW75yrXLUwmt5axq
	 hsyVtTaS55kiivR6IY96MXvJ+2dDrexcmZNr8EsOZTLruyCkfAIfyu0XT4c9p/CvvcAp9
	 SMhurhxL/5eH/fuH/OCqewgP8MN8fz/6MTmjAWvGiub6YNic4jxciL3ZBB/JngIQPaCyx
	 cP+wcNbvFyG5I9quKsYZDlFz9aH0MaQVvAXlKyQEXY/1iRlU8cOPLy8yxLYiVLblQnGR9
	 hxURuZR4ukXh/FSL4SCQrmnqZHkqkiqHtbpEWB7WddhoSQV0U7rmmoVhmTre7olCO5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=ZgjorOZk;
	arc=none smtp.remote-ip=95.215.58.70
Received: from mta1.migadu.com (out-70.mta1.migadu.com [95.215.58.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B214A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B214A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=ZgjorOZk
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5uAR8VH4BCNhKVAy0tD2JgMRT9LXFdBp5dQaLrlXXiQ=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796144628; v=1; x=1796749428;
 b=ZgjorOZk816wJ6Yv1mj6XLvUuq+mA3BIW8ffLcpHuKwLm6IDWxA0FhcswQ9isZVQ7KNnMV02
 Wrtr2h3nsYZzWXvAyVllUYxxKHSRtm4joJJZ3lY0ldez9pPGmK9ZRLaYhft5I+oJT7G7B+r0orN
 CQiEbGJAlwpZbAJOh1pe0X7RnJ+qc3M4+p52fnMTaoOz7noceith90AWhwrjA/fiMrt+RYKRM1o
 6ai2rYOX9Pk+BRtjE2OzoRsU1mb+T2jEOcK0nM78ORB1+M7elcltBRY4qXxiMSLfeWFna2UiiTm
 akcc/gMAtVbzVkadE4rTKXt9cInyWC5Yt/2wOpO4lDmcQ==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b8381b0e68d78d4e;
	Tue, 01 Dec 2026 17:03:48 +0000
X-Mizu-Trace-ID: b8381b0e68d78d4e
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 01:03:44 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 03/25] docs/zh_TW: process: sync 4.Coding.rst with the
 English original
Message-ID: <aw798Eia3sUkdSqK@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-4-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-4-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:01:54PM +0800, Chen-Yu Yeh wrote:
> The translation carried no "update to commit" marker and was still the
> converted zh_CN text.  A section-by-section comparison against the
> current English text shows it never picked up several changes and
> mistranslated a number of sentences.  Bring it in line with the full
> current original:
> 
> - add the missing paragraph on EditorConfig
> - add the missing "There are, of course, some catches." sentence in
>   the internal API section
> - replace the Coccinelle :ref: that pointed a URL at the coccinelle.rst
>   label with the plain project URL, as in the original
> - fix the sparse and LWN URLs, and the coding-style.rst reference that
>   displayed a zh_CN path
> - keep Linus's quote verbatim in its literal block and add the
>   translation after it
> - retranslate sentences whose meaning had drifted (the always-zero
>   argument, driver abstraction layers, multiple evaluation of macro
>   arguments, the inline function temptation, Devicescape being offered
>   for inclusion, failure recovery paths, fault injection percentages,
>   distributors, compiler warnings that should not appear, documentation
>   being the exception, rare deadlocks)
> - spell Devicescape and Coccinelle correctly, and fix the *why*
>   emphasis that was not rendered
> - replace mainland terms with Taiwanese usage (內核, 代碼, 內存, 線程,
>   函數, 接口, 文檔, 信息, ...) and the 爲/着/啓 conversion artifacts
> 
> update to commit 5adb3698bbe8 ("coccinelle: update Coccinelle website URL")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Looks good.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

One minor issue or nitpick below.

> ---
>  .../translations/zh_TW/process/4.Coding.rst   | 416 +++++++++---------
>  1 file changed, 217 insertions(+), 199 deletions(-)

[...]

> -代碼風格
> -********
> +程式碼風格
> +**********
>  
> -內核長期以來都有其標準的代碼風格，如
> -:ref:`Documentation/translations/zh_CN/process/coding-style.rst <tw_codingstyle>`
> -中所述。在多數時候，該文檔中描述的準則至多被認爲是建議性的。因此，內核中存在
> -大量不符合代碼風格準則的代碼。這種代碼的存在會給內核開發人員帶來兩方面的危害。
> +核心長期以來都有其標準的程式碼風格，如
> +:ref:`Documentation/translations/zh_TW/process/coding-style.rst <tw_codingstyle>` 中所述。在其中
> +大部分時間裡，該文件中描述的準則至多被認為是建議性的。因此，核心中存在大量不
> +符合程式碼風格準則的程式碼。這種程式碼的存在會給核心開發人員帶來兩方面的危害。

The line width here is a bit prominent compared to the entire file. Do
you mind if I fold the lines like this:

核心長期以來都有其標準的程式碼風格，如
:ref:`Documentation/translations/zh_TW/process/coding-style.rst <tw_codingstyle>`
中所述。在其中大部分時間裡，該文件中描述的準則至多被認為是建議性的。因此，
核心中存在大量不符合程式碼風格準則的程式碼。這種程式碼的存在會給核心開發人員
帶來兩方面的危害。

Tested locally that this will not affect html rendering.

If this is the very few problem in the entire series, then there's no
need to reissue and reroll it.

Thanks.
