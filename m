Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296694;
	b=RnLXVr22RMmK/AnhYe4IRDpUuZcPYJQoxFKEd0uHX1LIyDlzS9CYmO0hhGKyTl+CF+2y
	 AgL3GI1ParcxLKtLnddT+zeWmVJr8ajhgH050LK+9IZnVcY/ESRuL/fXUGePSnwfSAMk5
	 qSAVm5s9O/h2Luti7bAzWIYTzVGE7kqC9vTwbmhmz5/SrKjc7D1AJ70KU2VGiJr842AuY
	 ZtjB97TKco8msHUnP42akKdM6pjg2treBdchCxwN25zCvUig7kKjHXnSluxV33TO8U9e2
	 Gs9ri33t9TJKNIRG6dKW4gwIRwwiyefJwhoqgvhJhhun/luRMEpcEvrtGekhxFrQNcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296694;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Q7IJxrMAFoZ/Bft9Y0xE/RYPXUqdVIi0qggPb8EybQg=;
	b=qJngF/Y1m1+l13kTWhml8l5hGaT9IR++lHGUIjfkb0AxwS06DOa0jI1FE5OXG3+Qqz04
	 c778FI2Ok94TdJ5FnQTNRbYRLC71ydN/Ff0Z6iIMAbTSRn1m/S+FX8mjPkO/RDcMbuukn
	 Ddvq4ekZ7rFyw743prgK98pzFpnQ9YijWyZACS52pyXxITzNW8XArWFwghWtgNiU4nKwq
	 XB1VFTM0r1h+aAsdf3vzLWOfz1H/OHj4WjhR37zI5hc9zibdLzgfywl8ZirekWEm5gy/R
	 Z7zZjAOrMfgfIhvYsJK+PS0Nl/1I4ERCFlO84fk7ju5nBQd3EMxvta1xUMov/+o8sAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=hqRJ8IZn;
	arc=none smtp.remote-ip=95.215.58.200
Received: from mta1.migadu.com (out-200.mta1.migadu.com [95.215.58.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDD3606A6A4
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFDD3606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=hqRJ8IZn
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Jgx/t1LRAHWa8lewox9pOcA4GAQ/76zIy10CpcwdMCI=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796296691; v=1; x=1796901491;
 b=hqRJ8IZnZOoKRkagIkSfCBiMQJteLV8Mo2WKae32U9zByyl6xAX599Ds85e/xpzuw9WCXii2
 RCuqSwI8sU+YJqcJzhFTqCCjsfTa4C76K1Hhp6zbUI6+IInyD1wTqbd52qHIpUDxdrmztfS682P
 FV6l8KCZ46qZ2/kFM58CNZSClMeRUZNfk8AAgYhstIwNxyiWutr4J2XIuH3KRlQmHlPlN5E3TJK
 tEifV3pAQqZCZJi6b2iZ46NA3GTBB/kGdkjsXboEuebYh9pG5jfEfINntEwDXCZHBfyrLa0oAJD
 MTZNJ/nmwOhAAScQHHBh0LW/s7k8IlToU2OT3edxhovnA==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5941e03ac46d3df6;
	Thu, 03 Dec 2026 11:18:11 +0000
X-Mizu-Trace-ID: 5941e03ac46d3df6
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 19:18:05 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 24/25] docs/zh_TW: process: sync submit-checklist.rst
 with the English original
Message-ID: <axFP7Uox4xtVr1jo@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-25-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-25-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:15PM +0800, Chen-Yu Yeh wrote:
> The translation carries no "update to commit" marker.  It was converted
> from zh_CN and, apart from a few later spot fixes (CONFIG_SLUB_DEBUG,
> the abi.rst reference), still follows the flat 24-item list from before
> 2021.  Bring it in line with the current English text:
> 
> - regroup the items into the "Review your code", "Review Kconfig
>   changes", "Provide documentation", "Check your code with tools",
>   "Build your code" and "Test your code" sections, following
>   commit 5969fbf30274 ("docs: submit-checklist: structure by category")
>   and commit 47c67ec1e8ef ("docs: submit-checklist: use subheadings")
> - fold the ppc64 item into the cross-compile item and replace it with
>   the word size and endianness note from commit 2783096fb1dd ("docs:
>   submit-checklist: Expand on build tests against different word sizes")
> - test against the latest linux-next tag instead of the -mm patchset,
>   turn the checkstack note block into a sentence, and drop the htmldocs
>   sentence from the kernel-doc item, as in commit 5969fbf30274 ("docs:
>   submit-checklist: structure by category")
> - use KCFLAGS instead of EXTRA-CFLAGS, following
>   commit 163ba35ff371 ("doc: use KCFLAGS instead of EXTRA_CFLAGS to pass
>   flags from command line")
> - drop the sparse.rst pointer that the original does not have
> 
> Also fix the opening paragraph, which said the checklist is provided
> in submitting-patches.rst rather than going beyond it, link
> submitting-patches.rst and coding-style.rst through their zh_TW labels
> and kernel-doc through the label used by the original, and retranslate
> the text with Taiwanese terminology (內核→核心, 補丁→修補程式,
> 代碼→程式碼, 內存→記憶體, 構建→建置, 接口→介面, 菜單→選單, 默認→預設,
> 堆棧→堆疊, 字節→位元組, 體系結構→架構, ...).
> 
> update to commit 5a63f0369bda ("docs/.../submit-checklist: Use
> Documentation/admin-guide/abi.rst for cross-ref of README")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Thanks,

Reviewed-by: Weijie Yuan <wy@wyuan.org>

> ---
>  .../zh_TW/process/submit-checklist.rst        | 159 ++++++++++--------
>  1 file changed, 91 insertions(+), 68 deletions(-)
