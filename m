Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588823;
	b=xUu0scq/Bpcq/h6Q5/RfcfPxkzERRU8+hjqoyNP+37kiT8l8jhU+u9+EoDeN3o+p9F9h
	 rpTTKatLMOZ54lgI3XR2tc9m2XN+epMhsTePI2oY3hv+2pLPvg9DW0Uiy/LddRQmmhqsJ
	 Wd6/78SNe81I/z8n77IMPIvtGbHub8QuuIdARXjCBleIMosv/lkunLJ55BLubynR9HY8O
	 ly3TFOCszANKimEc8olFxjBs+lJFu3EbaNQ70w0XKNM8pTcRDnrMx07Rca9poBiSFxUEx
	 hWGjZ7pgODXKlL4tgjBl0RXXRTqxis4elMlPydYcpistSAjKK/7rNCnPaf7gpDLs9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588823;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=ExQih1SSYd4z8G7mlwUumJaC6Ye0azjp7rnvzcgjPmA=;
	b=sbCSYv0etTsf47xY00G4zHmJa/Hf6+MWG3cQN1PdveXOKiElwjpbkvuVEQSlm/I56QOl
	 HWuHxqgKr7aaT3/VElRuKpWYFQyJNwQsRwd9XAFSJQFBjPCE5+Por8mQrh5mbC7xIpwLl
	 4nIYmIq7zxIumRW9oV3as8IzOzaNEVGQyfIBQbe9HM/wZGCPstQM4HAElH9pYiR6TGK18
	 d1OfYosDD66WaR09lA/zlFDmND25GNzVlDZzQ6+it04Hf4kwv7E7PGLQ9BeJvXLlbMg4m
	 K22TQ6RBKRSF/djLX4qfLzNHCNFn+EiO0gywV6arlokpFZoS2ImBz9hnq9QMNo14rnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y0yjVODJ;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14DE606A33D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C14DE606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y0yjVODJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 683AF4E41A1A;
	Fri, 18 Dec 2026 10:13:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 337376054E;
	Fri, 18 Dec 2026 10:13:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 724F6103C1D10;
	Fri, 18 Dec 2026 11:13:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797588820; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ExQih1SSYd4z8G7mlwUumJaC6Ye0azjp7rnvzcgjPmA=;
	b=y0yjVODJ9w8tQpZ1DHKSZowATjsM+izcLVGs9Nv0oA9iwAYwh9eDED8+8olmRmnB3Tie/J
	eE1D3/XwnvsXJRzuOOdya+SEziLhMPZuzasg3zuulnfDdZRBjzTnTVN5ln7W/qbjwgvLej
	Uh5tCjQwbyiZWsn0/VF/oIbmn3B6ugT+vIpivTkoP/h06hZpFIdP0IB7ufdAw92T8HQEVW
	rEjvH9oC0l/1S0c1s9A9a7ongAKQ1U74YoYWOQgxoIpJlZpr1BNmCZuzvw4wfkj+10wfFT
	2J/4qw4ZzfMsJb8nFjQt5Aanvy9hKzSRjY7H0H94mOcN2ubKdusulmvuZKHwow==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,  Michael Walle
 <mwalle@kernel.org>,  Richard Weinberger <richard@nod.at>,  Vignesh
 Raghavendra <vigneshr@ti.com>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mtd: spi-nor: release read lock and yield between
 read chunks
In-Reply-To: <20261218095406.4156626-1-william@wkennington.com> (William
	A. Kennington, III's message of "Fri, 18 Dec 2026 09:54:06 +0000")
References: <20261218095406.4156626-1-william@wkennington.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 11:13:37 +0100
Message-ID: <87fqvuc2we.fsf@bootlin.com>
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

On 18/12/2026 at 09:54:06 GMT, "William A. Kennington III" <william@wkennin=
gton.com> wrote:

> When a controller splits a large read into smaller chunks (for example via
> spi_controller_mem_ops.adjust_op_size() on a slow SPI-NOR bus),
> spi_nor_read() currently holds spi_nor_prep_and_lock_rd() across the enti=
re
> while (len) loop. Concurrent flash callers waiting on nor->lock or
> nor->rww.wait stay blocked until the whole read completes, and on
> non-preemptible polling controllers no scheduling point occurs outside the
> flash lock.
>
> Move spi_nor_prep_and_lock_rd() and spi_nor_unlock_and_unprep_rd() inside
> the while (len) loop and call cond_resched() outside the lock whenever mo=
re
> chunks remain. Releasing the lock unconditionally between chunks avoids
> depending on need_resched(), which waiting flash callers do not set and
> which IRQ-exit preemption or sleeping SPI transfers clear before the loop
> continues. For single-chunk reads (ret =3D=3D len), the loop runs once wi=
th no
> extra lock/unlock or cond_resched() call.
>
> For RWW flashes, scoping each iteration to the remaining (from, len) range
> also narrows the locked bank set as chunks complete and pairs every
> spi_nor_prep_and_lock_rd() with its matching unlock.
>
> Signed-off-by: William A. Kennington III <william@wkennington.com>

Fine, the idea and the implementation is okay. It might invalidate my
recent change in the Nuvoton driver since there would be no longer the
need for individual controllers to call cond_resched() in those cases.

Thanks,
Miqu=C3=A8l
