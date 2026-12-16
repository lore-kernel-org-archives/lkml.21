Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433779;
	b=M49t66FuZJL5L4+9JxV3artXb5sY2tBVXBGBTlVLHMmtScpND9uoj+0ImBcwHcJ8LImu
	 4h8H47IE3nRSOsCpyeTvF022S6jeDc3U6Wk7rqw/kFOfCS5mMgRnEuDK/TCte3WMF6xmm
	 BrsoqXQA4xCZVEbceHXCeAo2fUgEiu63vCIwbfaNn7Q8tj73Vy6TJB25x6KeU5t1ZtXUg
	 BqtIz11N9pLwuQ/iw+B233tB3FU4DMuBYRlTBlERgDwPTEri7bU6ud4LhucfJbimOlap0
	 I9tTNU3Vw/q/y15SBb5SNJW0mTLlXFGuaqO5bCOrAZ9KHCtf2fQVB/+trQnkdk72r5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433779;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=9bqJupmuQTASs8Sa6dY9627Q4Yoyu43eV7jM6IoGOPk=;
	b=l+997RRermWeVZpk7YxOHOXm654sJo9KXGMEdMlBQHBQySxrz/8lj2GVjRKW16ejWrKp
	 DxwQvZcyh8auxbdhH85ns7AtLxv3zY9Su02yRciv8Pbq1rd2qdXTyD5nKd5oWBKiWT2xN
	 NzE7pTWpMsxsRCof8zj0GFelsVqbsQDxIM8pLTZQX3ny8IbCGoa9hid6brwf+yC7ww46f
	 0A+8WWb32T5aqBgOsPNpAC4jE5QN1XHV+VqEQ76tJEFfzs4PthXRPQeiAcc3BL1mCUyGg
	 RlPFwgiyWjYzLXfeuyRx6BhDQpJiRibyu2E2M1bme1k9N/+s6F+z/wXE0MlwKTXlR7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U6Svcfw4;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826F0606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 826F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U6Svcfw4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id F19764E419E4;
	Wed, 16 Dec 2026 15:09:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C3D7D60887;
	Wed, 16 Dec 2026 15:09:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AA936103C1F43;
	Wed, 16 Dec 2026 16:09:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797433776; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=9bqJupmuQTASs8Sa6dY9627Q4Yoyu43eV7jM6IoGOPk=;
	b=U6Svcfw4HjWKQZnN682BdTk2Nnq+7adAvP10ZsjCUebKBeDZSvcAj13Oke0y7UZ8ukouK3
	IyCJlLW6YcQ1BSVa7jlLUVC5KljGxiED//xwI09E7om5c6bXXOPIhH+8HJRbw3rzzvACNW
	rH2EU3GXWIAuqBYuBR5oGNhAOgdX4OyxSxaPU2qBBYM7tZ7OqDLI33pt8FQ5AliOY7HmUY
	GxlKfbPJLDQtCIC2F+d/V3zNDp1r4sSChKrirCL0bfME/urjZ9NJcb94L0KyWvPxhvcwVy
	UfJh0KrdjisAhiMz3k7CZshNuH9MkaiWsyjcZeyscYQIQ+6f1H2CG7q6krLaPA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Teng Wu <gigadevice2025@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  Tudor Ambarus <tudor.ambarus@linaro.org>,
  teng.wu@gigadevice.com
Subject: Re: [PATCH 3/3] mtd: spinand: gigadevice: place GD5F1GM9 entries
 before GD5F1GM7
In-Reply-To: <ayD9v6FulR6A3dXo@gigadevice> (Teng Wu's message of "Tue, 15 Dec
	2026 16:43:43 +0800")
References: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
	<ayD9v6FulR6A3dXo@gigadevice>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 16:09:32 +0100
Message-ID: <87o6al8doz.fsf@bootlin.com>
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

Hi Teng,

On 15/12/2026 at 16:43:43 +08, Teng Wu <gigadevice2025@gmail.com> wrote:

> GD5F1GM7 uses a 1-byte device ID (0x91 / 0x81), whereas GD5F1GM9 uses a
> 2-byte device ID sharing the same first byte (0x91 0x01 / 0x81 0x01).
> Because spinand_match_and_init() matches table entries in order using
> each entry's devid length, GD5F1GM7 shadowed GD5F1GM9 and prevented
> continuous read from being enabled.
>
> Move GD5F1GM9UExxG and GD5F1GM9RExxG before GD5F1GM7UExxG so the longer
> 2-byte IDs are matched first.

Can you please add a comment to the table specifying this? Just a one
liner indicating why the order matters.

Thanks,
Miqu=C3=A8l
