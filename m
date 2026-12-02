Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199825;
	b=FRCPa2aWOfeXw0FEEiGkA03N7HWOyLkmiJBRL1G16eDy+WHUFkVtn3ix/GiZ5ObGLNBy
	 z6q4fNPgomNnEwPNb1Z5gIRf0qX8CRhXzKt9+I6JD5PFtV3M9FlilxkP0ql7SCmwiXcI9
	 /MgYmx9UzQcixn+J42Ly8fjuIi5l0hOqH/orZzKAkhtpx6Y0OEu/TPGaPDQ5UyYTz7/79
	 cz+aINdbzU10LFyEIA9bzJltOAxFto/uNpxE23OQAPJU4LoL0sbz52csiA4SFvfCTYffb
	 5yHUFkcG5FcttCNjVi1OeyYjnfw8zax71tSA2+25K0Sr50QbTxL0bQwHSulfsYAFcEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199825;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=53JMdJ5FvLza4XJfhI3uablHuRL+V5lIcHBDp7mjugk=;
	b=uxglqbXXMNcfyryQs88OVrasHa5G41WzDKE1yb4qSl7Lc1yPppymHqBk4XwD0T96RcYd
	 XTZEmwCBT9aP6rHdN06ghKwUoAp6Zayh7yMs24kT7PW1W90+4p0P3HVuhYJjnXf1CiwhW
	 fiSrHpUnSvy/mawyIQHyJklhUx+WDoJ3PncUsZnU1sUgrdBHRxuBA/OIVnr5JgTwKo1Cp
	 ZUnw673xoI7TxaFyM6NnacUfSsDEOZQ8T/Z89a0ODYceWMj2FmwL59Xv7xjNQRs444h2N
	 CVZaVaKrhJJvlb/wDnRTHM9zFK8T9IPx64tBY9hjtyFSXLytl/niFerdCzcKZEbFa/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Y2FfdrQW;
	arc=none smtp.remote-ip=95.215.58.104
Received: from mta1.migadu.com (out-104.mta1.migadu.com [95.215.58.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BAE606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4BAE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Y2FfdrQW
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HoL1kEtPe5+0tJANNtekh1PW14G8cBMDtLI6r2DAO1A=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796199823; v=1; x=1796804623;
 b=Y2FfdrQW2Y+qZNaJx9jrLmmC2yML+kZVW/9JjySihHmR/vSP0d/g3JB3xFutMILXNq7/DJSm
 Du3nQPOf3yavxV2Yz40UNac4ybvqpJG191KD9iZjnrslX4EotV4su2cGbvcciEMok0B50Q5I3b7
 3obxRja+jLwwi6CpM+EKX+k+r+trwQuCZkxbDophA1Fowq6rFzXeUrGHsehXtVGdHeDqyS6NA07
 CcUpWOi6T6pKFJl/i59Nn9G26EIQbfuI7Qee56sNI8N1ygbuhW2kb3/yYUkehuuXxiq/cX1d7vF
 Yu7Ieul+O59TmLMlNRBBPGn9VV6rip3aan8LzkK+iHoaA==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 714056a8a2a716e6;
	Wed, 02 Dec 2026 08:23:42 +0000
X-Mizu-Trace-ID: 714056a8a2a716e6
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 16:23:38 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 05/25] docs/zh_TW: process: sync 6.Followthrough.rst
 with the English original
Message-ID: <aw_VioYYzEujrYMf@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-6-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-6-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:01:56PM +0800, Chen-Yu Yeh wrote:
> The translation carried no "update to commit" marker and was still the
> converted zh_CN text.  A section-by-section comparison against the
> current English text shows it never picked up the coding-style and
> code-sharing advice, and mistranslated a number of sentences.  Bring it
> in line with the full current original:
> 
> - add the missing item on being prepared for coding style requests and
>   for factoring code out into shared parts of the kernel
> - retranslate sentences whose meaning had drifted (posting a perfect
>   series "with the addition of" your engineering skills, a patch "of
>   any significance", Linux still being around a decade from now,
>   promoting employers' agendas at the expense of your own, Andrew
>   Morton's suggestion of a code comment instead of a code change,
>   patches going nowhere, subsystem trees feeding linux-next, everything
>   applying cleanly, "where there are testers, there will be bug
>   reports", nobody else fixing the regression for you, the limited
>   resistance to patches opposed by the maintainer, and the community
>   remembering your reaction)
> - replace mainland terms with Taiwanese usage (內核, 代碼, 內存, 默認,
>   信息, 響應, 硬件, 登錄, 郵件客戶端, ...) and the 爲/着/裏/喫
>   conversion artifacts
> - write MAINTAINERS file by name instead of translating it
> - wrap the :Original: line to keep it within 80 columns, as in
>   stable-api-nonsense.rst
> 
> update to commit fdd100ee60a0 ("docs: process: use gender-neutral
> pronouns")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

LGTM.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../zh_TW/process/6.Followthrough.rst         | 247 +++++++++---------
>  1 file changed, 128 insertions(+), 119 deletions(-)
