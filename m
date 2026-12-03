Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296071;
	b=KhufFCjfPrfzBFxFkTiZuQMzgmNAnUaANgUGQspk8ivBYesO4w3d6wRABFoNYyrWNtYM
	 jpI9ckPOlSC00nOL53vj5egFpCFK4lGFa8BqGX90AEaSF6+8bl4dyWPcKMuFre2uW8YXv
	 LAwmIzIarx+u5vDIXBdmRVdHGcrn+459wcExGTL68EEbwkq+WJjteXfQqUG/O6L6H+TOn
	 jAIjg50N7/p9yr11HJug4+YpCHi5Deu4WOBhyOKPhBZONuP3C5dKIC+mAdU5pOAY6fWhc
	 mD1xinGY7itLpVG6lHxhlX8skq3UkQTEMGZ/iWsR74pjkbhkRwSykfWzLiRKZLDpcGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nObX5vRLY94rCcO3uE0uTYiMJlLJWfbz+gpGJSgZOyw=;
	b=gPbiILjt88vvfZgqIX6g4MJOx8chadXxn2ezYctDRTzKGiLnZoFR92ErtVOkF8P3habR
	 l/imJoSzG2G5xNdLdBVt9isTZUKDeN84jwxQSiRKTtDcrO4Dco9smYX8njPQeM9YaEI3Y
	 vX48UtI+871Of0LyWV64B3+KC4ucHTCAJPnCQAcQQtH60yUkaX9zaOkVcH21DEfDvzj9a
	 ikcW7v+ELyqWYKgQnOGQzFU75P7ughwZIIY08hiwNNMIkX8jopOmLGXcHN1WzxVM92T+K
	 F889TTSL7TFnpYpSf3Sx/ZvRG9jIU5Drwe7G9q1581qktM8WmcCX4Ssk9ZG+Z3RJGpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C/+4wOXP";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6337A606A69F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6337A606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/+4wOXP
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso425552f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296070; x=1796900870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nObX5vRLY94rCcO3uE0uTYiMJlLJWfbz+gpGJSgZOyw=;
        b=C/+4wOXPfZmw0GQQQCWml9aePv06mncR7W3gqrOuIgr9aFcC6kDtbP5julEGG0J68Z
         g48PUzmHGZJfAA5Y5/DbAgUXQ2m+pgKtj6tup/pArgiuKkZy29C7X0yvBt2P3fh4D7bt
         lq90PSdt01k8LPzbqNqeN5Qn12N+bCSvXwZ3qVD56zRhR3waHSi5TUtj7yyAeUJlvBfz
         f46jqQbHC2ySjslGCYQRG7QR0pg1yKP2sy4EnlEK1oM8yzFDIndVZ7Wzwlrkb16mDFrF
         N0FCdFFJkIgc2zu5XjPWxEE3g2NvHT6f6KnjICfbyO25sRHsBTB8iRQIQd3v915yMZy2
         VvIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296070; x=1796900870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nObX5vRLY94rCcO3uE0uTYiMJlLJWfbz+gpGJSgZOyw=;
        b=aige0HECHxg6hnyLan1a0dTKI0hp4okh0Iy7lEwLX3gEZvZuRnz8IqsQ5XooMWNNE3
         j8JwNbwkrg8YjRNsK8QVHqSvpg+UxRhtaks87QFiJZNQdzBwT3rQK5tcbbfHlZy8YuH8
         NggTC8vSfAfx4BM8nv9X1LdyZRCy8AjqIerpSk9wBLuML9uIkNAA4RrgozRdSXPEWcWK
         YblafT6Zyx/Fv5gAgSkf9G7rS+xKBkEkw8RGdmpu/yVoLgEbHU1QP96KR44Feqic6+XG
         9cEvBywJVa4ND0cE8oN9Ni4dIu4OsfjxJQUSfp2b9NRzshJCZL84hIKJHxm8OUqv4TX9
         stYQ==
X-Forwarded-Encrypted: i=1; AL+hErF6XqWbOm0iyg+mTemG7t1V79Pn62fJGo74eaZD78aM4CuQPaL/YnKd/v+jfiObUC3IC/MkWxNcEEKQ/50=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Pk/+E0XpJF2Brv8DYUGk7dUbG2TNpHpcSsWiArY7y/lStFVny
	y2cuL2QiF8XlZjfdKS6BZQ8Lx0Bu4IgqT9Qmeyozqbe52DFPVOzTSdbp
X-Gm-Gg: AZFdTZevOq66grtDK8M88YzzqrZnNFKmnihn1SWua8RtK2/4BDLMaqNGw4zFNRbG+a1
	ZuS1xJ8+xD4aZwBhgTb/BuP80psmKIheoAc2+QdTgV7SjU3upmpMdazvhwHNxOUITRpfPqkCF2F
	T8aLfvnK1Y+nZ89iOtIIKYPo6GB/0Tpq+oTTZjYbvKRp0iQv9Adp8fRN2TJacp1VlIhEKr3nYdp
	DKqmaNZdFVio+iAvpeCBJGBDZAQR0GP9SwIavjS8M82NrPPTiHG13javL0S3grjKDf4P3KysGcQ
	4d/IaLL8oiQu3UsaUGO23HuJ98Nml3oh+CIdToCZ0uXHInQJ5p2qiYsB+Fza8Wr1WB0gFz2q4zP
	zWU+jjd4BZqNCHK5HswJ/8F7OHU/kQQp/QBAQZ3OteFSLDnXhziiIoQWg/x9EP8X9PFSJuZS1OJ
	4Y7ag09SGdbDG3RXT1hoCoOlssujrY5nZy6tOV6t0bSNqECAxUb5cpCpWLKAbVa4CJj2dUF+Xq0
	Bqt85++ku/gtbh5uf+q4e5FaQ4R9BPSM5JxOi9IOtK3QtEob146ucEXrq4Z8ZSYq5fyikb3Xixe
	i5UcZuI6Mug1UQqdEgPYAag06gNX
X-Received: by 2002:a05:6000:1788:b0:4a9:1649:9eaf with SMTP id ffacd0b85a97d-4abb86e5099mr80974478f8f.57.1796296069522;
        Thu, 03 Dec 2026 03:07:49 -0800 (PST)
Received: from federation.lan ([194.105.5.28])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm83465790f8f.10.2026.12.03.03.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:07:48 -0800 (PST)
From: Mahdi Yari <m.yary16@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	oneukum@suse.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mahdi Yari <m.yary16@gmail.com>
Subject: Re: [PATCH net] usbnet: don't lose rx mode updates that arrive during set_rx_mode()
Date: Thu,  3 Dec 2026 14:37:40 +0330
Message-ID: <20261203110740.33917-1-m.yary16@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179627810686.3146.17258058159289526658@kernel.org>
References: <179627810686.3146.17258058159289526658@kernel.org>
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

> - [Medium] On weakly ordered CPUs this fix can still lose an rx-mode
>   update, because only the reader side of the bit handoff has a barrier.

Agreed. The set_bit() in usbnet_defer_kevent() is unordered, so on
arm64 or POWER a kevent that is already running can see the bit before
the mc list change, clear it and send the old filter, and the requeued
kevent then skips. x86 can't hit this, which is why my tests didn't.

v2 will add smp_mb__before_atomic() in usbnet_set_rx_mode() to pair with
the test_and_clear_bit(). I'm putting it there rather than in
usbnet_defer_kevent() so the other events are unchanged. herd7 with the
LKMM allows the lost update without the barrier and forbids it with it.

pw-bot: cr
