Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813421;
	b=sk4ofiJTdk8HkCGMjClZcnpqvsHx2S1cFFXNaN1Mnz1MQpnzBwZ+XwrF014EZVg6PEYh
	 ZC9w80BzjBrQ+XXhjEQQMOvYfwuGoM8E2TRboUDnrZ7TcgSdCWNRXKowkDif4U8ZxSCoW
	 Jl63DG8DTjgVGSehHXOtpbP3pYQqPqk7N4/rBQcz2y5BIkn0NKNKx0Bl2LEEc8VEN5Emm
	 G47runUrkQ9dXMKrcyF0Onezrf1qZsm1I1uwmcAZvFDvJw9XpnA17r/yGTbl8AIdcT51D
	 LEIW/1kA7AeWbbbaYBXgLTV4k3GC3++9kKsIadm/knIcJVzOjplsfQjfzqG1lmS4gQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813421;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=rzka5HI9nuPzOa/4T4ME+iXd1Li65l9fMwm+h8C/Urc=;
	b=X6V5y6GfvYC1RySYdvIrxNyH8grmqFv1bvl0zp+RTWIXhoM8kirSh1NjQVZQM0sUcpo4
	 7icO8rQH2kW/ms7GjWsuws5teTlgY/luV1xQXwr+MzCakwGaDy4we8tFcA6mhn/8ya5WQ
	 uhig10AEcXigsbFGzYH4s9MqGPhCAylUgBzzudX0GgC6/v227leR5B7x7TwaCYVjz7hgL
	 Y2FvZvTw+SyOm1ib0T29rMCyrAi1J+qMUIq2ZNP6G9rMzM2Dau91UQI08WmSLyoJXyI/W
	 YD3Tad1hAnqldFF9AfFofKYAvvg6IR4oqhYO36ZIBPAYU3X+rvdbbCPvtUbfhLGudGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jp6joT1O;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61036606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61036606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jp6joT1O
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 071954E41925
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:50:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C6FFB601DE;
	Wed,  9 Dec 2026 10:50:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3AC9611ED0930;
	Wed, 09 Dec 2026 11:50:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813419; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=rzka5HI9nuPzOa/4T4ME+iXd1Li65l9fMwm+h8C/Urc=;
	b=jp6joT1ONfrDzt5FLOM5FLzNCdF7+7DAusL9zNa75Vl9E1PVF1aDRMxVT0CoYG0aYGYFAw
	8x0W91IaQlPgHnuEdMI5oIcFSt66bxDGXrPXadAbfo3Ec4uzQoarsFr1b7QLN4CEbO3+07
	gmaSUbIyYNVCBVHphRwikUpVWeKavIdnmRYepTnTSBaAj8BTk20pkJPvSb4AyZqZRniF53
	zrjG7e77H6mEjwFpRasvodSbVFyaoaFaSueD7SO7Keyke+wKd2aLDWWuE9V7K4CyPj99V7
	N5buwqhqcgoVVfL9qJ9xnVzA7CM5fKdvkePkpR0NgD+xyw7cUDb77TWUtq/afg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Michael Walle" <mwalle@kernel.org>
Cc: "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  "Pratyush Yadav" <pratyush@kernel.org>,  "Takahiro
 Kuwano" <takahiro.kuwano@infineon.com>,  "Pawel Zalewski"
 <pzalewski@thegoodpenguin.co.uk>,  <linux-mtd@lists.infradead.org>,
  <linux-kernel@vger.kernel.org>,  Uwe =?utf-8?Q?Kleine-K=C3=B6nig?=
 <u.kleine-koenig@baylibre.com>
Subject: Re: [PATCH v2 00/10] mtd: use desginated initializers in
 *_device_id arrays
In-Reply-To: <878q21bili.fsf@bootlin.com> (Miquel Raynal's message of "Mon, 07
	Dec 2026 09:28:09 +0100")
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
	<179642103092.1389060.13262569812862664505.b4-ty@bootlin.com>
	<DNECQL9PIP32.12J7AOB7WS4LO@kernel.org> <878q21bili.fsf@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 11:50:15 +0100
Message-ID: <87bj6u4tjs.fsf@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

On 07/12/2026 at 09:28:09 +01, Miquel Raynal <miquel.raynal@bootlin.com> wrote:

> On 07/12/2026 at 09:19:30 +01, "Michael Walle" <mwalle@kernel.org> wrote:
>
>> On Fri Dec 4, 2026 at 10:50 PM CET, Miquel Raynal wrote:
>>> [02/10] mtd: spi-nor: Use named initializers for spi_device_id
>>>         commit: 18422f2d11f9061aa7c9c7ecd0f9c2df41ba9a33
>>
>> Actually, I didn't want to pick that one.
>
> Ah, sorry, I'll drop it.

Done.
