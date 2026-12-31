Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718253;
	b=xV4p3PUcao2oT/CMVG03dm12yMyaUuR6H2bLFO4AipKfQMYzo/wm8pUaq93sd549gjdF
	 gt9rJMjNtP5gWzoFOgm/Xh0TPMpkJdEGyX+Q8PGGcbuBCYeN6zuhTrcc2fuAv2ztDgIs5
	 IOrp6PIH2QFDljSur6hzqvkji08OS0k1yXZHVduVhlaRFn7yYJJBJmCrrzPyj2IEKgTVj
	 TyJpWrM0i7cAnlrQ51ke6uC6k6ZFECgxAw7nruTeDTf8xDlq29V+BBoxO6jF9hwIweQ0c
	 OkzyUeKwgWJ6MhGDcnsiqDJFumeMbrG3sstZph5MjwpWn9imQqkSIJBeEIvh/sZlKAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6f/hMTzWWZDd6yFpKZPSsIikRQKTQhVz2nwLRa/PIzw=;
	b=f1i/FiGzpNCyZ3Zn9/r5y3Bli2XEJ3EjrVsZ4238rCrZuoYbVUUlbX4xZE8E3EzUUwlc
	 vWxua15U1AxOMtjbdA5CCy6+jIyFDQ0lkIS/ANskxrPHbaZv2jBVxVhgF5pqKiWq0TghQ
	 wnoR///mHjubPQb8cGSjdi7ULwawjq4vq0/IwSKS1ajugNNeNBNZHnWNUJ82BDyRmlC30
	 SUtE7F/JAVCO6ddjgGu1+C4KHAIAPBzPqubtuokOdFjS4k9gj1b57eXGICr9V+wnS1IZx
	 JZlcy8+JzE8IKpl6Tfb29CxO/MCBMs20hNLhTcgdV59uwRvzKi3o7KuP2D9PhoDk6FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=um86oBtB;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148DB606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148DB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=um86oBtB
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso4408921f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798718251; x=1799323051; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6f/hMTzWWZDd6yFpKZPSsIikRQKTQhVz2nwLRa/PIzw=;
        b=um86oBtBlqZ1XqdmVwoCCYJBfyldFFuXJUkB5AlflFFFp4WQDx8sNUtbWX/+KuNE2A
         ohmyfZ+SdlbRyuutSTtOg7JcF6vJx9yJf2qIT2ss973/5bfT+vzqr6ooSsdRUZy59a/0
         nl+KbZ0m3iXLB3TITOxjlcKqiqB3U2QHVFsi6Qzndy23WKztrAWnIKDrXfuFHoOVUsbJ
         rCLrc/cFiegzzCCMCQC6PmJSf8fWAXPC0aU725FSN3gF+H0NvN25nJ4Vb4zqIM3C8z6M
         TA5e2RdipSqZrbFnjXe3by3JitZO2bK/Fno4ZUDHZ9s1aUbW7Spcx/qaez1PXVS9gWVl
         Pd/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798718251; x=1799323051;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6f/hMTzWWZDd6yFpKZPSsIikRQKTQhVz2nwLRa/PIzw=;
        b=f1PDJMfyKA5+5X9c1mvBEkWfBZ1vgORIIqu+kljl94jtfzrEZ09whDa0eM8MiTt5oA
         zxsLdepi/ywHv5Ad1nx7yWPOlP1QT1mgCMe+DMl+MQ10WM/cGpnTUT6oJOR6KNn2rWYn
         YlMIjXyK4MqCagBEWhySVUrDesBtHo1MtjayHbQeYKqAnBIici4spLvze9Sjfy3+23f5
         133Ul/ugEgrDwiSbxBr2Y6vCZ2JbPHdRLnGhzaF2q7Zdu4QR9mbLeSSBnuDvmBOeqDo2
         rxRHn2ShmkwxbLdI0OezEEPMrrqJvZC9Ysd3aWzgff18L7iDjfTEXUmrZ2SOMuwqX7BR
         ZIEw==
X-Forwarded-Encrypted: i=1; AL+hErGZbl9+r92y+IhWseH9u+5nKXWPVHr4wN3HzkAA4gE+zobnOAUeXKM91M5Z73vyST1/OKBdHocYieGiYpY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPUKzyNlLWszH7gn06yxZ3oEuZf2iVtyd0wo7oPIP1uVFnOqAZ
	QNOQgc6GdN34jLwBoJr0PIF/suSjR88fcmKS0tM7SznHIpfr7QuxirwM
X-Gm-Gg: AZFdTZeuf2fVFWyb8OBFm544jMk1PwNqDMf/VX2n57LZrgLmAyfX2/5fo56eCTDzF7F
	pt5NY3O9lMKuGgMVlwP8qcACu+BBFhlVXprmCJkof3fBukYXSHWGM7ZwxOkyJ7NJn8eRiJBZ0Kw
	QItvHnx5RUqb10BBzbNbh82BmQvQec50wB1jUv4Z9P/QjfvrnSqwct4j+EYbIlmTK5t+5OxYx5Z
	e7BhT3bfEh8R5humvoIs3nazAccBWqRcO1s+ht43YOAeKbSuPT/cldfhUBE9BuvyuqadcZhVeje
	pbr13r3XMmlm/1Tb4mkni5whUJqxJc95sS8h+dthrRPhB7SpbO7T6QhqD0EF6e8olWh2W8ATQyo
	lT77F4wfqIBTCk9iN4qM/vcAX5VLw4deUspGZNahqFtqW7wK76sMkI0E6dyyQHFSLCWGpSGVPO1
	rhwNIVJYtvbpAbqPnRUGsw/0f3gO95kB0zWgrUPNz9ol9jzQqA0ZD+lJ1d29tPXQ03lajoHHG4V
	apDZoQYg/T/1cVJyvyVPThSvdcUqGxjKU6KVw/diWsQE7HILg7dajHzMaAPXe+4QM0a8Zqm17n5
	pB5CywlY4EhJBy3sLNSKipt4CulglU6nkzgNC5jgVILG/hJZdnF90gL0quDQHGjKCOTGhJ0NONo
	KLea88iXBqlI=
X-Received: by 2002:a5d:5f86:0:b0:4ef:eee0:2461 with SMTP id ffacd0b85a97d-4eff7a22829mr53676901f8f.6.1798718251397;
        Thu, 31 Dec 2026 03:57:31 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm55880818f8f.51.2026.12.31.03.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:57:31 -0800 (PST)
Date: Thu, 31 Dec 2026 11:57:25 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Arnd Bergmann" <arnd@arndb.de>
Cc: "Geert Uytterhoeven" <geert@linux-m68k.org>, "Stephen Boyd"
 <sboyd@kernel.org>, "Miroslav Lichvar" <mlichvar@redhat.com>,
 linux-kernel@vger.kernel.org, "Ashutosh Desai"
 <ashutoshdesai993@gmail.com>, "John Stultz" <jstultz@google.com>, "Thomas
 Gleixner" <tglx@kernel.org>
Subject: Re: [PATCH] time: Fix jiffies_to_msecs() rounding on 32-bit systems
Message-ID: <20261231115725.4831918e@pumpkin>
In-Reply-To: <80a4278f-a9ca-4065-9954-aa5b6b789641@app.fastmail.com>
References: <20261230022422.933766-1-ashutoshdesai993@gmail.com>
	<8fd5e0a7-0334-48b6-96fd-37f2a0d9f8fe@app.fastmail.com>
	<1aa4fd3f-7bea-4403-89ea-a66d929d5054@app.fastmail.com>
	<80a4278f-a9ca-4065-9954-aa5b6b789641@app.fastmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 12:57:16 +0100
"Arnd Bergmann" <arnd@arndb.de> wrote:

> Unfortunately DECstation and DEC Alpha always use an RTC clockevent
> with a fixed periodic 128/256/1024 HZ timer (32768Hz refclock),
> so I think we're stuck with supporting those rates even when
> everything else uses multiples of 1ms cycle times.

Ugg.

It might be worth doing something slightly nasty that drops some
of the periodic ticks to reduce the apparent rate to 125/250/1000 Hz.
If you dropped 1024Hz to 250Hz in the initial asm interrupt handler
the overhead and jitter might not be too bad.

David
