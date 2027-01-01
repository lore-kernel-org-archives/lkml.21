Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844720;
	b=dN4d71wdnNzAZxCemnrqhNnz8F5u9H1HEVdtzbY8xkgTnbc/WxgUkXnd2aME8bxFABUI
	 4NL/VCTx1zRMmGldvG8Jbk0DoCFsFWvvahQaHqAYyalG5rGavYSkj2IiryMC7MRaWTGfq
	 C8y2gJxgJv4Ri+KIm8FyKHf28SRj7MxOVI6EgU+u8fGhabXNRsM+bfMAem9cCFLTpJaTL
	 sMiIQSXpcTz0WEF5MrjyaGJN4q3FgraLEjknRZMbi/AkqSt/EgmcrfXKjcStTkG3pTcal
	 BhsbNG42u6gFgV5CSRN4fuMPha3vfg2f4yJ2P+Pvc+hcuVxqYwe0/p3ofThc0b38xhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844720;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=UpWzumX/gUcAG666bstUux4SkdQH9rUtfiXo/di53kY=;
	b=2Ed4SoF2ub7ENjHQ2HbSNhfCMMp7ccwFKG/vO3BKwtu/ryDN1r7EbWFASu5+bJWyxwA1
	 6iQTUzs9sU3EoKgixgbeCDtWrPLBim+n6vMqN8RUvsF1VMoBVTn5ealARAr/K5kC6FOxy
	 cAYg+e0//IwZnf3Cyf1bMTcntNjMpO9TsjIa6m6rLgFiwp/zAvI2xa+nQT4BuwPbEeQ6f
	 Qpjkkphzq4XyyTOn2XCnJFIftEG0TpXPHRAkvaKmQ4Wdc45+7iFeqXjJ6p1eU+T3Wfr4o
	 q7iiaIAcg1bBfNOjf/xLoDlJTHfU071FNw1MxzAJz8dWbkfyKnuT5zrt5wouIItroBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cRP4ddAJ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05758606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 23:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05758606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cRP4ddAJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BEEAF1A03D6
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 23:05:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9507D608D4;
	Fri,  1 Jan 2027 23:05:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4620F11550076;
	Sat, 02 Jan 2027 00:05:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844718; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=UpWzumX/gUcAG666bstUux4SkdQH9rUtfiXo/di53kY=;
	b=cRP4ddAJxqzcimSfwS0lSteMEVKjjjq3Kiu8mB4Ycs/ETHKdXsRm0qw/05HIZqtWHVuMIw
	1e3bmip5AhVmaT8UPtbvzYs1UNapGvgatukkhgHuH821WMXyxv6qOwnHjLSCcWSarieabr
	u8EbI1+7cOZUdMQZ+THltiIiFR12K8W7rNCBoK2+qUJdzg262mKzalDnNmlhnTZ/8o/nRK
	kwN7nZqNf/bLkO4nL9arQ/mX4wvK1mpdi+Upprezmg47Q1QadU7Jv+oEoOoTRuEIs6f+Gq
	R+k+XrHxTYtU4BOAm3f36sgLAK8mtatRMrN4qODXdOj7j7HXY58qONtHN+RLmg==
Date: Sat, 2 Jan 2027 00:05:16 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Waqar Hameed <waqar.hameed@axis.com>
Cc: kernel@axis.com, linux-kernel@vger.kernel.org,
	linux-rtc@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Add Epson RX8111 RTC driver
Message-ID: <179884453896.3048436.10319199982298574315.b4-ty@b4>
References: <9e4b67c34feb7a57ba2999b0600b4b44714aaa64.1794583440.git.waqar.hameed@axis.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9e4b67c34feb7a57ba2999b0600b4b44714aaa64.1794583440.git.waqar.hameed@axis.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 13 Nov 2026 18:05:01 +0100, Waqar Hameed wrote:
> Axis Communications has resources dedicated to maintain, test and review
> this driver. Thus, add myself and the company kernel mailing list to
> help out with this.

Applied, thanks!

[1/1] MAINTAINERS: Add Epson RX8111 RTC driver
      https://git.kernel.org/abelloni/c/ab20bece430e

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
