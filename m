Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596521;
	b=h41WfBfpSNVjWDZuZecQFN+kFppOtOz6ZNuTQUitPKaU3L8A8aGzeJ900N27TOqll7Sz
	 Q8OjPlpjgwKxmwYv7PUlIUJjOmxINYRIpxHEKhiE+txiVZN8osi0WdBW+R0BwKqVZ12ZY
	 pblpIrkxoEibX2Cn9UrLuU61ZgrqwQzJO1A5ehc9IyGU7vwjqbt9vufsgmSly4LGW/3e7
	 f8CKCzV9DNsX3YBgLAmDdL/EwjK36CSClKf800AzenPdcZDeJ5ej18MyCKYTGa5l0kZWE
	 PvhlO8jXdk0csmNgtdbYm2ZBmj8KPec9znTk1NObjAtVaqcRjhdQosFimJy3Z1dnqwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=wy8IMhZhytcDxTklngBjX4nFwT3CUzWvvuwFF8LHeJ0=;
	b=mPA4wfmB5KtFgygLaf2ca3aoI2zD5J63zltMXB8t1VR/fmiPXkRfjKmJ1Tcb0fp44gxc
	 /7iUm6Q690P3iAetDlyFhWVmfp4Z4nF7JJSrj6bvNvVS9jAJaQBk1TDz9EjNDhW57GH+V
	 ErhD+adGYoCGxh855cp4BfNHCLaVQr7nWO+/BgRxGFhJ7EdhBaawAocbGSq9Cab1GS8cA
	 kksOoBjwB40EWm2ATLrA27hua/ELzETPXi9uJ55wUrhS1iFWg9CpLsvHyXODy1lGJMbe8
	 FWtCSW0Vyo5T0LsQ2D22QpTniS8UXB5L8QBZ5+DGTnyiE5wzWMtmR9okJ/AF2BEMv3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRil1iA4;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00231606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00231606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRil1iA4
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38692f62b22so5792694eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596520; x=1797201320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wy8IMhZhytcDxTklngBjX4nFwT3CUzWvvuwFF8LHeJ0=;
        b=zRil1iA4AWablRStsy0ZOzMbECAo2Jdwt9T2FYVxWjLPIcyFZS6ibaBvV8f7Zv2Nvr
         GBKptl+WBNNA7IUJLNXTD18yjEfOIlMgn7Q2SC07EOK664X2M6L37btQL2FeYMoBibBd
         65OgNx0ecHfDtFZNN7G5GlRxvdARw+dBR1j1+1i3QBVj/WVPXou6c7J4Tq7mDzu1l2Y0
         cwqitTN2JZISRZIddTD2l1JM0lFOUSETreCFusTtOlVHarxczHRyGnbDul29DiSuOl7Q
         +8fEkCQj3T2xX1CjPefq/AHMS5b6/hwFoavaw8WRiLqObC/scsOjkaGQPIwd8VMDHtuR
         VYKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596520; x=1797201320;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wy8IMhZhytcDxTklngBjX4nFwT3CUzWvvuwFF8LHeJ0=;
        b=TzPqeP7L+mPYACZfPrFCdM3Tru/T3weErfVUjBd2VTusvmQXIiR3maBHvLPjzmmZmt
         xL0bNni6hgfy8WadlRaUS4pjN6K5aQx/PPAGr2lJysTR/eiDm9Dk4+PpAWreun5/oR5G
         2trLxjGuPaFLfSNs1UlG5C/9S8ktLfQeZeabG3FXaoHs+M8LeoIq+xNq0Zm1/v11PNxc
         NG8ZOcZ6/NNEX/eV7JMB8ZtC4KA8Dnub4ikTnYjj/EQJhH5Tn/4FQK3MZWrsmcAlUb19
         F8MFDPqYcuLQb6/BMP38fhq9PHGE9f12HTnslsP45v3mIqvLJw3UnJbTD74G273kphNu
         MkkA==
X-Forwarded-Encrypted: i=1; AL+hErFvBZSX9XYeSiDw95csVyfbQ1Cyvm8wB240CRi2mxEOPxtxZv5duY0Ale+e7Dx9brLUw8PisjieDlQHgCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEygYoylt+5wncjhjuqzqV9YEp+tnw23MVP+4HC++bL4Q9c4CMl
	Lh0U9XfnNSl9ehzW8YcrYzzOvyMgmu9rIoZJSWYsHlRdAOx7nOSnfGrN
X-Gm-Gg: AZFdTZfVQfQfThvf7B1TpKk1CrvHZqMEI2jfkfwl28YlyJm9h1DrNex56R+fuX4AaWz
	dbIhy6z7bxs4YCr+SOjBgcgEfWBJKWkUOaKsxNROICekg9BCmMOROFpQXZcfEv80PWw0V5BjyVV
	I70TQdAwAkZ+MRKNhlhUZTLMaBPGz8ZMRGa+Lrx9ENTbzf/a9RpYyUDcw06vZRzJe2F+i4tJlIo
	L7yEyGXop2qkTQXnwzU1xkvF2YhaiKHlx8272JWMY5o1Sxd2cBsAbfzv3Wx9AclUa24hU0qT2bI
	u/rXY8yzYi0en7vaJKdb5vsTN5wsRS68wxUIh/USg1H9Q1VKpQWov4ERPQtbU8UsYqCZ6+pHHu4
	g8VVM3MMaGVgSDGQ76aMEwEZYBHS/Go2bAJW+rIM7iyQCyXpKSAqjzkau2c/Bv1Sh5IlCkl1e0y
	q7oMMh9nfeXOC0TAUnT7JMXQv7MQxxKl44+4YD/L3or8EtkxQ1TVDaPfhu1yBidGxQvrN/4Ov2w
	Wvy+cA9ZE6YoiG/e9BRBRG8gwxdpOsir+LJtN4yOpdDCjRVqHGTtU9yr47Pryd8iOsPjRCj4W/m
	VPMuE2yepHfkUN/ShmYD+EW7DuI7iwpoqfa7/64PNS9EHuyOQ32Ri5t6kYYkUnC/VRKsEMRMBtA
	0CEpFLz5N
X-Received: by 2002:a05:7301:1806:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38752169f2emr8856678eec.14.1796596519978;
        Sun, 06 Dec 2026 14:35:19 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:e468:4155:5271:1f1f? ([2607:f598:b3da:290:e468:4155:5271:1f1f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm31769884eec.16.2026.12.06.14.35.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 14:35:19 -0800 (PST)
Message-ID: <7a39319a-8fc5-4916-8169-6f08b89ee8e0@gmail.com>
Date: Sun, 6 Dec 2026 14:35:18 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Bozhen Peng <bozhenpeng93@gmail.com>
Subject: [PATCH v5 0/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO
 HPT
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Mingyou and Ilpo,

Thanks for taking a look. I tested that my firmware itself has the 
capability to keep performance on AC and switch to balanced when I 
unplugged the charger during s2idle.
Low-power and balanced stayed selected on AC too.

So I dropped the _PSR override and switched HPT to the existing USB-C
power check. It now leaves the resume profile to the firmware.

I also replaced the single control flag with separate bits for GPU mode,
RGB mode and fan boost, and rebased onto current for-next with TM2107
and TM2309 included.

I compiled and linked the driver after each patch with W=1.

Bozhen Peng (4):
  platform/x86: bitland-mifs-wmi: Allow per-model hwmon configuration
  platform/x86: bitland-mifs-wmi: Describe optional controls with
    feature flags
  platform/x86: bitland-mifs-wmi: Allow skipping profile restoration on
    resume
  platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT

 drivers/platform/x86/bitland-mifs-wmi.c | 136 +++++++++++++++++++++---
 1 file changed, 124 insertions(+), 12 deletions(-)


base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
