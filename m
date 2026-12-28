Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498828;
	b=3dHW7iTv2bKi41rLleefd/PwWBjyomx3sW6DYm1amympBuVFInoH8zuQhzWf7zVWTZKo
	 PLU2s2hLgcK+zS+nTGg7yF3vKo7XgqHwZnBYvuAA9nIvVEs/b3BQEQpmL6v8QF/f//OVQ
	 8GQEKNuQVD7WAkxo2FZbcXlrp22eHEvsTBIE5UAomJtn3Snkztku/KCBHZhgi5z3zhrfr
	 bLUeZfd4UZLIgsM/aC43DkZSEBedv2Mz/Ca+qG4yf9CTzZqzwwSNYVrRVYJS+sIdavB5+
	 /E0IRTOW1V4jZ6QlBgxThHDlXEImLVaub0HdaxzOH+KSCSEBCW2G7r20tO35Vrmp8AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DweyZ1SBUfJXzEWHRptDQC/B6V9NTGJGjq9xrv1l7jE=;
	b=N+wS3I5WqN/jfRDG4cUHKQ6UqHm5eLVUPu0Y7oS/czBw70lBbO19LrOqNPFZzO1c89zH
	 qBMXHo3WfOzs1I7kXg0hqXaqTW7UZDltwYF4Djlsbkhk9UUwVt385Uj46EGm1T1OsaiXZ
	 rCjLT/cch5NN0lCQlguEOgBTBXkID6JG+2LByO56qppiatD+MdpCHV/AnDoMxdvZfm6yi
	 504p1ROSFayM1KqidPOwMhfiXbMj6+xDaLDactJZjpQzT+D5djiRtvcMZ0YTlI02QnOPA
	 OS2huqukZE7utCWj6sH8VcKwcw1prt4OiA8/oFVO+IvVeFrZGNnYQxeR9J7LsEDnNDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgFblelr;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5720F606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5720F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgFblelr
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5aefeaecbso3755183e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498826; x=1799103626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DweyZ1SBUfJXzEWHRptDQC/B6V9NTGJGjq9xrv1l7jE=;
        b=QgFblelrQyEHCJcrmbZM+gDgzgkHD5z9HlpaqvzC4gMazPYQ6CZZmx5A8cD7brrKpn
         Azd6OwXT86PFhF1TSlEOHhmY0U9fKEujYZ7bLmsIh3BFINu4krX8UFf3WDhnNlVgX/iK
         5YEC0+R8I0QGjPAq9j0ZiWBKI5i0rUJbfWyKAp0SZeB7Issk4inxskEk07tXyd1KvxkE
         X8WqYqKmB84NH93A5MGf9rPyXoTzzXxUyrq5bR/JJrM5f7TQswVIkSubyF+Zm563hXiw
         LhY0Cst42gkcIWXJKDvpkPhXEPzClk4Umk6bQaIcx/DiO1sLk6+ZO96eY3QTRHkXuDCB
         EbYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498826; x=1799103626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DweyZ1SBUfJXzEWHRptDQC/B6V9NTGJGjq9xrv1l7jE=;
        b=gEVnsC34LPcpwF0Q6MknvqGAtx/HDRnOWYcz9TsjhT+oBTwb0FyIX8MUgeMfHoPhxn
         fDtWXSC5O14PaboDd/hsCCB3Le5k34gJ4NV4QqSsbuD0EcG8AZINILptPWsTeRkk9IAf
         YbPhItvx+t6kiJ4Uo3sIwG3NQfWLhbseBtJn3iHWDYJ2CksqtJLEpBe6Hh2Ge+2ENKhk
         BYe8qjEb40eLY7pRaJ0QH7plHbDyEbE0NAFQPKNe+kbWDtayOLEflGANS7NjeBfJDs5S
         OIXADORnP9ZuFrD9C+PDk/2fKyXYc2/a83ZbRZejNQ+ukCLXHQDFnRPfSXwuzw5ID8Ky
         Qz5A==
X-Forwarded-Encrypted: i=1; AL+hErEXk2Peeow6PmbS9Uhk76NgPWPuoGIKl8M6PPVzf1ExVP21alN2/LSHsu3OIBUMWCUftjcyLY8taRhcZsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwp8fwcIB1QmM5Y9/0Mcb467NmiD1T5r+4SAma+F4MQJG0A9Bm
	bGskSp+iP9oO8qgMYG2L6sTiM3d1yk9hpjrP5XutcqpYSeLeUzleQxYV
X-Gm-Gg: AZFdTZd0u5qIIWDnoLo3umzfeJ80acSUYQzi3xWc1uUynj3CUWoNdLM2efS2n/BSiEv
	2e8D0OnUGFRbLFisN3gEWcj2UyVU5T1KhxUf56atnnSkmNYOk6hJe4rozDm7K6nsAFVZboFPqVV
	EFf+flU61KyYAEc4OGdCLq+WFMsgSBp3MM1AaOdkFr/AtB8JWrpLRqPWbGCqyqrAyJPj0OqEdDa
	JAv9ettSIgXLUT21NAKpwVnieFA48gmSjwDmyD9DOvOwTzgQ21KJ0BsYKomsLjOj1l1wGXNeaIP
	wEXoNrMWe7vBmeq682dKrUNduLlqECGElkz970ea0pVBGkmER/IthD6AG3I2P0FdF4g7oGfbRUz
	MjkFVH6tOvgxZRwLN2GHa6OcpdVYuRszplf2SuPi/ggHB844kU0sNlPco9aGCgAcBoDz0evTrcz
	q7WVXtF1q6FhfdAsMaPOQFZpRFjVXIDcBeg4Y8c6wekv5+KKRwc+marg62ihNaeUUVC2HWfgz2K
	913qoqcaD+aYpOw9fUWFu6jaxOhUsxV7PpPlrWXEhnDdIRfwpKnHiMuLcUB+aD8kUgD6m6tnGh0
	BMaiaZtirAmdUTTBSkw6CQ/SA0dwaSrvLYGMIfXl3uw0ZM+OYDmZAZLUQLkFXf8xE5qwNus7Wyz
	rUglbqRIbbYLSklIBbnZzXclmxL7SxnEsDtn7BlJ5VJDRIRpPq4ghOtmCFHHk1WS7X8rPdmp0sa
	vEsRyGWYYkaaYEBlGv
X-Received: by 2002:a05:6512:3b08:b0:5c5:76b7:da0c with SMTP id 2adb3069b0e04-5c5a3d2c499mr4316127e87.47.1798498826228;
        Mon, 28 Dec 2026 15:00:26 -0800 (PST)
Received: from nitro-v15.taild78ab1.ts.net (28-74-201-46.pool.ukrtel.net. [46.201.74.28])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a040sm5551209e87.68.2026.12.28.15.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:00:25 -0800 (PST)
From: Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>
To: tiwai@suse.com
Cc: perex@perex.cz,
	kailang@realtek.com,
	nguyenthanhnhat397@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>
Subject: [PATCH 0/2] ALSA: hda/realtek: Fix headset mic detection on ALC245
Date: Tue, 29 Dec 2026 00:59:26 +0200
Message-ID: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Since commit 097bfe692361 ("ALSA: hda/realtek: Restore headset mic COEF
and restart HP JD on init"), also backported to 7.3.9, the headset mic on
Acer Nitro ANV15-41 disconnects for about 700ms each time the codec wakes
up from runtime suspend. This is a regression, fixed by patch 2.

Patch 1 fixes the headset mic staying undetected when the headset is
already plugged in at boot. This was broken before that commit too, and
the commit fixed it only partially.

Both patches were tested together on Acer Nitro ANV15-41 only, with a
headset. Headphones without a mic at boot were not tested. The fixup is
shared with other machines, so testing on those would be appreciated,
especially on Predator PHN16-71.

Oleg Kucheryavenko (2):
  ALSA: hda/realtek: Wait for headset mic detection at probe
  ALSA: hda/realtek: Don't restart HP JD at each runtime resume

 sound/hda/codecs/realtek/alc269.c | 34 ++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

