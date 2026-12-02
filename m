Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205828;
	b=Znar0Zx4mzhcSGHk7MKIN9TvyIjSIyu5N886nJq7K5clSn5L9oZAzz0IzPj2Wy7TToD2
	 p0spgliqw+k//dZfRyImKymeCaMOLd+ohYDp6cZuj5ZvyqOVQSE5bu83IgGMJN609gI3U
	 CH7MxVyQZ8msUzdVjLL79/R6OPoNiIS6eDRJ6IGw7BUUl3EIyV8QhX3BVOikeypNuvu3m
	 apqhQ2/zeMlbiav1yZI83GVy3NG8BlMWdR96FJfZLmAbAKxOCfmWef296riihuKxnDU6H
	 8ODDox8yJdyc6exzASrCTXj48FgEbev2IBxXn6Xo6tNADe+XDesdoLQ0msOTEhJrl6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205828;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=7mSjPRk+9j4BUhUQXPS4Fh2yvpES8ayRybYpXPOrU1Y=;
	b=pabVwBLTmcDSPAw8iSCcpNPOr1+MyxAozrBDAjBPs3owEubj34PjZ6j9vk+6c/oLFPlm
	 c3UkkQ8Ts7qHPKk6/6kMaYQ9sFDUHYyW1S9HF3JP7gMm+e2+RwX4b1BiYeW8P1udmTFT5
	 a/glvG9pIMSPUID/hJmwPxkW7l/FUMfz03Il96A+Q37G90fbWYxZTBGx0FTsaqzaT+807
	 oF37C981LqohiKmroHxQ4tWjvxyK2G0mSwjazaziUAlJtKika4t1Jrqll1z8BX07pXpiT
	 J4Wv/yB7iqKl4HUiOhYsjvzc0i3Z+TmfGUdEZw/FZVgCwErap2XRLwHcjGXrg1Tvr9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=I8iER0yq;
	arc=none smtp.remote-ip=91.218.175.199
Received: from mta0.migadu.com (out-199.mta0.migadu.com [91.218.175.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0017D606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0017D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=I8iER0yq
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RKFZZlyO2Yu0zEOqdmdE0JhATzfRQVWzuftc9g7wnmc=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796205826; v=1; x=1796810626;
 b=I8iER0yqt8jfYds+YruHybBKO1nLtvoKMYHdjZir8D/QbAgEcEPzC2EG1H2ih2MUHbJcIfRb
 PoP0fu8Qlw9p6hkwjsdaxwYtRLXAijj0hk5MJe87cthEg6E8pdwl8HE0b04JJuso5f5zP1WXbFe
 tWhpQ28+W0MCAJTjaCXiIYZWUp9gVWWsRgoDFWNCm7RBGQIg4nTAsAG3zaoV6kn37Q0mzYMC+wB
 BkkDUopjvFhNJlh/iXY8odf9Vo/eG6vZmczYtB88u+hU6krgeOJUqo13iKaMhiQVw2RJurv92PD
 H5cjWNRBX0xqpwzzrTYSuSGbKGPiCp4lonpTMVDQXQRfg==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a32705b60c6f6ac9;
	Wed, 02 Dec 2026 10:03:45 +0000
X-Mizu-Trace-ID: a32705b60c6f6ac9
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 18:03:35 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 22/25] docs/zh_TW: process: sync license-rules.rst
 with the English original
Message-ID: <aw_s9_tSGGj9g9eM@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-23-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-23-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:13PM +0800, Chen-Yu Yeh wrote:
> The previous update was marked as synced to
> commit ebf1bafd0907 ("LICENSES: Explicitly allow
> SPDX-FileCopyrightText"), but the content still predated several earlier
> English changes.  Bring the translation in line with the current English
> text:
> 
> - point the deprecated licenses at LICENSES/deprecated/ and use ISC and
>   GPL-1.0 as the examples, following commit 6132c37ca543 ("docs: Don't
>   reference the ZLib license in license-rules.rst") and
>   commit 62be257e986d ("LICENSES: Rename other to deprecated")
> - add the missing "Dual Licensing Only" section from
>   commit 8ea8814fcdcb ("LICENSES: Clearly mark dual license only
>   licenses") and renumber the exceptions section
> - restore the Linux-syscall-note example and the "/\* \*/" literal
> - fix the mistranslated purpose of the MODULE_LICENSE() tag and the
>   numbered list markup of the "Placement" item
> 
> Also localize a few remaining mainland terms (表達式→表示式,
> 通信→通訊, 擴展→擴充, 行業→產業, 當前→目前, 導入→匯入).
> 
> update to commit ebf1bafd0907 ("LICENSES: Explicitly allow
> SPDX-FileCopyrightText")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Reviewed-by: Weijie Yuan <wy@wyuan.org>

One issue below.

> ---
>  .../zh_TW/process/license-rules.rst           | 86 ++++++++++++++-----
>  1 file changed, 65 insertions(+), 21 deletions(-)

[...]

> @@ -337,8 +381,8 @@ _`模組許可`
>     許可證資訊（SPDX-License-Identifier），也不以任何方式表示或確定提供模組
>     原始程式碼的確切許可證。
>  
> -   此標記的唯一目的是提供足夠的資訊，該模組是否是自由軟體或者是核心模組加
> -   載器和使用者空間工具的專有模組。
> +   此標記的唯一目的是為核心模組載入器和使用者空間工具提供足夠的資訊，以判斷
> +   該模組是自由軟體還是專有軟體。
>  
>     MODULE_LICENSE（）的有效許可證字串是:

I guess we need to use English "()" instead of "（）" to make it
rendered properly in html. But we can leave this matter later.
