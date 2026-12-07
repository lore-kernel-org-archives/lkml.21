Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672512;
	b=VX04JjkaPCOTldzAYH1+yBYgXNDc4h31ZbKCQx0lJOmH5pSXND7Z2SQvuIKlDhzMJo9L
	 FLQ093BwVTeB9QoABD46yz3NcoSkEOlU+F6z/pTTPaI8rPenkedhYi0RmKMOuknGKvaQJ
	 HJSCaof4Ab/DwEzY0/NxQ4n3vQFjkLoOWo9Qha5+QkVVN215c/nHmqMbPPStG0pq0bfOI
	 znKYokvRAACfZhRs9dyUuDabSxdA2DLoUfzroVyHeYrYVV5yn7sQ5ycegQ73Q3R85817H
	 yFk/RIFT55o0EvVtSMbLQK2oLIA9LRkyg4WhwHR5/PWWgPac4t+VFtUqj6osYiMm0pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672512;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=4/tkPv5XfkuKeUNECYkYaNSL+f7JalYdeg2h8X3pYMo=;
	b=h80WpZp5iW1679Z2+SyQXqTxJdEUEWbbUnLKWa2Anb05X08EWF3Hrw/LKAJpV/ia4I4y
	 ykgu3r5sZ0D9kM7+KlHvzHwjnlzFT+qkYBYScDo2wvT/rUxiWyeC3lCWfHyE2TqFZfsu4
	 VTqWfM4dftUhIN2i54YngcPWsBNVNNRynY0rO0lBgE/pdGF6vT3GnpXMXt9Lq9BrdctOt
	 W8RmSmZDywQ/k0nCXdD1GxW8KGUCgH0gRsMEK7MuYMZGtmBrPh0erq/Ya95jdoiQG/EpM
	 PLlVx9Qy/57i9yWXicRvx2S2so3+BWxBZCrfKpvt0u7gSeKbhv0wbhLl9rGuYPfRn0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=PKiouoe5;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF35B606A31C;
	Mon,  7 Dec 2026 19:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF35B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=PKiouoe5
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net BBFBD40662
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796672510; bh=4/tkPv5XfkuKeUNECYkYaNSL+f7JalYdeg2h8X3pYMo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=PKiouoe5b/uAdFjAtFiYW5MrLMuKtD89B4x0jruhrvzd1LcTbxefEpWwr/qC86z0D
	 CwsBMLtYm8QyikeUBEKGu6abOicsU73hspQ82mujgckWseET7pngBnzWxFGpwvq4xv
	 nos52QcmSY2smUYAnHuSIxr3687H88IIUzCb9MulCzyYJV70DGgwHnbTJnSRzuR0MS
	 vRyYGCj1M832LS/oVgstH0npaJfIxo+okBIicexlfZKQIis24bzE0SDW09BJxV8Tzb
	 vD9QyGD5Q1UTO4dwq4SpPXpOCPRDi8MfuDjcK2a6kaJO+FfWzbaP7oAnb4p32mY+wh
	 wB+qM6z+bHVlQ==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id BBFBD40662;
	Mon,  7 Dec 2026 19:41:50 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, mchehab@kernel.org,
 aleksander.lobakin@intel.com, aleksandr.loktionov@intel.com,
 tudor.ambarus@linaro.org, bvanassche@acm.org, takano32@gmail.com, Omokefe
 Emmanuel Onanaroghene <emmaonana18@gmail.com>
Subject: Re: [PATCH v4] docs: kdoc: fix struct_group_tagged() parsing
 regression
In-Reply-To: <20261203211616.10272-1-emmaonana18@gmail.com>
References: <20261203211616.10272-1-emmaonana18@gmail.com>
Date: Mon, 07 Dec 2026 12:41:49 -0700
Message-ID: <87zeug2802.fsf@trenco.lwn.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com> writes:

> kernel-doc reports struct_group_tagged() members as excess because
> the macro transformation rewrites it to an anonymous struct and drops their
> member names.
>
> Keep the tag and member name when transforming struct_group_tagged(). The
> nested members are then recorded as names such as fast.order; accept the
> existing unqualified @order documentation tag during validation.
>
> Add a regression test based on struct page_pool_params.
>
> Reported-by: Randy Dunlap <rdunlap@infradead.org>
> Link: https://lore.kernel.org/all/0cf8ea5f-418f-45f0-907c-3d1ed4f03e9f@infradead.org/
> Fixes: 2f07ddbd5793 ("docs: xforms_lists: better evaluate struct_group macros")
> Tested-by: TAKANO Mitsuhiro <takano32@gmail.com>
> Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
> ---
> v4:
>   - Rebase onto docs-next; drop the Assisted-by tag.
> v3: https://lore.kernel.org/all/20261129114700.12614-1-emmaonana18@gmail.com/
>   - Previous posting.
>  tools/lib/python/kdoc/kdoc_parser.py  |  4 ++-
>  tools/lib/python/kdoc/xforms_lists.py |  2 +-
>  tools/unittests/test_kdoc_parser.py   | 37 +++++++++++++++++++++++++++
>  3 files changed, 41 insertions(+), 2 deletions(-)

Applied, thanks.

jon
