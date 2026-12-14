Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231681;
	b=WH7nVFdDEOElDUpzAmJlJ9cQahQ3CLlBK4+Uy6CD5t67wC13s70ApDsak2dkcWjAZAV8
	 vbWEA6pBwcVLRtK1SrbD7btmcPHJztAzzaSXdLJWI+8cJCFF3/I0Xdnwik16CNfLJ5q/P
	 ANGo5LkQc14oLgXLWcNBn64rZm4YTDb0XftW5pWXLlEtgUqnZIw52kliA/j9AO2OZtJO4
	 iHGcjGm41rfEdd7T1qVSOF4BPmr1EapT+xVNBo/GB+DtM6nAWZczDkfriUAsep7uQ3rZH
	 SEEsZ/fryQoHJHXclOL9R9TNCDprWRLNy8D3oZ43EhDYlPrKa0e03Jdujhkc8arO50g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x0amZeecH9Nb6ZB5mVUvJvU6PAGsJIzcXgIXtRxUQbk=;
	b=vPZ/9twgp+7T6wj9hUcBAcVNNmzLuRflHylxEM6VvTsCmIa5GLe1W0p69CqH0Pu/R7mj
	 L7PD+obgRHLTPScDJSRXXfIEEk9j+zJpAd8xZMQhtYru4GYU2O63g/6zPL3FpMb3CseXS
	 svlrVMaJM/faI9Ibtf0Lx7tG8lxPun55K2peg+xQ3on78P7rjSuYHzpJE+nVXonvmHQR0
	 0P3wYD7SS0dt+HszMXjyKJurXGFJDyNn6RRGhDWdhQ31ty3sr8OkU1grkBDt7sMXQyxW2
	 1XHHAlBbXP+W4rXn++Po86Kk5yuNeg8NBpCMjKhSIcIKRfqC7KwPn3kYwcadytUrz9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=REpT2PWE;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F5B606A686
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F5B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=REpT2PWE
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2498673f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231679; x=1797836479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x0amZeecH9Nb6ZB5mVUvJvU6PAGsJIzcXgIXtRxUQbk=;
        b=REpT2PWEzg0AA5Sfdjsme96gpKNt2KTg6bKnAIqUorJ4YaFu2kxR6gV8iIb/sJso30
         fiQ+19WRsrSitDTFE9E5TmHrYIP5PCUfBrF61MSJIoIjSdsY/mkAxJwh6V1CQ7kUsSV4
         VE0aJgRlORMLUZ2hG8l64mwrIu1khItk53qTIA2RzoAj7WRC3eEd50eVKGxIWo9OEt5O
         32Tm792JYxbHvvVbJiYJ6ZDVm/Nfj8oWEK7ts8WBhovPLcZO/HsrkUoWXVpxCMZ3mfC4
         4haE7aPcp0K+328ywTqEurBydaGf7nopHdDifzqEnd/C6mT0l7CfwerGIz8TqTM2btD7
         HGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231679; x=1797836479;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x0amZeecH9Nb6ZB5mVUvJvU6PAGsJIzcXgIXtRxUQbk=;
        b=KZI9GU/i7Y3dPwYipjA074kYJHWSRauQDY3Vj5Pkfr/X6pvleFCwEvdNKPKRQbUbsR
         mB57v0RnUAb/kpIiEicWISbxbaeX46VXE3/nfHJvm5/cwXyOXmcIzwBC05hnvvpYbz3E
         NG6LbTP54CCPkuJrYfTO6Ex8xvEPPRKFs0jar7b/HyPnJW4UtlEp6pelUARDIhtFiWLE
         jZui5/YsQIln7qBWiliKhmxd2XYa+d6rTtGxSYmS0zYRCCM61qOfUwZXUFGhPVyrn9Ou
         Pl0cfsNlwcXUq2onsxhs3ed0xgJtOe+ZU7wwazHE2dlrSvH9pZDvewMgU3uIJEJiLWpL
         ujaQ==
X-Forwarded-Encrypted: i=1; AL+hErG03NTm8Zp5GutORz+KUwGo/P+KMJCDP7FECFy18YkZaw6jN75mlY71xf3O4dvtAIHk9OsNscMkr8Oa+Dc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/khNBrCtZE7/TPeHZLA0s+NmvwxSEP46qL5qzsQulHxps2h3OR
	mzrcVQCmrjuy+xNgrP1nFAkAl8GKjxCEdZlkNpe886twRw3H9LlZ0Rqe
X-Gm-Gg: AZFdTZdIXDRf2a9J9uQ41YLnweosjvrEkBv05QkLe32o29YNdKbxpL6MR2PCsOyhF7S
	1TrUSuKPcQiZ8Q3QSWGXdluO5uUwCv300KW/2uDrWlNlO7cdMt5YLk3VnzKu1mIoGIClTVDhHaM
	RQovv5LUoy/z0Q7hXR4ppP5ciJEjJHfJweHONhzZQNpSj0eo7n7Lh884l/knsa51w6RVftfq3F2
	T683lje66HDDg25n5dJFtsvv69aBlbRn2wlR4CYcie17BPFqW3DahN+EzYWSPPU+IGsh3MFBaVr
	NVhkoCdhmUtYPVTt5ydPTw03Oj37reeg0kxGQjnr2l/HFlyGRsTfJS22Pu/Ul6Jj1FpjqzYW+UH
	FrDUT0IqCd3Bj+tCRy2k6JUvS+kDV68Gy8dqPfIwGhdg0QZWImK007azNOxD+GiAJElPS0aOrgj
	fJjwMhDe5MKQ0X2ici5u44RD3mjWnt18fLS+AOA6cf8z+mvqDdwezgOG5Mbc6w7wLx0N42/iGxD
	UQraaQDU5JVBcHHVouRWaQ+nyVKWxUXJsFynikqoxs8LX5YQN0HGsOtCd3rNIUK9SfMCl2FHf0q
	+0Fksv0EIOMjS08/LiAzIhovjm/O30Kl6OLEwq4yCK5Q
X-Received: by 2002:a05:600c:350f:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bc368947e1mr91030685e9.22.1797231679241;
        Sun, 13 Dec 2026 23:01:19 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47e991sm177762095e9.6.2026.12.13.23.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:18 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
Date: Mon, 14 Dec 2026 10:01:16 +0300
Message-ID: <20261214070116.1262687-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233342.098bbd88@jic23-hlaptop>
References: <20261213233342.098bbd88@jic23-hlaptop>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, 13 Dec 2026 23:33:42 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> > description: active-low data-ready / proximity interrupt
> Active low would normally imply a level interrupt yet...
> > interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
> The example has it as an edge one.

You're right, that's inconsistent. The INT line is asserted low and held
low until the status register (IRQSRC) is read, which is level-low
behaviour; the vendor DT just happens to request it as a falling edge.
Since the line stays asserted until acknowledged, level-low is the more
accurate description, so for v6 I'd make the example IRQ_TYPE_LEVEL_LOW
and keep the "active-low" wording so the two agree. The driver uses
IRQF_ONESHOT and works with either. (My on-device testing used the
vendor's edge-falling; level-low + oneshot is the more robust pairing,
but say the word if you'd instead prefer I keep the edge example and
just reword the description.)

Thanks,
Adil
