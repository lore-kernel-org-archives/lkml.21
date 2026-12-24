Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097756;
	b=mCnVo5tHcONSFG8sZ4po+mC+GsEh6SUZeLxKKC9auJ3RnrUr/1KdWdvbabRYvu9pL5Rw
	 WfNnJfgQzgjZRgJWTmKSyI43iHIte+UYoiThkc23sDyCIuiWhFBzGhsx3sU3E39aGCDEX
	 bsOsy0A9xt1Eda+ItR3mgEbvkXSXineozPwqwsdl9kHjgHcZASakflU5aqSE1a4yUFQG1
	 oGpjkNzq+v6E7F0PTzrK8ImhjD9/vydUJLKoJ6oiIHYkOydbf5U2WdaCB2XE+bWInQ0/Y
	 lpU0zdhdHn5cFqgNj/CnBxTEUj/8yaD8RN73LIspQUdX7iDYYxfyZPK6SPGSf18MIfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097756;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KFoOG9dS2sKI3yJXddylX9lDPp7gMbCK6q42Ex3XNtk=;
	b=hYd1+hx+H3cwwzGmZ1BGNpR7wwTW8YTSVtEyHHDkq/z87ll/Mt8H9l1zouOGjHjXGoIZ
	 4VG7KXdBOZdAhgNme/dPgJXHz4Cxv3diujwFgTZHF7bLOtKBktoNR8rmd4ZKZXkEzssIm
	 XDaI7wht0EjigJs4IrULSNzgcW8jyIJMj5azerEzP6sozs0udFwkAHW+h72V8Dr8o8L2C
	 1FXZE8wYQxDULn3yI79/p94/bmHD+d8zPCS7HgZy1hox3Ax9GbzuQceIXbhWs0FpYft+9
	 N+lbM+BKGCItZsRDDGwa9UdoRsPRX2l6Nby5Dw0zQhKgEVgy75GUcMWe7DC11PvImvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="mZrt51m/";
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E957C606A31A;
	Thu, 24 Dec 2026 07:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E957C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=mZrt51m/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=mZrt51m/mnrilIENn9Gy8okJuOv/wAbp6Z8frw4BlnvKDo693s7/6W6VfoSQDBXm7zCIdo1dkl3N7
	 34QMYR4dNIPZwQ64Zg+nqf4h30m3VtVBNT0lD75cFJYEQ3M+a2t04HFtELqnyC3FGg9eARwwDXLtng
	 EtCUFgvcQWe1QNHE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b2ccb56916-f9561;
	Thu, 24 Dec 2026 15:35:51 +0800 (CST)
X-RM-TRANSID:2ee86b2ccb56916-f9561
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.1.41] (unknown[223.108.79.100])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b2ccb54747-f540a;
	Thu, 24 Dec 2026 15:35:51 +0800 (CST)
X-RM-TRANSID:2ee26b2ccb54747-f540a
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: andrew+netdev@lunn.ch, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, willemb@google.com, pabeni@redhat.com, horms@kernel.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 linux@armlinux.org.uk, lorenzo.bianconi@oss.qualcomm.com, nb@tipi-net.de,
 thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, yana06070@163.com
Subject:
  Re: [PATCH net] net: stmmac: dwmac4: don't try to dump extended descriptors
In-Reply-To: <20261223153712.1605730-1-maxime.chevallier@bootlin.com>
References: <20261223153712.1605730-1-maxime.chevallier@bootlin.com>
Date: Thu, 24 Dec 2026 15:35:49 +0800
Message-ID: <20261224073549.79c80d1413fe9744.reply@cmss.chinamobile.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Maxime,

> -	} else if (desc_size == sizeof(struct dma_extended_desc)) {

On a 512-entry TBS ring the last line covers bytes 16368-16399,
16 bytes past the end. With your patch it's 16352-16383. The DMA
address printed on that line doesn't change.

Traced the offsets in userspace with the driver's own helpers.
Same result with STMMAC_TBS_EN set or clear.

Thanks,
Xia Yan


