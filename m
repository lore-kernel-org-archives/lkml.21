Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296538;
	b=mcYGe1uShQK4YOqhcDRUevrBbltgPyOMO9W0VjMSNgLOgOq8BQhsue3nQHzSdjhWi36Z
	 1c72havYyo050yNlNq9SQd0viG8ZwxVTtsYxZe9coRuq+RLk6s3zT4Mc10YLjxB+Oz3yD
	 i9zpxsmt3EUInc8uTcDZCdm88j4gQoQRJnR67/K9Ohl31DMJQsuIRWvdk2I60qLQP7WMg
	 +8m7iGWeVs5BcCzyGkDWQTnm5eo0ukkGREIYG0VL/o3rwYAiqtdoWwJEDGAO65P1cKndz
	 Fp1C5JHRZsQGhlxuHD5qtx2EsrzRyvq57eRM9dn9NcIkJiSMsJXAzmxm1Iw+Vv1H8mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296538;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=oDnWh3W61Siou10z2tcWEn70ZS/oJt3taFg34edoVrI=;
	b=NQCeGMOMMoy2slBPW5MpjcJXiDC21nqzewJISZG3UdVQYU7heJa39eDqHOKzipr24mvZ
	 j+QX9VkE0rvP8MIEkxaitZi39a0bA5qB49wLzGjx0g6AH0GrSzLC5Z3tJjkEaVuvkj+46
	 rST1fbfCuzqsoIxWjMHhQeC34X3zRqhWYW9lXBbBbnyQshtYQCthCnXttgPWS8Tt8/7ke
	 H06R1o+1sUEuG68uLKwoUNoskW7WwcdLVy1rcTs2HxKm5xeWJ6PfjabvcseWNHOhjgS2f
	 3eRgovysZ6hQar6HJdaFknCEjWqLpKua4bMFW7N132PQpJesYwU8eeXUnw5l05iR2FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Y9xeBehT;
	arc=none smtp.remote-ip=95.215.58.140
Received: from mta1.migadu.com (out-140.mta1.migadu.com [95.215.58.140])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08AA606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A08AA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Y9xeBehT
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TNew4/Us07lOJGNh6xqRxA89Y9Vd3lq/fj41d2T24w0=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796296535; v=1; x=1796901335;
 b=Y9xeBehTaUWKr7Ah0OvASaAYE10/c3IuqWHHdHOqsudDG57ByXKiiKnCIf142xBdJK9ozwOt
 xOKHvtLReFx9BYgCDSL5euyZF5dg8syHO/8rwtDKb6rVxr2LVl6LPOxqp9ExT7jotVu99yFIz3m
 pWa3UKpPxDbxOafip9nXq00bO+XZ4YSj1DfHLi0sTuk6YWE/8bEX3Qsy5iLyWvzBJfUjl5bG7V+
 z5NaFfkHP6Qhxl5FJYKDeMWusnd8Aqs3wUOe9GTBtXNhHYIfvrQv6INQ4qYbN/M8VAFHmWlWeEc
 /gZCVmaK+4F8PytHq8JfpTTQxGbddxYFG6R8C2g2mQZ0w==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8182f31e68484c84;
	Thu, 03 Dec 2026 11:15:30 +0000
X-Mizu-Trace-ID: 8182f31e68484c84
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 19:15:26 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 23/25] docs/zh_TW: process: sync
 stable-api-nonsense.rst with the English original
Message-ID: <axFPTku5AAZCBkEm@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-24-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-24-chenyou910331@gmail.com>

Sorry my email service had some issues yesterday.

On Mon, Nov 23, 2026 at 07:02:14PM +0800, Chen-Yu Yeh wrote:
> The translation carries no "update to commit" marker, and a comparison
> against the current English text shows it still follows the original
> 2016 version:
> 
> - drop the "<insert link to leech comment from Andrew and Linus here>"
>   placeholder removed by commit 1d2375f048b7 ("doc:process: remove note
>   from 'stable api nonsense'")
> - say "drivers released under a GPL-compatible license" instead of
>   "GPL released drivers", following commit 8f7e6d134bda ("doc: process:
>   GPL -> GPL-compatible")
> - add the subtitle, restore the note block and the emphasis of the
>   introduction, and split the merged paragraphs of "Stable Kernel Source
>   Interfaces" and "What to do" as in the original
> - use a transition instead of the "感謝" section title that the original
>   does not have
> 
> Also retranslate the whole text from the English: the old text
> paraphrased several sentences loosely (the "much more volatile" topic
> rendered as an endless one, structure padding, a single build multiplied
> by the number of distributions and releases, Greg's "you will go insane
> over time") and used mainland terminology throughout (內核→核心,
> 代碼→程式碼, 操作系統→作業系統, 內存→記憶體, 數據→資料, 體系結構→架構,
> 二進制→二進位, 分配→配置, 死鎖→死結, ...).
> 
> update to commit 8f7e6d134bda ("doc: process: GPL -> GPL-compatible")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Thanks,

Reviewed-by: Weijie Yuan <wy@wyuan.org>

> ---
>  .../zh_TW/process/stable-api-nonsense.rst     | 243 +++++++++---------
>  1 file changed, 127 insertions(+), 116 deletions(-)
> 
> diff --git a/Documentation/translations/zh_TW/process/stable-api-nonsense.rst b/Documentation/translations/zh_TW/process/stable-api-nonsense.rst
> index 94748429c182..25adea1146c2 100644
> --- a/Documentation/translations/zh_TW/process/stable-api-nonsense.rst
> +++ b/Documentation/translations/zh_TW/process/stable-api-nonsense.rst
> @@ -7,143 +7,154 @@
>  :Original: :ref:`Documentation/process/stable-api-nonsense.rst
>             <stable_api_nonsense>`
>  
> -Linux 內核驅動介面
> -==================
> +Linux 核心驅動程式介面
> +========================
>  
> -寫作本文檔的目的，是爲了解釋爲什麼Linux既沒有二進制內核介面，也沒有穩定
> -的內核介面。這裏所說的內核介面，是指內核裏的介面，而不是內核和用戶空間
> -的介面。內核到用戶空間的介面，是提供給應用程序使用的系統調用，系統調用
> -在歷史上幾乎沒有過變化，將來也不會有變化。我有一些老應用程序是在0.9版本
> -或者更早版本的內核上編譯的，在使用2.6版本內核的Linux發佈上依然用得很好
> -。用戶和應用程序作者可以將這個介面看成是穩定的。
> +（你所有的問題在這裡都有解答，而且還不只這些）

Although I personally think that we should keep Greg's name here to keep
consistent with the ending.

[...]
