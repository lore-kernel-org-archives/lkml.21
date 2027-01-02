Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894952;
	b=UAFPIqKezLd/zqbdBFmQL4Y3J8Fc+or/AvXgheqS3IiIJDeBSv1dY3u9201K7v/Xw0wf
	 eqaFgOdnwiqvF1aWZ2dLyPBd+p70cF7kifdppJhgMOgrnuEiKYo5xSbwEMRIDcag+qyNo
	 4O3UvdeCi5my3uwAzMmpsb6ByByoN6B+KJuPfsbb1GSP69riCJlsuk2PcxCVC8fZSRS4T
	 dahjiKVQhskHFt3RsjsqnedSa+BBAeMsX4pMBROqXPrzjfXdJaIPdwTX4DUb1T8qY45lc
	 R4joGCiZaWKkoSP3XRjGSZoNK4GRQEkkm+M/YWtwEBSWDxRBXNDGJ6Y0sMJFMwpoP+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894952;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=MyhhU0R2V97WmkP+nIexV0C0t7E2R5kRYahHXz0I6wA=;
	b=rllHpDwdN9IwJ6nC2eSyn3WJgrEgeIzwDXSrCMtKjYkeWMvkNXpUUQNvRnc0p831c1iU
	 QnYQi5FsB7sMq6fHutW1F9MBr73WC6N8aB/ko1HVJ7iEd+Ah6Y+Xy5mziMaU4oayRpFU2
	 DRxW8pC/9F3gAy4nliBZ0t8JhjYn9/fkrtVzLvKtVbtzYuOwt5u4ftwsA4VgqcFk6GT6l
	 v3jA7QJXIJ32EUyGqcI07aPNEJtau7WfJ0N2sabbwYnf5g+cqKEehlnNxhohzfsDzgRy/
	 skr4DgPgbSIKrVBuOOSdrsdsgWPuo7TVK6sK8C6SGFItcxYW1G5tCUJ/Kz7aLQOtYsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bjGPSNQx;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239F9606A683;
	Sat,  2 Jan 2027 13:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 239F9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bjGPSNQx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 7FFDA4E405FB;
	Sat,  2 Jan 2027 13:02:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4D925608CC;
	Sat,  2 Jan 2027 13:02:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6F23A11550051;
	Sat, 02 Jan 2027 14:02:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798894949; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=MyhhU0R2V97WmkP+nIexV0C0t7E2R5kRYahHXz0I6wA=;
	b=bjGPSNQx+3nprYzml5IlQyM+vZMo4DUkUnjMurP4/Zl8ch5fegDf9IL4gZL4qiw3ZA0TQV
	n1R/TKDDrferj12bGoXpp3GKeO9fb7SeEfL+Q8qHdGUFHK5IVg96jLDlV74YbvuBmp0vqA
	ZwEjCijViZG54mLt+sZcwiR+tBUz8xklYOe3oE7dD1dlTocQrsliOa0rb2ZVMbroIcOkbm
	sdeq5gnCBl8BX5wbbP3fGuHkL34BiZtXtYAzLnfnP4uK6sICIyWw5/XHDcaTRJBfJeeNVZ
	tCAhgl5fUSlzqfnVl2/LAVbzTr9aYjfLQDe4w2xsgL4x6/Lz8k+kG/0UTWR7Xw==
Date: Sat, 2 Jan 2027 14:02:27 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	Rodrigo Rea <rodrigo.rea@marsrover.mx>
Cc: alexander.stein@ew.tq-group.com, linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	rodrigo.rea@nxp.com, daniel.aguirre@nxp.com
Subject: Re: [PATCH v2] dt-bindings: rtc: pcf85063: Add NXP PCA85074A
Message-ID: <179889490511.3079238.14749912599269926972.b4-ty@b4>
References: <20261109152352.6335-1-rodrigo.rea@marsrover.mx>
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
In-Reply-To: <20261109152352.6335-1-rodrigo.rea@marsrover.mx>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 09 Nov 2026 15:24:02 +0000, Rodrigo Rea wrote:
> Document the NXP PCA85074A real-time clock with nxp,pca85073a as a
> fallback compatible. Both devices have the same register layout for
> clock, calendar, alarm, offset, RAM and timer functions, allowing the
> existing PCA85073A driver support to be used without a new match entry.

Applied, thanks!

[1/1] dt-bindings: rtc: pcf85063: Add NXP PCA85074A
      https://git.kernel.org/abelloni/c/11817a342953

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
