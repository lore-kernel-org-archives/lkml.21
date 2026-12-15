Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349386;
	b=iJbyAm8LF3HCwvfh8EssntUZXrTZIjboNMi50Z1QKeE5VD6B5Vx3Et6Y+k3hd5LkYYIe
	 rfFqYTlwHpGT3JBxUmwwUQB1a5pohVqreBLaP0tveovmM/j1xZhTHckXjrxqNGCzPenFV
	 lp6V5HH36RrKMe2bigFmEodsbrdWfki06Bedwc4aEoA/hJO9g25AWpzWhJfaJNE+CU/yV
	 deitZr8elC2aAyc00xhQQTwr4q3zmJXGte/7w6r41WSRi5FnWMFJKX5AgJP7RHAwt/CAS
	 2I6T/TSEx6QIMOUa+nsT4hq26XSFFujIvz4Ry0h9p2Rk7dPiyd/Nj1hbru/Nb9aiK+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZEE1NXJM8PQJDrXm1Qob1/n3/kPfMaOdWEz7rbYL+iI=;
	b=Z8+U+pB9l4JQtMWcIgw4kqdwAndV6Ra9ZXhB8FTbe5zR7cpPXYyRglQcbt0iMxQVNDjl
	 NJqot95QCkdOqiD81McZ5xMW4LkCrH1trqLCUDP50LT/rJft9RAIt0/5Qp8FDafqLowPJ
	 ZreaosCy3xI3dw/nod9/fTx9bKqiprwS6ScFZD4czAD4A/gxpG5omsYlV0m6xXogpT4BC
	 ISPlY3BD6s5TR7NwnqhpE04U8EjGguT2Q2uW2SpGGcJOM2Se9VHtNcrWwhPV2fUw0y3Gs
	 QQpnWSLLsvy+b18nVYjaOAscE8sIQ5vzHfCWXncl+oHAKaMlYAPjfONqXKx30iv2Liw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=HEBTqefC;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC04606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC04606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=HEBTqefC
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so1422975eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1797349385; x=1797954185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEE1NXJM8PQJDrXm1Qob1/n3/kPfMaOdWEz7rbYL+iI=;
        b=HEBTqefC5lZZXaB0ZfQ6FXLMVyKuSNxXMrCmqfn5Tcjsv6oORXM0RRRPNAGhceXwQH
         RfisYwZaWaBNi+re9xysIRyaIlzsBgm3JX8efKhslNmyPepc/qXxGbI5Mc5GsodiASgp
         qb4sxTUmzKqi1XIRQ9F52lDQzDijOP2ya3ubw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349385; x=1797954185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZEE1NXJM8PQJDrXm1Qob1/n3/kPfMaOdWEz7rbYL+iI=;
        b=sNeWWYTnrjRmvTQT11jfQNgDqSBDfPH9mmperZgKGytCq0zlyXvSS2pwwsxA9232QR
         VVWfAJymSunwJnezGh/DPn0FAYlER6uiBsULelXMaKhlqyFFYXlavbcuw5KLrNLBzuyG
         Dw/s40pNzwqQ/XDXtduxiD8tay54tJh2lqYmfx2GOrt4ha1LvEcxNxXIJLQCE88K4KMI
         94/Qyb6l8bXGhpyrtw3fKLAGLMTf7xzISaXSRtLfkjJDVaO3o6fLfrnqwmICkwfUe4LR
         LqtvlmTGk6RskqU3TxZkAt+fVXmNRJYZeC3f4vyRM8dPf82hNxV6CfytwfUk+yOKOdGQ
         Mg+Q==
X-Forwarded-Encrypted: i=1; AL+hErF9z3v6lNrx6z+pE8hnYT+3bV9nf3xTrrhbC1pV6BwdCnfOju+f4xVBoRzmtiJPLHSqaeJxWewH/sMwems=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNyo4TH1DPqQJXpJpk4Ylc57v0SW0HFRh4fA0EXfYMoCX9KS8e
	LQZ6eFikXe8FkzlJxXmHrnKJJOvcvilacs9QR0e0E6jNgWylHjMwNkY4POL9yyCejGs=
X-Gm-Gg: AZFdTZdTg+3yQCx0sy7bIHraRFIsRU6b9Kglre/q9kDCwVKfHnvzk2PV+s2Xa1lcVzA
	nIteN8DlkBfJY3l+pECkrzF5BbtkbrN6NbfpvkgIEN+FRIoxmyJp6EiK4XxJ147dy7BjaeyoG9Z
	/UjHelAGlHPPsSAJqZaa+AqzBMQAnSTviHAxi+H1AJDM83mo5we/kmhucyX7rElBgLvGXZp5xOG
	CURLQrOFKPnvR9UqbMZqRwP4y+JdyfGmI8mfe3nCEoZaARflezD3QKKgwLt9OwRXp53NRuWUVwf
	HJW7IR3SS2YdUBf4V+4QcA8ZfnIDX+Fio2dzNEVWBwaGL7mKA+8diO0dJ3p8HQBZNijl0UIeEce
	UeBVvSGZ87uhPa9TR9BLXNf8e/AudM1wSQs5V6UVNYWWTTOb3Pw/ZQqvZRSzrwOJP2IXvNM19xi
	toVqtdxXqEvQUTzzXpywWZbHSklC+DE0WRQ2uZ96rJuDVlZPbhQCoIQ0Au8Rwpp++K42kqihBjd
	rN98QjQF+YCi1BEcqKtqi5lh+5pO2arKbJuu6d8DDnE5rRMxxt1TgoWeJfhwMt8qWq2+4NARj+3
	eFVrnvAhgd2iqmZvniCBvutIyyVR1yh6yk6IYtSntnBSiWRg4LczC18ZCpPT573oeew/IDneG1r
	GmGf+YyQndPpvWbJeg3xP60j2DCr+D5wBWg==
X-Received: by 2002:a05:693c:2295:b0:386:548e:e533 with SMTP id 5a478bee46e88-38a40ac4d36mr3456793eec.18.1797349385190;
        Tue, 15 Dec 2026 07:43:05 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1343sm5136988eec.3.2026.12.15.07.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:43:04 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Hu Xinyao <huxinyao@kylinsec.com.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] accel/rocket: Fix BO creation and prep_bo handling
Date: Wed, 16 Dec 2026 00:42:17 +0900
Message-ID: <20261215154218.1035635-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215113615.2018174-1-weihong.guan@gmail.com>
References: <20261204174009.274509-1-sidong.yang@furiosa.ai> <20261215113615.2018174-1-weihong.guan@gmail.com>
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

On Tue, Dec 15, 2026 at 11:36:12AM +0000, Weihong Guan wrote:
> Hi Sidong,
>
> Tested on an RK3588 laptop on v7.4-rc6, where the series applies as is,
> stock rocket.ko and this series swapped with rmmod/insmod in one boot,
> Mesa 26.3.1 Teflon.

[...]

> Tested-by: Weihong Guan <weihong.guan@gmail.com>

Thanks for testing!
