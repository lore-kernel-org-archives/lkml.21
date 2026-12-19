Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.85.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669038;
	b=CGGe7FfBp/tYOk52DNGVj3Hp0Ci+qcrNWeNpgl0+XeYIOHgEIn8ngwQWUtFEOoQtA2lF
	 H2USTEAcTnU2OjCrNJPsXQhu391TEqU0veoug45VIUcf5FZGx273C5z/hXBVtUJ49uk6D
	 H/uJPPniR5I8L4kEtk27BOdyYOt2Cjb32UkMDh0YiQjLF0Do3JmikJlleeHn3IPdPAbwE
	 Fb0SxMnLKM1SkhqXAA9ipHwcWPaDRjDXQeXtKQdQtTDWmS9EkGRUUVq8G6oizRdQEXzvC
	 IDasW56iXbx6+KAxCB+yZmyXanroHXAM/ftA6GLg0Kq06AdVePrSrJ4T5904UXDI1yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669038;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=2OsSz3qeS1XzSiN8Ht3EtQhFPSk+8CmvykZaYP7oI7s=;
	b=JrI8d14X5fXVLBXiCMGY9rbTJtxSe0kK/6HJBxItm1W9/x0ggzv6rRMU/X/aXF9lJk/V
	 GMmLFMVusCEELaPb17YgaEXlfMfJc5CvrCs/T05gI0rbdEvK2r/iGcBdWL+riWXD1HiTC
	 3dGArE++mGy7OkCqOhlrfGBAPsQAPO24NIGzGhqLBU9Ysh3j+3CtRpD+8jv701ksi203q
	 MYDos+QotMT2pMzruBBbmHdDMBwkz2tlGEii9IQB4kQsBS6X8b8EuE6ogGp7CS5gjvatz
	 axDvSjguXDUoOI3oS6npy2WXFBiJAg/T6lhKhIPQ7RPj8rTwIbQd+MNqbbL+gZd/uvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=danielvonmitschke.com;
	spf=pass smtp.mailfrom=em901383.danielvonmitschke.com;
	dkim=pass header.d=danielvonmitschke.com header.i=@danielvonmitschke.com header.a=rsa-sha256 header.s=s901383 header.b=mQSm3nqh;
	arc=none smtp.remote-ip=158.120.85.99
Received: from e3i355.smtp2go.com (e3i355.smtp2go.com [158.120.85.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C23606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C23606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danielvonmitschke.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em901383.danielvonmitschke.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=danielvonmitschke.com header.i=@danielvonmitschke.com header.a=rsa-sha256 header.s=s901383 header.b=mQSm3nqh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=danielvonmitschke.com; i=@danielvonmitschke.com; q=dns/txt;
 s=s901383; t=1797669035; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=2OsSz3qeS1XzSiN8Ht3EtQhFPSk+8CmvykZaYP7oI7s=;
 b=mQSm3nqhujKB9XpnLLTCYjNCWmeJi+Iiahdkvq8MpMwbV6umywvrzqQck/AX4xtSTPZWq
 NvOUHX/y0KN9XpBpacvUSCkvQhWl9Z+nOZpylW7osardhEasrBvAE4dTAHjMXIeqtBlOzCN
 ahxuqlEkkr2yOumCDlqBxX03PlMgSjzFWS7Qt3HC3x2LXclu50Mrv8ckaYwuKGtLQ/0r19x
 1fD5vLcJZ/AuGAvN7+cCwvRh8j6vPk0m7UcqeKrQcmiLt7C2SVotZnr/7yPIi1vNnqqBypy
 ZEOyDrI8zUKzbgyuquh7kAcL6fY2dbwfqNOcOOHazbtXJT8F4m3W2z1QlAHA==
Received: from [10.27.245.57] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA512__CHACHA20_POLY1305:256:X25519)
	(Exim 4.100.3)
	(envelope-from <hello@danielvonmitschke.com>)
	id 1xeppo-AIkwcC8vRyt-mzt9;
	Sat, 19 Dec 2026 08:30:32 +0000
From: Daniel von Mitschke <hello@danielvonmitschke.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Takashi Sakamoto <takaswie@kernel.org>
Cc: linux1394@lists.linux.dev,
	linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] firewire: sbp2: use coherent DMA for the management ORB login response
Date: Sat, 19 Dec 2026 09:30:29 +0100
Message-ID: <20261219083029.57895-1-hello@danielvonmitschke.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218125708.GA218384@sakamocchi.jp>
References: <20261218125708.GA218384@sakamocchi.jp>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 901383m:901383afVN8WO:901383sTsYH_mHSs
X-smtpcorp-track: P6V7Wwd5W-OB.LlKVbfzdO_S6.8Zt7lQO3YQA

Hi Takashi,

On Fri, Dec 18, 2026 at 09:57:08PM +0900, Takashi Sakamoto wrote:
> Applied to for-linus branch.

Thank you. As promised, the v2 test on the Flextight X1 (Raspberry Pi 5,
BCM2712, TI XIO2213 PCIe FireWire controller, 6.18 kernel with the same
change using kzalloc()), same procedure as for v1:

- insmod (login): logged in to LUN 0000 (0 retries), INQUIRY ok
- three bus resets via FW_CDEV_IOC_INITIATE_BUS_RESET (short, long,
  short): each time "ORB reply timed out, rcode 0x11" and "failed to
  reconnect", then the fallback login succeeds (0 retries), INQUIRY ok
- rmmod and insmod again (logout, login): ok, INQUIRY ok

No warnings in the kernel log.

This also answers the open question from my v1 test: the X1 does not
answer the reconnect ORB even a few minutes after a power cycle, without
any prior activity, so that behaviour is the device's and older than the
patch.

I have not tested your core-transaction.c patch; I can build firewire-core
with it and run the same procedure if that is useful to you.

Thanks,
Daniel
