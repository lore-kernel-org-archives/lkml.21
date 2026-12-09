Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780748;
	b=Tk8JDJzIwra4ymhHpK8MnQIJQSDXaxZH1vBXadKZn30ajEII+wU3wXQXkO2km5GnkE81
	 XLLa6E1OeUcbZDU95tYHqWh+jetRsbKHMZ67dMhOHEV0+Uypg5HXLd3u7ZAIMPpIPCX7h
	 DF3JhuoG76+sB9UoH2uw5YkI6MzWFPovEYrcyPg6uM1gFvjqMuao/3/1sIyRPxSlmgso/
	 vfYaOsezQZD5tFX8hWTp+aV2zxDMEV0QCbLawjsQDwx86gvDuGmQq5gWLenTXpJHJTNd+
	 uE5DrjC3bPnuzjg0++1r6iRIHnHwFJZ70NhGaAzVeetP0Nm7uB4fTe90cjk70+UDPAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P9WlMbDeMYyqM1VW8EmA+Kqb1OssxwuZ1i5ImcNvzCs=;
	b=VY/Knbb1qZ3Z0gR4MmreThTrFhAe57oc/wr2XXbSKij/W6paNZiC4Ba40zLBUfl5mW8f
	 fo0eAkB/ZagH1Vt/R7RDmA/YJ2kqlCaTZ4+fgjrLIV1jBgEaVliAsz4KO7RVWpVpRw1HQ
	 ncl5IbI6/doBXFPu+PGGX23DbalXVIGDyVvS6NapkjCbSUCMLh/JMZW27/I6y4KruJJ0x
	 bOfagHIQk/plD6ZKeo972M6mftyR7n1FfSyFm8Cprt6TqLF3VHf4XoaQ+CNU1jaVB8Hmn
	 D362UcDmorwVL9rjyBrGYvdvgE7jTDlHndKE7fRVvM4Lv9eOtnvPZZs80KxiXyI+o1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=corHY4fZ;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CB3606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09CB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=corHY4fZ
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so625745c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780747; x=1797385547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9WlMbDeMYyqM1VW8EmA+Kqb1OssxwuZ1i5ImcNvzCs=;
        b=corHY4fZYGItmwkHMbfEberjqQTVId46ZEsaOJv+bq/e7G4H52PSoVHcfuctk9/lJo
         CoVN34+8j/Mg4OJpE2e/UlIfpomjXN9nYwcj3t1XCNcsTr4HNgjPimT1BdIBaeimmSh7
         yuBuDscswyggXfOewSnyzNzkvF62kZdijjBr3FmJeZffD4dye3sCtQgXWaIEFyrn8CS1
         UNZ33GyhgZQzO25lKPYkxPVsHUGv/7tWLjLlI2u5tbONhpHeXLaVhjgZmbji1+IaW6HW
         O9J1aR2MeBFjUlIUJ4+wDb499kIda872Xe2cmJqMHYXFq42Rh/dd2AEIItPxf4DpoObw
         oZLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780747; x=1797385547;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P9WlMbDeMYyqM1VW8EmA+Kqb1OssxwuZ1i5ImcNvzCs=;
        b=JXy2UNRXoZktOAQV3bgxul7junzjEQMsrFU4iZWu/m1hgmqruvVwgrEMqUvJVhOZoi
         cbHPkpyxzOI9W3GT84vUsM+mviBd7gyhNcEq97/LXx4Z//g521vLT+7yPM9K1kuILemz
         A3FyE9ZNRU0TjQARXWpstjIaGAKdTXZ+7xD99i00Y/2eyjhtDzAHGr9J6iBJHHvbaGD8
         RAI73sXdcsTu0OycxvDTjL/KXM9y0gzhrZ6CGUihyyLs/ZNcJ96em++Mzw3WTNejd1y2
         +lxi/LDjzxYbMgYXhlX+HS4WEU3e+tobhzj57fks/FHOVIyKF1td8gjNpLMZjQj2pAUk
         +mxw==
X-Forwarded-Encrypted: i=1; AL+hErFdShGYfq5R6VHw6KFgVQ4c6oJeTvZdTAs5ofdZeN47DbxRJgzQf8dG3MHjMnz2uE7ZSz8DbhBU8ck9OMo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RdKUWotZ+Bema6HJH9YD/yvV+tCywb73V9T2nYP0U0Ne+6Vur
	OjQku03ogPIXOy9PIO846WyGNXeAiGd+7SiwX3kMIROTnVVYNyIDbgxx
X-Gm-Gg: AZFdTZd6X9hSkMy+t0W3KP1W9wqeDIEGxj1P66fee3l6VPCZeAtKvg5QbVXl8HtU3E/
	c1bTValXOHHP7PAjTC1gEsWzMheUS2479rnh42QEyrh8tgUCP7jzdqLgOwVV6FoT7pH/hMdeeoz
	aW1z3pUBatMTOlmyDFnMRxQospgVV0D5f2/FX0AEXoffACwJ7Ag6nI2ppwQvOoGnQzHdrnpeBri
	7nNleAoeGVrT9XN5frZlP0Lea0kSkxLNUbdNe1AEYbjmfjptrKm2qi/cXBGI3RrTOX0jbksn0ra
	UolJRPwkTlG3S+mIG1WdImKo5wDvJlxTcXv952SXzJQeHPC2lSRNdvpmvpDCcdy14+HysgGOSot
	6NzgbhbiCrL+77qEm30KmOGFMK831l0eiqxIyPTtsZNNQmoylcwT9Iboe3OCVpUeE2vz4q2emzF
	AUHWlQETHX+IiMqA0tkcMZOhK28dzx5ra1ku009BPhMf8l8hqtAyQ3w20lwo0HvVaaoU313fj1F
	ccxEyldqG9AXPpepKSisgVMs183zjXCjAjOfbq7CsMHaFyDZ9SrWyNLIvwiJiMO5IAvoQodUKgj
	ZQuHBT1Oi3DgWRCP/0lu22Q=
X-Received: by 2002:a05:701a:cc88:10b0:1b5:22fb:848d with SMTP id a92af1059eb24-1b5fe82b7abmr814074c88.16.1796780746786;
        Tue, 08 Dec 2026 17:45:46 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm3338429c88.10.2026.12.08.17.45.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:45:46 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Huang Wei <huangwei@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Tue,  8 Dec 2026 22:45:41 -0300
Message-ID: <20261209014542.1358377-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ucsi_acpi_remove() frees the UCSI instance before the ACPI notify
handler is gone, so a late notify uses freed memory. Removing the
handler first does not work: ucsi_unregister() waits for command
completions that only the handler signals.

quiescing is the gate, and it has to live in the ACPI driver.
ucsi_unregister() waits in cancel_delayed_work_sync() for ucsi_init(),
and ucsi_init() assigns ucsi->ntfy before that wait returns. Clearing
UCSI_ENABLE_NTFY_CONNECTOR_CHANGE does not stick. The core never
writes quiescing, so a late notify still sees it.

remove() sets the flag under notify_lock, drops the lock, then calls
ucsi_unregister(). The handler stays installed: command completions
still run, and the connector number is stripped so
ucsi_connector_change() is not reached. The handler is removed after
unregister, which flushes kacpi_notify_wq, and the instance is
destroyed last. The lock only publishes the store to a handler that
has already entered. It cannot be held across ucsi_unregister(),
because that wait is completed by the handler.

Changes in v4:
  - Gate on quiescing. ucsi_init() restores ucsi->ntfy (v3).
  - Do not write ucsi->ntfy from the ACPI driver.

v3: https://lore.kernel.org/linux-usb/20261208233109.1134380-1-ivanrwcm25@gmail.com/
v2: https://lore.kernel.org/linux-usb/20260903232121.271776-1-ivanrwcm25@gmail.com/

Iván Ezequiel Rodriguez (1):
  usb: typec: ucsi: acpi: fix use-after-free on remove

 drivers/usb/typec/ucsi/ucsi_acpi.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

-- 
2.43.0
