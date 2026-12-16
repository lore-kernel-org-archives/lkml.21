Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429637;
	b=n2WXb0Mfhqo+iRKu1+ZTI5zWx6U02/bZg6qXISBCg3t9NdAHz4OGzrr8178BYNEPX/Vd
	 8WilAUfz7ZpZ38511B2dg4vVempD8dzsa6lHBsfwHwmIcuPPzJVRZfy13vj4Q1X7FibO1
	 8wgyc28KXoZ2+WiFFFcuP+naHwtdwGnZsxh0Sn5ZC65RaRpaPpAtGmv7XK9WD6ReYLs6m
	 Vvr1r3nGIAuCohIB8piv5FFsXGh8RHvcLSIZWaiE/wHYlnbj/iLBT+sc4shOpV2zd1xMN
	 zHT8BHv3WhwzenvxBwRkXt8IIUgzg1S3XiCYHFuFM5gtxepmRda5jLx4iI4WFRFrY+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429637;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=nBOs8CQP2WAjNYRfl95zrvcqYBNYZv7B5Asp5QnoizQ=;
	b=D/Rm5A8c0BoLxO4K2zxsawbYxb9ZOAtmFfixmnTq6iTvJTmRfG7fxgd/Rp5wHrYuJUDp
	 ZPeiWDMGpMy8GjbBEFtJd2qZ9hSnjHum14LWkqc14myQ4RffwVtqrvXoI9k2BQ1rC3TPv
	 OPMCMA8dzmZ6N7feBMBqThxFDLp7R7zTKh7LxSqAUwf03+/fABD78ZdPjO4XEsVhi+O4g
	 9zRzwReIHsndzp3VG8wmtrH2LDQSpTTcJLVx/FQNdSjGEKTTy7L51d2jAGMQn51MiYVcu
	 9YlW/PJhO+fswR3aAJm+ZO6Vd5ahyB0XKOZMlaYEcAx948X7VjRhveVqv/l6L2YbBSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=J+tPrRcD;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2278D606A31D;
	Wed, 16 Dec 2026 14:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2278D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=J+tPrRcD
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 13434C0728F;
	Wed, 16 Dec 2026 14:00:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9FCC060887;
	Wed, 16 Dec 2026 14:00:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7DD34103C1D46;
	Wed, 16 Dec 2026 15:00:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429629; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=nBOs8CQP2WAjNYRfl95zrvcqYBNYZv7B5Asp5QnoizQ=;
	b=J+tPrRcDziQHEa9XPqBfomiOEnrX1N5HfZV2GwptyLZ2q5W+qjnJysb15DTWVLAzLWGsYc
	UhkGpbCIqyAMSVFpV72kaumgya1q344NIVpy4J71Ie1n4ngSyf/lUWCIkNz+ns0FrImR4m
	MLJrrQs6Sl1On7vP65MfJx7pNSwCKI8/gYFXP4mQdBcRT1TKJpfcpWz1X6PIYCk2QCQrXD
	01vWbH9n9hrmvXtwMbn5F2QV7+fTt4sBSj4Fu4YLMUTuZzPlUpyuwIvKR3V8SEbUSONVZd
	UPqRjkwaVm01cj8PJUuTht0ksb/UnSc+xOv137kyM8CmglTloQ3+fDkKmNNTEA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Cc: alex.aring@gmail.com,  shyckless@gmail.com,  linux-wpan@vger.kernel.org,
  pabeni@redhat.com,  edumazet@kernel.org,  andrew+netdev@lunn.ch,
  davem@davemloft.net,  linux-kernel@vger.kernel.org,
  michael.hennerich@analog.com,  horms@kernel.org,  netdev@vger.kernel.org,
  kuba@kernel.org
Subject: Re: [PATCH wpan v2 1/3] mac802154: Do not stop a device that is
 already stopped
In-Reply-To: <20261214-wpan-v2-1-c4688fefa57a@gmail.com> (Suyuan Wang via's
	message of "Mon, 14 Dec 2026 17:26:01 +0000")
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
	<20261214-wpan-v2-1-c4688fefa57a@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 15:00:24 +0100
Message-ID: <87cxr1ba13.fsf@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 14/12/2026 at 17:26:01 GMT, Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org> wrote:

> From: Suyuan Wang <stevewong@hust.edu.cn>
>
> mac802154_scan_worker() calls drv_stop() before it looks for the next
> channel. When there is no channel left, it calls
> mac802154_scan_cleanup_locked(), which calls drv_stop() again and then
> drv_start() once. So every scan that runs to its end stops the device
> twice and starts it once.
>
> This matters for drivers whose stop() and start() must be balanced. The
> at86rf230, adf7242 and mcr20a drivers call disable_irq() in stop() and
> enable_irq() in start(), so their interrupt stays disabled after the
> scan. fakelb calls list_del() twice on the same entry.
>
> local->started already records whether the device is started, but
> nothing reads it. Return early from drv_stop() if the device is not
> started.
>
> Found by reading the code.
>
> Fixes: 57588c71177f ("mac802154: Handle passive scanning")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
