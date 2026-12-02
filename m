Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200625;
	b=OgRZ55BJvRskaL3HiFHoIrrhvdFVaTpDStvVbxaoFzO4she0ncSsj0PUTvr0M0YzGkFi
	 4c0Day3JDbQa9CJz+PGZ3UQc41oCni4eQBQHsu02FVSxQAsxpV9HG+lgqfpXs/T0uRUTW
	 uw2mXEhVkmEWZUUUSaDftPO7/yCNKVBsFvg6wwTctvNna6ttW3uasrPliacB8uHcof/mp
	 ZAsT1yUsfdFCxVquOu3feDKjOHE9AuhXXWfGWxAScph5jYDWLm6d+hkUXTYjLATh3O9O8
	 B/67DCHx8WvlT3XyYZkciWgG4c0WAQKI3N/YM1cvv28og8goXiV3MJSFrU5I36zcNUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200625;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ZtG1dOi6L1L1/3bT7fOW6GcKjBQnMx7Bolk1WFOtU3g=;
	b=TCijHD6xj4IysyJ+pk8nJTud3jjHBbItZS4cp/h8VtaOJE6bfEBy2AvGBeQm26y829TC
	 exrh9dD40yWx7jSh7ixZHvOsEMmoFGr2PZekOpA+WEhIcScuzOjxuxqqQpcGUvYXOKxsZ
	 HnDy5hAgqKZWMn0IaqLTcZT0DctS/wdkCwmmhxfZ2jgLvqsUwTj/cKFDhPIwdM9MvCA7E
	 27RXvtpPUf9zhKq1C3vidtyM6W0a0m9a2l7FByri/QA83lmxuzwPDCYCIXBWzTCchW3cj
	 EFmxlmOFv55IUId7KQ743l0REu+mZp8NB3eyXdjL9ga4St6Iy9Dp5FU/vNd62bSbuwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=jt4DU0pF;
	arc=none smtp.remote-ip=91.218.175.14
Received: from mta0.migadu.com (out-14.mta0.migadu.com [91.218.175.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54914606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54914606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=jt4DU0pF
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gwgdkSYDVC2hCH0WFrobPNJddqKTJWGgAsxqUkzhdKQ=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796200622; v=1; x=1796805422;
 b=jt4DU0pF5qnkf0KMHNPMdI7I2MTjLwf19Tg69cObYnjuF2fafLHoLlNtoiSgvijJFLX7tr0D
 zU6O84g4G+wIy2lBU3k/K2BdFj6jrgt3WbbHcu2NKODjsCASJYBaH5HQEXbXDUl/BvL68oOg/L+
 HsbzT9QyPrpAtj9eRI15hLcMHIK8lhJ31QmVdYJN6t6LmfPlb3S8TiUk+Wr+uUgb6DDG2TPdqmp
 jwjODNs49Tt7SMAyYcyje+DXviM0gi8O7oNT6ZZur6hsgTqxGhK5PN78OANLiBekjNq3MgZ6w0T
 YcqgtD74l0iWxRNuZac48UXK948pFX4UAKQSQRdbLl9Mw==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c45ea8340ae95f8c;
	Wed, 02 Dec 2026 08:37:02 +0000
X-Mizu-Trace-ID: c45ea8340ae95f8c
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 16:36:53 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 08/25] docs/zh_TW: process: sync
 code-of-conduct-interpretation.rst with the English original
Message-ID: <aw_YpTDP2ZCDD93C@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-9-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-9-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:01:59PM +0800, Chen-Yu Yeh wrote:
> The previous update claimed to track
> commit 04c4bb90ae6e ("Documentation/CoC: Spell out the TAB role in
> enforcement decisions"), but the conflict mediator contact was still the
> one from before commit 5fddf8962b42 ("docs: update mediator contact
> information in CoC doc") and commit 8bfdfa0d6b92 ("docs: update mediator
> information in CoC docs").  Update it to Joanna Lee
> <jlee@linuxfoundation.org>.
> 
> While at it, translate "file" in the Maintainers and Scope sections as
> 檔案 and keep the MAINTAINERS file name untranslated, matching the rest
> of process/, and rewrap lines that exceeded 80 columns.
> 
> update to commit 04c4bb90ae6e ("Documentation/CoC: Spell out the TAB
> role in enforcement decisions")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Simple enough to review.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../process/code-of-conduct-interpretation.rst   | 16 +++++++++-------
>  1 file changed, 9 insertions(+), 7 deletions(-)
