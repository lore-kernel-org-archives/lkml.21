Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313697;
	b=5muWpNKpkm4qYV/Po2tpmc3GG+f/yXbLhel6zdoCmdweOJsl+QlzTYUxwauwtOeuLBXY
	 /PwauMPlz/T5g4c31kLbbsU11xzWPi9MPflo/+zd5JcXRWM0Sg9YvVkm3rP1SgbKUXuco
	 SomPpj7TJ1xZAJLfeyyI6MXli9sQuDKoqk+Yy4FxBDrpM6McjMOBUo45uOi6zLOrJdI2Z
	 l2KnvonuvOaBJEOHExlKwff9+0apJk/kxhn4Ed0TWLKhSYQvM/s3RABimLKo7EeEz4RhP
	 B+rM6RuNPnEJJinnpULQzOvIAnHZt+mLfcwTiFqlcNAn6aUEDqDTUFDiFU2uB6tiNIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=;
	b=XPFdVlQFavMrBKQcQgd3WtySWEsBTwSzqU4KLMTJqJhTjL/PXK2aMpIWRR1QCV1E1Rar
	 VYHEyur4DDi95x0ResHPmVrjf6L6wYGzEjFFILFfBHj9IsvfAofkwET6BsieQWX/EXN5j
	 P7407nr3zHYE9TwYWW1/E2TqjCJIkQIGKt6c98MWu47ktZcQMKDlFLDyGsqvPldDxVdUY
	 eXlRzyPJzpSIdNF3UM+QY/mOO/NKQ/rE99j4CacraqHPN2sT85ko+azOVK3t7ad8dMfjW
	 //lpvotpsA832JJppbQ4pFBSJ0uNnt1pDWYSFUBaZW5KwjS+YnjwoANUNg5RKmv5OSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fajul4ui;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C018606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 19:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C018606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fajul4ui
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so29470245e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313696; x=1798918496; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=;
        b=Fajul4uiSoSeBuj9Vq2zml+NgMEqIFhiSgqi8vmGbtS9PaptFQVBp2XGuPEoG8orxT
         6mxjARuwpmk9h2iuKnxnOO8bsDf5CnbDaGTlZaud9kydfCjVDQHzuB8tIbA8/YRrLTCB
         boxz0eoIe9u0DrkHqRfGtVTUqyHmf7E59PK5hGkmrpTWzHo+WtxPx/VFO4OJyNBY08SP
         MqSWm6tlfUIES9WWYaZVBaI+uKkVIslLSbri0agNDBH1YaZ2/AbHYjdki4+Sy/pWxbg8
         361Fbw3VdvBsbLqGxGnKFzvPnIm2gGZVTIVDT3sc3MMj8dC7DqhvJYLmVICqhFENWAKw
         P1/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313696; x=1798918496;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=;
        b=Ut5MTzM3IPPWfDZXKgQpRsk9/Vipw9sGPfodxCxf/z6rOabUu0pTYsWRg9SoZDytB6
         zcuHHrLH/oVupO6maH5bN5/HEEffnoinmYnUTVqeZxVNu/KFAi0PBGRmbMZc8h8INp97
         X153Rdebk/pnhm139VsYJfHSPwNt+H6rJSjf0BeLIIE+9Gtej08okr9pOmUJ30A34bEX
         5U/Um6M5RLzJeqWv/VctxA/COxxe4Yy8jFktxU0MCVt1aFxbvQKCD+YOLU9ONeeMMG0s
         3pWK5FhxegX2gFvB5+gf2UFOiH9vvY6rE+q5+f2xkBRVt0kkrNxSsQx66pCryVx5T5h3
         11dQ==
X-Forwarded-Encrypted: i=1; AL+hErFYzDYcKNDC0mgQaMZ99Hu826wnyIM3BfespImDz1cY4mBEg/0DYvOzCozqooC3r+YHJnnHeu0CTDVbgyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uElUSbSDBHeAORwQd0eMUh/jkoykkoctPVW7OsvdXfRJLgRAUrP
	Sa8adZazLJWgan/ekd6CPmvejSR/xYXPDj/3xtcd5XYbijMCk0KLYfAm
X-Gm-Gg: AZFdTZcMRg52CpsEbLZKBqkUDfmsCiAMoZCkQm7dGaf7Qxz8cRj5qYv9Iyarsvoj4zX
	dBgmwSx70sFGhW+pcVpA1dSfUqo/3Icx387199MRRWdzSHHy6YauWlcTtRKALfMMbmAfF7WkIk+
	aEKjp9ZvY073vT+7jXtLzz/NYkAcV/dwoOE85XopMl0yvKcBunxNqAAESZdFJ+f5j+tajrZkSjv
	NoPLTgox6oobcv1PbPcwSS8vOoenHRs34smGTRRryLIcAGxpd20PgFuAFTPgevZ88/QFWusfwwD
	qfo2XfSVRuNQjhjVhzz2yuMECmGzji7EicrWKtvWvmL1bcEzj3aoYLER+K8rACyrf1Sj+rYBEgi
	MRN64Xl8Ta+euLh7fCDLRNV6u8EqUTgN4oJYrUTV6Pglba8HheI18XlvqghwFER/Y5aHbrkQ9P/
	/kDIdgd6EauaCxaDLCWO4OJtQEkEIvhraFzcWe1ZYwej8Ue8eKJs5KcBLnWmPXq8nL4DI8xrmOP
	sFjDCQMGmQLcmOTqj/xsb3Cyb68Sa+UhBkcNkPfqbog+eq8BpM5faDW9w6YpVkNho+VSJ2QmoYr
	voh7glaErzFz+8iWxncQeUM8i0l3Kyx8ElR+Vn6TapYn1AHv7qPes0zHp2vXI68C/KNzs8oQy9J
	zM3kO5rTb/IeH5d3tWjmM+/OoFcluRz+uXRCbqSCsRSgtbdgM1pHcOfAzsYKcB2ireIl8JVD//G
	q2X1NNjTPlst2e4Mg1gIB1zoCwRSr8Hi788vhcm0rz0P0o2mzYhf6j+e5KxA==
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdcf8e8992mr256262875e9.35.1798313695313;
        Sat, 26 Dec 2026 11:34:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-b07e-9101-0540-8037-8ace-488e.310.pool.telefonica.de. [2a02:3100:b07e:9101:540:8037:8ace:488e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm537654155e9.15.2026.12.26.11.34.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 11:34:54 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	Eric Anholt <eric@anholt.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>,
	Artem Martus <artemmartus2012@gmail.com>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible
Date: Sat, 26 Dec 2026 20:34:44 +0100
Message-Id: <20261226193444.71138-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de> <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de> <ay5oircIf0RCLGqV@monoceros> <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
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

Hi Stefan,

On Sat, Dec 26, 2026 at 09:44:33AM +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?
[...]
> I don't have access to a RPi 5 D0 board, could you please test if adding
> the "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

Both do on a Raspberry Pi 500+ (D0, revision 0x00e04190), which fails
the same way:

  "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0"                  no boot
  the same, with os_check=0 in config.txt                        boots
  "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0", "brcm,bcm2712"  boots

All three use bcm2712-d-rpi-5-b.dtb and the kernel from v7.4-rc3.
Mainline has no dtb for the Pi 500+ yet.

With os_check=0 alone, the RTC is missing on v7.4. The RTC is only
registered for "brcm,bcm2712".
Mainline fixed this in e5406ee19475, but linux-7.4.y does not have it yet.
With the fallback, the RTC works.

Thanks,
Karl
