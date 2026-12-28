Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479028;
	b=nyhL0evhNoprden1A6Ia1leCCnGqxb1vE9qDYymupzu1SOjSr5WSQmqnTaV+Vwyw+5WE
	 FM3lWWLaUS8O2zGqZLUgOweADbFzNaWiOzGOz7iZb01f4fXV7yzyqExV8N7KDCQTL1X2/
	 uQ6HNyzuzgkmFkm4XzYoSY3TSFN27QWm+VPocRu3kdVyltL2hl+jMHPydvPkCzXAnZAb+
	 GksytT3KY18nXlXzwM+ZTSdJYZecgN3IhW4qN081ygBUH4L3dzGMFysUvAlYz9VlbPxE/
	 gXGGz7HCtXFEdZ2BKw03iztev3AzjA+UOb4iYE3v2jzjCpj8b4FyYFn2tC3smSnpw/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K2zRKzqVvh0hRmMRmPEogi3z01gT75SfX+XJ/T2kPrQ=;
	b=E2yRqm7ip7maMvZtvd+uQuCdd/FjbPTTw6HTz+cla88R5fKmN6uPxmZFkT3/vs55vrw4
	 yG63AWmorgd4fPZE5MO0kOZ36E/qMjq8IjrdVOLgln8um9rLLkc19cj+7sFz8xJDxZ32i
	 xQxBp/z/aBrKDWhpm7ozqZjK7l8kNMQMBq1VFgABbdQxxMqIEM3mMhL15jOdOzkoFWFUK
	 oaug+8f9WKIrvuKQg9UpxNZSaph9/+g16VpUHezdMzdaiDHZRP63hstkcSZ7iaVroT/Hf
	 USXv3XR4oFl5F87TlnBArUqUe47woTZneACmBH2inBiCS+V8N0JozKXmTZXDPqMJt2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0r3AQIR;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52088606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52088606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0r3AQIR
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so744007f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479027; x=1799083827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2zRKzqVvh0hRmMRmPEogi3z01gT75SfX+XJ/T2kPrQ=;
        b=n0r3AQIRosPQLjolq8FXa7qcFBwQ0AQS9eSr+1dPIZ5baPWTNTscRcFnvv1WMtHK1Y
         F/bonnaT9ftU6ZSOC1zt0fs9+eFlXL+hsvdZsXI5fuI3F4d+T75IvI6ljiu4wMLsr0ne
         ugs51U2KmKNzkCsk9lIl/p6ld1/XDTD6rHtJ1oBCXxceCf5dU23UeCtWirRT7H9oKq8l
         t2AjAcu8JuPAY1K62P6MDvC7H/ewhb+9frywOWargapjVKL572mUKI+huSKuW0XhPiAv
         Lm1AErcogV0FhxkYKG72ICZ64AUTqvAEQztvzpZelD90OOibF9gbhiJQGnvnMsaVHfAK
         X+Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479027; x=1799083827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2zRKzqVvh0hRmMRmPEogi3z01gT75SfX+XJ/T2kPrQ=;
        b=uAujF+HAuj+PZA4Oi0UB6KA2g4trfSNfafuyj0EvjHNlDS7w9d93GF5N/s9L0iTTMV
         Q1e5IOVlmx7ms2jckgXNrsahAwQQY7/AJi3egg8J/huvu2ELipb1cplHA3ehGLEL+xzq
         4Wv4xk/pVB4M/x6rh0Wc7YIGwL1P4GfsXQmCX0Xvko2NjS6dUWnvsaHYinzJId98o0LR
         VN75fYOYEAj6cGui1i5enhhALDvYMGYP5U195fd86B873PK3AmRp7tH9ddcjiqbAncAZ
         hyDc4UzR+e8hnujYqzQ1KmEnwHcppK5Qz3U4sG0hZcfrkfJx6iZsUCTHR4UaerSBCwfe
         ml8w==
X-Forwarded-Encrypted: i=1; AL+hErH2Qjgjvh5tJrr5BpH+OmQzM929nAD7qggwT0rhUsQ/z4gRZyVP76vC8OAN0g4Z4Ra6SXFH2qKaJCEWEhY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIbXTgUDp46DV5UWMboZJaWUglwakTJklBa/yEajKk7rJRnWdl
	0FVCUbdMth6E4OgQQqvidss+SdBgSdvNMByM4VeG9USh+6pVkJW/xVD4
X-Gm-Gg: AZFdTZc2BKXIqCdWNw/QfB23JvaDQ/o9zVa6A0tnlTY7Oec7e6zeATenm517casrJIO
	5sd2G2y83aD/3vVYb3cczzgzBDvqodLZ35KTypte5U0doFYpvKQ6BiKsmMbG/jAFfNzE1FLa5ga
	3waZHg0OSWPuvX3JWvwrGFDWYDBmHl+sR3Wn5Z6GUSPIdVDCTHDya0cwq8EJGfKU7IBCswTUbEh
	UL1nPmTLjnzfgoKnCWeoY3b5/Zaa1iG93+W9VXWcZSNYTyIHpFOLxTYwrvzXGvyKH6xmNdMf8uA
	JXLygNjoCxWjEjA6Gh5iPmEDgwZ/P9DClIw7zsGIm/obaJGpi0J9URbwrjAhGoITZVoVaxuNIK/
	Mcet+Q5Arco3QF4Qb5u9Zy3zbcWxGk5nw3lb43NRHHIUiFF9ZV8wmzEfFIgs1hiwRBSp629l0ES
	3tZupMutzr7hdw9Wrm/stTU5NidD2dmyEWdxxc0XtlYYYBJojAwuZBGr6xaDizuAD/lg6+aG8ZH
	2mpa4bGcikp4Tg/bmjaiFS4uaH3FBOEWDxY1e3jluPfRd639eLsNd3URGcLQ20a0u1kjERLBSl+
	WfMKhAkW6iVLHLWijQ2g6rDorQMD+fT44kbDMV6W0J6V0fyM8LuZ738AOVjI0B4eWLQXnEQbi1L
	EP939lofYg6VK2nefODneFVjbfoINXcQeqvDNqJYnMoj1er/VMeZx7ktUoTYx5QJbNLFSdlAqah
	8fHJ1VM1Tegc63ORAdDO8qInVw
X-Received: by 2002:a5d:5c05:0:b0:4ef:6f5e:7bbc with SMTP id ffacd0b85a97d-4effbcc8530mr31445787f8f.28.1798479026299;
        Mon, 28 Dec 2026 09:30:26 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm45977857f8f.47.2026.12.28.09.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:30:25 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: andreas@kemnade.info
Cc: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703 backlight
Date: Mon, 28 Dec 2026 18:30:21 +0100
Message-ID: <20261228173021.55758-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205105528.33771db4@kemnade.info>
References: <20261205105528.33771db4@kemnade.info>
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

On Sat, 5 Dec 2026 10:55:28 +0100, Andreas Kemnade wrote:
>> +  awinic,pwm-input:
>> +    description:
>> +      The PWM input pin is connected and its duty cycle is combined with the
>> +      brightness set over I2C.
>> +    type: boolean
>> +
> Hmm, shouln't this be a type object and a phandle for a pwm intput.
> But no idea what is a sane way to translate brightness input into pwm
> duty cycle and brightness register setting.
> The driver can just ignore that for now.

Neither the Nexphone nor the Kobo uses the PWM input, so
for v3 I can drop the property and the driver will keep the PWM input
disabled, if you prefer that? If a board needs it later, it can be added as a proper
"pwms" phandle together with a way to split the brightness between the
two.

Thanks,
Luka
