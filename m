Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450912;
	b=Oa0AlTQl3gnTFI9McC5kXTsQ1hz5wpAcFOpkU8kM2FIWivmzDKV4pw4Ne1NoPsrl4JCy
	 /i1ZeU0EAHPwIYJi0YvL8TMXtCCG1i/CSkZJ2JiIgpHDRXivuT0++DzLU1v1cfDX9bePP
	 lgQGJW6sDo+2gZD+CoVL+cGCaSb7CFPcyK5iGu/7yYmFqSI907opUpJmWvUo7DIzAotHb
	 29S+OAe2zYotjeLBuW1IvR8plw29LG73XM5WBPVwR//YK1Ap5FUPakg7VW28BKn9mDd14
	 BQzB+p5sM6H6D4izLzl26pam1K92E50RkeGnf/iTICOnUl8ycVVLEReFVLa/k1OoUTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=B6+/oeAeq5T7JDArSuegWnQgWdoVdbQpdbhcVq2T/MI=;
	b=W2R0TYEQmKG9HqConUt2Ok5CcROo+FZUfHcFC/9lU2VfLWTIMwU2RmGfYNhDEE5d51gE
	 V1GrsQQTHy9IKYOa04/DDc6pciCqUcR6GZ82vclzLDBsIv5e5C1iuwepdPVgYlX/sSgjA
	 spFmhbbhSnCLNskOcv0N8GJ7N1qoaxwmy7tVDjzQBWUJOnuVYa90eHUs/rUBsRtJJY0am
	 Ax1WaCa2c7PnXB0C6ylsHVjCztMwSF7D13yX8IDtExFnJ4OuBFBfhjWVzC8cvcbErYzdG
	 e9ECEsFIlYeeQ/IUQ21d+kR6NW+qIxIVk08uo6K7Lvuk+H5Nn0LouoJFLDemV4ZWk+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2h4LDH5;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C68606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11C68606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2h4LDH5
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so46098525e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450910; x=1799055710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B6+/oeAeq5T7JDArSuegWnQgWdoVdbQpdbhcVq2T/MI=;
        b=D2h4LDH571yjRevDPqz1NubfnW+Cwo3OS4fpQyfcb5h2PDJ0QoHObKLoGPm0QWcYB6
         4a55W4F+T9x+BdBPX3V1FLxTdhXtx1igPljEvgR+eavTJ76ltwBT6Si2quEKMwuzZ71n
         jToPhjxTMNQS9PSFeCYyrGpnyFov5eF2M1w2LsJZ6VlM4ZvHTQp2bsCLiL2KpJ86Ta5y
         TymzrDwf4t7GL1LPP2Jcdnlwh48P/V1udNqGBRl/a2RsQk1jmnjfYCbCC0G/whnVQF5S
         avUSampOXwHTc9wqiKWKdE7jf+J/mR325HSMWYKCLI23Y4MgmV0ufGH9fGhle7PLTDgv
         1puA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450910; x=1799055710;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B6+/oeAeq5T7JDArSuegWnQgWdoVdbQpdbhcVq2T/MI=;
        b=nIkIPfw+mnNf2a6LDZQTXuDG2C9avkFDH9rh/J0M+jWTHER2czAznNcNG0ITNtoPPu
         AhEy9rBHbn6zzrgYhxzKHTRHrwnhuECFLG2/X9aY6L1ZEdYtt1LclkezHoK2nh6jENiH
         ejZO1JFtuGUSKwUsQfG8XruhYXg03rIKBdf49WiwCfqgfLSUZvsCQdC9Q4f6k4AQKXpg
         nW5P2XxyWH6BhikhotclndoLALuVnpIOKx5PHcyoUiBnjIM5DllYnMIhgCxfWeo6gi3K
         4yYJEQqlJQ557Y+Oms5hzWuSgRqmVTFOyG6pRCTDQcVi1JrrpI6VFhnEJ8LgIzg0683D
         TsTA==
X-Forwarded-Encrypted: i=1; AL+hErFOeWJPwNAjSjQ/YPv+pmusQz27+fC0XHGFROI7dqzTQhSmoL6xpVPs/a2iobE4ErdeoGwqg3MrdYQjVik=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg8m+mYvwY5Li+FbEj4E+hqq+mfGX5jYH+/GQaJ+8X6AjhyIcd
	RBEsw/HVYiZXqT50i02BeQCqhZJz6X2GMrGAISQ/YMf3k50uXanNd09/
X-Gm-Gg: AZFdTZfj9Rs9XaFm1J2roqKccZVlZTfrc88upF/oHFkEwgeIRpWZWl/oiqfm3i2ZU0R
	YGOAsRmQG/2v0DJe1/D80WKiatS/iz+dXctthKJn4mjT4PgqwqEbEJ1RkRVcVlVgevHWmJXHvZW
	acsBPmbcwZ7i8KXUSSr+bFPbC0qtpjqpnsghIFwNWv/cizdcJ7INDkWynQjA1XPywLLlQV++4Ov
	1oXX91m0kqaO7Y0lMBfO8SpC9B+AG1Kfg+jwZ4FT9aKS6Tod2D6bsOa8CPB7IxHIMX5MRrKkys4
	0DA21ddsrp+rWtarMZ9nzIfDVwlw2RapACq8jcFKJ9f/FAOVHKiInmHONMSnrjIfgbZGQbFMOu+
	7r5P537Fo0un4NcRtNuVIi478DHrpHweja9ZbeoMQJ2YS+jNjqfmDO45SH6Cp9H/NubO6QWvwSf
	4FRulnhlm2QPzBd6CjymDMwHTLetuVH31sFw0PW4VO2f2juxa+4kbPG/NjQUBNfRMKmmy/dlsYg
	QnQDf88GJXUc3a3tevIbEMJ55wrJP4sJyG2I77m5dfyyy9GG89rs3r70vjV4hLvDtrDdgc4GujX
	4jw9m9t9/GlGpiVSadw211tAQI41KYvhFPuXoiS+z4RFYAKJwd7LW9w6dv9A7NmTcfxMl93PoCq
	rrHSZLmCMqO3p8uFm+CpoP2k/01seieLUU3j1GRo=
X-Received: by 2002:a05:600c:638f:b0:4bd:cbc9:5205 with SMTP id 5b1f17b1804b1-4bdcf8bea62mr295280775e9.32.1798450910058;
        Mon, 28 Dec 2026 01:41:50 -0800 (PST)
Received: from laptop.internal (p5b38bd4f.dip0.t-ipconnect.de. [91.56.189.79])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm51680569f8f.37.2026.12.28.01.41.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:41:49 -0800 (PST)
From: Fabian Lippold <fabianlippold1184@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: i2c: Add OmniVision OV08A10 camera sensor driver
Date: Mon, 28 Dec 2026 10:41:42 +0100
Message-ID: <20261228094147.157014-1-fabianlippold1184@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <azIsJcWXmPEXmjfS@monoceros>
References: <20261224071222.29042-1-fabianlippold1184@gmail.com> <azIsJcWXmPEXmjfS@monoceros>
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

On Mon, Dec 28, 2026 at 10:32:47AM +0100, Uwe Kleine-König wrote:
> On Thu, Dec 24, 2026 at 08:12:17AM +0100, Fabian Lippold wrote:
> > +#include <linux/i2c.h>
> > +#include <linux/mod_devicetable.h>
>
> Please don't include <linux/mod_devicetable.h>. You're only using
> acpi_device_id from it and that is already provided by <linux/i2c.h>
> with introducing less build dependencies.

Thanks, I will drop it in v2.

> (Orthogonal to that, is it right to not use i2c_device_id in an i2c
> driver?)

I left it out on purpose: the sensor is only enumerated through ACPI
(OVTI08A1), and the driver needs the clock, the reset GPIO and the
CSI-2 endpoint from the firmware description, so it could not work
when instantiated by name. The other ACPI-only sensor drivers (ov2740,
ov13b10, hi556, ...) do the same. If you prefer to have one I can add
it.

Regards,
Fabian
