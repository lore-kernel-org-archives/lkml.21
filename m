Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132925;
	b=2YZJMqD5aEKy0JoSOjN6iC4W8h226aiAkounoFAsN3DPCQjyrWgiAek3b1mImiVM+ZOm
	 BwrmlZgRJpg3U62H0BMSZrqv7g7/XElwk3D1U8OL7Qcx9oVtcWWZf4Cunimr3np0aoafs
	 8P2U0WWvvccQ4g+OSnGK2tiSokc7IX2tBPJoAKVlPT7fUWLHk1Iq15Jn2yQtGX4EqCNuM
	 WB7ykPnLSSdSOevbFn69u88KmRf/pbriLKvuTpxIyGQHOE5YTkKZ9FYIl+aExWK9vs5bg
	 0KvvdI3i/UPflTGvLfMB46zkabWnpG/ltp2f72VNMPhj1+71e5lwNRk5FFevb8vMsaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132925;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=j0NR4gJJj7XT7sDOnLDsAysXqPEb1jWaAHrYgmO/RaM=;
	b=2IU5VveAcL8r5r3pIixnd2xZy4K0oS7jlVFUTUMoTDgd3J9dPsWAx6dtmezlPylK7FJF
	 wePRBjngBEc0s3ovo2iKyq9qDAF+0ms6/h2D9wA5bMiT/VxEHS8WnGdI5NL9CjXkZP7Ft
	 er1wfy/n7RsYubS+KzRpbGCJBycZ8pbfnRqHpetwtgXFlgKb6IcJKZAFmQ0CPzXE46OAo
	 mq9UEnA7qVSJzU9IWKDc8MOHX09VbkqORnyZpRsmRvlrN9W5V/sRZd+0gnOtn/HBawIvq
	 tZrTm5kovnpc4eNRtPdW7RnNN1BApn3afw5fxGq0FedA3wGnCnnjifxxTIAJcyCu6Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbMpP712;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABDF606A333
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbMpP712
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F8911F0089F;
	Tue,  1 Dec 2026 13:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132925;
	bh=j0NR4gJJj7XT7sDOnLDsAysXqPEb1jWaAHrYgmO/RaM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=EbMpP712nbu7pKXsCbVPxgvel9VvB4pSV14mkyAI3HA2yT2euiAK3FAoFXXACDy6x
	 QH3NvstXbd2Jt0qcYmazVTYth0H0QxTBpFWmsEo8VyC4red0mq8arIGYXDZwT6KbfN
	 YDOMqIhBcxGhk8qY87AaA4jvrkx4Et06i1F47S1zTbSb0A5g2qpkSFFcAK3ivxXHpR
	 TnH9lLZvEL0rraAKvh4c22+aDriYdPDkNS5s1uQ3nwD0O+XiN8WRtPnyvCKPpdkJlm
	 OPo7ASw0Rmqe09z65fEuETQitT699izQBH4KCQWH+3gCvOOSGR4aS9nMuCdkajn6/q
	 J8VlRtoCY0faQ==
From: Srinivas Kandagatla <srini@kernel.org>
To: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: brgl@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261021-nvmem-sysfs-const-v1-1-a35251dcdef6@oss.qualcomm.com>
References: <20261021-nvmem-sysfs-const-v1-1-a35251dcdef6@oss.qualcomm.com>
Subject: Re: [PATCH] nvmem: use const APIs for legacy sysfs attributes
Message-Id: <179613292400.204569.2821608387428233877.b4-ty@kernel.org>
Date: Tue, 01 Dec 2026 13:48:44 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3


On Wed, 21 Oct 2026 14:12:36 +0200, Bartosz Golaszewski wrote:
> Replace the deprecated non-const sysfs attribute APIs with modern const
> variants.
> 
> 

Applied, thanks!

[1/1] nvmem: use const APIs for legacy sysfs attributes
      commit: 3aae861419b861c41e26a6193d5913f991eaa649

Best regards,
-- 
Srinivas Kandagatla <srini@kernel.org>

