Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002644;
	b=DL7ZPfgsy8eD+uHWcQYY/VlmeUJT7GSdWyjMmRbwh06SyTbPYJczWfHzD2FTNtJgPZzU
	 sQv7R3U669QDGz9sExDJnpwHeFORBUV8EocRpp9Lk6hjXQuRMKIz5QVd9uhIQPdIpJ4yj
	 WF7TW0apb7p+RnV6gFXU6kQkeb6Gl4KTrrA+ixRIAzD7Z6Rlj9ETgPEaCl1XAj9n5N85x
	 qeZjAI/hGFzaMqVEyaAEFkAoAonNBRaw+j2QbiT/fMQfUFfMjkzRVK96E5ix3BqZPT/At
	 hmL6g1FWmAF+3keWUcGpcK18A5QGOz2BNhIUK6NMWPI2gv5XeJqQ9oQ6MGtDrq1kmWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002644;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=3Dsw1YqymAozQsokCMR9nlrgapmQnq4UpgZ7eyO7yK4=;
	b=FrM30GQ1sfyy3cacwPTGGqHQD/dzrhJc6FjBWRHQAHSyOb0OjMHD+RnSIP+a7e+grCht
	 dLGtZe/KqNZuLAj2HXwJBFQyytbMNj8Pyh5pJzSzvVlS8/dPal0TT6QFV0lXp5u72lD/z
	 rNcMp13V25KecockJ85e5uzkvR1LHEg8j2FNKN8IBU48Mq9sXfYS78JIbhIkMw0f4YRQJ
	 mWNpjunEEgwMSgL4EKdeLeXa4pnV2aCJ36srFyXtIlSY4gB3nQpsETRzfqAOWL2/+TV9W
	 EXE/D3N/Byod93vJSffnk4a1OOjo5bZvvlTvjldvUwwj7usvd5om6NViGnwvS9Hhx4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b="lcgijZS/";
	arc=none smtp.remote-ip=95.215.58.127
Received: from mta1.migadu.com (out-127.mta1.migadu.com [95.215.58.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F473606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F473606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=lcgijZS/
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TQYNkOB63AKAZdpXDCQ1jar/r8gtDNAZGX6PBjP2ZLM=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797002641; v=1; x=1797607441;
 b=lcgijZS/M3ToZdO1aa79QnPWGxDMvfE9IPBaQo0KVto03xghlFlco8NPvI2kdG8syQFa0Nns
 /q3aXPXmsK6u4US4iBB1m5wBwHnbfiqKXtZz96N7RWVeKyECTABEIjcKJJ2+wB+YliNdJteeXhN
 xOlBygZ8cwx98YnHRhNwQ89BrSz6rP1V5w18ZnDavRP4Ghs0GuVREjaxlA8qiy6EBxtxydqeltB
 uX6N6AVpgzMih2nQBBsImyUB4aRJS+MU/WWqzelSHYV/USZ87EQQyzJj0CqeD86CsPwDLfgPdwj
 0Rq6JVwJOsNzj5Q56iCbEjFcsvML/llYTNcudpXKHIXbw==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d7d8a0e1d32617fd;
	Fri, 11 Dec 2026 15:24:01 +0000
X-Mizu-Trace-ID: d7d8a0e1d32617fd
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 23:23:57 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: =?utf-8?B?TMOqIMSQw6xuaCBRdeG7kWMgSMawbmc=?= <bobitanoshi2014@gmail.com>,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?utf-8?B?TMOqIMSQw6xuaCBRdeG7kWMgSMawbmc=?= <akirasumeragi699@gmail.com>
Subject: Re: [PATCH v2 01/10] docs/translations: add vi_VN skeleton
Message-ID: <axwVjYjOSVn1pEg6@wyuan.org>
References: <20261211095342.53762-1-bobitanoshi2014@gmail.com>
 <871p7nx3ru.fsf@trenco.lwn.net>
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
In-Reply-To: <871p7nx3ru.fsf@trenco.lwn.net>

On Fri, Dec 11, 2026 at 07:58:45AM -0700, Jonathan Corbet wrote:
> Lê Đình Quốc Hưng <bobitanoshi2014@gmail.com> writes:
> 
> > From: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
> >
> > Register Vietnamese as a new translation language: add the vi_VN
> > index and disclaimer, link it from the translations index and add it
> > to the language list used by the Sphinx translations extension.
> >
> > No documents are translated yet; the maintainer field is left empty
> > until a maintainer volunteers.

> Why would I accept a new translation that lacks a maintainer?  Even
> *with* a maintainer I have some real concerns, mind you, but without
> it's not even worth considering.

I find the logic of this changelog is very suspicious. (Okay, apparently)
Feel like this is more like the muttering of an LLM: "Okay, here I
haven't started yet, and so does the maintainer field. Let me mark the
status here and I'll update it in 05/10", and he *still* uses pseudonym
in the maintainer file. I can't think of any circumstances where a
changelog would be written like this.

Sigh, Lê Đình Quốc Hưng, could you please just normally reply to our
emails first, rather than rolling out v2?

Or, are we just talking to an AI agent? It's very likely to be so.

Thanks.
