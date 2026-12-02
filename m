Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191573;
	b=SFw8salJtvLVCYhBRjx2Xy+dYa+gdSeS4n5iS5NX5e2Jix8gvoGusIC0gbJSUOCoLhoh
	 autUayCfoBzdm4RtMdGSMmbVTWfO4Pw1K5I9MiZkLnzJsZ+/iHJuYR0xLS65QkvC3GDVO
	 nVB65wV92liN88a0oaVt0o9y0++PJFD8iQuAP39ydB702zfTpXCmVmhHa44APbqDC3Po2
	 HMv2SWhpHAophGXG+wfAuMnh3Piq8D+X/p8YAG7NUstAf1T7jfOTUbGae5gX/xMoNdH/p
	 QSoLV0bko4QdIAEBpbW6ykP5g0cU22OlosiD0jk7D1deC6amu+uldFOfLz3rhfA5FbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191573;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=r1vx4EUs/c2CZzA5+45V30oVpEY6SryWGnYlgGR2P+w=;
	b=e7q6eQL5RQlWMLSYBWBFIURt3vR+bATjLwGRDEhydDMOwUo4RHhwIhZxzCH4Kqp+81Cg
	 teeztWGbc43TAXhM5uoLbtaLlg/HCuD1n0/w5WTqFb9gWd+E8zVZcwkrS9efi5ClGK+QE
	 UIdTHMW8kma6W0mAM527Y8Lf5+3WCJIEppfHR9IHLqjzOdDu0ih1nV2LI1NRSX+2PWYhm
	 UBzRubFwPna6ZFEf2nfX/XTkWxd/wZj2C4I6WzcCnjiUmT0qk85m8cjKFxAkLAmMJnCks
	 vx4nHhMdn/TP6gETK3Bk0576lzc0ydbos1jrPxozp91NYKGgjei+2d0dL0klkdW5/eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=wX9qxMd+;
	arc=none smtp.remote-ip=95.215.58.138
Received: from mta1.migadu.com (out-138.mta1.migadu.com [95.215.58.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5215606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5215606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=wX9qxMd+
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TQU9bK+Tcs6YmxTjE0m3EIydfnNKxGZQR1JY6f7M1Sc=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796191569; v=1; x=1796796369;
 b=wX9qxMd+JJAvSOGCJcRh0vuWsuybISGS62st/dCDb+eoE8uARnLwcYj0dHXdBnoBJM4p0zP9
 +0Lwb/VnoK5oSDHm0ey5LTvNDVfgDGXq1K5Njr2kwY+RBE30PWBBPNee1rDa1GQk1AGzqYMUvJ+
 C5nQwESJCPiN4zCPWy8yT4wKHrQ6VId82B1xKaPGiUI0TlXteTgK7i4p6K/2Ep9pXFRtuYsQtxY
 hxGtygQ9cqM78J/q0K8I2j+RjU+YeqWQEL3WLjBuf0402zqyttbrlYQmtmAgnof730eX8ZsnpDm
 lKc8+q09E/tgevTyouUy8+eSfyUDYcjbcp9q6gLWCBgEg==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 749c71c09f52dbeb;
	Wed, 02 Dec 2026 06:06:09 +0000
X-Mizu-Trace-ID: 749c71c09f52dbeb
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 14:06:02 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/25] docs/zh_TW: process: sync 5.Posting.rst with
 the English original
Message-ID: <aw-1Sm2vc1PG3G4y@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-5-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-5-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:01:55PM +0800, Chen-Yu Yeh wrote:
> The translation claims to be up to date with commit 0a83293322fd ("doc:
> development-process: add notice on testing"), but a section-by-section
> comparison against the current English text shows it still carried
> wording from an older original and mistranslated a number of sentences.
> Bring it in line with the full current original:
> 
> - drop the "since "Co-developed-by:" denotes authorship" clause that is
>   no longer in the original, and fix the order it gave: a
>   "Signed-off-by:" must follow each "Co-developed-by:", not the other
>   way round
> - add the missing reference to the reviewer's statement under
>   "Reviewed-by:"
> - use gender-neutral wording for "Signed-off-by:", following the English
> - capitalize Git and Quilt when they name the tools, and fix the
>   "git bisct" and "coilt" typos
> - retranslate sentences whose meaning had drifted (reasonable detail,
>   half-baked patches, reasonable configuration combinations, the
>   employer "likely" owning the work, branching off at an arbitrary spot,
>   the summary line, adding the From line when in doubt, gratuitous
>   white-space changes, erring on the side of too many copies, copying
>   the original poster, and mail threading, which was rendered as
>   execution threads)
> - replace mainland terms with Taiwanese usage (代碼, 激活, 響應, 嵌套,
>   分銷商, 專案 for "items", ...)
> - show English paths in the :ref: links to submitting-patches.rst,
>   submit-checklist.rst and email-clients.rst, as the other synced files
>   do, which keeps the lines within 80 columns
> - replace the en dash in --chain-reply-to and the full-width colon
>   after Cc
> 
> update to commit fdd100ee60a0 ("docs: process: use gender-neutral
> pronouns")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Looks good.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

> ---
>  .../translations/zh_TW/process/5.Posting.rst  | 121 +++++++++---------
>  1 file changed, 61 insertions(+), 60 deletions(-)
