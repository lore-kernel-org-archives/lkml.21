Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795904557;
	b=GPBzqov8l1exTIhmDMkHlfx3HsXzZcKq9YZP8LmvBHMH+fSZcQlyMFVwNYOATcM9L+ZI
	 /szSK+vTwunXJqADashUeRBHldEPGo6+IcsJFZWF2T48r5kijrRQ47JifmPSZd0iwDbmu
	 A70K0Q8kjcnrrLMLP+COsUR1w1bgKudkkhCYufpjGFehIDpx+0dkpfKQYcnkRHgIwBHqo
	 YFn2OX6KnHtjJvpxlUN9x9D3VVz2fvcdCxEMIw0ij966UGXmI2hsOWefmUG12+Aq3N0/K
	 n7rHnBdFW0jG9tt2wLkmAOOOERv7LYQPibJm0LwAdtqzRow9il56h5ojyWrV2cmU4gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904557;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=ohNKNmY2AuBEct2u2aL62fzizzMddevFgfV/o/aEdI4=;
	b=xihBRWHJqmLL5C9m9Sqg/B42BS4WK9UQaouFoQFbDtjbwLgB0mphJEQQYaPioLg6mrji
	 GhKI5v7lK2bJrqmTAOwzqNfvCYNPilvQY7Ro/oAk6zPO/rGXIGuaVhdRO2vCAIjmeaAGb
	 DwuNVtNP9C+sAbUaqjhVz+YDEnyTdv7Z2bNCddjIvnPEUm/cBGSDxEO/NoOGWa0KdzvBA
	 7d/XBa98ivWuhfKlXQBLBPQyq0dglhYce3wGc6UFkj7DMx8FW4/dFuTx7T5i8+1wZ/yv6
	 BxjAt92xf8qsAtn/4HF9dzSxb6/ifvmobvjbZQL8h6kj2yWjkVEoj8EoA1ern+pYKiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=XMMu6uMr;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D1C606A31C;
	Sat, 28 Nov 2026 22:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D1C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=XMMu6uMr
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 56BAB410B2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1795904550; bh=ohNKNmY2AuBEct2u2aL62fzizzMddevFgfV/o/aEdI4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=XMMu6uMr3kkxRtoQoWXbkC6l3Ej2STxUQeCF3UFXhY8F5lCdey3R1bQ9/ywFWL8Vj
	 +VyWEmM2VuHJ0R5DKN7FlLnOy93qfwuJHiO7D7PKdq7Jl9ZkPH4Leop6MICb6euJ6i
	 LCNVAEEFN1A8cyn+tfKj/sqU3GBb9vqUb0oKtzAuu9Xb31sKkbOOR7wfVGnTAkRuRG
	 snSb6vR7SMjVFNtvQSnLugVQt6U2OKyVZkTFVsg+n9QUhTxQ85P7/rQooz26jvXZKW
	 Vj8GYTOdc6uAzELYtUhA5ePqpVppL3jJ734cxf6TV4hAPA9g3H4020tE9C6732pFUz
	 6ktSM2TSsKHIw==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 56BAB410B2;
	Sat, 28 Nov 2026 22:22:30 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Weijie Yuan <wy@wyuan.org>, Daniel Pereira <danielmaraboo@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Alex Shi <alexs@kernel.org>, Yanteng Si
 <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>, Chen-Yu Yeh
 <chenyou910331@gmail.com>, Federico Vaga <federico.vaga@vaga.pv.it>, Akira
 Yokosawa <akiyks@gmail.com>, Carlos Bilbao <carlos.bilbao@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] docs: doc-guide: add a guide for translators
In-Reply-To: <awrmgxPwwPICvTVG@wyuan.org>
References: <20261119041009.63651-1-danielmaraboo@gmail.com>
 <20261119041009.63651-2-danielmaraboo@gmail.com>
 <awrmgxPwwPICvTVG@wyuan.org>
Date: Sat, 28 Nov 2026 15:22:29 -0700
Message-ID: <87pkvok34q.fsf@trenco.lwn.net>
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

Weijie Yuan <wy@wyuan.org> writes:

> So sorry for bringing up this matter just now, here's what's recently
> re-discussed in zh_CN:
>
> Some contributors are adding unused (not referred) labels when sending
> translations. Basically, in most(?) cases, they see this label in the
> original English text, so they add it accordingly (and with "sp_").
>
> So far, sorry that I haven't systematically investigated the situation
> where these labels are cited. But I have come across some examples where
> the labels in the original English text were not used at all. So the
> labels in the newly added translation will definitely not be used. Or
> there is another situation where the labels used in the original English
> text come from articles that do not yet exist in this translation, or
> vice versa.
>
> For consistency, on the Simplified Chinese side, we have roughly decided
> to follow the first principle, that is, do not add labels that have not
> been used; if it needs to be used in the future, then add it in the
> subsequent patches. However, it should be pointed out that this might
> require more work from contributors and reviewers, because sphinx does
> not warn labels that are not in use; therefore I mainly grep them every
> time.

Seems reasonable.  Even better, though: if there are unused labels in
the English docs, send patches to remove them.

Thanks,

jon
