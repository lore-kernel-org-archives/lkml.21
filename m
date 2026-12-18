Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621132;
	b=HCNj76Mo97VMDZzjGxwrcpWbaSyAnZ8ZRZBYHnUAvcjEA0X7TmTHWiHE91ndQPLuF4HV
	 aFAUKogHDLIeQpzLFu3ul5hneJRvKoQJ3TWazsirTH+uTJeF9LeJXz0W110K3eYSBhsQq
	 KLp7Cq1sc9YS9RGlJTiDocCxmhFhgQrq1TpzE0Q8b7/D2PZwzpYCGDgQA+jgSWwSvCcet
	 nRcJmyn+jhBi2365HzQWaxSeM8iAFckIwSHnalL3O0M+kPfa1mXuffUzVEFUDbhKIaEFo
	 vwcqNxQcVH0CQnlJy2lQuzC4JrQx7O2Cz8/UHRa1aoxoXczlfsh2NZ0u9n+byHlG9ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KywyANMXqlnFCP+3thRNqYEvr38JTxb3VJAQQ2jB/uM=;
	b=prO7ehJSqxy78P3TYQeH3qswX/q48iuBbH0yR7aL/hP86LcssE2BnWPmZvQCvgnj8rru
	 xF6kAReIVSWt2tpbDj90fyh+auo0JLVc2J1sohLOff2/XarvaWZmGcPbQpxv3E4e3+TGh
	 NTo9c9oRy+2PPxFx47iHNylNqe9qA4rFsvrJJE5PcibXC6BpKstsPntoOk2JdppWRiCor
	 PuSuj9f2r6nvuc3qwO5P3yYIK2bifJxvAazZn+Y+vxv8XHfXIO3rxTClIAR/rL0BLi6Ur
	 sbDMZGgEpYDgx1L/H1iO4VgLey8LxRyh/kIgttFabaBx51erR2S/ljXL53nA0/w9weg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjimG2Qu;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A9A606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A9A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjimG2Qu
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a358881793so1488680f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621130; x=1798225930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KywyANMXqlnFCP+3thRNqYEvr38JTxb3VJAQQ2jB/uM=;
        b=BjimG2QuMrrE2Pk99mH5px5JT1c2n5270tZLLU5MF5Gbl42/g7eAXjQGOj9LKmL6q1
         o7ypa7M4KsCRBjvbCZToidbN/w1iariWaQhLJLYIAwyWYIWsDCw9nia8nbol6e7fhaKA
         1w0/cIMsNa3axm7M9pk6aFz3ADpwKhhLHDY0dDzxw5q1q+U4cTfYd94xQYrnRkm6VGd3
         VlASUA+pzHjRn4wo4EwZJDzj3s2SvBwWidZ9sgDgflv/51jKKsCaE81nPyN529XMVlMa
         nia7+SCpCGW8+S0j7JE15zdUNUa5+uzYfeaEp1soi05gKrCJLskU2hUeW2lQBdQAeiw7
         yjZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621130; x=1798225930;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KywyANMXqlnFCP+3thRNqYEvr38JTxb3VJAQQ2jB/uM=;
        b=Bpp2UuPT9Cy1fqhRBHgysIVTrI/If5ymV/n4qdhcajD4GitaugnyzKsxrOhFTyayQf
         wOqFV8J8mk7jGiuMUwVIhLIUv56i4Wh0zvrEuCggztwbh6Mmf6duIRJvawtG/3oMiBD8
         szu4tfHqIl5a+LI/GLOWrg8axyFw5rqh6unRIwA6LnC6tUo0cBd51p0iRjOsJ+JWxM0X
         mna91ngzuNb2KjPNlUJQcw+ddWLtYyFCN9akllEA9CaBdmfahq5FVsUMDLr86rdgR8iL
         vsRLYuyR2I24gv6JtfLuimPiq4iRBH9MuFPqeL2eRNCvWmh72pGImHGRWa6eqZzb82D+
         j8aA==
X-Forwarded-Encrypted: i=1; AL+hErET7V983kwm8K0y95aNLm7HVGxD6u2NPMVLtoXLvyuZLX9Yelrhn+fyDiSBbbvYAELG63Km6KSxFTbO/Xk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZWIV9Cioeu2CPqzP7m6cxPuKZe+rOBHU1pMjEPsVkKwj6gHYL
	e7PjYwrhnZH3ZIwN4NoH2F3hQ19tZD9bKUPDKkts3tK6nhmEBG/m2Oo=
X-Gm-Gg: AZFdTZdoDHGQapDNk+XKcIidQSDU96THSANh4fYgXYWC+gidsOEiqKD07YrfV+BDMdd
	8umPWFZHEbeL2+cVwr5xxY+B63Vd5xYuB2PFo+47wukvzncwTausSfCS25SPw1sXL00aD4/NeXo
	LmRnZck+7bDG8SY7fguxcsSKIfmC8kS8D2iGaY6acUrOLslcpZ/MKBjl0FDWfYWq8w45QL7SAfU
	fY2IWbwnNUYMxOaDHhDavAX00Nv+pVTNZI9j6WKOSPqozk7HLFH2T9uzWyNZoI5cpXzmsX/a92P
	jC7Qua4I9gIWfZkgnrnegNH+bRaktrT+E0mVYFfayv05nX6Q6vsWoKewztVRIubeMLfXE/7omD3
	lWtI0l8fzJNVQlppMqyAfpgdFrGaXGDgNtxXgluvEy/GTpNaUPzETMvEn6eiTGyyvXLJFfNJMMU
	2SHiFw4d5T6++4CvPQ/GOG6Q7o5cBfKJrrFFMeXxR41xMt/MYR4WONynTbb8d35SSsJ+xZqo/dV
	jWWzwG1SqIumEuAiTzgmECwKtVJmJhvW7qFfQqyepnbOWC0ZTg199C0SdnMNukso82bk0Om1FL3
	WQ6xVl9RvU+/h6QfHy1HdL1/Ylqie7YXKo4H8D074yoDjRbRYtWABpzHRGCXiy97P2IxyhqMyDk
	IDYOQbeyhMjCc9WlS
X-Received: by 2002:a05:6000:40ca:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4ed710a3393mr6151767f8f.23.1797621130187;
        Fri, 18 Dec 2026 11:12:10 -0800 (PST)
Received: from gm-5411 ([93.145.31.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm15050907f8f.49.2026.12.18.11.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:12:09 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: andy.shevchenko@gmail.com
Cc: brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 5/5] gpio: fxl6408: Add interrupt controller support
Date: Fri, 18 Dec 2026 20:12:04 +0100
Message-ID: <20261218191204.46658-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214210731.147497-1-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-6-gianfranco.mariotti94@gmail.com> <CAHp75Vc75PZ44Q6+r39qJeZHxw7kepjpXC22ZTPm9e33=wg5FA@mail.gmail.com> <20261214210731.147497-1-gianfranco.mariotti94@gmail.com>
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

Hello Andy,

On Mon, Dec 14, 2026 at 10:07:31PM +0100, Gianfranco Mariotti wrote:
> On Mon, Dec 14, 2026 at 07:37:45PM +0200, Andy Shevchenko wrote:
> > IRQ core has a reference counting on a wake IIRC. Why do you need all this?
>
> You are right, genirq already refcounts wake depth per child IRQ and
> only calls .irq_set_wake on state changes. I will simplify this to just
> update the wake mask and call irq_set_irq_wake() on the parent line.

One update after testing this for v3: .irq_set_wake is called by
irq_set_irq_wake() while holding desc->lock, which is a raw_spinlock_t.
Calling irq_set_irq_wake(chip->irq, on) directly inside .irq_set_wake
sleeps in atomic context whenever the parent IRQ controller uses
.irq_bus_lock, such as on our board where the parent is another I2C
chip. That is why regmap-irq queues wake_count in .irq_set_wake and
calls enable_irq_wake() in .irq_bus_sync_unlock.

For v3 I dropped per-line .irq_set_wake and used the I2C core's
wakeup-source handling on the expander instead, which arms the parent
wake IRQ in process context.

Thanks,
Gianfranco
