Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631233;
	b=XzgLyhOo/FZjUxdIaaU9IYOS1iHyzq6BPFDMQkWGuAww07Psi7NtRfNWZuDZhYdQnPWR
	 bnOe9sgCy2ZFkX3x6NU1ykgfjGIP7jhJSw/Rt6HCDSYMEM6NBMHNKa8YXbQKqscE8yyiq
	 uK7k3WLq7rSVUHYK8HPOPYK3EKWNVgSzEsv5ECzbO6B4iIWZCOrJlC9Mm3BYW9cfyLzQ1
	 HpoSaz6siDhc3ulthKBIdq9T6HjPB8pWFoWHR6gtq50NdEGOmCIDJtGrQmEX456OgJkUW
	 gBP0m5d7fuMQOx7UCyJPcYyCJAzkw8JRCGJhxFuz4Uo7zZkWHOqheKVfxexsO/k1yAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631233;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Vk33KIXt5oGQR8skEWSxMtPvqU6c9u0Ev86eKrCaNW8=;
	b=nGMJrl3hz8OpNSOwjNeyVq23wbsWpuAYo7OfRXOvTrM+KJ9V4D2U/PmNIRkEzhJdcFtA
	 hDpB4slkB3PbjnYyEnMrN3Iy80kbLBPsMZ8HcBNel1RsKlNeOsoawYJBWKSS+YX7K9eWT
	 sbeugkbcFlbOD+LCdgXAz1ToumQL4mQPxKCumZeKJVT4Qy2FjVdvqMce/5JeosTjXuQ6R
	 U39TPolnyK0q0uPQkgX12c+ko12rWAt0FEglzKWKi5RW+qFvaBaGLKFohLCLM8SnPN23g
	 hiPh2JHHiUxXByqO+N3RInCKs1YZR7MXLtWcNVWzUoRSGNeDsJvpMPVSpvM6X4aBAkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=rbG1OSor;
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (mail-244116.protonmail.ch [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087FF606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 087FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=rbG1OSor
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796631229; x=1796890429;
	bh=Vk33KIXt5oGQR8skEWSxMtPvqU6c9u0Ev86eKrCaNW8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=rbG1OSor/j3O7Yo751rHOKJ22DFQSQVAWjvTmgYKIZcL8CERo/soZafpXZBL/N/FL
	 vBKHQnReBNgKgyT/mY4qrNY50lLk7JNYaKmNAYGvYDZJtI5bhKQfbSQbjrul9Z+DyO
	 iIr13q9YygYnvONftuOnhISt9fESwb5IVJRLOfCKdoPVVxy7p5WxmOj7HEKrzNAEfZ
	 6a4JIwgbugbvb3Hin/FOo46yVk2gzE/KqTmMQxud/KQtovuxk/bDjPflsfmUpreUQO
	 S9TyraudPjDLVfN9clXZO1Lycic6mrxcdSd3N2BIZwvTDftvXnYdvo5S1IsFCh60ep
	 7IAW8PPXx9QwA==
Date: Mon, 07 Dec 2026 08:13:45 +0000
To: Robert Ijtsma <robertijtsma@gmail.com>
From: Sergey Lebedev <lsa.uz@pm.me>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans de Goede <hansg@kernel.org>, George Neacsu <geocausa@gmail.com>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: i2c: ov13858: clamp minimum analogue and digital gain to 1x
Message-ID: <20261207081338.25332-1-lsa.uz@pm.me>
In-Reply-To: <20261207-ov13858-min-gain-v1-1-92e5063f7846@gmail.com>
References: <20261207-ov13858-min-gain-v1-1-92e5063f7846@gmail.com>
Feedback-ID: 113843758:user:proton
X-Pm-Message-ID: 4ae9c97d4bd2edbdeba33fa48fa445cb6f82d879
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

Hi Robert,

The 15.5x cap is no longer in flight: it is in media.git next as
0b19af378cd ("media: i2c: ov13858: cap analogue gain at 15.5x"), so
OV13858_ANA_GAIN_MAX there is 0x07c0 and the first hunk does not apply.
A rebase on media.git next should be all it needs.

Sergey

