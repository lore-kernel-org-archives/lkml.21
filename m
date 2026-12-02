Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249377;
	b=Khiwl0VV9utOo1u7PycW8OVLuYSf32VjQvE9cXQDsjgOVLtLpYZ9s1Gg4ft14I2TBC3o
	 jjv3pFG0MPC8ojI6s7Qjddnx+dtQVOO1qKQO5ugzp1x+AWtJ7IpIjQvLgB5FvQLudP3vy
	 4zkxOyqiDkGoemLQg6l+10sZSefF6sQ1GhBtihBRopeNPZ284XSfItzFNi+rCf1kgIo5b
	 KGfNWhkiBtkELElW1L+cN+0HZj4J/kVBk4swln/69O0k8Mkh1Kxb3Y9IC8avl5hlkG0iI
	 NeXdFsPxvNA7OCf1SL8r04Ya4K1jypIBHuPA0PA+ITKVeeMLZoGJ/EGwNQrVTe1dNNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249377;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=M/uCkSTQQJE4Lsn/54JwwPdlJFlGzPVhCrtiST8ILRk=;
	b=LcpM70mo+wrNfYBZjAHbdPNugHhhrF9hrz0Pr/NtCn2clXCU0486JZuTqt9aOwN6Q+/k
	 7XIm53MXjwTPsxgRpNRlnw7CbkynP8EpEeLHeF0B/Wh0sYyl5Hsj+h1ZFJdn6Vrp2fI1e
	 kv79rz+qPVp3Tk0iIpSz3KJ3606kjkxmAbNRyawSmsJwyTTCMVJW7GRfbsSKBC1SZ1HOq
	 8pDErXMhq3QeYJAtYV5defAjX0ZNcRD9p+HZUXYkB0WBmnH7301bFCN7ioXBIpPTylDqf
	 G82pro+80h0qbGKGyk12zHsmqxo0Z/mKXFzNI7BMs/0rgSig5Esx97juABFmSDgIvCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tqCDb2JB;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C68606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C68606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tqCDb2JB
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7FD611A18D2;
	Wed,  2 Dec 2026 22:09:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4E9F06075F;
	Wed,  2 Dec 2026 22:09:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A076511EA1D19;
	Wed, 02 Dec 2026 23:09:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796249370; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=M/uCkSTQQJE4Lsn/54JwwPdlJFlGzPVhCrtiST8ILRk=;
	b=tqCDb2JByTPeVydELaKMCTQ+XYxdb5+8vAOnopZUGd5uJbFZH8pbAC1U/i6KwjaJGjTbWn
	efchV6VWVcXxwnsVfGamsH3UZMc9B5XEOocC4EHvG3EoE/Rt0T78wEplezdmNEtcfH3SBE
	dlGxiEFXpRi2Vn1ZyKofQoeNyp11zMA/r9CjWcSQ5iya4GfPX0JJJek0wcMt0myO6i7G3L
	OPIfZ36yJc2bN30jAv+YmfBdR7fVuJDHzfEELjYRwcrvnoJe91tEh565/xMepp1HpapjJ9
	MufU7My8TMpi/sbBTTYBuhsIP61ZVue34rrkgY7PF26LoUpg0hlHB9mwXNC9QA==
Date: Wed, 2 Dec 2026 23:09:28 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Frank.Li@nxp.com, billy_tsai@aspeedtech.com,
	linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i3c: mipi-i3c-hci-pci: Skip Intel bus instance whose SCL
 is not muxed
Message-ID: <179624936049.689635.10182677577537654860.b4-ty@b4>
References: <20261127072355.26331-1-adrian.hunter@intel.com>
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
In-Reply-To: <20261127072355.26331-1-adrian.hunter@intel.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 27 Nov 2026 09:23:55 +0200, Adrian Hunter wrote:
> Intel LPSS I3C PCI functions may expose a second bus instance even when
> it is not pinned out on the platform.  When the instance's SCL pad is not
> muxed to the controller, the mipi-i3c-hci driver still creates a device
> for it and probe eventually fails:
> 
>   i3c intel-lpss-i3c.1: i3c_hci_process_xfer: timeout error
>   mipi-i3c-hci intel-lpss-i3c.1: probe with driver mipi-i3c-hci failed with error -110
> 
> [...]

Applied, thanks!

[1/1] i3c: mipi-i3c-hci-pci: Skip Intel bus instance whose SCL is not muxed
      https://git.kernel.org/i3c/c/72e48f3a2dbd

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
