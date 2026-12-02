Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248999;
	b=XEdC4ohCxVSmr1YWt1xYV3rnyqhtVU/I+8Obho5isTYEEydPmiPXHJYDpQcJPUD/wHt1
	 4TOFRUDouQGW6kwHk5naTY3XXACD4y8cEHFZUiXlBACp6WsKleM8CTzJU7gCCD1x+xnRY
	 JVENTq3aElfFQw2Dtvdjixi/4QfLQjbQPs5LtU12YM1JrzJu8m1lmYpkCPi4MUaNBbl66
	 psq837GOJSn/O8yKXiJVaU6ubHLTwDoboKWjNp1N6q6GTRbJmC3XpxNjFCv3/KgvhRXQe
	 G5ME7pE+JL3YomdPBGUlINMHtUJYbdbrH+xyeTmmW7pukOpMt/djeuR7f387Wm+rfMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248999;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=RMUvdLY2++mmFBI9LBmcpv7DyIS64o5Ez3LNxfZL+xc=;
	b=gmcuVFGfOAJJZn/+K9JkI1UeQYgI9MHCHcKJljMm4sRIsM6L2hX4l9GNU8wvkdRGvUF2
	 htGoc3/uMol/VJmhXHQxEpmMf+DUWSznt5NTOXRifsoKjvuLGxTfywW9uKeAxQYR5ANeW
	 f+bm/T9rGov3MMAq6Pnme95As5RvI+/g8kfbXM9l0OvxRciAw2rEtsW9gJonzfmPyZo8p
	 rQUkoCFTraHZlTuniSMJg5+ZhQYFAWv/4WednV7Ip4eSozlAp5qr4xJTOkzSlu+UBlhtX
	 zS8XNepRLsmz7nIBqe6TXw+EnPgPVSK3zPtNnDEDx1VxurtFGhCZvpRNaZo8uZswP1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0+qAtAr9;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B16606A322;
	Wed,  2 Dec 2026 22:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B16606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0+qAtAr9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8827C4E41850;
	Wed,  2 Dec 2026 22:03:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 44D4C6075F;
	Wed,  2 Dec 2026 22:03:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B85CC11EA1DF9;
	Wed, 02 Dec 2026 23:03:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248992; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=RMUvdLY2++mmFBI9LBmcpv7DyIS64o5Ez3LNxfZL+xc=;
	b=0+qAtAr9AraHMtqIPUdwFgHCPEKc2eeNm9kGQzAW/Jv/8aVynAEg2otgLwyHRHCYzOGPQA
	PrT6PjcZzmfSr3bMfv8Iz5r39O64eHGVl9bEebQxBMAoaSYr0WR3JX2Q4mpHEWqDXxbzGp
	G0zunbNjIiwXR1s02GKFtOjCLOHrpvfgGjFiPhaJckPhgOl1j5dygfZTgdcnRhmnnRJlSN
	gR03Zrv0Sv+Shyrx0ohWpz5XOLnjqBzwKn2F06CINiYHEsLssmGoovW6UI5K8auzrmA60N
	45ZpFowGvicxDTbWF14MBEWYvR6PEvdXrgK/Qq/bYTKwHs1fK0uaytuGThag4g==
Date: Wed, 2 Dec 2026 23:03:08 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>,
	Shubham Patil <shubhamsanjay.patil@amd.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>,
	linux-i3c@lists.infradead.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, meaganlloyd@linux.microsoft.com,
	git@amd.com
Subject: Re: [PATCH v3 0/3] i3c: account for controller transfer limits
Message-ID: <179624895307.686765.2737787139224496427.b4-ty@b4>
References: <20261124060651.1987454-1-shubhamsanjay.patil@amd.com>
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
In-Reply-To: <20261124060651.1987454-1-shubhamsanjay.patil@amd.com>
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 24 Nov 2026 11:36:48 +0530, Shubham Patil wrote:
> Targets advertise MRL and MWL, but these values do not account for smaller controller transmit and receive buffers. This can cause client drivers such as mctp-i3c to request transfers that the controller must reject.
> 
> Add controller transfer limits to the I3C core, publish the independent DesignWare transmit and receive buffer depths, and make mctp-i3c use the effective target/controller limits.
> 
>  Changes in v3:
>   - Rename controller limit fields to max_tx_bytes/max_rx_bytes.
>   - Use FIELD_GET() and a u32 variable for the RX capability register.
>   - Use sizeof(u32) to convert FIFO depths to bytes.
>   - Add the DesignWare databook reference for RX_BUF_SIZE.
>   - Shorten patch 1's commit message and update patch 3's subject prefix.
> 
> [...]

Applied, thanks!

[1/3] i3c: Add helpers to get the maximum transfer size for a device
      https://git.kernel.org/i3c/c/5d498156ba9d
[2/3] i3c: dw: Track the transmit and receive buffer depths separately
      https://git.kernel.org/i3c/c/7580c0588b4c

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
