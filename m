Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336319;
	b=lKmuAP7s8jPismCVn+qPsjGj/Z7sNrMEQQh6KeAq77MJ2rrkHnWS8mROu8/sRHaRefQp
	 sE6KVY5QFFo5G7vrXoyHGyScFUmrCkz86eJrsgi5cgV+VSvGO81qan6zyIkXvMA0trSZg
	 /05nCaGS9hC/XolpLiYA++5eple5V4UoWwSMYtHiHKGKUdgCM8SWifqDoKPTC8E30HEFQ
	 mYApz3zwWXK/9mB9rrtTXR03h0AZuqvwjPhfhu/Zz9r6B0m7Fabu3hOud5Mj1injTsThF
	 NDkcJFR9+1BWFjtK32OaAa1jlip4p2PYeWhvOfx3SP5wdSmwPwypllxiWjODQP0Phsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jJEW9Wyw8jCY96KPt6LSrXghUBVaW7T65h7YE0YnjHM=;
	b=sYhbZK6Pf7ugO2bOg8KXVlZLFREX5r0rmDFFRSIL8rGqHhPVPaz3iGKzCaE7f38I1QW3
	 Eptob/C3//eWjhQS3DWXWN0i9W2jJFC74YgYPl9SAOyAWuAtYf6c8sZrxd7mM9YQk9wx3
	 H2m/nfvMCokSsaZU2jxLfHC4ne/aSoC+6JhG+TfZW1q3EzH3s25gtm02GWkoSYFWjqg+y
	 9T31RzHxwRO9HC3B4e0vD6u/k0fQnjciprH9rkpDMtgx0IonPuxMS4C2fCXDPnwJ1kYNX
	 xSiCjZShzL7r5pkwp4xVycIAhYeecf/RUhgy16xxLPiHkMJ5sLDldIqlzATbx32TqKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNvEtw36;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F72606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNvEtw36
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f9938cso626363c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336318; x=1797941118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jJEW9Wyw8jCY96KPt6LSrXghUBVaW7T65h7YE0YnjHM=;
        b=ZNvEtw36Fp+IABaQJIIDLa/dMRRVEVT+5O2dzXX95Y6QuX7vHt5jt6jMStFw5dlEBy
         BxxD3+TX5FbcFj/+r5LlUvvi+gWvzs1ci3Sw0JwnKdvVLjuTz1mq1o4s2oNZM+13nJBR
         j3wTVw1vEaFoKao5PCO7rTioNiwpei0r9e0H2cqPkyL8VlwuGlF4DKtRejuz1H8qVyK8
         OnjZa0HR6xiOUmuoppgH3HOwhiCagQ0aPliEVea0iOtpaCSl07X2udjHpAfOqoDvyheI
         za4sJQKJmfgG0v5ro3fpnFGo7jdQ9pgBNx0Y7MbJbSnXhPA4dST2IBjuoER6DhPxnGno
         efCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336318; x=1797941118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jJEW9Wyw8jCY96KPt6LSrXghUBVaW7T65h7YE0YnjHM=;
        b=Pfe2ZO4rp0fNnX9jgASl8fnFGVylH503F6rlC5u+naYHf7nTdviPMtOccbx+ZloF95
         b4t3wMDSPJvE1L8DeQYwXZSvjObk0xMtK5/BxwNFxx7XxDh7H/q81ac63Eu2iq5aIxio
         xTxaC0lld/TUhkyZgJQxI9QRgeklHhg+Cjhw+Ll7CPvxYTfQ9olN+3ZhrKcGS/iDIYux
         +Dgik0ec7vXL8QeCN7MRbc0xlM6/bF5XyJMOQcAszCuFD6b1626Sa/dtb2+TzKAtV7HX
         iifdZPQUAcjGDKw6iVnGsyPGLT8S2ugX7yh4Y5kjUjtxtFcGPH+Hq9mEBvd97vpHCxQ1
         1ZSQ==
X-Forwarded-Encrypted: i=1; AL+hErHRQGMVAVUnvNWXfQ+T+PlCvpf0/Gic9z2vEchtf9ILGSEPu1QrIfsiLNIl7eNfJBCYHVLWJdAVcWTyzMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvmmZEOCm+fRLmzbBW60uFYFYzXeF2+3mTKWRwxR6deEQ2uipA
	zGYITE2ca6OCvRjdWAAYemtYP1Srg8M8zMM6OO1HyfQ3RMTRfPi3o4cT1YBdsH9t
X-Gm-Gg: AZFdTZc4oGhPd4KMqsoDzadPD1abxrB4mqj9iTGW/h6cOj1pQzZsXIEsTV+9/vcEjAB
	Z/NAHuDhjo6+sjvhM3Z1AbtRzxzLUdp59c5nGclZiCj5URmve5bvYO9S0myYdzrSoLI1vhg6mYE
	orpTVRzkdrWkpv5uZB0KuM8I8ytUEWjBDQWqU4efuEy62WqBJUGC+4iBbJoZImFub3YostbGU20
	GjnIlVyhgJHsPSnZc0AseywUw5h75jjcQXvgU0OOeXccKpy9MUh/1mQQwnlicxFeQMC54CJXy03
	c49boA2ZH8moTKp0o7bxEyQSC2d3jiwsfSeCauSDpitFAjXV7gyXw3avPlN35m7bPvoTfasTdhx
	HDWPDnOnBbVQBuqDhS39MvOct8kUeUYX04YPr37GSlDD93kSLyo3X3nI8mO1gfRlrX53VEAYKEu
	5LpwWbgCBOVj+Vi4oxk3PfurRdbkF4Z4jcMJI3Bn2L5ZBtiKRQDZcm1cgHCcErZIJiIg/rhuDqr
	pzZsRmJotqSybky2Pbw/za5kv/TNMIfmGNvSeMZkiuVK8Gch5iGggRlxqoaEAK/89e5yJfZEmc3
	1tnBREXDiFA/Qf8NII0V/kyq6hVmUHiSxEORYMPD9TTs7E4=
X-Received: by 2002:a05:701a:ccd7:10b0:1b2:32e1:3bb4 with SMTP id a92af1059eb24-1b783bea15cmr1538917c88.18.1797336318383;
        Tue, 15 Dec 2026 04:05:18 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm3715356c88.11.2026.12.15.04.05.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:05:17 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: intel: Restore HOSTSW_OWN of IRQ-locked GPIO lines on resume
Date: Tue, 15 Dec 2026 08:05:11 -0400
Message-ID: <20261215120511.776619-1-mateusseiboth@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On some laptops the touchpad stops working after resume from S3. An
example is the ASUS E402NA (Apollo Lake) with an ELAN1200 04F3:3045 I2C
HID touchpad, whose interrupt is an ACPI GpioInt() on a pin of
INT3452:00 (pinctrl-broxton). After resume the touchpad is dead until
the I2C device is unbound and bound again.

During S3 the firmware hands such pads back to ACPI, so after resume
HOSTSW_OWN reads 0 for them. The host controller then no longer updates
GPI_IS for the pad and the interrupt never reaches the kernel.

Commit a0a5f7661e1c ("pinctrl: intel: Retain HOSTSW_OWN for requested
gpio pin") saves HOSTSW_OWN on suspend and writes it back on resume,
but intel_restore_hostown() only touches the lines found by
for_each_requested_gpio_in_range(), which relies on
GPIOD_FLAG_REQUESTED. A line that a driver takes through the interrupt
path, like the GpioInt() of an I2C HID device, only gets
GPIOD_FLAG_USED_AS_IRQ and is therefore skipped, so its ownership is
never restored.

intel_pinctrl_should_save() already treats such lines as in use through
gpiochip_line_is_irq(). Use the same test in intel_restore_hostown() and
restore HOSTSW_OWN for the lines locked as interrupts as well as for the
requested ones.

Fixes: a0a5f7661e1c ("pinctrl: intel: Retain HOSTSW_OWN for requested gpio pin")
Cc: stable@vger.kernel.org
Reported-by: ryslavy <82129251+ryslavy@users.noreply.github.com>
Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/301
Tested-by: ryslavy <82129251+ryslavy@users.noreply.github.com>
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---
 drivers/pinctrl/intel/pinctrl-intel.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pinctrl/intel/pinctrl-intel.c b/drivers/pinctrl/intel/pinctrl-intel.c
index 136330109..ed148d042 100644
--- a/drivers/pinctrl/intel/pinctrl-intel.c
+++ b/drivers/pinctrl/intel/pinctrl-intel.c
@@ -1896,6 +1896,12 @@ static void intel_restore_hostown(struct intel_pinctrl *pctrl, unsigned int c,
 	for_each_requested_gpio_in_range(&pctrl->chip, i, padgrp->gpio_base, padgrp->size, dummy)
 		requested |= BIT(i);
 
+	/* Lines used as interrupts are not requested, but are saved and restored too */
+	for (i = 0; i < padgrp->size; i++) {
+		if (gpiochip_line_is_irq(&pctrl->chip, padgrp->gpio_base + i))
+			requested |= BIT(i);
+	}
+
 	if (!intel_gpio_update_reg(base + gpp * 4, requested, saved))
 		return;
 
-- 
2.56.0

