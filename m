Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827250;
	b=P+PUaccmd2s69OFEBnVCqXq97kyY/VDZrvPX3sjDWkiQMpPICrQkfc/9x03GDUqRhOhv
	 7ByEAusm/SlSdgSSMVXbzZoYCj9qNXrLuasSO1BWrzWNBbkC8DJrVr2IHeeSeetp6gJ2l
	 vjXF0OtrYDHNCWcmH2L3y7VoOtmLESICmgKQdEIlRztAhC60r4OGOVEB9XX0scUuAkAL+
	 RukVfo9A4LmxuVO97vGA5QMbQLOBCXjRCkQt77ZMZhKhHiVssezuv+NkQ49eSe1vilXNc
	 vyA/1OYuqu9cNAgY8G1l8iP8OOowea3fF78mxrUG/AmQr6DUV8HNK/Yy9cj20xPoA4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827250;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=GiixmWIrTwLHpSyJKKxrpcG412E+mbZggq47nz+txpo=;
	b=xl0Gi2z5ocICt7QC0eHenKq5UZqsU4wM0SbjJPwQ2kDQo0V0zofKyvg+7Hr7kEzavLOE
	 mucqQ0/CuJsvsplfY1lbaZFxjY9aE1kxPGZjCGZEBDxElYuRYTKxfrfp0rUo4NdDC6Cqt
	 TO9NwoV7MQ/2otx63SUZFuSVuNRo/YKo6fLzRBIyXp1d2LFxEqAPfDuasqsRrDDQNnWoJ
	 rlXKlbNEvwZdLGnC8OfrWpiMbLdreQAkXEJLWoNCcQOyFQnwE1XHa41amXCli6lWgM/9H
	 4muvBtXnJCZEyfrjJVUjprC0K2aNclw0kaONUWOMxow0SgTi9Dq2G3TWWcqQI93UYfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ef39DCrO;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAD2606A687
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CAD2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ef39DCrO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BF64B4E4192C;
	Wed,  9 Dec 2026 14:40:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 75D4D601DE;
	Wed,  9 Dec 2026 14:40:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4093511ED1A17;
	Wed, 09 Dec 2026 15:40:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796827247; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=GiixmWIrTwLHpSyJKKxrpcG412E+mbZggq47nz+txpo=;
	b=ef39DCrOeQF2PoXuvZ1KJcDVPe37/RXD+KHEHxMX4teqo/qf55vlNbIc9p46c9ust+eaUy
	ePDFnJXgE1nWpYGdV2WrPBGe6+hslqV6d5VQfBqpZVTlWpgvE+4pDTMBViwV+7yTJ0aTU2
	PKBAlNr+kJ4XqPwFES2kh8+FEuKkedbBIwI2Odi3CrFGGQWgTBPjgjqlxaFsofMg5rICdq
	LWO8MGSYPc8gDtQneYqnI2dlwVtXvMkerjwal0RW8lr/Rg4rFgVwSSJ1uIh/RQGg3VrFkl
	asCYn57B2Yl+4Hvgzgq2wJnoa5lvA1os38BMojDDw3ro9t6G2U9MB1FhAT/zYg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,  Michael Walle
 <mwalle@kernel.org>,  Takahiro Kuwano <takahiro.kuwano@infineon.com>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
  Alvin Zhou <alvinzhou@mxic.com.tw>,  Cheng Ming Lin
 <chengminglin@mxic.com.tw>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] mtd: spi-nor: macronix: Improve general support
In-Reply-To: <20261208070627.3238067-1-ericyunlinchiang@gmail.com> (Eric Yun
	Lin Chiang's message of "Tue, 8 Dec 2026 15:06:27 +0800")
References: <20261126-macronix-upstreaming-spi-nor-cleanup-v2-0-672a59abed62@bootlin.com>
	<20261208070627.3238067-1-ericyunlinchiang@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 15:40:43 +0100
Message-ID: <871p7q34b8.fsf@bootlin.com>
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

Hi Eric,

> Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # patch
> 3/4, MX66L1G45G read path

Great! Thanks a lot for the feedback, much appreciated.

Miqu=C3=A8l
