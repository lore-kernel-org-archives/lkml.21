Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469370;
	b=QPC2j6yaKJ7tTVbrJWjdEs4/vOYV8/8v9QkKDcvQE2sN2Er6wMXg5psoTibkdFmwtKN2
	 owuzl3KoW8Yvw4sz+UKWpfzVAVQ5p4K+bHWjjePQtvDCD+bKHw5teAsejci6a+XDyiXGM
	 NozbXdLoAoZUXl3zMQ4XzBGeBwLQ3vQTCcmlPfzft1FXDqUxAjl03vIW2Sp8bhEigA5Rs
	 lL8psiPpOowgaqaRBR87eTXngVROiROeTAL1JtnO18sIniFb9gFsjIRd5dxRPjrRxB4Lk
	 OUexEHIWOWtUiGLqwaU5ROAuIQSGnEIFgXP6LOmPqtX/Ph4sIBsubQVArSqniVcAgkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=;
	b=ZPACgsYN2j9W2+qIbHH2jlpXD1itjaoBmoq4PG0HP49AE1xTE3pkPdkb5TS79i6T0/+l
	 Y5fq6VI+AmJV0AN/Ye2oNrQqcAORCORJADldl/9O1gMjcuPtYgRd7Hts51EGBhqs6VSrx
	 TBUoSJIcok78ULgmIOE7nVNojIri6O0HordDu30pkZdMrwV3eVutz6O6bPRz3kw5yi8WP
	 Uu//Z8+IlZMGkzA/fFwerkGkyivlOEeD4Zl0qRaUDxzYv0chvtA5yV2UN8IHQqWlHGXxo
	 DOfkOkeXC61cwZrvHqf1lp/mCJtPzeMaHiiDOMYSAaP+E9iKt0HkS5snwroMUY++Jeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QxGEWnqD;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB65606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB65606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QxGEWnqD
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921246186bfso2533776d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797469369; x=1798074169; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=;
        b=QxGEWnqDuy8TJOiAowrMkPZcs6tkcvRmlouGGXqWy4sauyO3fjaXgDMBS2nzuYO53m
         hO152xBCnS7Hzx5mNNbmR19HfLyuI6epPkrJ8wfPhfLNJnFToOrlFnySQDQOx20fy8Oo
         TA7fOfGvCCV8ya2j43w5KAjQH3skhvtHiDkKwPIyWf6VgYuo6cxzCrqoCGGObwB9//yZ
         OLusXlO+qYtykJa48KMe0kEz6aO0aLrZ31ffmCp+T8P/c9KF67IHHFIPpzTcchlDw+69
         GbsqDhGJR+tMowJYY5pHQPFNzK2O0MfjY0KSEbpxrVY4E1upka4ZNDlJ0rOR1pqW71l2
         4ivA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797469369; x=1798074169;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=;
        b=J6ovdtdJXkrQR8cvDWbhxvyPV4U7ds5Q4dAWkDNTyl2kcmOjIRnHnt3I/fOV5Y1XF8
         ztbi+8hj33wnqZmwWG/XYpvGqUrDG0R3ChL0YTCmyEJ03KLkRT2SYNqZXbZr0se8QlYv
         pZrPMuL8MKau+3Cln0NqyDi+Rf/xwS3b2SmrqRV0YFnsaChZxCEOl8kF2LS62Z/FaaxT
         ImD8lNcxZUUZqWkxGCvhNmHUJm7LQaNIndXanAQR4FSbmgGEFMg7I6BDxWcoA5Byl7R4
         KEUJszXQnqwJRzQNemvsAnzy0VBG5lJTG8NWGMtG4Y5Xi5/0BacO+ILKyWffOc9IceHm
         Uivg==
X-Forwarded-Encrypted: i=1; AL+hErHm2nujdmtZ8/+b6EnxkqzjjCm2EPpmnPw4a4z8Lp80nTaLY6E/yox4vWU1bY723TRgkxXttewklKo/uMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa8Hw1+T3uzkqH0EKQMZTbTtRWRikThbefw0AwF3JPRfsP0jDX
	HFBqSPs3o5m+S7gZb/8ZHBmyJYCAK1DgbRrmoBgYGMTLYnNTQSBGblk1M1vr/ygD//X1m1ZGczr
	ifWl+J10Syg==
X-Received: from qvbke10.prod.google.com ([2002:a05:6214:300a:b0:91f:8f6:9128])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5ae7:0:b0:921:dacb:cc31
 with SMTP id 6a1803df08f44-92453391227mr5368266d6.52.1797469368440; Wed, 16
 Dec 2026 17:02:48 -0800 (PST)
Date: Wed, 16 Dec 2026 20:02:47 -0500
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217010247.577731-1-willemb@google.com>
Subject: Re: [PATCH net-next v26 00/15] net: pcs: Introduce support for fwnode PCS
From: Willem de Bruijn <willemb@google.com>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
	Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Simon Horman <horms@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lorenzo Bianconi <lorenzo@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Daniel Golle <daniel@makrotopia.org>, 
	Zhengping Zhang <zhengping.zhang@airoha.com>
Content-Type: text/plain; charset="UTF-8"

This series does not apply cleanly to the current net-next tree.
Please rebase onto the latest net-next and resend as v27.

-- 
pw-bot: cr
