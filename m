Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204031;
	b=NVup74DrM8PocGdySjcsvbW20XmJzapyxVyt7DXil/LPPuZJD0dIlUOX1saB0vxUIR08
	 Ec5YBHPoNOES1K3raypE+0/1HiQARMNAuayOU8rRV8+HpfsY4pQHrbOuMon/qRjth5gUL
	 zZMTW//1s/5ceoFCEutC9sgSV53B+Nw4gQvD14b+//eQPJkeC8L7T7Ali509S+9pdCblB
	 FBSP0PXXx/gAmma+u7NyJ3DicBhhl/aRv6BtpqUDG8TfAyT9Xgu0H/3pp74mZpb/3s2jH
	 4xIsmhdZB3TvuxzffPfgG+G+9HQ/C2PqcNzonVO8K/aL3uj2t1uEvx0oIwSdFJh9FoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204031;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=NW6IcTO7uB4HzR5Np2x2jpRdhKzbzpRO2X6OLl1MuqU=;
	b=xsi7I6H5ZMha08aHQCs7SwtNWkdPsT240EXMX5NeyFzJUuHLQNVLXvnsDYVivOn97pg0
	 Hy1t1kkRKoQr6RVtt8YuqQkG8SnoYfWCDngqmdwc0+fZfENg0ceFdSkhZpFJ6k7X4mM/Z
	 Y6bwshkcYcFfmbtVZbcLWCwVyF9OwTRIuVMfGLSdEsxOwx4IsUJR7kRnFZ7jr7JwM4iRX
	 /USNljwPlbXVXOaWWlFFOc9YdwnyJmM0KUhXQZYCCWE7tiU7ofKxjsNZf/Mq5i3MDo74O
	 uKUskaHSHRfMaK/QP+VQAHUuUvwwQQaflsaFPh2qD45lFvoV/npG+G6CP+SpYkFe9BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=FXnpmQyg;
	arc=none smtp.remote-ip=91.218.175.62
Received: from mta0.migadu.com (out-62.mta0.migadu.com [91.218.175.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC75606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC75606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=FXnpmQyg
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=L+AUYI/2aesQHFJQPg+tP8qXwO2oLp3+YTY4ozKaci4=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796204029; v=1; x=1796808829;
 b=FXnpmQyg8iQV9LYG+5vXIWbM7yjtVboOdZexLNlB9QrVXOxwAXBxNyxX8rD/jhVi1owPNoaH
 JKBXo/cRl1INqOMMaLRmSvreWt2vEvt6nw5qHFpIixIjC27Q4jqo+qWTk8pNR4HMw0eQ48dAN0H
 3VU+kl5uPpzu2hdKMFZoiE74vRZsMl3Y0fmcfsFXSRVRKPERHsR4zSxNBSXeMMrMmagYZyi4D6W
 u0qr+GkeYN78X/75Hj+t7Tf1jivHMnTdIjdOrSpWK5VYhcl+IpwnjvoGxJRWXY7CKYccHPlDpqB
 A0R8WnUpopi7isAHiUMZXFGL1BF8qXcjmINquDYRNbjnA==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f31b3010f864de8f;
	Wed, 02 Dec 2026 09:33:48 +0000
X-Mizu-Trace-ID: f31b3010f864de8f
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 17:33:45 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 18/25] docs/zh_TW: process: sync 3.Early-stage.rst
 with the English original
Message-ID: <aw_l-a_DFqNNZfpj@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-19-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-19-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:09PM +0800, Chen-Yu Yeh wrote:
> The translation carries no "update to commit" marker.  A comparison
> against the current English text shows it never picked up several
> later changes, and the prose was converted from zh_CN with a number of
> sentences that drifted from the original:
> 
> - add the missing sentence from
>   commit f1a693994b1c ("Documentation/process: use
>   scripts/get_maintainer.pl on patches") that running the script on a
>   patch is the preferred way to get the Cc list
> - use the HTTPS LWN and Linux Foundation NDA URLs from
>   commit 93431e0607e5 ("Replace HTTP links with HTTPS ones:
>   documentation") and commit 997023047459 ("docs: Update the location of
>   the LF NDA program"), and capitalize Git and write "git log" as in
>   commit 4a0be1a25d98 ("Documentation: process: Capitalize Git, Quilt,
>   and Mercurial consistently")
> - retranslate sentences whose meaning had drifted: audio "dropouts"
>   (rendered as exiting), "your author has seen" (rendered as "some
>   author posted"), "no shortage of people with grand plans and little
>   code", code "not cleared for release under a GPL-compatible
>   license", a company that "legitimately" cannot disclose its plans,
>   "a hostile reaction", and the Devicescape and AppArmor items
> - spell Devicescape and AppArmor as in the original
> - localize terminology (內核→核心, 代碼→程式碼, 項目→專案, 模塊→模組,
>   用戶→使用者, 社區→社群, 文件系統→檔案系統, 信息→資訊, 補丁→修補程式,
>   爲→為, 裏→裡)
> - expand the tabs in the quoted block
> 
> update to commit 4a0be1a25d98 ("Documentation: process: Capitalize Git,
> Quilt, and Mercurial consistently")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../zh_TW/process/3.Early-stage.rst           | 192 +++++++++---------
>  1 file changed, 96 insertions(+), 96 deletions(-)
