Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917422;
	b=5fubpQET5SLJK/VQrVgpfvyFkzQ2LCZiHZv05UPnJPBzMsjm8MrGzc5ay8Z5lkpUNKT1
	 hHb/IZYoeLrgyee9aXQFwNvqFqRcbmw0wTBWl8aCMtO5zf811Z9VnnfSMy/E95R+oEhIc
	 d1iozcxRU61DiUebChzcV5EP/VeEzAfYe7ZFsP6eGQswZfRdiUcaUZAewsc4h9piNfa2T
	 JEH4JbEJT57Wc3O2Dq10BV3YYoDYazeeih4Zuq63NZ8RMNIQAZwh7EEEiRbrc0eI8yp/Y
	 TnQ4fEqNQ+br58Rf6CsQl75U1KyVf6AHlC+PQTEG/UNjagBGrbCNP3Bz4UNrKkuviEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917422;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=jMCRnissGoo8d75i9XMWhbgK5kcIbY+ZGMS5b3Pn98o=;
	b=PobwJHH5CHEuIBFeJq9gtuAACf0SehQlCYCxsTASGPIw6G+67ljEwgDgmIlBFrudR25z
	 lhkv5ZjFWVXObYB0tzHFq1r8WfvKGzlsBgAshvNCGzX8quNL/wvNUjUEey98EzJbs0kep
	 wi3QuU0yJQ2ef3GT1+Zn4wCpQVLskWMfqdmXaRL8CPtha9l/6vwy+RROmmLRKC0FxxwTG
	 lRIxgEwvl9dag5O7PH3jeDm/ibNOaDVRBOHF2Sbf46VBSWONkmH0U6LBzf4bii8MdjD5g
	 Q4f6ksyF644lGpRqwF5HW9K3tANTF5uou59MJXvOuQeA05hIvDC9LzjW4puo+2nVMOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=dVHdEKi+;
	arc=none smtp.remote-ip=91.218.175.129
Received: from mta0.migadu.com (out-129.mta0.migadu.com [91.218.175.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A387D606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A387D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=dVHdEKi+
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=muY5DUH5pc0nmb+2ndEZAEqAdYjC6xo/FjwlQ/MB2ok=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797917419; v=1; x=1798522219;
 b=dVHdEKi+RG77rmBS8mjByju3WjuwXs3JN88nUUKjb4F2l6DfdyNMUf1am9JMY8FjsVKBr8SW
 /uft4+MeOdoXdxFWTv8i7YqAEGFKEfGqeCBupACzKmlPczgb3qWDQIRSfEQvj+8E2h0xiTempeM
 pDzCjqPA6BOwCPpgp7ldBPRzVu4GZ3h49iSp9KFvif3LulHggpR78TFX/1uZMXHzD+QMb9eLRnd
 nd2ZEuXUB+3V238/S981a5Tp8bGkIy5FZRBBYgyM6mSUXfo8ZjR71Dcs456QBEgK60ophhhyn4L
 es6UkgjrkDmEb7nHXP4EW6OXB+gH8CD8xoYLZ0vPhoRgA==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 94fe155685144b50;
	Tue, 22 Dec 2026 05:30:18 +0000
X-Mizu-Trace-ID: 94fe155685144b50
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 13:30:15 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Alex Shi <alexs@kernel.org>,
	src.res@email.cn, corbet@lwn.net,
	linux-doc-tw-discuss@lists.sourceforge.net,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.12] docs/zh_TW: process: localize
 terminology in code-of-conduct-interpretation.rst
Message-ID: <ayoK56kBr1u2Fcaz@wyuan.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-152-sashal@kernel.org>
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
In-Reply-To: <20261221171316.1184659-152-sashal@kernel.org>

On Mon, Dec 21, 2026 at 11:51:07AM -0500, Sasha Levin wrote:
> From: Chen-Yu Yeh <chenyou910331@gmail.com>
> 
> [ Upstream commit 3e65003c04d2bff9e1eb804a1c6fcaf3ffa955ea ]
> 
> Localize mainland terms to Taiwanese Mandarin (內核→核心, 社區→社群,
> 軟件→軟體, ...) and sync with the English original: rewrite the
> enforcement section to match the current committee/TAB wording and add
> the "Enforcement for Unacceptable Behavior" section introduced by
> commit c818d5c64c9a ("Documentation/CoC: spell out enforcement for
> unacceptable behaviors").
> 
> update to commit 04c4bb90ae6e ("Documentation/CoC: Spell out the TAB
> role in enforcement decisions")
> 
> Acked-by: Weijie Yuan <wy@wyuan.org>
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
> Signed-off-by: Alex Shi <alexs@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Hi Sasha,

This patch is part of a larger series aimed at correcting the
wording of certain specific terms between Simplified Chinese and
Traditional Chinese.

I'm not sure about whether it is useful to backport, as zh_TW docs
was not maintained from 6.12 - 6.18. So many docs were not synced
with English docs at that time.

Thanks.

> LLM Generated explanations, may be completely bogus:
> 
> Backport `3e65003c04d2` to the checked-out **v7.3.6** tree under the
> documentation-fix exception. Its Traditional Chinese translation says a
> two-thirds vote can **overturn** a Code of Conduct Committee decision.
> The English policy in this same checkout requires two-thirds of voting
> Technical Advisory Board (TAB) members to **approve** enforcement
> measures and excludes members who also serve on the committee from that
> vote. That difference changes what a reader understands about who can
> authorize a ban. [Local translation](/home/sasha/linux-
> cve/Documentation/translations/zh_TW/process/code-of-conduct-
> interpretation.rst:104) · [Local English policy](/home/sasha/linux-
> cve/Documentation/process/code-of-conduct-interpretation.rst:146)

[...]
