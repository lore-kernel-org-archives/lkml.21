Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632102;
	b=g5kB7AJCxF86AaLqXLZvPFcegRBbL3bo1vjXebxCx/hOpx8Ipf8kkqrLcHcdFsXhprry
	 W5UjnLfjCBwySXGrgV7iV/96tZd0A2WUtgmuwhXcR9OJM2hQ3wXu/R3RgJjg9uBF7Sf0W
	 ScfanggN94PXv7mQPBjm+0vtC81ZvHPstRvK8WG6lsFQjiBFGJ1xmDiG0Wz7L0VjXLR8s
	 rgqU9a2bLsFYONw2Ba8/XemjQbfkd1atXRoTz3bJ0kjMUy7I7cx329THLHigdgeXYtH3y
	 2FM8GRRzYJBm0LmZYKUBpGNr7MMcusy2/a9raIYuswx7tctEN65cW5gt6Ujt71+AnCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632102;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=58ZxzB8r6kvdIGlKkfFoiwPKqqixIZ8+OcSQX4u8Lwk=;
	b=EhaQ3rlWfvI/PMu0x4gjlQyVjbTZRbNEIheWatpO+cN08I6dJt/771aUelS5Lx1ULbfT
	 /DQwzWnxwcZCiygacPqAwJa/e0a7Ku0B5/Gm72F66WXeHrGjDw1QxaRFPP9+EpcGQof6w
	 TVIx8eTaNbV7HfeXRERSJ9JcmnSKOSgXbigk3DzqtBorleqcKIgMseZycNf6EjsiyfA8H
	 BHpr95Zj31OL1hlM1EfT1+oOLqCtMVJ/pXDpkouus1YXIWlLRh8p+gnfirXYcS0hUvSbf
	 cchnYGvcx+xoaPNQ0viTMno9exhhJxB2vUSX/MrQIVtUfkmn+RKntC2WGt4tYs4xOGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xwrVnNHy;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F324F606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F324F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xwrVnNHy
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 8E3811A1989;
	Mon,  7 Dec 2026 08:28:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 557D1602E2;
	Mon,  7 Dec 2026 08:28:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5202911EA1719;
	Mon, 07 Dec 2026 09:28:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796632093; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=58ZxzB8r6kvdIGlKkfFoiwPKqqixIZ8+OcSQX4u8Lwk=;
	b=xwrVnNHytpdmysWQ0IrzjaefLKAsDNhgKNbP9OX0yAZngI7g94aqEzu5XykwV1PA84ftqQ
	cWgUi/HrD4Z8Hl4BbFX07btBj7apfxf9TFnsQ6nOkY7Rk2/HCdzgbz8h1hnv4p14NA6UU4
	jV0Q7dLDL8SxDUbRnuGOvtucg5E9ZmuKWLzj/B8qANxkz0MOzy/W63AJ9EDZeK1Yq/sgRQ
	5/9k90lw4dR3f2l8egOwVSqfsXGOsgErnvGE+qSQWLT4Xxg86ItBAhfUNTefAc9Pxtkti0
	KN2YrAMOweRZID9kr+cx6j6fIaSl5fXirvQu9MRkcLQE2tGNUSN/gTG6xQGebA==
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
In-Reply-To: <DNECQL9PIP32.12J7AOB7WS4LO@kernel.org> (Michael Walle's message
	of "Mon, 07 Dec 2026 09:19:30 +0100")
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
	<179642103092.1389060.13262569812862664505.b4-ty@bootlin.com>
	<DNECQL9PIP32.12J7AOB7WS4LO@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 07 Dec 2026 09:28:09 +0100
Message-ID: <878q21bili.fsf@bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 07/12/2026 at 09:19:30 +01, "Michael Walle" <mwalle@kernel.org> wrote:

> On Fri Dec 4, 2026 at 10:50 PM CET, Miquel Raynal wrote:
>> [02/10] mtd: spi-nor: Use named initializers for spi_device_id
>>         commit: 18422f2d11f9061aa7c9c7ecd0f9c2df41ba9a33
>
> Actually, I didn't want to pick that one.

Ah, sorry, I'll drop it.

Thanks,
Miqu=C3=A8l
