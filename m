Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377707;
	b=1JO8ZxBouNJ5UjkxdFC6wGyeyv1+E5o1q13yv+Ky17aftyELp4xt1uw2xu2igDwETDux
	 s9qlqa2CK9ENUFh/jfSzx0KB1+C7l0A2dVat4wCHwKHVCty/s/aKfFYyaYYw/p+NQMAIQ
	 t0Uy2rJd5QmrrBv2gcwWnWvGR/eI0hs5wpiqEgUbvTgLxVOjhArn3897NqOBMDjk8S6K5
	 224VlTBnQVWtIuhzhqm7MoUhbbSCsH8EBQYTFzOBveb+Do7Kw7UgdhGTEgwvrNnq4NgOx
	 NNqPxf3C+ioMd8yEUeCE7VkDUxE8cQZbiaatzuvNxxbXW2jIao42R/iKVI5emgYVQ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3ek+/VSg5BaFAlqPP/Oqg2JwK3tXSQI+3TIFzcd4ii0=;
	b=jHftxiWGF2o1bulV2VoK6kg6x3joe2SBCJrvaEeDhBQZ3tCotinLGsAxuCYiFOD9jw63
	 h/kzurTM6R6eCdOP0C+yArgDwNKx1Lw8NEBt2QO/roCCB+qf6Nc/h1Ns1StCeDT2DAvx+
	 gG80ZoFxDYIaQE4l9tRgAXLOqoPsST9Pzen859dgY2pRHojGeJXXKVoFuzdFFCCg1vcJF
	 AxJNAlEtrPjMFxhLfqUv3WPt02IJ3h8HJ38NtGAhZjIgxEjwmx/r2MpswziJbb7oEatle
	 YkwezHhl7J4V3oInF8DerA3nb3GodvC+07SekbDr1qIsiJ6B7Z4U+YYo4lgk1VaYCBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtEkySEd;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E999C606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E999C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtEkySEd
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1146697f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377705; x=1797982505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ek+/VSg5BaFAlqPP/Oqg2JwK3tXSQI+3TIFzcd4ii0=;
        b=KtEkySEdqD8YjDpWU/VbUuIqLqOopbZ9KLgMDso8nApeQl7WTFYAtwKHI8zcilpPmT
         07n7ySSBk1KNHEt+3kO3AAt3rLc5jja3J7xidfqjMl0tGIz7onE+gQIaQxkWDs0ONn5i
         kBxfc3MrvpYWNxQ8XoKjfgbEpFJQwLGg3YGnp58s/ziyj7H5Cs8kv8Igu/ZfdnxhyTSE
         IqCCb6E6PUfzABTHELR0Pb+hTnUOh1IXX8lIv1IlDLy6fW4RlYUBqvjvLPJPq6jxB5Ee
         JCcg3DiEY71SqDyC4Z8ZIGs6DeHM9fvG7Rt2QpGNx/CPY0wSMzKrnXHmrRvAOutUdnZJ
         Ppww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377705; x=1797982505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ek+/VSg5BaFAlqPP/Oqg2JwK3tXSQI+3TIFzcd4ii0=;
        b=noTewOlL/G/u6yKtFDbRK4Q589fU0vtMUoCdums95AM2cC8vprIzVqYlmuH5s1pN1w
         hFygMGDLChQHjXdgOirXowxUIk8AM2URAMCRpAuuErAXDFGVDbyEohTrSL42+IfNryaK
         GJ9wvieQ4N35tl5vTW3lk12+pM1MrhuiYCuA9GI8uaFCPGnFsxgK/bE9l+QiKfHgc5dt
         46yGVm4lkoQd5QHr6iL1rNB4NTlMwnnQfrlh6nDJsWvU3bS4iryEEDByBXMCxTL/TD1i
         ut1Zc+lpYuzfqKlBWxIjv/ev4L+gNM/ff7aJx6M0J7SFO7XN1o29LzsuCra3C9Mn4ulp
         Digw==
X-Forwarded-Encrypted: i=1; AL+hErFSUL/JcDgbsmuZj/F7tKgapcrHnu9xS5khXaZMx5XDDt3kqiPK6Kl6a7NFVWBY801hTL6nU/BVZabuS5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZkIgFC5cPeWc1ka3ZvyLIP0atvyFnWb27Z7GbRwi90e6jA75n
	aCLGvW1praBtLEY7tVcVrwEP5/AfgnHvQsjO8hFrQreQiiDF7hK3XKZT
X-Gm-Gg: AZFdTZc0n7AO64fZOhYXXuXQdGUw1tqbUs8AE4Y+pWDRtxDNjamCJn/kOLLFWII5qA2
	AWUSuFldAOFiRBgeCXpprwgGKqLS+MmaXg//407uoHACiyafm3nEiYZzH7+4RdZ3eZ+E5KdABoB
	CiJjps9SBi6gRJTgzuacI9ckkY2uu2HVn39gF9Xb3GIlkJOHHYlwhQ0s/np9wxJdv7wmYBfuH8Z
	yIYhnSyWjRbmKAb6X9Bpk8ySdwqufsQ27ITcuJpZiRVtCtpfmFgX1U/Xho+/3WGPvEole/w920N
	UuF8xLxRO4Unw8BQfBbEtTEC/NlJ1kYE80+bI3JlhZj7WUqdlaegsxTKaeeA9KxRjwTkmJswcMA
	a2yezsdkFIm4ajv3E979tjPpdl0uDMybImXyTmW07bjIt12izfv0kfDMUhOZLu/cD8loYm0FXbZ
	lCxuxWspNh8ahYOfHVXxSOp/rpbeVOEwIlu3IQNsDaUMdorUsIGIrTssgVqKmHRfe4dZ1ppMlHQ
	g+TEWb421vBWQXCF0r+3jUE6rz0Og6ocQXuIsDa0gaq9O2jbPnZQtCyh11fkMDyTTpvUn1IP9zS
	krhRPYJg0JxIq4lCFBpUNBPBTw7a2c8Y+oLeS1gGr49hBkOImOqAX7nqzknMbsYNa6ddKwQaMdu
	MkyIr7O2NJbXySlBxRA4i/o+u7UW0TBK7jrSTKjTS5aP9DaDlTWfLMm9ciDwnLOCAt+OIpYOVGj
	0cz2zjIZI=
X-Received: by 2002:a05:6000:2389:b0:4d0:6857:b988 with SMTP id ffacd0b85a97d-4ea5cea8ff4mr1431374f8f.52.1797377705127;
        Tue, 15 Dec 2026 15:35:05 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm1454148f8f.48.2026.12.15.15.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:35:04 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: Rong Zhang <i@rong.moe>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Gabriele <rocchiagabriele@proton.me>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 0/6] platform/x86: lenovo-wmi-other: Improve fan reporting and add simulated PWM control
Date: Wed, 16 Dec 2026 00:35:02 +0100
Message-ID: <20261215233502.3242820-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <b5e68c8d-787e-42eb-963c-057b00c6fabc@app.fastmail.com>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe> <b5e68c8d-787e-42eb-963c-057b00c6fabc@app.fastmail.com>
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

Hi Mark,

On Tue, Dec 15, 2026 at 05:17:52PM -0500, Mark Pearson wrote:
> It looks like you have dev_warn/dev_info in useful places, so if a future
> platform that uses this driver gets added to the Linux program we have
> something to trigger off. Being able to identify the issue during the
> enablement phase would be helpful (I live in optimism). As I don't have
> hardware can you confirm that?

Yes, for the missing LENOVO_FAN_TEST_DATA case. On my Lenovo LOQ 16IRH8
(82XW, BIOS LZCN45WW) with default module parameters, I get these
warnings from patch 4 when the driver binds:

  lenovo_wmi_other DC2A8805-3A8C-41BA-A6F7-092E0089CD3B-25: fan1 tuning disabled due to missing RPM constraint
  lenovo_wmi_other DC2A8805-3A8C-41BA-A6F7-092E0089CD3B-25: fan2 tuning disabled due to missing RPM constraint

I could not trigger the dev_warn/dev_info from patch 2, because this
BIOS has no Fan Test Data at all.

Thanks for the review,
Vladyslav
