Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321658;
	b=uylm7XQzia3pQmH5QWRWbVAj/EoCg2gDdJYhFf7w39/JT5E+2b+U6V0o2YWaU5imy3EP
	 EWV+OO1TkDg6lF7S/QZ3qjHki8KWKjqATi+ApGulai1BTQiO2aT/aNnNZaEw+QjUzvZCB
	 El0ikyKv5g/XeEJIeCiG+XMoxTInijzMU1JnlvaeKKaPiRf0BmvwIjQxvLS+UkPoyoq5l
	 ixvAtbcY2+gRrA0qhzXlNiyXHgKM8JKop8RMUwiKBwQObCjxp0nrYY4Xhq9NZZoYdIpab
	 6gbYMAhxWH7ZRKkLmZGSpm9nVlZVf5Az9IvNOo+dAfMXFAkra2tO+ZJjqt6II0W+BGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JZI5xRD6VoQnIRR3FDp3SGUin98DBfPLTsFZjjyKHh8=;
	b=pJ0uyH3G3/lldvA6j9Ia3gZ+UpYyb3RZJJmMywqOWUcp+sS4oHg/Tw09NGK8B6WZYSUT
	 zDXp4Y4Pan+H0Zr9YqOCRbWorX49z+TV1t6aNrrG1ybmPX8o9lRj20nObH7SENVwYCDF5
	 K7+SpxJ763F4nHKvIF3Oo8Xa/Vj7VibSJty9BwmihJ5RwhpLDiuoKTuNTzBhpUdIsteAf
	 gpM2Hs/OsNEisExYTM9otPnQcZWcrlGuH4vsrWRMTreBHhJbFU9WfMHHlxEafkcdAG2iH
	 v8x+JIcStjJEdbzHLzCTGaqom3mXoESm/aQXeo4F/Vg5HwBnS9QKuS5MFPbECZwf5AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggMuLaI1;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAE3606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EAE3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggMuLaI1
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4e4a4d77e5bso594190b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321657; x=1797926457; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZI5xRD6VoQnIRR3FDp3SGUin98DBfPLTsFZjjyKHh8=;
        b=ggMuLaI1j/Ttd/3aTly+m7Ja1qT3NVIsIi0Brq6B+iP2YQKcz8HA3FLDVd2OZ92jsO
         6RPjduGOKUZPVcJE6B3uahw6cnkxcEx7XsqURjahihD0raSV9Ta+cflw50881zr99AWT
         UHEqZ5xXaLmBNRFg12ewzFMqWoC65c1heEdj6M0//o550tOl430i1IzNaOrzDX/3dSjl
         yA/niSbH/Nd0k6g02i1YzBuvg8yQrLKrydlwU7KtcGZ9oOzEGePtCPXyJdLM9wktc3T2
         ybMha+KzWB2pq+quwDEgVEEjProq5Gnwe4C5H+FNfRYoGZph+8ffVHWCaYFATPq2TGvw
         vYVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321657; x=1797926457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZI5xRD6VoQnIRR3FDp3SGUin98DBfPLTsFZjjyKHh8=;
        b=n3R3dZZ8D3WG/Y82AkXT/qud9vwakR1/hzMtT0szwb8oQdLi7Dcy/SW9surHzQfyuK
         Z/xmfkLbXXKQC1tLB+EYhY3YbP5xQumTcZ3ikBDIWA7LJvR54rgLye673UUuO1599DB6
         hi4zDwRwrF6KP6+lvbU6yjvI3C9gRGDjGAdLorqqxD83UbfGfdJA0MbNR94Wu9ls3I87
         O/43253l/ub9cf00gAMs8082DTZgI4PtkqN1c9uLsyfU8giwgsewogTc3eCXRpgKMkqf
         cVsshEY0y5DN+IyUn+o0tQr0/c0jSZQWP+u/2JjJOoPOblW0AqCA6+R0exsK5nJUYrAy
         6qgg==
X-Forwarded-Encrypted: i=1; AL+hErFSvf3DUx69ACEP+r6kenjdabnF3h3pO8Ibqnn//KH249LCbxTxiXWImbF9InXuJFfFFwSnrFdgGUswY1k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZO6rCZ3BEQ3ij9eAL4WkY61YRp0P0bOW2P0rBYxD/R3tFrNUU
	wxq7EFMbTczq3kvCUnr4iVZAEk02gsGBsP0HaSwFqVCSij9eNlVBSkAj
X-Gm-Gg: AZFdTZfh7Z79MEz0sAMF3pNs3GDS3HxFz9+dAyC/D4vDYYEvqaSjAkulhG3gIVMVlmB
	FG3i9VWQ6dsbeiV9HpM/WP+EsepyiLTxpLbGqMfIiSUJZ9DnTa1FRCWmLjkj3FTYS7xDwAQG9NB
	zG5xmMZBRx8LrxeUKSJCmbMtgRlZhQXMJHN6R21B73pILJg8OlI3KGVYTqLfzWiD53vCcmSF2sD
	Kfv66cDH/ru3gnxLx2+lXt3qI88ES6KgDvl8ydZo4XeYGXpc7wW4y21+i54W43JDMATiHmI/F4A
	VSYzwk1a3DNmMxLHjIlifg0kMMXP4qB0t4Hju8tBLdhGr9e6YFwFL5PKjqa4tvrOzkc8xS2cjmn
	snAr7xwCvNnC02AyWDxTAoybqQ1xp0HmPZ3oTogPNt1rQRErS/PaEGkQI1G87DsW3ewO+ePh7+Q
	P/tdz0cLbz6HjPP1+d0XKFyIqgIiQPzqitcFnXKF7LHCEPVo7VC0DRYeuOlivHc9dgEWhNiti/E
	7+j3mZzkgSTRdNBtKDYJA4QwoJnoTi22YQsFwIUDbY8nfxwM6xfo1qM41R/PBTA1rJvz8hbs2Jt
	uwAsr3FYMfwvy4p6tFg2VqYtciTSH1kaOKgl7i7+skP0ODzVLhMKKPwr3Lf+unDPO4Mp41wFiDN
	CbaPI53JUAAVyHhtPw9dHCUvEH5tCVxplQqD3lZyHiUQnvS2TFosHq3OTo2u8l8hnnue2z3A41h
	fJYwTqZBhla/BGeVEIdQkSmxKk4vkUPcT5fZ4HkzG3d5FJhn834Ug10/AbKnc4ifpoiQZCxdRMo
	Cj6
X-Received: by 2002:a05:6820:1621:b0:719:d9b:d750 with SMTP id 006d021491bc7-71dba789080mr1029502eaf.38.1797321657348;
        Tue, 15 Dec 2026 00:00:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:37 -0700
Subject: [PATCH 12/16] serial: 8250_omap: let serial core shut down the
 port on removal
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-12-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>
X-Mailer: b4 0.17-dev

Removing an OMAP UART during its first open can release partially
initialized DMA channels. The remove callback calls omap_8250_shutdown()
directly, outside the TTY port mutex that protects startup. An open
port can also go through shutdown again during unregistration.

Let serial8250_unregister_port() handle shutdown under the port mutex.
The direct call was needed for consoles, which stay initialized on
last close. Since commit 810d467c11f0 ("serial: core: shut down
initialized port on removal"), serial core handles those too.

Fixes: db86bb6ed497 ("serial: 8250: omap: Shut down on remove for console uart")
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 21e3626a576d..351db98bacbc 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1631,16 +1631,13 @@ static int omap8250_probe(struct platform_device *pdev)
 static void omap8250_remove(struct platform_device *pdev)
 {
 	struct omap8250_priv *priv = platform_get_drvdata(pdev);
-	struct uart_8250_port *up;
 	int err;
 
 	err = pm_runtime_resume_and_get(&pdev->dev);
 	if (err)
 		dev_err(&pdev->dev, "Failed to resume hardware\n");
 
-	up = priv->uport;
-	omap_8250_shutdown(&up->port);
-	serial8250_unregister_port(up);
+	serial8250_unregister_port(priv->uport);
 	priv->uport = NULL;
 	dev_pm_clear_wake_irq(&pdev->dev);
 	pm_runtime_put_sync(&pdev->dev);

-- 
2.53.0

