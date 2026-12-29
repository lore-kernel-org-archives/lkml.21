Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556922;
	b=yKloOM/PK5suiKZkJrc1AzDMQEyokFPOG6LOaEiuU6NqmcaYU2/idLvp28vUNUkLF6Cj
	 pv+oWxXnpTaUQydobOV7PG1tuXf7veQij8E4u1OZLBItAQ4xXUrGMxF8Rk0FgXdDwFONa
	 DPVf1Ap4rPKA1JuQWVAYLwUeXD+iMtJKU97E69XBQ3ieptY8gdpqIQh8i8DGwkra9uDUE
	 pvvvPWTSNSPGfQqw7pqtb8VEMl2HMNEDY5t3RgbsgPfXBgMtXfz6TO32qEQf/RqWsUL6L
	 m0aDOivJsi34GAKEnvLmKJL4gQniweQJsQVbQ017upHJX+g0JhwlI4CrVP0CnYPtLAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556922;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vKJS0Sd7WYeLiC4fdtEcfFKJHRpm4so9ujUcU52qJyU=;
	b=rixXEMyd+8qOrX7k/t6X8V8LCKTELI6Sw2fn4ndli+6gCil7DI5UcgvP3wxNPqKk5O12
	 c5eLHUNiBJeFduAPq/pT48uqce0vHr7ySXqB2PMsrIxM/l3oFX2stMPBNyRBPN/ruQnsN
	 KboylMpntCDsEcHUA9ojV8pEPE9jbvv6q2wZgcfEP0ue053xRzmzb33fI0mjKUR5UXJ3o
	 xMGH0AVgpHLJSsFBGLknsshG8OoEULJ39gxjDqLGuJGG35CDyUpDhWdao87VNQM/bHbaY
	 n+2+wx5x9TAjZGJTUKlRzJ8lr5cFog2JlpgMn3rK2Ec14XCbaAgeHt8kZz4OX7R88ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=H99KdNmF;
	arc=none smtp.remote-ip=95.215.58.55
Received: from out-55.mta1.migadu.com (out-55.mta1.migadu.com [95.215.58.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5002E606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5002E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=H99KdNmF
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VaQlomkKyth3rXRgKfk4UJk3qjDnSXeWFHjYz/nY9Ak=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798556919; v=1; x=1799161719;
 b=H99KdNmFTe0hjmMr1DkGwXQGQohDlPbUdGQAukfinc/dJvM7mgfIRg9BDF1F1/EUdU+SCyLP
 tLXTvNiCClu+LaUKPMCKZ+MKo7g+eZ4ybTXRSIFfGsxohfkoiLMx+NdzIe/i6LXJMkpmd2xO+0l
 rzLyMibviQnSVbvQo67YZZDpQ/z/W1Vd++FLXgc1YZk1CivfLqFuk/CC/2OyY17FKOKboIkk4i+
 NrRXeKD9VIsiq3bEMbhJjAwT09CJqETZZHo3WFTom0sLcKw8JYfQU7sg85TxGQvXsfVoB+5FP6r
 cH6bl0K9BfFnh4zZe1tgBwjOvuCTR9yHM0D7iNerbdpOg==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3a6405ee3c8449ed;
	Tue, 29 Dec 2026 15:08:38 +0000
X-Mizu-Trace-ID: 3a6405ee3c8449ed
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 23:08:34 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Yiming Wang <yiming050305@gmail.com>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Dongliang Mu <dzm91@hust.edu.cn>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs/zh_CN: Add locking/pi-futex Chinese translation
Message-ID: <azPM8vJjV7c4wX4J@wyuan.org>
References: <20261205215929.97891-1-yiming050305@gmail.com>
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
In-Reply-To: <20261205215929.97891-1-yiming050305@gmail.com>

On Sat, Dec 05, 2026 at 09:59:29PM +0000, Yiming Wang wrote:
> Translate .../locking/pi-futex.rst into Chinese.
> 
> Update the translation through commit 95ca6d73a8a9
> ("docs: move locking-specific documents to locking/")
> 
> Signed-off-by: Yiming Wang <yiming050305@gmail.com>
> ---
> The initial Chinese translation draft was generated with an AI
> assistant (Claude) and then reviewed and revised line by line against
> the English original by me. Verified with scripts/checkpatch.pl --strict
> (only the MAINTAINERS warning about the new file) and htmldocs builds
> via tools/docs/sphinx-build-wrapper, both full and restricted to
> translations/zh_CN, with no new warnings.

Sorry for a late response. The reviewers' bandwidth is indeed
insufficient nowadays.

The patch looks good to me in general.

>  .../translations/zh_CN/locking/index.rst      |  2 +-
>  .../translations/zh_CN/locking/pi-futex.rst   | 99 +++++++++++++++++++
>  2 files changed, 100 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/translations/zh_CN/locking/pi-futex.rst

...

> +为什么需要优先级继承（priority inheritance）？
> +----------------------------------------------

Nit: Priority Inheritance, uppercase. But don't worth a reroll only
for this.

Thanks.
