Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679360;
	b=sfj9C1rOV9ViNP54ZixGK1LXT6DwUn0ubidojXUXMnBv3prnRyCKJUIeF/cpvlObAZPt
	 L7vxNpwf+YSQfcMMU1UFLSQ3ascYyd4EGcajO0KaCyMqMuDNeTaaT0n3bv+9Ljdc8LgMx
	 kRO7dQrGc4g700AQXulcccGO2SQLUceg71y/dDtE8667lmNXj1Fwz1KEYcRcLdZYGEWle
	 NgmVPVmm+9ZkPDKKOZcEvQoTDhwbyMS1vBNtAD/REyO42RIItX/jxTqtufLttuPUsnVt4
	 zx5FKPzagExHhg+PwYrqNx4xJNZJ7twm5RXOEiXzPNaouGw+SFSkzMLqEgtw1wasbyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=;
	b=UE6mY6QE/Oui4PfJ6liZVA6B30OdyRwjR9sZC0VJpt51FdNfsJPIZDEmI4hyhql25u/J
	 +BrX9EWL4ztwrts3Z59Bpn83HoI8bG7r8j10eakqrvblZpo1WNHuYmqOrfsJ2mZNxCKHr
	 4KFO5IJmZvbLPLi2tILMSgmoJQ01hXQSEVn+/v0/rZtAowx5vi+5xeYU+iyqssO2oG5kM
	 2UN8I5QO1l+QQo8/gnR060MNkQrGEC/l+F0ICig0h3+zR7u0XinK+LWE1onJaBKV7vYkv
	 4ZNe2RXqQNEzYbUd1WL/5ZIXOdnXzoD//vQcpTOBTsKf+3Bax6V1k1BpilyHjbbJRPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLHQbTV4;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F9D606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F9D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLHQbTV4
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3177623f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679359; x=1797284159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=;
        b=gLHQbTV48/2EfQQlExrj60z7EOX2ILiq1Jzc3TVaSsPSP8yzeuuTPA1RLNBn94I+22
         6NrfU1K0w4udOHECK4NPY4ZxHIatnl3yoSVmYucPkmrqgXSDlS+XZyOy/AHzzimQqsLb
         SHX/2qPtZ1+72QBSqyJB/QzbId2Z6GFm/woOBmXkQGfWWyChze5M4pW6xkHDsnqNJ5Qi
         bi/HRym3J+UM2vQfL9cZa8qMhyO6lCudktmMi1wy24RMOPT6JWPdYyBHt7Zxkd8kXktv
         w/QsdAnONHpfDG6JdBrmPZJGOu0bxBY/RcltLL6x3xKb4Fcz6kLb+uLvws9CZ95Gf49D
         2h1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679359; x=1797284159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=;
        b=pUP28GvQZzVjvDgcJuPDOy6T1R8hyzfW3h6mqjdgLRaDZof9F3DkLU4y3MU5SiQRNd
         kuz0YJXQSaj6O/Iu+bCNUwsuRdGXZsU4sVIq/VoUo9RxSXQkGr0btjGhI2NoGfWn/aCN
         G0G/QPBhYni9xi5S/XYEv6aJWsgZ2CZZrZfArnupkplRlfC/1oorEU8gpQgGv1Y6jtys
         Iy0ojt5xRMGm/gRmDMx+ZgkJBhbb3PMqVqkgWFBAP8M+MaOr4Mpj8bWN1B5Tr0KYnemy
         Qq8NmLigN27I4vUoJ4wkQ+zrjtMv1YYWWVglDB4NHfLdvlp+QfAFw/FgoPaWbSVE1hH+
         R/Kg==
X-Forwarded-Encrypted: i=1; AL+hErFjQKiFqyKss4+QLGMvWl+217UVIysGSZznksSc6eMzp4H8W2MC99QLXS8gVWihgnC/gN4cg9rePToaNSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EsKdwpO6S3oi+HLCZu0sd13M3cFcNO67nTixRHI5dLaQgd3Hx
	KAYNGSMVkFZ0KYUULQZl9+VdZa53BF7tQ5Fu6z51gu0DFIW7JISj/PBg
X-Gm-Gg: AZFdTZevU6vn7OO4GHllkiVrGyb3/cfdrS5T4jQPlOYlXAaZHtEX+esixxuQaZi7yp5
	yUYJRmSF5CzSEVGJ01SNRZuQhBffHqTWDRaq3s4kd38sEl3EUjtqTWeaVX9GEUVSTCYCr9daNLv
	/FfWXbL+PUdZu+tgGR6au8cvF/4sPsHth/9VnTVQHZaEkwOPdV6MsAaCKqDjMsdax3a45ZIOQTI
	M/OFNkV3BwxRMIae6LSKl43ESTh1TxBE2+gsqNyqPtUX5nysD3Se1hmvp0VD0yS+xffeoi9VIKC
	/+JAJLH/PQcdvB8bS9ekHgMH0n9uxR12QcPMRElPm7nUdqDz4VhygT+TdW7GeaFjMP64NKVSxr6
	BBRrTiGXp8mWaywVWg1gQBgRlcUPxxvVzgZUz/Q4EwWaAam7VCSYsWH6HIIJoL4qSoM2RYnMYUs
	9B88ZOB9HhLYIV8a/HU3pbYm6hdCsUlpyjsRBNYaVza7IUXf8URlbtiKpKlzj+zIDgZLwafyx2e
	Z2dm1Pwu6zygMUZNCEZWz3a3ewvcoQBuElQxvx2C3Wz4j0sC85xii0nPMN7xzFwmGS6Ly/lAeLg
	X84H5R/uHTfmFn37x9MC9DHmSXZ0+5p7H2M=
X-Received: by 2002:a05:600c:310b:b0:4bb:e992:1dd7 with SMTP id 5b1f17b1804b1-4bbeb8cf9d5mr249046205e9.14.1796679358543;
        Mon, 07 Dec 2026 13:35:58 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a19d7sm4265805e9.0.2026.12.07.13.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:35:58 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v3 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Mon,  7 Dec 2026 22:35:56 +0100
Message-ID: <20261207213556.1093041-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-254925@kernel.org>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com> <20261207172344.3616028-5-mehmet.fide@gmail.com> <sashiko-outbox-254925@kernel.org>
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

> Can this complete() fire after a transfer has already ended and wake the
> next DMA transfer prematurely, unmapping an active DMA buffer?

Yes, with a threaded IRQ preempted after the store. v4 completes only
when the I2CR value the ISR read has I2CR_DMAEN set.

> Does returning -ENXIO directly from the polling loop leave the NACK
> interrupt pending and unsynchronized with i2c_imx_stop()?

Every error return of the DMA paths reaches i2c_imx_stop() that way, the
-ETIMEDOUT one too; the missing IRQ synchronization is older than this
patch.

Mehmet
