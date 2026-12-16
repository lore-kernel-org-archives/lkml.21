Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429662;
	b=aNuJG00fVzFHaxB9S/x8M9TDSTpVeQhDtnEZ+XEn8oJ9MrEPAeIWJxQPtlTPm7sv3Ido
	 uwEdOxt7qWbifOciwQj5Q7VdBxAXfo2qnM+/oztTeMeTSq63+VCCa8UoeOf9RrEOK5jEH
	 p1+l41+xP+yhsMJZBDf7Ar4E/2FVojn/ASNzTI607YChZiP2jKfjbZJU1n/SN//jllwLv
	 Bwkof11cpx6N/YcffV7O104Nv7qQ7QwFq4qUOu0LNN8g0pxq6p4JgenunZ+8R6VH1f9Lu
	 mJpZXxsE3aTIsZx5rMZ1J8wtIV0TtU0qfAOidK0R8q6v6XgNSi2kDWnfXotrrMg6p1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429662;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=McENchM1Q0KG9RMCsCIvhXGAiL/tNS1zQjxoU8fQdNI=;
	b=s3sc4KWgofBxiV5i5CKz03HP385wzNXX4DNnJg2r7hPQ9Um6RX24WWGKXTy1jdlwesAj
	 0MmnRc3wOhnIv9H7GcKHWsZ6D5ed8NslmUOk1EKF4O1p1k7pr0BdC+udBDuiCNLi/jRhX
	 kccIYD8ttyGJvLezhTN9IzxA8xDWrKqP2cX4KKlLzqgOA4oj+n1spT9szm7diwPTmyEeD
	 rQ/4S3Nt5DwZnhZOzpzNICXzZjRqOSgq/M2q+9LU3S1CxaJEG7MqJiV9SjzJk9qjk7l32
	 uO/AmLs/yYiP9MDolroTDnYczCvWEIMK+h0VIfkaUuNCBg1EXWJiWU2c1LgEc01lFwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eT9EWbdO;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3332D606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3332D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eT9EWbdO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E8361C0728F;
	Wed, 16 Dec 2026 14:01:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C5A0C60887;
	Wed, 16 Dec 2026 14:01:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A1791103C1BB7;
	Wed, 16 Dec 2026 15:00:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429655; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=McENchM1Q0KG9RMCsCIvhXGAiL/tNS1zQjxoU8fQdNI=;
	b=eT9EWbdOTYqUDmytSF7qKTeH0f36Us7UtG7VyJLqO7RQ6Bvfv02NJKFkhyevEBbsbyuitE
	dt7AGdNtKhPFMnzJeCeLPMY5aT+Urm03MyMiMpWp2Pith1FJaEhVHtZRHr9aD3j93TNi8s
	TnpscbsKw1ogoY4ZIPvt6sSyjVC2+Mcth/cGipusY6dfnGMeDw7YnwkyzpQATrxVtl0JXQ
	lp7cej6Lzu58ENdUnzkKaWFiegY2fxBUFXxIQN6/81Uo04CHZx0KyNS0aEmpE8LYLYNp1p
	GLreoLSMfEjfXP4DTkc6Yseqp5HVrZgRlnAdyRzuBU/RZixRAkcsgtd8svIy4g==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Cc: alex.aring@gmail.com,  shyckless@gmail.com,  linux-wpan@vger.kernel.org,
  pabeni@redhat.com,  edumazet@kernel.org,  andrew+netdev@lunn.ch,
  davem@davemloft.net,  linux-kernel@vger.kernel.org,
  michael.hennerich@analog.com,  horms@kernel.org,  netdev@vger.kernel.org,
  kuba@kernel.org
Subject: Re: [PATCH wpan v2 2/3] mac802154: Fix the cleanup after a failed
 start
In-Reply-To: <20261214-wpan-v2-2-c4688fefa57a@gmail.com> (Suyuan Wang via's
	message of "Mon, 14 Dec 2026 17:26:02 +0000")
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
	<20261214-wpan-v2-2-c4688fefa57a@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 15:00:52 +0100
Message-ID: <877bh9ba0b.fsf@bootlin.com>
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

On 14/12/2026 at 17:26:02 GMT, Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org> wrote:

> From: Suyuan Wang <stevewong@hust.edu.cn>
>
> at86rf230_start(), adf7242_start() and mcr20a_start() enable the
> interrupt and then do more work that can fail. They return the error
> with the interrupt still enabled. adf7242 also leaves its RX calibration
> work queued.
>
> mac802154 does not handle a failed start() the same way everywhere. When
> the interface is opened, it returns the error and does not call stop().
> The interrupt stays enabled, and the next start() enables it again. When
> the scan worker restarts the device, the scan cleanup calls stop() after
> the failed start().
>
> Let start() clean up after itself when it fails, as atusb_start()
> already does, and do not call stop() for it:
>
>  - Clear local->started in drv_start() if start() fails, so that
>    drv_stop() returns early.
>  - Disable the interrupt on the error paths of the three drivers, and
>    cancel the calibration work in adf7242.
>
> Both parts are in one patch, because each of them alone would leave the
> interrupt unbalanced when a restart fails during a scan.
>
> Calling stop() from drv_start() instead would not be safe for at86rf230.
> When its state change times out, at86rf230_start() returns while an
> asynchronous recovery still uses lp->state, and at86rf230_stop() would
> use the same object again right away.
>
> Found with a static analysis tool and checked by hand.
>
> Fixes: e6f7ed9dc116 ("at86rf230: add support for sleep state")
> Fixes: 7302b9d90117 ("ieee802154/adf7242: Driver for ADF7242 MAC IEEE802154")
> Fixes: 22e8860cf8f7 ("net: ieee802154: fix missing checks for regmap_update_bits")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
