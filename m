Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813829;
	b=PacvoSse25U3faAysPXveQljgPSciwAzp9BNDa+zomMiXOTO1K2IhwQ5SpscU7MxrUGn
	 hX+sji3SgdzotRV2VAYcadGNKtHZMcz0U+sEZSH4llzGB23qBaVpQbPUaf+/X56Fh9NwK
	 e1zKwWIE4nIvDOAJ/JGw83I5lETOV48ID2op5yrS05tsxbgD+FZEwDAvs2MT0UNFg5x3F
	 9xJUZ136FjudZv3rJ4NQp+iEj0qPawmj9f26efx26XNUDp42+w6ddKH5ASs8RYtLmQ/de
	 m+DzhW44/uaY1BLIR1RISyKuw9a8uuPdqrNUjql7ir9gvZRJm2luId1GL/GIaeeyetg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813829;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=29Ozb/g1PQFchHYXWVe1OcCgdMnhzfmyMIK0hY2ZcUo=;
	b=jy/CDzIWMmVbkZfUwWXGRRxeSLoZu5bkSjPvuKhc/ceSupDKMY6IHilItvhNFAZmGlza
	 g45Ci6N0ChyP+WueVMKq+tV/VSlI0DEWEYd18y9e0iwJghkNL211DusHebSghumno4khX
	 +8uNP1tioUd7BMsuTPt3BJMggid3h5Xz5UPxf5oTs3OFIJvG4bUN+1JK7qRR6lJAgqQ6u
	 f3enHyByfnlhM6D9WxY2tiVV7VmgNlGAH661btHvyZoy8rXV4QsrjfneLYxGujO5kqewW
	 rDDirN3RPcF1V/ruYQ8N0hDmjwPSRQ+lEwAXYqnAb75XfiwnwY9CojDadYjluub7LSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QxW05iVS;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD8B606A339
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD8B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QxW05iVS
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2AF4A4E4192B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:57:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 00579601DE;
	Wed,  9 Dec 2026 10:57:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3020111ED0A3A;
	Wed, 09 Dec 2026 11:57:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813826; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=29Ozb/g1PQFchHYXWVe1OcCgdMnhzfmyMIK0hY2ZcUo=;
	b=QxW05iVSLSzzLw/xvls3B4fcMlAaHSXdAdGt8gXo9VYRTbCfyxA6EaCQ5f3S0V6bSjiw+H
	r1AMy9SKlP2FYq9HJ2kNEac3AhHLuaRc8HCXY5vv2LjTWnJgruL/iSIgaHL2pLyC8eKURh
	8UMZnch+tb9EqSYt35Z4PABku/BxjIi27GpweP60ia6Mvno1d+KdOqq+bxnwz9S3Z2yKQf
	3eLp4PQgH0OMVziA+ls+d5oS/TkbpnfSqjruFrTSnE8THSB5b+jxNohJV8gJvZY5O/av0e
	W7vrYLHLGFtWhPXuNJTKmBD3h8MLZDWN+q6QDV6XIDt7hfvj10ygNh8gQTPUQg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Kyungmin Park <kyungmin.park@samsung.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261205-submit-onenand-oob-write-progress-v1-v1-1-dca24721ddf6@gmail.com>
References: <20261205-submit-onenand-oob-write-progress-v1-v1-1-dca24721ddf6@gmail.com>
Subject: Re: [PATCH] mtd: onenand: report OOB write progress after
 programming
Message-Id: <179681382501.2410270.8738639508497784344.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:57:05 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Sat, 05 Dec 2026 00:16:37 -0700, James Hilliard wrote:
> When a page program fails, a combined data and OOB write can report
> spare bytes as written even though they were only staged in BufferRAM.
> With pipelined writes the count can include the next page, for which
> no program command was issued.
> 
> Advance the OOB count at the same point as the data count. In the
> pipelined path, use the count saved before staging the next page.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: onenand: report OOB write progress after programming
      commit: 05870dd75440824ca1f816e1678b2abe30cb1f99

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

