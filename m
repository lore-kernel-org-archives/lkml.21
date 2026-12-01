Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142700;
	b=d8cSMoYljKz0OtTVYghIRJLcJVzMB3PcFl1ouXq8QbP6yBp4lqmxACubO+VHPCmdWxx6
	 7fUdUzEhVf93GNigYDIDf/HuZV2bwvai5tLS2kbyP9Vbgqs3MEiPyPCHlRn7OKIObDBKv
	 FJHdM1Kw87fC75Q24p5GK6U4rSTbUJVTpn508Yl3CM0QjdqPSfRgL1GyGCvEJrGBNmAEw
	 O07DZsCVbOW4KdTg4InPuKrLrBlSbjo39Lh/SRqNLUtRo+2T4u50HSV76Epqufgv3eFQy
	 Cx57Ob675LhV8LPdR6sSkuZX8THuF+bdKD/V96DQRpHwRVvH8wKa8hYu7eUIxCNeMaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142700;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=1VShgbxKAFbvu9evI/g7FS6QauyWf+ksR5ITURiiU0g=;
	b=w6B7MN/YEolp90ftPqzw6ZxyHdQRgCJGmWYg5xqMU1C1z42F/07aaDVEuw3qYDTas00H
	 JC8gWzZSf8UYDEFgvhJtmqUi8xT9LZoqd5KYSdOPBS5Oi8T5/CugK0pIDkBUMbm6vKxKY
	 oPmGsevdBsjWwJ+wXLQFg7ci1V0cCmn7UIoPkWAYN4JvZ7dFAv8dfwvqMCdtWDIpT0XfP
	 GwLzusiyaTUvuye+vkvgwjZNyX0w721P2T1GIbwDQnszDSWW+9WUfkX/AW+ETtb9VeRUE
	 Y5lWx61gK0kZmCPRL/pCvlxiw9W6zY9/djsTwa2jphKpLDdoRVn0n2MABr4uhzpIJKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=A00CsOlN;
	arc=none smtp.remote-ip=91.218.175.80
Received: from mta0.migadu.com (out-80.mta0.migadu.com [91.218.175.80])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CDD606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16CDD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=A00CsOlN
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HgIBHZ5lXwGLsPvjr+Kr4RMl1n5WZ7HEhJwnVubZA58=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796142696; v=1; x=1796747496;
 b=A00CsOlNXIEL6VjOtExHtKm5+Ckm4nORZfwt6W3ljn2gBjtXxBK/1LBhhVsdZOY/S32378av
 TirMVXyYLtz6Wyq4LFaMkrBTNbru+KjIuNgychTifHzkxriTW1hZZ2xSXvHwz5jYf5ASY/ZQn1c
 HWLagaxvbf9y9+DsyAQL93nnt47QK6bgHKMkZxv0Uh62sReBSvV8hMgOk6xZaKMujqqWAAiHxRW
 CvN/XTdUj3f5+M0lkaYSDl3KizOpz0AwP2CzKuJ7cyEQrgxguOhCUfbM1fWD4pHC+8VXvQbPB5d
 CdGXLPsx7zRjjU1VQaRyPUQ/JHqw/Gv7Nls7GnaxbtfVw==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f15d55e992a25c07;
	Tue, 01 Dec 2026 16:31:36 +0000
X-Mizu-Trace-ID: f15d55e992a25c07
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 00:31:32 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 02/25] docs/zh_TW: process: sync 2.Process.rst with
 the English original
Message-ID: <aw72ZE79AB2yjVVQ@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-3-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-3-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:01:53PM +0800, Chen-Yu Yeh wrote:
> The last update claimed to follow commit 46298375477b ("linux-next:
> update maintainer info."), but a section-by-section comparison against
> the current English text shows it never picked up several earlier and
> later changes.  Bring it in line with the full current original:
> 
> - add the missing sentence that no upcoming release has known plans
>   for long-term support
> - rewrite the top-posting hint to recommend interleaved replies and
>   link to the corresponding section of submitting-patches.rst
> - capitalize Git and Quilt consistently, and replace "他或她" with a
>   gender-neutral wording
> - fix the 5.2.1 date in the 5.2 table, the Mercurial and Quilt URLs,
>   the LWN URL and the drivers/staging/ path
> - keep Andrew Morton's quote verbatim in its literal block and add the
>   translation after it
> - retranslate sentences whose meaning had drifted (delaying the final
>   release, "when the process works", the TODO file, distributors, how
>   well the process works without tools, bringing in-house developers up
>   to speed, linux-next as an expected snapshot)
> - fix leftover mainland terms and conversion artifacts (內核, 視頻,
>   搜索, 回復, 被髮布, 一箇)
> - align the 5.4 and 5.2 tables with spaces instead of tabs, as their
>   rows contain CJK text
> 
> update to commit fdd100ee60a0 ("docs: process: use gender-neutral
> pronouns")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Looks good.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

P.S. Please note that this series has a small conflict in [14/25] when
applying on top of tag Chinese-docs-7.5, but I've fixed this locally.
Then I'll handle these properly to make them be easily applied.

Thanks.

> ---
>  .../translations/zh_TW/process/2.Process.rst  | 182 +++++++++---------
>  1 file changed, 96 insertions(+), 86 deletions(-)
