Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214230;
	b=hxudNy04AkUnwV3zlHe0gSCPDBp30Yp9WOK4GB8i+FQtwWuovVNj2k/SU9OCI27T+PD2
	 b9GcUttjcomH0GWbkrp+3g2gGJuQrIOKg+r1WCfy+W8LgJTRcHQlytviQPPh0b9qQvX2N
	 thPFts5/FKAJ0KexWLF92qWFaqw91a49clgS69gvsQ6kFvFe8ZJRou1+GLHk8Uz8x105k
	 ngwj8JQvn1SCbHeQgn4elOqtv7Ql6DCsr63hZr3m+K9j6QlvKUyioyZQ0nMRjUw6ku+67
	 jQ06XCCpOOkYqF7KAwveAHqmkIazEjWISQyYhCwVrElT8JekD4JpHMso0FGm1KfzXGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=;
	b=oDKPRuWE9vinjR5j7No6AEYAQEcyGxdHKIiDacYHQgw5tX/P/3qxvVlmaRNfc9mxhTcq
	 cvkUYdVioAUWNU8YUe9HiWI3th3om2LZMiF3DySiJgop6nTK/EaJBpEVBKkNPx9XJYpUZ
	 4Av6TG4Y19i2YEzkzi4jLI9h456Sv7eUew0a7Zee6oAvcLF/TthOZVXEkG8xY4u6Vy/H2
	 QRspe4SN5A77qc6xpKT/5Ph1B2aFLfzr55rTxD5n/SzJart8eEAWrpowKI+7HVZglyGwC
	 IP+fTTyelnSkz8a6RmU5rlK/2yYv603QiObgMmdi3/tp4GiFbpvoFx1+/YxCC+J8yRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwMHQ5Du;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55177606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55177606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwMHQ5Du
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-57309bd40b1so1449628b6e.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214229; x=1797819029; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=;
        b=jwMHQ5DuW6M+ykzmdoJvUiBLfc4zEecxl2bEYYeWPMqLE8gWjGNH/zAooFpejyKSWV
         5Cr66mr7oqs/NTZI4HzktTxV19hPMCytgyr3UlU+paW6TbbGexely8GjWMIKKLqwUcQZ
         WFwkLsOQpeOMYIbOQm8Do9uX+Kv/P6MxKt0GPBblMrffNP8Qk6BvUnwaaWXv8KPG6QtE
         2MORi/GMYVUGT7q1ufqntpMkOnTB2cz1rHhi4l3o2SZcnKZgrwbhH3lOb3eW/I55S+Rz
         TaC4poPOX2nbEiJlekOWtQ/zpuSbyAV8O9frp388PAhN/cS5m3qNQDB6JT8Vy/rntb4Z
         LBpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214229; x=1797819029;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=;
        b=wN+9ZlP7gEojs05qFNJflT35+Vm4YHGAWKtllS1yQ7he9ysMt6tw6PgBHR66Twu/6p
         1HuREVaypPEMaCFMHOpdSreBNRqlCbGfoYJrOVNJ680bXTGuDCWzmNPCNeVkX9XG6pFh
         QWvruxW9H9rNK4SPI3C4pdrt9CGAU+NHwy/A+txsXOPEnPTrGpQjjtrNdYQpxY1CaRFC
         UmhS7QHE9d7a0+h/XgMF7knu6rM+WwYRKwuSC7HzdzEa3sxHi0fuLTfFLqJbco0PgVni
         BPD8Uf/gLGAzL7cMnfzAd3GlwBQwagVIMMPMy97UmgAPC3ntfz/QG/8o/6Sihf6D3UTb
         mALw==
X-Forwarded-Encrypted: i=1; AL+hErFAuy98ZaxMyftDtW09fFtAPZMNg2j7E6zzEBceBDWwFhlq6rR/fBX05DAMhv0DVFxT76VFt7HAggn4IsM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/I+qClDSW6m1aki+6/BqQuucnPd7p8dEhIDoVfAn59sT2sFmDA
	/24HOR0ItcAOAcAjgfKJn1aPKzFgaxAgq5wCurIiUkSIZ6jVY5bEKpD5
X-Gm-Gg: AZFdTZe9viUv5HzzRpeA8N1DwwbSUIN96+rS8FgZVEm69NA6TGOIXs8D1oHP+gkXeLw
	lK4AZwjf4yl2MiwDA1fUcvLjbWYc6dwGf9MFk7yNNts0daD36e1G9suWUAVpaITIcb8zr1gopUi
	X/9LrBRUFVJ4KZXipDv4NWeYwGyf2H405JSWXoAxeKJUlF2xsz3f65xlyj4RUP84BZGRjGQjIxk
	TsISeW/yA9ecRYIC+pKrdToJ65xp5RAtBZUG6Zft6GKzKG1bdQ4mltylGdi4tXKp11DL/OHbLB8
	krBm4sdlSxFMIvHzIV+4/NOpss+B16TMFs1nbn5MYJiOXB9rcZ0a4xvzZKJ3liViuLjMkPrYYgP
	xJMZsjKYq6S/tvXt3XfoT26LAfXpaLEz2W2J0Hxz2qrkh0ZY8MDjLDhLv6jn8PSdVED6Ybt64cH
	8fjlWvcslPiyr0RVZyZeaNjxhxarkiJyJjiQwGltPa4Wr33cejCMQOSKSGRRHxN5h1t/32sageR
	vQ2n2Me9D0h3idaTFu6bXY9eW+VT7aVSEk1IX83ZC/0J3wLtaLay7TbCmYeIIsCNPHegzeLpw3Z
	jz2Iwru0L+c8oyaoc7IvBNAbFP/D/e9WehcdKglYmYUcweo1H3h01A7bfYh1XTNkNRiYMVpjMUp
	nthDfaNfom4rVo017i2oozUZVdY2HFA==
X-Received: by 2002:a05:6808:1b0a:b0:57f:b073:2402 with SMTP id 5614622812f47-57fe9b3ab40mr6795428b6e.39.1797214229356;
        Sun, 13 Dec 2026 18:10:29 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe6e2ff26sm5119185b6e.1.2026.12.13.18.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:28 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: michael.reeves077@gmail.com
Cc: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	Hector Martin <marcan@marcan.st>
Subject: Re: [PATCH v6 0/8] Add support for Apple Silicon DockChannel internal keyboards
Date: Sun, 13 Dec 2026 21:10:26 -0500
Message-ID: <20261214021026.2367622-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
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

Applied to for-next branch, thanks.

[1/8] dt-bindings: mailbox: apple: Add DockChannel mailbox
      commit: 94bee69ee6d4
[4/8] mailbox: apple: Add DockChannel FIFO controller
      commit: e50337da92a2

Best regards,
Jassi
