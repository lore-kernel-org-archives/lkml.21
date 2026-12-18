Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587446;
	b=pjINXwl1uGJ8zhkd6hHUe4bILtwZl3w3HlppLZzaZXi+ojF+ZYDdpf1J+6qIq/72xRmQ
	 rT6bu252fe0PS6h87ym+sZm5iJQzOGtTd65uAFgS19knFB2J2wDPeMd4arMeqEQPUFlK3
	 cVWwVz4kw+aOGxxDCmzDr5AwqpEqABx/K0Rc/QHOMlP2DfanbS4ll7OH4mZAni00agJr2
	 Gf6FVh2D1lBlts/DGQfuUairqtKZVIhdhFwK2werxixIWDPLJGvaq2X1GE0LduP9QJFlY
	 m/cN+BzOZKePKYd3D61E0bKCSV/q+rMuyTTX+mWWnwgkyTc1d9ew8L2FYsU/3K22dSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587446;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=wSy/nuzDBKsyx55MgoiWWmMMReBaTSFklXJsphnAaBs=;
	b=Gbpkv0gmFcxp2LPteYzMVpFaD/Uw5IlQaZlNXfDfEDVPfw19cM0rE4j/V4ly02SGL+P0
	 pw4zqhmayCdXRkTeed9SXR3JKIWAXV9FqnWabGuLd6bAweQ+n2OjAyVSC9Q4UQqatfVXK
	 A53W+ufDTv73KNBitLPMFubb0hXigabOPZGKuEGwMVJpANWSC0UqyR5KJeROxe8AbZXZQ
	 LIqNcCsUXThZ63rUGpdg4e02zx3bDu/DPeGqyKZOKeN8HfitCaF0QEqJxr4itk7jQxPkf
	 wagnEfgQqi1nbFRgsZcdJjtAwtJHTmJMmmMFRmpY/C52hWk6LMS995prp4XuAp6UV6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b="T5B/ZoE8";
	arc=none smtp.remote-ip=91.218.175.9
Received: from mta0.migadu.com (out-9.mta0.migadu.com [91.218.175.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F27606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F27606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=T5B/ZoE8
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Jf4ULwSXnaOglWU69HrYTypBpPLhZORzOQ5MaXSc5mE=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797587442; v=1; x=1798192242;
 b=T5B/ZoE8IsXn1rxUuVPJnYm66kfB2rJ/PBm1EAbqokhCgupTg5oz5lx8PFBTUtJQJrnm/HF6
 XCugzy5CyR/ro9k/6ahVymEVtXU0DY3yTleSAkfjbpTem+zlfBOArnNwrHfxslFecaEjFX6UZoZ
 4it3Djn/TkhiVlU14/9m0UsL60Lx4ZtJR0EarP6tpfLY3LDXbUiLeNpSdCuhAoxjjMCSnBhpHSM
 qU/0y4EkB11pnOocu9t3jlM3k/9n8vn8SSfz7Yov8VCbiDFIinKpwCTjRWVcmT33fioHniQUgpo
 y7WRazJkFTlC9TUFvAhoI4LPxP8bDbxXeeTuqkYhlQfTw==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5e394684d5cc0335;
	Fri, 18 Dec 2026 09:50:42 +0000
X-Mizu-Trace-ID: 5e394684d5cc0335
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 17:50:36 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Wu Ming Yi <1018245506@qq.com>
Cc: linux-doc@vger.kernel.org, Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs/zh_CN: add real-time core-api translation
Message-ID: <ayUB7F-dQZSdnJ2x@wyuan.org>
References: <tencent_6A0C3F5F1675105A0D451A7C4A3F6A964108@qq.com>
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
In-Reply-To: <tencent_6A0C3F5F1675105A0D451A7C4A3F6A964108@qq.com>

On Fri, Dec 18, 2026 at 03:50:29PM +0800, Wu Ming Yi wrote:
> Translate the following Documentation/core-api/real-time/ documents
> into Simplified Chinese:
> 
>   - index.rst
>   - theory.rst
>   - differences.rst
> 
> Also add the real-time/index entry to the zh_CN core-api toctree.
> The toctree only references the translated documents for now.
> 
> Update the translation through commit 13d48be7a072 ("docs: real-time:
> mention the hrtimer sleeper HARD path").
> 
> The translation was drafted with the assistance of Claude Code
> (model: deepseek-v4.1) and revised with the submitter; it was
> verified with make htmldocs.

The current encouraged practice is to put the disclosure under
three-dashes, but I've seen the similar cases for a while not only here,
but also in other lists. Is there any subsystem that asks to put LLM
disclosure in the formal changelog, or any existing prompts inside
kernel stimulating these behaviour, I wonder.

> Signed-off-by: Wu Ming Yi <1018245506@qq.com>
> ---
>  .../translations/zh_CN/core-api/index.rst     |   1 +
>  .../zh_CN/core-api/real-time/differences.rst  | 277 ++++++++++++++++++
>  .../zh_CN/core-api/real-time/index.rst        |  23 ++
>  .../zh_CN/core-api/real-time/theory.rst       | 129 ++++++++
>  4 files changed, 430 insertions(+)
>  create mode 100644 Documentation/translations/zh_CN/core-api/real-time/differences.rst
>  create mode 100644 Documentation/translations/zh_CN/core-api/real-time/index.rst
>  create mode 100644 Documentation/translations/zh_CN/core-api/real-time/theory.rst

The common practice is to do one file per patch. Will this break
checktransupdate.py script? I dunno.

> diff --git a/Documentation/translations/zh_CN/core-api/index.rst b/Documentation/translations/zh_CN/core-api/index.rst
> index 453a02cd1..aaf8301d1 100644
> --- a/Documentation/translations/zh_CN/core-api/index.rst
> +++ b/Documentation/translations/zh_CN/core-api/index.rst
> @@ -30,6 +30,7 @@
>     workqueue
>     watch_queue
>     symbol-namespaces
> +   real-time/index
>  
>  数据结构和低级实用程序
>  ======================
> diff --git a/Documentation/translations/zh_CN/core-api/real-time/differences.rst b/Documentation/translations/zh_CN/core-api/real-time/differences.rst
> new file mode 100644
> index 000000000..95be06cc0
> --- /dev/null
> +++ b/Documentation/translations/zh_CN/core-api/real-time/differences.rst
> @@ -0,0 +1,277 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +.. include:: ../../disclaimer-zh_CN.rst
> +
> +:Original: Documentation/core-api/real-time/differences.rst
> +
> +:翻译:
> +
> +  武明义 Wu Ming Yi <1018245506@qq.com>

The requirement of  "翻译" has been removed, see commit 644fa4ac4115
(docs/zh_CN: remove Translator field in header template, 2026-11-30),
but hasn't been upstreamed yet.

https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git/commit/?h=docs-next&id=644fa4ac41156cd9724363974bd96f8040dbdd67

For the actual content, seems good to me, while every line break feels
quite early.

Thanks.

> +
> +========================
> +实时内核与普通内核的差异
> +========================
> +
> +:作者: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

[...]


