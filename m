Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249803;
	b=Vb5xRouc5DYWS2rzR/iBJDo+aFlsyrvM/ipsFhH1s5Gaw0Qi5j2yvI3ZKbrNUY90JXwp
	 /expljxbtRLfXxPzIk3d1nRw+7afkH8HjdHpr/RAkZ5k4NhwSWLctf0U7wOB5zw/Mq2OX
	 soKXbVoPr/m9WFVHK+qLK7Hzv4+OlZS6aAM96ysWAkdHCEAmJMGXs2yLL57vWnAlGGYwY
	 JqD7oqDJRaULgZZ+aYtcsJJy1IPGa7MQ7y7h2EwvTgUdZpPMdrq6mPVvXbIgesjfVBtsB
	 CRJVYNxhU+aqTwSIgljmHRCMPam6d0XSGdYj5adteWZN7xCgGCRe5p1EWjUDOFEl0yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249803;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=fIDnQi/O5IWynoNV2OAVd+S5KNhogIQpXVWSkHDZTKc=;
	b=IkrcGkVypOTFNaickiOHHmkTKh/gkNyIIjrOS6P0+9x4BhgPaPoCyyMGDVAgl+VwVvNe
	 gFLnZSZ4Mn0TcZZ6fHcLe6AqWKG9VjIUPm6jJGtmDosRYABKELqN7iu29Lr8n+lWBwu7x
	 dBSe5PKxh0EYdZ+wS8ReU4NU9zLBL7LIxl1JcpLeKbzYpRC4YINR0PZubeh9Z7aFDlXPU
	 KIEDQ0fC1dOSkLVpw4zv2ldVK1gDYcjHtNLHTlKsW68+1Axid8HWf14xj8RngvCG7meVi
	 QvWmF1zI5B8m05+r4a6ym4l4qqMbqLGAX1h2B9AK+0E6JyEpoQEajn7glnqSrcUBe3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=s49j1Ad5;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FDD606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FDD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=s49j1Ad5
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A6F981A18F6
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:16:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7C8AE6075F;
	Wed,  2 Dec 2026 22:16:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0C3A611EA1E05;
	Wed, 02 Dec 2026 23:16:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796249801; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=fIDnQi/O5IWynoNV2OAVd+S5KNhogIQpXVWSkHDZTKc=;
	b=s49j1Ad5VzW85HFxjsHys2hBst3cmVL3X6LR/ZTHU78JhytTu1Z1/TsitO8be/yROqSYhw
	e9YeQVBjWBvFJ5rmh5+vU5AXR+o8DDIwFAARl0B7slzsvwdSx95+NQ8LzPJPrf9DiymJpZ
	EguJTRWD+IXI4ZUhzMYzyH8Kz31yeqxwtvWP8mmJFdp1fsyKdek0D+n6MjgUBwRTkuLyPo
	VLnDriXN7+VbNjw4Cr1RUWH9JW3Y+RJGYTe4h1eL5TulmJeXizmq9Y4hnbUfPLv8Otzsgf
	W8aV3gcH8lzQfpQmOB8fU3tOXG/R1vHeetRKFe7mg4pCcEgUTahwRx4n6J2+pw==
Date: Wed, 2 Dec 2026 23:16:39 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Peter Yin <peteryin.openbmc@gmail.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] i3c: master: mark OF bus child nodes OF_POPULATED to
 avoid legacy I2C rescan
Message-ID: <179624979372.692182.9948185706712579871.b4-ty@b4>
References: <20261202-i3c-master-of-populated-v3-1-68d504643bdf@aspeedtech.com>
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
In-Reply-To: <20261202-i3c-master-of-populated-v3-1-68d504643bdf@aspeedtech.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 02 Dec 2026 16:23:53 +0800, Billy Tsai wrote:
> Commit f26ecaa0f0ab ("i3c: master: dw-i3c: Fix missing of_node for
> virtual I2C adapter") made the DesignWare I3C master's virtual legacy
> I2C adapter reuse the I3C bus platform device's of_node, so consumers
> can resolve the adapter by phandle. i2c_register_adapter() reacts to
> any adapter with a non-NULL of_node by unconditionally calling
> of_i2c_register_devices(), which walks every child of that node and
> requires a "compatible" property to build a modalias.
> 
> [...]

Applied, thanks!

[1/1] i3c: master: mark OF bus child nodes OF_POPULATED to avoid legacy I2C rescan
      https://git.kernel.org/i3c/c/7e0cef0dcbe0

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
