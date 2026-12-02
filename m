Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248082;
	b=0kYBQzJUp55siK3dSKfijflkixJdtqvsXvoFeOEaLXpEwm4U7I1krtkWyEzPcuk3noWP
	 3HAxj11ZfzojhZUkNAzmp8b7YpyisEpPdwGQWlUCW7qIrC6AVDZkWmj/OYGJ/hYTvaD64
	 5ghESK34Gpv/YGtijnd1XNUnwK3VtYbaV6zri0n1snIVRG/B7cYIGR0iGxlfb3T3sufYl
	 Yp/l23T0rzhPaY83eHAMbAwBmaHVAI5naXixVJyOpF1uiycl1KwJg0vE6vXPuNRiChbyB
	 +CHMGayppp104LsKYUCZ/XIR/bd8BrkrGfe+UJO9snctLzgY2q9rxxeUBRy8cdRAEIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248082;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=GsmGbmJPew5SecC63k+DoEhazxiWTuecyCYXXRWIJEw=;
	b=Be6lH72K89kaWcaM8LA89v0LxT8KolPGnh1BQVh1MD2p/Pd7Ax4JKCCkI7EP/TMml8HR
	 OIvMWbRXwL/5ljnZ4WZcNXMB987gHTGg7LMXtxaulor5s0nJIGMYWPM7eM56Bb4FRqCXD
	 enHezSNUaZCpa73yAurqdssJ0/EB4uOKx53NMd4PeuuFVQnXk8N1G2yiAYyXr6effOCap
	 0Ee1AXN96wRbcVx6B8VMgEgYgE3aN9hGg1zM07aDVo4rpv1ASWcQYhKcBey+jezWioqfw
	 adllcrlm950znn0BkWfw8oy/p2vX/JoB5Psj9LI3z6mX4k6uslr3OBxyj+UDmYFzxCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=M0U4xx+J;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D95606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D95606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=M0U4xx+J
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A830C4E41850;
	Wed,  2 Dec 2026 21:48:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 75BA86075F;
	Wed,  2 Dec 2026 21:48:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D57BB11EA1DEC;
	Wed, 02 Dec 2026 22:47:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248075; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=GsmGbmJPew5SecC63k+DoEhazxiWTuecyCYXXRWIJEw=;
	b=M0U4xx+J122TH745fo5vm5opP95wZhm2//41kr56dW/Px5O4zAfansimRHArsxaY9W9f9A
	h4Fih9DIkZjHVc8wHRzlWslxUlDlIUZNx4Rvwaodt2rFSBIFBZ+E1JuacVP/IN30L1bQdB
	Di8LPXqY9rkvfd88SgXdoxz2Wd2agLQdJYwxiVxTEWs/Um/2EpxEJuJzl9fHbsZlz6gASU
	ery/R1syk0TpY789C86tPdlVP04i9hoBf5tixygRbIfxqJpiBGf79JCp6PRQDz3951LJQB
	zD/9yMoHwYwS7397HDLqDf0PXbeu+Q1kUkXaWjHl+3WuIVMDp/XfPMwc9uAMcQ==
Date: Wed, 2 Dec 2026 22:47:53 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Defa Li <defa.li@mediatek.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, wsd_upstream@mediatek.com,
	mingchang.jia@mediatek.com, yuhan.wei@mediatek.com,
	hao.lin@mediatek.com
Subject: Re: [PATCH] i3c: master: Set I2C client for dynamically attached
 devices
Message-ID: <179624804544.682275.3226740713159217907.b4-ty@b4>
References: <20261106055637.563626-1-defa.li@mediatek.com>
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
In-Reply-To: <20261106055637.563626-1-defa.li@mediatek.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 06 Nov 2026 13:56:10 +0800, Defa Li wrote:
> The I2C attach callback allocates a descriptor for clients added after
> the adapter is registered. Store the client in the descriptor after
> attaching it, matching the setup used for board-info devices.

Applied, thanks!

[1/1] i3c: master: Set I2C client for dynamically attached devices
      https://git.kernel.org/i3c/c/467157f2f5ba

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
