Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753600;
	b=wHZAgjBn7HXOrPzny/wbP7pMh3v8soN3BNJWlPoujr3EB5mbZGj0lAonM6aRqVLu59n8
	 WiaoC4ed+Vq3mqHQDDH0hgBVjCefuAQoo+2bXSg1kkKJSLwM1SOiKX+Y0Nn5EigLIqxY3
	 uUjUsLfv+IhLa8rOXa2ErKkRIqHPnMmqtKhD0QTNF1oXEQ/i1Ps4yBXH3pyGrSpXjuxGD
	 tsbL5/VwgYOjobTqw2Be2MZ8K2MymXk94QWv/9uJuriWpWUsM4A0ScC9evr55i60Jrp4o
	 DXD76AY3B3Fw7U556TmFXbvWcJ3wMbZTfnUppfkJmWdQ8BWv2BhRbUrdQtoIrGwn3oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vv9gZFmKq0DH2wZXvexzS6j4QwnQK14gBvmrEZKwHfE=;
	b=JaC8YZIuSW84aDHzKMUNApk00owLOwOp6hCo6J1+uQlsJjiCp6EatnTzMBI0i1uPU8jZ
	 y1Bf/hCMC1how0Jlb7sx3L7pqaQBnQ6/uCOdty/aBijeu4E19S9OIn1sDQpLB3KY90Nlx
	 89AcyM4RxA+C/pow1/NJ1ddoiM2zQk/x8PSwR4wApet9WcPMyz0EA4JAp+2PFX7ipFnND
	 tLluhT/4/qMx+vkJouIMM+/KjGC96CZqPAcqNtAqNUoc1EfuGcQHh+osdQ3CSoolcBzaw
	 yXtXEEX+eI4eVo4dBesl5XjUUcgLEvBS4m9ffXVpDNr4cd1Q7zO7+SLCmF3iNvBTAcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kqz5nbfF;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E876606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E876606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kqz5nbfF
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d03109f4cso1391832eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:46:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753599; x=1799358399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vv9gZFmKq0DH2wZXvexzS6j4QwnQK14gBvmrEZKwHfE=;
        b=Kqz5nbfFpWRyvDlKzcohe8S8/da3h92H8D2NOkgsAHB4GDGANGpAT2fsleKwtScf08
         xr9AmGoIlcGyAWQjV2EznlKLPr3T5GehEMyJ0urkuaxbR7X65YwZJ2jd/CM7HcNXCati
         RJii4cli0a97KBuPC7f+fwZ/cqEx5praLzwl9xm8LgmQRqspb0gQKtDjzGYsfsL0catB
         9jTGycm2H0TLcKRlyxcD0woBRquV8og2Lkz8lTwlxGz34rZ4Y9cCvxA6MuMJzxv8nOg4
         GxiGo8q+qhpJNzsIbH7HFKBH7f09eAVE1fdVIfp2Gt2PwEG/nCx0vZNoFkOMYBKnslFx
         sJkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753599; x=1799358399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vv9gZFmKq0DH2wZXvexzS6j4QwnQK14gBvmrEZKwHfE=;
        b=yitr67sj1SijspYQ0IAyIpaT45rfFUFus+JSFMGZR8tPUz2TaAEhKhU/mr1V18kDu1
         PkA7oK7/RRhpZxp2niOM3ZXY+5h3ddtuKG/co7qRi7IPL6k+8lw8+/YGHn0egXuJLwEu
         MNXZ0+CWV1Gn3DjsUFZAd5C8d2+Pr+Gp/hVltg0/NUu5HgohueRRJusfeiBcNUBpWTrB
         6IWboupM6mWHGUBffhoS8nW8o5KfBtZm1K0XL7LZ9Q608YT//v4/gq0GliS0hSyKuvDL
         rPIvzC0HZbSiqVziQ+TNdez9+swH7I8QwHZ0ZDxDbMsl0aUFSWd/tc/nCjqjjlqGZOlo
         DjZQ==
X-Gm-Message-State: AB4q+uFlUGglVmIUrnUb48yhkWe/B5FcF0Unna840sUphVVYGtwnP9Jy
	TOQDMZ0dlvHRDUAxAqMww66X2iOcm8eSvptN1Vt+yzma2u1/zO9CLY3/
X-Gm-Gg: AZFdTZcQb4qNWkfTRaVczaWbQJALXtQy5tzl3fsz7QZMCXQCNaMS44ZDis/tBGOaENn
	8pwi3lyM9WGfnwuDLa7K3MMMz3q+izKUHV//qQC/GrzlNtWdYshluUWwIIg39vhQizESEhu8c1X
	wlJGxQFn6BCNA2ZH/H5l6j0N/ZVbNcRMKHm8YbFz9BDG56TVqRPRPM2fAwEXmFrYAwmzQrcwy6c
	CrHeR1ntAm1TkmfGNo6Iee+BclEpLqevmq+N+AXuYFTsLDAS5+Y+r96jKt/vdNZDmfHK5Zj+AiP
	/GvgAn5Lrm8iq/e9W1C5poM2jVUNgu3GaSvZUji1NAt5HmEtyuAoJNNn0PERVFupugj7uGIRAtq
	6fO99Yu7L4dKIrGewQPCWngIR7ZJD2Nxzg+jJ+dGdj14mftE7FdXG9GZAbaZb2leVoyImoEuyeB
	CG5DQZhoPv2N4DPArsMqnUhJPcuFnK7jkW5nO5SitGDlzS5c/jh86XBmBrT88qGyqNHmwmIWSf3
	GD4Z/efUag3fnliQ7nHbcxAeo0TPyMrUyRcM5GH8pjkkWndMJ+pGq4Ox1zbDfOhBIa5X5CCOCVM
	/UdRmejxRg1EMCIbE1iWNFVkeltxRLJEdis=
X-Received: by 2002:a05:7300:8185:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-38d472d5f61mr22929326eec.15.1798753599145;
        Thu, 31 Dec 2026 13:46:39 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm52769221eec.19.2026.12.31.13.46.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:46:38 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] tty: n_gsm: shut down timers before releasing DLCIs
Date: Fri,  1 Jan 2027 05:46:32 +0800
Message-ID: <20261231214632.3341743-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231202956.3226757-1-0xbeac@gmail.com>
References: <20261231202956.3226757-1-0xbeac@gmail.com>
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

Hi,

Please drop this patch. As pointed out in review, shutting down t2_timer
early and reordering timer_setup()/tx_work cleanup introduces locking
and UAF regressions and requires a broader rework.

Sorry for the noise.

Regards,
Yuansheng
