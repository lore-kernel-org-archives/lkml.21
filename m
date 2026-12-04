Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420062;
	b=iEnHnZ838gSUtENtcpXVGSYZqxd5XTT37cXcuga6efi4SGTgkAeW9adw0v945/dwVtc/
	 69rtLH7YjnYMgh2v1BulgKhfx8bFluFDZnxGqWU968Rh5pR2+4nIYGY3+9O16ZoOAjzer
	 sutQcol4yjVp7T6xuisbQ4Vi45bbi3/u4SXdxgWsgsv6F/as5z5H6K7Mh+NnNk2n3Csce
	 bUybsEOPL7dwB3S0PuSGrCOplBwBtd8M4Y42qQ821qvrrbDccN+vkK8NudjlaXk4cgvmt
	 lgPLj6lSuT/+AHhyJpVFNwvzWn5xmK3hJpSIiubrFikpuj3pr8SpWHdfcBmAbqsxpyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420062;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=B/aoN0GoWFW2QGY1nizOFz+0VzaigtTVyKe7/YNUTxU=;
	b=Ci2f9O89Z1AIbUXyYkgR1FYktDuAVHefZyxAwm/Kpzc72zCPvoQffZXh5qhP/BdPl6f1
	 5SLISHaQdDMFLEcM7C9S4FJtJhn7SrKNTdoVfs8mO1dzUf/trJp/THuHWgQJPN7w5Dg5F
	 NV/qBA3N/fDj877UqDktLR7LqDN5Qw75eRhgLSUqIPw8lCjJDT15w0Dr5INe0Vux75YRt
	 g4YoYSEIwlXk3/og4jPN4ia06T2XB0O1BGQBGbqwftgYv2opkaCBmJ63lxsVUcOYHZHtn
	 /1k2n9hpG6NQRT9O9JMe5U3T5hhUOe4Q7ocdwfBjhWemNStuRUZnZ9YoK0CH1BXsQdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="YbUDR/Qi";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216E5606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216E5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YbUDR/Qi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id AC75EC026DC;
	Fri,  4 Dec 2026 21:34:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A88DD603C4;
	Fri,  4 Dec 2026 21:34:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A1F8A11EA1870;
	Fri, 04 Dec 2026 22:34:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420059; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=B/aoN0GoWFW2QGY1nizOFz+0VzaigtTVyKe7/YNUTxU=;
	b=YbUDR/Qia2ntxqp82LfWbCjFQS/yvYEO1Ccd1hTH3m6clCr6qMdITzbgpHI3VIQqC2sqJA
	eLMnsKQh1+htx65pGVjRy3XLs/hwt2CdXznovIkfZSqYekYbEhrIyioqhGbJW++WvJwgEC
	47ebZfz8dF0j6P5hVr2m6Rw5I8CdPTd3NNLBsCeUqbX/hZkpwmITH3e/NktGk1u8hsAR6U
	dUCdPpy9ZPAobGnAgrDcjK5G7HXIN5uErLPlBxP7uJycyhFowCj9xTKqif56F67mM0YgRE
	X54nilDy15P5Q9dRPgPmkhqAIc9HedYlRkRviS5L0/g7Awtiev3dQuzJi7wBkg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>
In-Reply-To: <20261203040615.73775-1-pengpeng@iscas.ac.cn>
References: <20261203040615.73775-1-pengpeng@iscas.ac.cn>
Subject: Re: [PATCH] mtd: nand: mtk-ecc: drop inline from
 mtk_ecc_wait_idle()
Message-Id: <179642005504.1379194.4660928345640950649.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:15 +0100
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

On Thu, 03 Dec 2026 12:06:15 +0800, Pengpeng Hou wrote:
> mtk_ecc_wait_idle() is local to this translation unit. Drop the
> inline hint and let the compiler decide whether to inline the poll.
> 
> 

Applied to nand/next, thanks!

[1/1] mtd: nand: mtk-ecc: drop inline from mtk_ecc_wait_idle()
      commit: 2b67775ab62b3f38a9400d1483e046c99364eb0c

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

