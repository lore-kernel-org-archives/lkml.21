Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049107;
	b=S06tF3iCw9w9ICtqUotpkBeuSFudIQcyfyr/s4t0Hqd7j16qfQnQRG2/wEiN5y7kACuQ
	 jHgchZKYqcPaGHsz+k6QdscmpU4jwgi4BR/ayLF/2WVn7rMzizUYVhxj9uXNgs3BjDZS9
	 7nzLhK/hZkgNe6S9OZMjO3wcOmU3cPSFI1eOFF7D4PZVwMzkvINisAJSjL27uqRpNje1H
	 a4YY3M+FxPAHABVdDrsdz0C7ifVrSZGiaagTELyzS1Z39ZdPAd6/ozDeMA4hNIPef6tqs
	 5SF9Eg4ukWH37yYxkRrPSpZoH9gaFG5BQDJZp5t9u/chy4DobuntwbrA394qRmlk6wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049107;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/Ke5iouzHA4mpr7qRS16P9I55PBbr+MuoBi6jIAb0ow=;
	b=aKl26Y9PPCjWI1HFQFexyMsA5UXS84oE+u5rmh8vuV4EY9MnoySMeGGMZCrjEvjqy7L0
	 JzLNGyFQ98l5sESWZDWrn7ZLlP4okym8siErCNHJgnApECrKS+QFUmbGjwQqCB1bWLirt
	 Blr4qrJ/DoLb1x+gjomJUZvXRDjE5Xe9gwyVl6Ja384y3ZnBzhMteg5S682HuXZr40zhP
	 vo11mTetJTulNq99Y8aDZ9pU9eB0wSGp4S0amlIXAA2E6HgsaAwUuYZEtOwOPP6BfFFxP
	 dADURSfjh/rKU6x/C3m2jnxsk6OUtLo54BCkxQQdd65H/mwmVPsdjSMiqj0zwaXfhPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=ZwgB4NTM;
	arc=none smtp.remote-ip=91.218.175.197
Received: from mta0.migadu.com (out-197.mta0.migadu.com [91.218.175.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA5F606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA5F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=ZwgB4NTM
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4OhCPXtJoQ4UZs3dQxgp2rGx6FQ7BwdoarrqG+bFX8U=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796049104; v=1; x=1796653904;
 b=ZwgB4NTMofvtUFmRM4H3a9V8hjNupI2XFgJfWDg8lTGWqYsokAtUu6L1p/rIjYMK2ZCO6aTC
 lZgiT7pv028spbD7BGziyq0S8j880bwApH1CYNj4Ss3KyGvyZPnP4RrI1iCy/SNgTvD9f7x/SQl
 H1Xt8bnMcOIAERUZXdo5WOqjiKfkYE8AAwWJknFnWaoJEfMe/1ksUWDgJw7v3/fIqGSChYxLwSD
 doJ+zraWZ4mtGa3I3xkFzhlKEu2/d26hWTrKl+W7oEyClcaGXK/pqcIhr58Xmgn0bZtI8BVTjMg
 fw7pWubQmtnXlJxCfu30tZsJviajJC7cKc/9gfgtEmhzw==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 46394940f25fe597;
	Mon, 30 Nov 2026 14:31:44 +0000
X-Mizu-Trace-ID: 46394940f25fe597
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 22:31:39 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Dongliang Mu <dzm91@hust.edu.cn>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] docs/zh_CN: cleanup headers
Message-ID: <aw2IyyEt1Lg42feA@wyuan.org>
References: <20261130092246.922704000@wyuan.org>
 <a0dde413-48a1-4c4b-a2a7-c87c55672d8b@hust.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a0dde413-48a1-4c4b-a2a7-c87c55672d8b@hust.edu.cn>

On Mon, Nov 30, 2026 at 10:25:37PM +0800, Dongliang Mu wrote:
> 
> On 11/30/26 6:01 PM, Weijie Yuan wrote:
> > As discussed in [*], the Translator field (and related ones) is
> > repetitive, redundant and difficult to maintain.
> > 
> > Let's remove them to make our source clean.
> > 
> > [*] https://lore.kernel.org/linux-doc/87o6cvrs27.fsf@trenco.lwn.net/
> > 
> >   [1/2] docs/zh_CN: remove translator-related headers
> >   [2/2] docs/zh_CN: remove Translator field in header template
> 
> @Alex, this patchset is ready to merge.
> 
> Dongliang Mu

Thanks!

As mentioned below, please consider giving priority to applying this
patchset just on top of fb8372eaeae0b first. Otherwise, I'm afraid
conflicts are expected to occur again ;-).

> > Changes in v4:
> > - Rebase onto commit b8372eaeae0b ("docs/zh_CN: add clang-format guide
> >    translation").
> >    [ It is possible that not applying these changes on this specific
> >    commit is likely to result in failure or conflicts. ]
> > - Still remove "Copyright Chucheng Luo 2020" thanks to the ack from him.
> > - Remove newly added ones in recent commits.

[...]
