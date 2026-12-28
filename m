Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479091;
	b=oeyi8UR5oiJX9ia3hWuc6AHEVKoDOcdq9GOmttKBv6d+iokV/1lygpESihu4JQyCLW5t
	 XbgPQVCc03aDQZLjR/2DcuC9o8+gDCf3CoTWpsju8MSv8eSzZmmgB2YtV/pF3HSBA6M7t
	 /QVpnbBT7QhBaE/psNWdiEOI65dKAIjgTTGlfIiepG1mM1c3aejqf205sbZELU5tWXWwU
	 2vuOZoz5/fRN0a8MI4IvDEcylgKdBHpSnf4PY893a4s4fhgzP1ecMbe3zibnCoJNcCRZt
	 3GdO3tGqFbtHZsYYsf0fb73oIVGVfyRrL1Wn6HVqjKEOqAdZE5fFat93tgpT8Iod0rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T8MNmiTBMiS/TyFB2+OAAYB/nd4JFj9hp92f/8CxuHk=;
	b=BZIgurh+XXnob0AKHiMu4MAcrjl+x7GfQXwLuLsoAzGG9XDYaTfpnnBN9g68P3cq6siC
	 8WkMqQUbFWWiQGPW/VQXn7lZKlygH30ADIGPOak05GBbzxYj8jkI11VU/MiYhdTCaNlKh
	 NIXSG+zlkJjsqDxTa0GR4/uDCCvs1eQ5BFLAYGuG5P+0ONyoHpImV62vZv4R8pqGEbRqo
	 CLuheqOfAqc4Bv5nGBUedJ96hJPUQ2WbsuLoCknL2wsHeaWyEKS27lkBcrhBk5akvm+52
	 8REgwOw99vwbQtb7ktzgCn+o197fyumuvrNqP+Iwq5fnjEZ3wX5wMRSqPbC8MNCXUUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJyZQjwS;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603BE606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 603BE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJyZQjwS
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso4078564f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479090; x=1799083890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T8MNmiTBMiS/TyFB2+OAAYB/nd4JFj9hp92f/8CxuHk=;
        b=AJyZQjwS2n8x0DWFi0EqKjdBlV7CiImjTfFYF8cUMD1WHuPSJe0uYbPTkw9RbtAjkV
         Rs1iR2lefQtTJ6hX6UpXQQgdTNJGKkou6syqMs7zIWBWXh3ezIQgYzADz8zioE1mklIn
         QMtd7t9N8Yyh+AbWftLTSG8To9DiCBZUcD+bZqhoV70oZURsCefa+Pp/e8rjvIYMR0h/
         IMocoWZqrlqmRYlJNWS1ZssrJRjer0f7YypZboDxDW3e2kgeX0N1Yue+BY3M8u6tJzaN
         iYktoal864KmeKzuSBVqatZBbEDKYpoK1mUX8vi7Psdrg0i3Lw/Yu1eabnkjDoVLkWEa
         6XXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479090; x=1799083890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T8MNmiTBMiS/TyFB2+OAAYB/nd4JFj9hp92f/8CxuHk=;
        b=OEnDmF6sbE0MLfVWbdqSB3bRAqCgZR0XMpPREMnEQ6fxGqQPg8LDhkuWhV9Wq2cRDm
         cOWVGzA18cxr0dAiX3DgNte4u6duGOMtYaBNJA2ppGrx9LYIv2qB2kFqiU1xIFK9TIp6
         a/WXR1A3uPsW1Jnw3Ut4d4suMRAi/LJaiYpYyV+dbU6UXdBPVZqWX3eSZoktZHzJykTh
         n1DDjol7veoxlE2/DyBVczio0Hn7RyNp/bK1sIufaXzPr4k1Yd3nwyExhGjtpjWo+7CC
         qClE1QmZKBcmvc3FVPLFghZOJFJ1p+5HItcIqbQJOrnQ0TdjK/fulRa+vvBjA5/A0JUG
         4tWQ==
X-Forwarded-Encrypted: i=1; AL+hErFLmINwNXjdewdzOzsG3Mj7TM9XyZ0x7paOUFajffp2tayK1hTBpFzxVmZXl9ML7lCek94F76OsYOIHfJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyOEYgUPdoW/YBD04WUnIVUgBDqXw+17lD7RuXs2n3hJY+8F4Q
	Bg28gWBNo9Y87NuJHjruUIoprn9wViS6G+LJk6BqzErw8ecMUOI2Xgdc
X-Gm-Gg: AZFdTZdEGtGonctuJk3ctZO+P5D1fFck/8YtBFi3fW5O59ma6z1QbpNcbX/tLF1Ssla
	uqpipK8fom9JpMHXzfeQs/p2h+zbAQMqesVYWDa13T3O/ZkxA8mXltayIy5oDUhown9i2tJFOzI
	xYdXj8M6+XRLf6lpWgqhf61prIwBgWvvi0jpPt+EFDl4CmB5ulZeBb7Ffi/qBY2kUb1LpjVNczX
	rkYqr3mN9KK84FY5EcA5IhvykECda4nRhY4bDLAfc5I91TOkdNrxDemPOv96UEPfr6IVKKz4eUn
	Jrf+ZNixih9hY8MnDhY7FNaxppfFIXqtKnjorCosGZ/AGAjiIjZSGZ5lyU1S5UR59dUtiOItcun
	4bh8KLqW8kZxXVj0FnUPtb8knsWedbnPZB2HidcedGlepKkTrEmk/2dUsTbQafndX2NJbpjlJ9W
	bKGZz1suFuN7b49jbg8eB4Dck7PpSFu2csAuqW4EmuFEcOoQOSN80c4zILHy53yBryRtm9xDO8z
	pHD8kVlI3qMPNS975RD7Xk6eRM5m41u2I7FZ664H6+tLPOdxzjQr+c/9meGxGcJiSOU7Gsa7N7o
	gfjZ3+2Fc102KF/QbXSyD0hvyEwmd2EC/ugWTqfAqWt+aZ8CMS/uWaHv1uby8CuLnQCZoGyzEM4
	aG81UPfDuxj24JgVsYcz0ZuQFtTBNAS9uEp3cZtqMjyEAfx4VII2E/UMdYoM9vgturOkzpe/5UO
	7QIAneVnK1xutZHZ58K3moSRdA
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr19643931f8f.57.1798479089598;
        Mon, 28 Dec 2026 09:31:29 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm59282957f8f.58.2026.12.28.09.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:31:29 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: krzk@kernel.org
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
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp
Date: Mon, 28 Dec 2026 18:31:25 +0100
Message-ID: <20261228173125.55896-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209-stalwart-flashy-rottweiler-11be2c@quoll>
References: <20261209-stalwart-flashy-rottweiler-11be2c@quoll>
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

On Wed, Dec 09, 2026 at 10:30:07AM +0100, Krzysztof Kozlowski wrote:
> On Sat, Dec 05, 2026 at 01:51:13AM +0100, Luka Panio wrote:
>> Replace awinic,iled-max-microamp with generic led-max-microamp.
>> awinic,iled-max-microamp is kep as deprecated for existing device trees.
>
> typo: kept
>
> Also, please explain why, e.g. you unify it with other bindings or
> future bindings.

Will fix both in v3. The reason is the one you gave on v1: the vendor
property duplicates the standard led-max-microamp from leds/common.yaml.

Thanks,
Luka
