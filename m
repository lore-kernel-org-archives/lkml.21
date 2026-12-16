Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414367;
	b=EejyL4ngU+st44rg+i0s13DVb0b4tih11Cx1HNpA0O43o7mOezrxfK8oAJhacSshuQBe
	 u3zUsH8Rh4PJt14u06KptlfCqerHXibwlhdYxI/m0dh5WguDIWhsG3JN2/oyPw7MfNc1c
	 W6NHQWrQYHpaYwYs6WC0A1y5CWhAEfalN8YIbCEXhQo8Sb2rxdjglLB1feOKWj9pruNpa
	 fm1I+hP9vThJZKI4dTzvLfDn6DqoOeDv3kwuES/VduaYlRXtKlcBeJEjHoI9zIbkFJf/0
	 CXwzzJjt0WiFs0w61T7Cb/0H9ngbiDot3wXt2iDcU4a7GU2OxXqOQ5mornFMixrBjFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PhAWtVVdlb0XdfU5IfV6MWcnGUriVh0KCAPGSTFJ+dQ=;
	b=ttlbHzWtPvtEPxdOa1QSXsqdE4LyO58PSfZw4RIfaqvQfyC2/3DrUC6I/KRTZ4FPLk+m
	 or0Yo/caKI03SBTmmit744Kq0WHHuSGeNK9Cy4Ez2D5fShS1f9IhTH0XDUTLS5dpYRb9S
	 4Y87Ov3Pme6WuGF4WEI71iWgzuKUIlRDni3fl6BudOr8CM+4+xr4t2G9s1RwG3tH21ZXx
	 Ud32EtcJVMZ/zLxLO2YL9vPzyHZ9kit+WIYRCcO5631BgoYh7MuOz5G5sfnJg7EckmaQD
	 LYnmvvaDOYh3qb9tpZfCQtdmIMeq3r2w0COCGYf8y7Gq/WarM1Z1tK0+3g/kfoNM1eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+5QsnQ0;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB55606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB55606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+5QsnQ0
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f533bc59c2so612535ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414367; x=1798019167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PhAWtVVdlb0XdfU5IfV6MWcnGUriVh0KCAPGSTFJ+dQ=;
        b=F+5QsnQ0vc77eABfvcNDhcR5qysGYMkojc/K9RN8K/JNl7o8CEYp4m2vlgnA/LigmA
         bx9ytxku8aJypRb301sbRemodPO9BcBNraOw/A0QGVAX9q7rGCsYvpMbjwUvoR0jne3D
         oBX5LB2mgw2t2qsC91rJpkSZUE9VIDxLlHg78yZer3Bp38pScHtVjBLvusDq1MRktqpH
         QWst0g4G9uChc0TYq+gYQeitpjTGhtk8ywxOGBeQDhdEE2bZ0gS3DREfYIDHBpi3Jnf1
         MQcXhIbJnIVOF7J/ALXn1GO5RaQsHHgVYuDBN94PcF1cBwcsPeuExA8xIcDfP2u/BN/h
         G4JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414367; x=1798019167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PhAWtVVdlb0XdfU5IfV6MWcnGUriVh0KCAPGSTFJ+dQ=;
        b=har5/QHpiAPLAHIP+V/OeS6wlZF0chKUSCmizJRFcjwcJJajSMXmNwUqUT57sRsEme
         7b2HjnNlE0rk6uivo9DHzdEW5MmiLxD7t8GPZeW4I/Z00CcHLZZOw72JynYKoIHn4jP+
         89g1PNf+e1DWNGWhTfQllfytEV0Zp2L7h+SsUDjYuCRPiVgYKnip3KBSCXXhbhG73djf
         D1BBt+RfWAcoa8DN0Fa3rZKQQkowgTj6sKh7X/HmLJeFjx2xCF3eQk9z+ynWs9bhcDqF
         noRN9Qhw66L7KeNJKP7my2vePs8B4McTDlE/ICodyeEvUyJvZ2sXPHhntKbJWEkpUhdB
         x+2w==
X-Forwarded-Encrypted: i=1; AL+hErFSEIWztADRi4usLovv8OqXwxnuuFo5lACb+/c140ymct3wKaQg/0zMl1z6KMWbUr0PLaN64fHKsM0dNTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHV4eEx3FUTNbc/H0XsGa0ZaL/IATEdNQ+hOuRtLZIISrKjrNe+
	h7so4skGd3eFTOSO21SS/YFhvdmVgIBdKlHQjcdXGdOYY7FzvMUybydJ
X-Gm-Gg: AZFdTZdK5gWfA6ukjAzAuwXtAATgY0iKaixIiHiz1nuGvonyPd8XdPkJck66t7mGyS9
	dN02ZRPRYWtjm27DmURap7RDn/pa8mYlh6Cwh+KFLUEjlQc1Hs8KX3Q0cCcEKLoJU12YeD/XO2H
	Hv4Apo1GI2OQwVX8ydU6ScuKkQN+wlDizv//iRKg3oh8+yPoT8TO9SetE15dsZZLN8gWRPzq0nC
	uctCX2/u2dKYflUxtO8hu3F3w6SxF9J+zG1o+g9l1GsWN/n8S4TFxEpB308YI8s1p52eGpFhN7g
	wulDahM1Rx9op/p5hrF+t8oEE6AEmxbMsD1UNtnOZ9WeS3YJVhbW3UQfR5FI91bXdIu4SWsjCBw
	l23pHyGsWl8nf5x6YhxZqwFLmnY4PNq49u4f/m/t7U+zLBJ9CqhXynudad3FmJ+1xSP3SHbk4PF
	ai4nACBDgn15FZ4mUPJsPYbQS5tK/DUTM9A9yOTjQStqSfovOecmaItLb5snO01eVSr/3q/6mQl
	+s3BCU9qUxRnf7zMbBDNWVVn+Ff0DyrF7FauRZ1DBiSQp3b/Xtu3HbGO/LF66gMAPIn6vdgsA6W
	rKgEPw5NJqg2CwnC1baK8DqZ4bnBktKMrm53+jbCdpE/nnA3zZE6UthWJGSlwg==
X-Received: by 2002:a17:903:94e:b0:2e8:c331:fc30 with SMTP id d9443c01a7336-2f51f2f7e21mr16141335ad.69.1797414366668;
        Wed, 16 Dec 2026 01:46:06 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm45311485ad.47.2026.12.16.01.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:46:06 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-wwan@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: wwan: iosm: Use raw spinlock for task queue
Date: Wed, 16 Dec 2026 17:45:52 +0800
Message-ID: <20261216094552.138081-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214163824.dlCTbF2I@linutronix.de>
References: <20261212101511.82121-1-shanshanzhang711@gmail.com> <20261213075000.99999-1-shanshanzhang711@gmail.com> <20261214163824.dlCTbF2I@linutronix.de>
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

Hi Sebastian,

Understood. I will state explicitly in future patches when a finding comes
from static analysis and no runtime trace is available. I have also added
this requirement to our patch submission checklist so it is not missed.

Thanks for the review.

Best regards,
ShanShanZhang
