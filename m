Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298158;
	b=MQfhkF4yrAVC1fU/7kpuXmcUDLb7w9LSUbpYeUlisnQhRO2kyua7xU3KXum2G5+Zinb8
	 1I36pnJv/emtorS/8JCtW0AmxRiKlpvriujSzvOrFa0hz6/ofFRJP8dmRBFxOIOJD9RZv
	 d7R6RwcLwR3wbnN7bru4et50bTHCbwRA8Iee/g3JtVxQWoOBaSV+fu7kpbNrV1EmKoRrj
	 paMSY5dETyQbmA6Hew5QMNCdWL4fr8WcXfYYHGFn5+NaoTCATqpWwsQAodQgz+VT2LE1B
	 FJiU9OLC/V3YTJzWSA5jE4bzkxyvY3pRYbKedEblU80mv4nxMIbgroeYh7XwM9HP6vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298158;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=7Nlhy6n5/uizHHuxXJbecCTtU+S3JaiZALRv/nXuvio=;
	b=ohqq31f4pbEWrIAKhTybkuFoJfPIy3haMSon6goyuz5BVoeUlAgxgQ15BFpQWE34JUMz
	 VjVewGGE5AIOEVRj8RAaCytUM+6LoZAXwehQDEPjM6My8rgcqvfVd0HtcfqRKLUMMfxue
	 26YllMLcxACKHYuPYCxqGJs1MobyLl36k36ptUzwhwWU/VsAcaghubNLHPJnmJKRHsv/Y
	 ndxrKpPk2KgsQ6Al9TyIY62WQRZFcvPvnjCg4K5yw1R8bou7SmLkXe7RYtpqFHmvpih+G
	 7xsi/7lsQFlw7d/FQh1FDyJgLV5Bfo89S3gVFVv2VFib+/phTmSWjCENfi0tBUnNwqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=N10gM9st;
	arc=none smtp.remote-ip=91.218.175.181
Received: from mta0.migadu.com (out-181.mta0.migadu.com [91.218.175.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E2B606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E2B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=N10gM9st
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PNbhIvR2jIfaGK/vCN7RANQFYR19u1ctbeQMoXu+kTg=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796298155; v=1; x=1796902955;
 b=N10gM9stD5flBC5qel1wMH3kKiy/Vb1vIrsm1qERz6vKh8z8gC4RklbPYjPXQOP8Enj0PMFq
 G76KNCJRB8GaXNWjxeRT5iLU6IUC5eNttu+XzOODspaXMTInC2/4D6nVuRNf5eRgT7OzdHUFX86
 58YPWeR5/cACmCSwHMPgMfCqdBX5wf9NkxRbAEhg5mcaX90fHUx1/nZLQR0WnA6wiQ86Ib5AjM0
 G3T9Kag5/QajTi+Zr/79tHQT6J6YV3SdkaodRjAy6EvhqDvEBRv1KYSS3YhKTVPf46DmSEf6L5r
 MnwaDOAZPG6ZNIVpSDAFxSNbRRGknUZkq+wJKhN53OOGw==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b8f4b5007671a7f2;
	Thu, 03 Dec 2026 11:42:35 +0000
X-Mizu-Trace-ID: b8f4b5007671a7f2
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 19:42:28 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 25/25] docs/zh_TW: process: sync
 submitting-patches.rst with the English original
Message-ID: <axFVpB8DjHO-ppyD@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-26-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-26-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:16PM +0800, Chen-Yu Yeh wrote:
> The translation is marked "update to commit 48c3876a6a6f ("docs:
> submitting-patches: Clarify that "reviewer" is a person")", but several
> parts of it still follow text that the English original changed well
> before that commit.  Compare it again against the current English text
> and bring it in line:
> 
> - add the "Closes:" tag paragraphs and drop the old sentence that used
>   "Link:" for bug reports; say that "Reported-by:" should be followed by
>   "Closes:", or by "Link:" for a partial fix
> - copy the list(s) as well as the maintainers, pass patch paths to
>   get_maintainer.pl, send to linux-kernel@vger.kernel.org by default
>   rather than "pick at least one list", and note that very few patches
>   go through Linus directly
> - add the paragraphs on CC-ing earlier commenters on new versions and
>   on email-clients.rst, and wait "a few weeks (typically 2-3)" instead
>   of "about a week"
> - use "a known identity" instead of "your real name" for sign-offs
> - turn the Developer's Certificate of Origin and the Reviewer's
>   statement of oversight into literal blocks instead of subsections,
>   following commit 83f71fbc66fb ("docs: submitting-patches: Fix section
>   structure around DCO"); keep the English text verbatim and give the
>   Chinese translation as a separate, reference-only literal block
> - use "they" for the signer, following commit fdd100ee60a0 ("docs:
>   process: use gender-neutral pronouns")
> - restore the ``subsystem``, ``summary phrase``, ``patch series``,
>   ``patch changelogs`` and ``from`` literals and the English Subject:
>   example, and say that version tags "might" be included rather than
>   "must"
> - add the diffstat "-p 1 -w 70" condition, the base tree reasons
>   (number of maintainer trees, the T: entry, CI) and the paragraph on
>   using an official base commit
> - turn the "Fixes:" note back into a plain paragraph, keep the checker
>   level list attached to its paragraph as in the original, and fix the
>   "In-Reply_To" typo
> 
> Also fix mistranslations: "Quantify" was rendered as "quality" and
> "heuristics" as "exploratory work"; "Co-developed-by:" had the order of
> the "Signed-off-by:" reversed; a single change to many files was
> described as one change split into many patches.  Replace mainland terms
> in the file (設備→裝置, 源碼→原始程式碼, 當前→目前, 客戶端→用戶端,
> 交互式→互動式, 教程→教學, 後綴→字尾, 重定向→重新導向, 哈希→雜湊值, ...)
> and use 修補程式 for "patch" in new and rewritten text.
> 
> update to commit fdd100ee60a0 ("docs: process: use gender-neutral
> pronouns")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
> ---
>  .../zh_TW/process/submitting-patches.rst      | 346 +++++++++++-------
>  1 file changed, 212 insertions(+), 134 deletions(-)
> 
> diff --git a/Documentation/translations/zh_TW/process/submitting-patches.rst b/Documentation/translations/zh_TW/process/submitting-patches.rst
> index 514903daae25..8f53324cc562 100644
> --- a/Documentation/translations/zh_TW/process/submitting-patches.rst
> +++ b/Documentation/translations/zh_TW/process/submitting-patches.rst
> @@ -16,7 +16,7 @@
>  本文件以較為簡潔的行文給出了大量建議。關於核心開發流程如何進行的詳細資訊，
>  參見： Documentation/translations/zh_TW/process/development-process.rst 。
>  Documentation/translations/zh_TW/process/submit-checklist.rst 給出了一系列
> -提交補丁之前要檢查的事項。設備樹相關的補丁，請參閱
> +提交補丁之前要檢查的事項。裝置樹相關的補丁，請參閱
>  Documentation/devicetree/bindings/submitting-patches.rst 。
>  
>  本文件假設您正在使用 ``git`` 準備你的補丁。如果您不熟悉 ``git`` ，最好學習
> @@ -25,26 +25,26 @@ Documentation/devicetree/bindings/submitting-patches.rst 。
>  部分子系統和維護人員的樹有一些關於其工作流程和要求的額外資訊，請參閱
>  Documentation/process/maintainer-handbooks.rst 。

Ah, you update "maintainer-handbooks.rst" in the subsequent 13-patch
series. So I can update here later.

[...]

> -Reported-by: 給那些發現錯誤並報告錯誤的人致謝，它希望激勵他們在將來再次幫助
> -我們。注意，Reported-by標籤是僅有的三個可以在未經被指名者明確許可的情況下
> -使用的標籤之一（詳見下面的“標記他人需要許可”）。此標籤是為Bug設計的；請不要
> -將其用於感謝功能請求。
> +Reported-by 標籤給那些發現錯誤並報告錯誤的人致謝，並希望激勵他們在將來再次
> +幫助我們。此標籤是為錯誤設計的；請不要將其用於感謝功能請求。除非該報告無法在
> +網上查閱，否則此標籤後面應接著一個指向該報告的 Closes: 標籤。如果修補程式只
> +修復了所報告問題的一部分，可以用 Link: 標籤取代 Closes:。注意，Reported-by
> +標籤是僅有的三個可以在未經被指名者明確許可的情況下使用的標籤之一（詳見下面的
> +「標記他人需要許可」）。

The original one here is rendered as a clickable link, while there
don't.

This issue also appears in the other "Suggested-by" section of this
article.

>  Tested-by: 標籤表示補丁已由指定的人（在某些環境中）成功測試。這個標籤通知
>  維護人員已經執行了一些測試，為將來的補丁提供了一種定位測試人員的方法，並彰
>  顯測試人員的功勞。
>  
> -Reviewed-by：根據審閱者的監督聲明，表明該補丁已被審閱並被認為是可接受的：
> +而 Reviewed-by: 則表示，根據 Reviewer's Statement，該修補程式已被審閱並被
> +認為是可接受的::
>  
> +	Reviewer's statement of oversight
>  

OK, this series ends. Overall, I am very satisfied with the quality of
the writing, although there are a few areas where I left some notes that
it could be improved, or I'm nitpicking.

Anyway, although we always strive for perfection, I don't think these
issues will prevent this series from reaching 7.4-final.

Chen-Yu, do you have time this week to resolve these minor issues?
Since the merge window is approaching, I can also resolve these issues
and of course note my last-minute changes in the changelog to take the
blame.

Thanks.
