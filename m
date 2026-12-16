Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388013;
	b=yfhcxouKJ83aHRF9R7l0lv/9fdgj0uAFb66AMK+hE79DUgKhytgT/v+HylqTqQkzSfpl
	 R3joii/cwaMBrg5nq26q68k76YWpAbgsjCi/L3wCdryeBUhbFp7DsjC8gsvl+7IK5echi
	 64ewH+mvtVI87KF+N0yNPuwxOG5QjwCCB2QOShj+A/AMTR6vNM96WbnZJW3XHmNgT2TDS
	 iW2TWm//j7acviFnTGONXRuA4IioAzPIj30F5dqMj7c+k5cZqx6Rd3F19aHBLEI0qTwRJ
	 UuFHffsnRSpNOLb351Df6Zts3yG+DaB0Fw+oX6q6B7o+yiR73D8SmMKZO+Av2rF9XyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=R8ime8nXdhMcdEI8cInCNmH/8WcenZ/I0j7I3o2N5js=;
	b=IXJZx8GDOnkbSxEVdvMDYe6wQUmB9d2PE7awLApGNPQM0wy6WrLb6XIRn7Xs4qjlPIO4
	 IdhQMW4b31b64VoDUYFOA+hpd83hpuVDTYF1SrCxULSBRHxweun8Dn7sUso6FRs/UM71v
	 kg9fvUvoYhVGtT8UArfXjyfTC+t4eCR2Q7zZYsj08AJA//Uk8fiK60et4XLzlqz0PE0++
	 5ByXRfEMpgTaOSy7HW3biiK6NZw+IemMl7mDjTUvDI1Td/VnTExEkaz7BHVTPLsQLiGts
	 cDv/0D/csGNAZaCCC3khPlARdXsbKBkmPDxauLA86tNPLPvCHoTeTT1+S1w+OKjeWZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hI9DTjEB;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0503B606A68D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0503B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hI9DTjEB
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86473d9d91eso721006a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388012; x=1797992812; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R8ime8nXdhMcdEI8cInCNmH/8WcenZ/I0j7I3o2N5js=;
        b=hI9DTjEB/+FGb2bkYJ3nMwYj1EM/fzgpa4oVXbYSO4vlJkCT7t2gAp+4GPcs71dVBn
         +e95Qa4rU9XSKR62ucGTrHn1rLyYY81HTvc9eyVJsXQPMU0ZeWkADsKDLAVGapQvCSVu
         zuNVXIOCD6bnZvODUl51rPF83qcLvb3ElL3pcVSMUD1xrlI7eB0LV2nM75Qlq842UdAH
         H+Hki0aG2NieWw0j5TpAjnx9Ap6sybq/Re+Q/k89Ec/O6Wwhi7rIYPbA9Sl2etkYLhL+
         f1vUB2Bn2eap5dNneEKQhjuuK+s9o9+omb0VxyTbqoOi+uVJZ9THq53CbMUoB/Eq+k8N
         g0uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388012; x=1797992812;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R8ime8nXdhMcdEI8cInCNmH/8WcenZ/I0j7I3o2N5js=;
        b=CGuJ9dDQ4SV3hGCJoxCnEpWA79JiJj4VKfi6LAZdYd3kMl+lBMuOfEgzCV7EQoDthT
         VFKl5Y7/gafcI27FbhqcOeD0TvM2wcGO34dPEAOQAjK4EiDUsHoITAVxOjjjxN6WVxW9
         33eMKxzyUo8QsawrsDmphF17X0D0wt+y7osSXYNJiYpF7lmwlhFT9fRgwaAOYMPn/gcI
         DaQY4Qa0bRSw2xs6TdxnWCPCn6TxkaCnj/1zNouW3xhG12VN1gMbUU8ssWUw4aOK9Vp2
         +QCZZkoZx5w3YYXFGwhdGLj7dVBZ4C7fFEdyswz8/4AyxQDJSf7c0hbFAfH9E0TPddU+
         7HPQ==
X-Forwarded-Encrypted: i=1; AL+hErFlWsqinH1sPlsBFIWTTwZ4yixL5bNxe3D1D+u/B1UBOcR8jFQr8E64VxzTkM0i01mbrTr3Uwh8bz9UIJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoQmRVDyG1P+dizSzE4PKUogjWSIG9FJu+BSec4m2jjUaxNRio
	YKjMBIKw/bbeLLw8N0o3vvO0JVJe36fgUYM+39HsKpZgkgJp9w9UQMx8
X-Gm-Gg: AZFdTZdjQ8KwyiRyQQfLuuia1eWxyBh2n9zN1R/TcBUxCLmYGdS2x6aUIoLYUmBO8IY
	Peh3y5clDt8lqBx2Z9deOOgCVngERvHDvmfopotFLKwlnGlpRgisDpUVSUrjqkjFX9LRhMvnV9V
	8PNLmJAikOml4QLzeLjW2FdIxereA7BjGzEU0XQjwKtm+4ZLlBVbNkjrhGbCvhPFVELuqZnNrhS
	jYXSj9Uu8z7m9FmMUZ/naufa06Yz5Me+plJJmHYJkQpcmymiMNAZiEtacX7hQW9UKu6+PX4056z
	trZgV2rZLmuzSds7UW5GWFsa2QnP2c0imZPPW+iaYCBoPVkxB7i9ccWYIugxeoFG43sX94SdPoM
	+bLzj6RiR1MQTtlR/5jJGPggInQ2K8CniulKkIabBGOJjj9uO6OgO+3pzwt0bISMKd96mRmwAhG
	u9GJdxZt7gq95y/zAPtuU41gokbPUVFQ9bbereKGgo5Af2TdnhC1x3NjdUNkJcElhU5nxsssRMd
	T55G/m5KjO9GJbaJYfzW+YvbSjIEWTxgCdLvR5JSNgM912B96sTJpPdAjlbERnRNW6xaca79HN9
	of5BewXcqudE6zJFe/z8oHoee6dWHYhsIWkA6Hxrjhv7/IEjc/ebVdxVGL97YLgn3n80yjArx1d
	PLiV3WtxLd9MHPUFEyKiTxVYjCl54PBB+nx/NZqkTcsIHdr0fC1R5TSZAcR9vc+h9WJXV+BtpOB
	kF3WGDeD6yBE3D24r6n5yMiV2EXLvmeOv5kZIUoR0gb2UE3+suU+x0KdPuPR3JDbBq6dK2cQsMB
	UA=
X-Received: by 2002:a05:6830:4116:b0:829:8a9b:de79 with SMTP id 46e09a7af769-8661c9c8f74mr625781a34.4.1797388011998;
        Tue, 15 Dec 2026 18:26:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:41 -0700
Subject: [PATCH v2 04/16] serial: 8250: clear RX trigger callbacks when
 removing a port
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-4-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
X-Mailer: b4 0.17-dev

After a driver is unloaded, reading or writing rx_trig_bytes on the
replacement legacy port can call into freed module text. Accessing the
sysfs attribute does not require opening the port, and the FIFO checks
in the generic handlers do not guard calls to a driver's callbacks.

serial8250_unregister_port() normally re-registers the persistent slot
as an unknown legacy port. The slot retains its RX trigger callbacks
and sysfs attribute group.

Clear both callbacks after uart_remove_one_port() has drained the old
sysfs users and before registering the fallback port. Its RX trigger
attribute then uses the generic handlers, which reject a port without
FIFO capabilities.

Fixes: 8a6c543cf8b3 ("serial: 8250: allow UART drivers to override rx_trig_bytes handling")
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 720906c65943..a052b0917dcd 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -960,6 +960,9 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	uart->gpios = NULL;
 	uart->port.get_divisor = NULL;
 	uart->port.set_divisor = NULL;
+	/* The fallback port must use the generic RX trigger handlers. */
+	uart->port.get_rxtrig = NULL;
+	uart->port.set_rxtrig = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;

-- 
2.53.0

