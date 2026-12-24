Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072822;
	b=O+HqTNWNgXFi3htuIyBDqc0mnw/NrWK/vHwwY2kO65GFbLlPJxAiEEaMf52s3Hl2Ckso
	 dDUFC2ff9EGWpjxBbQ7FQUlsOzs88eYGGDoOh2IX8X1O9iMHECqol3gW34vjz+JrZeuIN
	 18nACchNtKlf2vxD1FXs9GVNJXtPOZdD4YHpMZPdWir8V+K60S8NyFtMD4spZa0Nz++pW
	 Jy3X0mMMSf+fZuuTW/zNxRK3wTJPiVJa9h0hddTT47keta6bewpfoGtCT5c2Hrhvk4cZm
	 xrMTdRaOjfiYi8z3Mp+8vCSOEV9cjVLKLFU+Ycztz/7DWdi7hcGcZFSrEGYR61D6P2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bk6ObQPcoEyKK9phkm0MTRrEWsKjPwRDncUs7oFuN4c=;
	b=3zD+Djz7peLl6c/KTfMjxcA7EmWVNeu0l4DjCwFGX+26yDKjbV45A+oJP5Q3AWQ7k4Ep
	 qbe4gW7UCc/AGI8ughDqaiXx8+/bilI7oooffDSo5rbWo12AUj3APNJ2/gERJj9TOk0bb
	 GwcMyHRXzQomLadoLB+EPym598xIVUeCEANajcKBCPxliOAY1LwBbvNuWtydwTNIj5wOE
	 QQe3B66lumEQW+z4zN7H1GyX7zAsV3wlwU1FeVgiysIoYmR/VEuRslSeHYjvwNL5Yyp2k
	 X3o1hofABADeQp8M6x+xHiYizeiVYrWIq/Ush40qd9lqvxvb3U6w/0CqnDJcYQJFmKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5Yqvfhr;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C318606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C318606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5Yqvfhr
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-720bbdbdbd2so790046eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798072821; x=1798677621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bk6ObQPcoEyKK9phkm0MTRrEWsKjPwRDncUs7oFuN4c=;
        b=H5Yqvfhrc9wO8v2bQt6Fom7spKmk1kog0x/faTxCtmOhbXtLWXpUlhcL6QCytVyjQu
         z5dRCZ2gESBwTQKE3Fh+YXTlgDv73XD14yLf5zovXXcMPHEuXuBAm6VAKurhaGH7esH6
         hv9ABahyMKOwRVcdU+RTJpiF6lWzqMvpTSmzWXt2FGEjXbX4ooOVSPAbcbHdG+l7idBL
         PJD4xJx761/wVcTmwo8R4u3L/0mxdrl4+4/cgIWITDBtOLmT/K+0CzLhznTxv/ejIpL3
         /w1T7Vylg0Xg/gtl06Rjvs+0RuTusSq6QD/0UB7cOvEO5hwDilRKS7s5du16mKMGjlVg
         yK6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072821; x=1798677621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bk6ObQPcoEyKK9phkm0MTRrEWsKjPwRDncUs7oFuN4c=;
        b=lRmIIevn/LPYnWbkpVUVg96/GpdLY78QeQWPqlDyJjqKgig/QWGkeZwwgOyIVTpHCj
         POX8JODwjjvJc2jTBMVrPTVv+SzGTstioOTZeU7WZ0B48PYrVjszHNmJ2R6/UW/UEpIH
         ApFczOdEvWL7k17+SXvGXXUQDhK93AXUyoYJm3Nnd7XOq6VNEgXsVtnQ+CZnaKJH+NhE
         lXyjZXyLxz8AA0R7UKyCRhs5gfOp1MLmFJOihtCdTuHTivnvCdqZjsDsw+AsgLsUsonQ
         ZaZnl0bwYVmjRgRTENTN0lHPu6ZUGBEge3l07VyxFcJ6YfrsSudmpFgKF01DGpLPJjbM
         Q1IA==
X-Forwarded-Encrypted: i=1; AL+hErHcXC6ZDd2oe2wuh5tYjvaL6aqZPN1qvt3pyJLuSa2j0NADwjCsbLODg5+tU5ZEbf2ZG6QpzyjNvTXlKPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH68BI9EHMABnK9X8czhOiqB5gHVhjEdLzUhYKa/ULaU37FNYh3
	HO+xUYQU9ouciV13bDFwPLpLdhCtxr5oDnqJ8JhKbiQksBqDOwpIktGQ
X-Gm-Gg: AZFdTZcoQ+1XI2FUs5VIA1CMzbDEJrgWXyeucEoaBQTgYkSgWTMIxmVQXkLJP209clh
	gOVoBrPewAv5BgxO3QAmhowwPuO3tzpyh6yz9voBx2MkxaDLh0o8xGO7GAVIxQO7/PfcrcyWMYx
	AXtP8XvvtLIIfzQI7KgQz+6CMu2u/0I64gbY65MHuyujvuWq+FqAYp9yBAZBG9tXRn0cOP6WWk9
	ZlXSoGT3tuP1/oMTM1QEplAfug96a5pZTtf+c9KvURHrcbBRtnbJNf/HHRdcrsDKjtv+ooSXMK0
	puL7YAeOBtmHovY+hO9kPlRgh2BZtbg9I6psRQO/kXJfxOJsf+IweNyt8MI4Pw9zBbk0VpXLuaB
	vW7aMhxlQxTfuCGvgB+wUkPwOHE6v618CIFvvvSJUWjJbQuJ/ozomiNEu6EWhqKHxmDpEtUJJGm
	g/6HCNHwHgImOXXDVXXFn89aZchZKwB5LmNObphNm29F4K6KFA0/zq2CzpxZy2qLaqabRm7XEo0
	zJMQDPquUhTV7sRIzelngap7snWhJoTYKiXRPGEerAe9f/a8DR1QDP8n/Ev1qIDEOV+8U+DdnwW
	ieCN8n9B1YDHVjq6mBnP5ET3htPNKdPXR2zxAboMSTEQYOIdQjnUPZ+ZEJmm9WtNnNVpV4GXdzI
	5L0SwFRIVi0bmhH/9pNsTGvUhD9J4Mota0jCj0fpsa9yUu5WHig==
X-Received: by 2002:a05:6820:206:b0:71b:87ac:6eda with SMTP id 006d021491bc7-73ac80796camr5210422eaf.73.1798072821114;
        Wed, 23 Dec 2026 16:40:21 -0800 (PST)
Received: from overlord (c-24-7-196-50.hsd1.mn.comcast.net. [24.7.196.50])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm11127571eaf.4.2026.12.23.16.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:40:20 -0800 (PST)
From: jasmeet.bhatia.us@gmail.com
To: matti.paksula@gmail.com
Cc: bentiss@kernel.org,
	jikos@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jasmeet Bhatia <jasmeet.bhatia.us@gmail.com>
Subject: Re: [PATCH] HID: multitouch: handle empty feature report response in mt_get_feature()
Date: Wed, 23 Dec 2026 16:39:54 -0800
Message-ID: <20261224003954.20184-1-jasmeet.bhatia.us@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261206100347.6-1-matti.paksula@gmail.com>
References: <20261206100347.6-1-matti.paksula@gmail.com>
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

From: Jasmeet (Jazz) Bhatia <jasmeet.bhatia.us@gmail.com>

Hi Matti,

I independently reproduced this issue on a Framework Laptop 16
with an AMD Ryzen AI 300 processor and a PixArt touchpad.

Hardware and software:
- Touchpad: PIXA3854:00 (093A:0274)
- BIOS: 04.02
- Kernel: 7.3.10-arch1-1

Using bpftrace, I confirmed that hid_hw_raw_request() returns
zero bytes when requesting feature report 0x0b, with a requested
length of 257 bytes.

The HID report descriptor confirms that this report corresponds
to the Windows certification blob (usage 0xff0000c5).

I applied your patch to the corresponding Arch kernel source
and rebuilt the hid-multitouch module.

The results of testing were:

Original module:
  Returned feature report did not match the request

Patched module:
  empty feature report 11

Original module restored:
  Returned feature report did not match the request

Cursor movement, clicking, scrolling, and multitouch gestures
all worked normally with the patched module.

This confirms that the issue also affects the PixArt touchpad
on the Framework Laptop 16 and that your patch correctly
handles the empty feature response on this hardware.

Tested-by: Jasmeet (Jazz) Bhatia <jasmeet.bhatia.us@gmail.com>

Thanks,
Jazz
