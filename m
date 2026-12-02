Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201405;
	b=XA6uUWSQtLQ5lhejgSkeDvWBVwNwDi2QVoVVyRBnMU9vX0upoLNLDaKQEBdIwSNYMBYx
	 47ij4pwTe7WXQefIe/uNqP0Cl5DpvVwo79cG/UYuEGFglRr2uj7cNASrcLhr5bxOaaZ1j
	 ogtk76ePG84pFLQJxh7WSvKKWWpZKDJd5AKOy/skanqkDW8VlIv0sX3M/9vdSZ88dP6lE
	 mrKFW0IjDQO5BLMcBd6hHqZFT84m68ndibDQ6KMr0HwNnRbVZ9NalR/WlSVpUQhM37ReH
	 7SmRw3ZSrTuXwRV1a+QhIlbOXgyfH5AGkbNSQ+nfD9cRXoxnw/RWL7wyiCJh/0rJPHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201405;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=G/wrHGmbJ4mZDrfqbFbVYi5SdXFWrwwpqUdrHh5LVOQ=;
	b=VM8UUkuzkFbAw8nQlSOCbbrJLx6raLyua9cTUJpbQjynEZIyabeijNQqJSx96GIIPuEQ
	 vbzN2X0ut5GNiectR/QILvAHfUNtNBspyX8AER5fKZpvsY6KCqoZ9FDSXMdI5gkdANPWD
	 fYSBYgZFGw6xbMWU9kXE6Tm2omsiPmB7zmwkE8FZAzRyHhBcO7QAcfbMOfQzCO9Lu6rx2
	 vbTRLDkUywcOpic9kXl1fBy1phiF7SjzhcVLpgyb6C1mp4sDoX19CRIBwmcp+M4rbyNIe
	 UE1ViH6DWBKuU2r2VM8ZKfJYkrTTfINkfw99uyzTfvgYvrAbw6YoyMOmLxYnizG0blA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=abLi8W0X;
	arc=none smtp.remote-ip=91.218.175.58
Received: from mta0.migadu.com (out-58.mta0.migadu.com [91.218.175.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B142606A6A2
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B142606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=abLi8W0X
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3oSbnH4PFciA/wCaaSQyKJnfd7VUpFEM3dflPxFN7M8=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796201400; v=1; x=1796806200;
 b=abLi8W0XUAvyVF1iieHmESQkd/RvuyOktmw/PplzuYo9cyglR1FOcDITdf98XbhQMczo8Li3
 0GuCjpEOBF23eKo+tBfY/WFJ1Lt1W1mmP9Q8x3fTQ+638sxZSNsbr5DJQAf45ZYvqZEGJl32zYz
 PlcbJNChsoXWviY6rXEtTAA0whp2pq/ghyskAe4dWDfLdHyf1MFLg/fqy2qInpTQAQ8Z/8bXtAN
 SrGMJNo1Syqe4qdNHOSXzljgtMktwU2gwycTUjQyJiQPPovyNPFb3v9w0ruT3F0bQ0T+jlwPex2
 uIyszuPkyWckAtcuMNdQooiKCK8UC6nY7V1XXjE5TFjTg==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 194ea43061da2726;
	Wed, 02 Dec 2026 08:50:00 +0000
X-Mizu-Trace-ID: 194ea43061da2726
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 16:49:56 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 12/25] docs/zh_TW: process: sync email-clients.rst
 with the English original
Message-ID: <aw_btB1wPBjGrIHY@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-13-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-13-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:03PM +0800, Chen-Yu Yeh wrote:
> The translation is marked "update to commit 4971ca2007e3 ("docs:
> process: email-client: add Thunderbird "Toggle Line Wrap" extension")",
> but it never picked up commit 7fe7de7be828 ("Docs/process/email-clients:
> Document HacKerMaiL") or the IMAP comment alignment from
> commit 91031ca349ee ("docs: improve comment consistency in .muttrc
> example configuration").  A comparison against the current English text
> brings it in line with the full current original:
> 
> - add the missing HacKerMaiL (TUI) section
> - restore the omitted "find the button for your main dropdown menu"
>   step in the Thunderbird section
> - keep text/plain, format=flowed, enabled/disabled, mutt and the
>   youracc@server.something placeholder as literals, as in the original
> - align the "IMAP" comment in the .muttrc example with the original
> - fix mistranslations: "apply" (適用於→套用), "does not work" for
>   Gmail, "graphical user interface" and a typo in the Claws section
> - localize terminology (保存→儲存, 擴展→擴充套件, 點擊→點選, 禁用→停用,
>   連接→連線, 查看→檢視, 會話→討論串, 內聯→行內, 回車換行→CRLF)
> 
> update to commit 4971ca2007e3 ("docs: process: email-client: add
> Thunderbird "Toggle Line Wrap" extension")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Readed again, looks good.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../zh_TW/process/email-clients.rst           | 78 ++++++++++---------
>  1 file changed, 42 insertions(+), 36 deletions(-)
