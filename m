Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517595;
	b=ktDLUggNyECWMM8IG4QV9h+hAtST/QeEerSoNP3jU8geKV6Y7qldIEWvYDQiH6tu2R+7
	 BAOGwszM6/99rKIkqqTa/jAZdfpKBbcrW+WWRKxfvPMpRLnke8FsQ4lD6FQPG9STTALFM
	 X2E0TMv0Xmdi6qR2hO0Y60EU9Xia96tNj+Ve9hBrerwaVOWlhbJq8VstulJ+vGTgT+SS4
	 99PPU9BTnlVMAV4IAGW8fmYJhbCat6GyvTQVd/cYcxV601YPQNuRvG9MiJIho7dphZrLm
	 o1euHmQ7ZATjjMq1O8yxAvW0hpoXIYyZesfoKmMr5f072wxpNzoJRCC7QyT0rILzp8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jRig7tAA0iP1ideZHVx28MUBfpIsbUvFu2JoNObxIbA=;
	b=GXCGcxcDGHXwXY2zSkdQw3ZRZvgsgmIj7v+4xJrh7kyrp3j6fMtG6In77lQsl0DMqWKj
	 J3PeKoME4A2fdI4OCgVjn9gzCeFZ3gHYk+MzG33uheC088xugtUOnsx9wT+e0wm1DI63D
	 j6kGYWoHZqbDabghmZuaqbsaStzFrRORxqUbywXzLp1Hslnn7laUrGvqDExctAT/vkjQm
	 9O2AfZfNrKgSgfLrdYzSPGwSQqGyXalx10EvxNpYR6EraFYOcUtszb6rarwq0Np8O9HC3
	 tGQWJXBjeJhIKrfcExEL3RtyYRGB+uunxlX6yvLa1tnUqzk0MdDHnhSWRUWmYTH/UCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oApYzuwg;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB9D606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oApYzuwg
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso366982a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517595; x=1798122395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jRig7tAA0iP1ideZHVx28MUBfpIsbUvFu2JoNObxIbA=;
        b=oApYzuwggcKkxN2AYSacmPXfyo+vkSlhHIY5zJtSAPEe0e0OtnPV8vJSUwjvAqU2E2
         DtLHk94wmBt8TDMbOsD2uf+FFwaCg1QxLfw71ijJ3gLqIc9CyeOJySE8ekQBtMkBrTYj
         gSDWfGGbe9/Oyas5//Qrr2QvNhFEVocA8GW1zw5s4+F8R7andpKtiaKPu+KyCFZwK4Tp
         5gObLFA6WDC8LjVV6FKyEMre0USmOXGvU4oNkjwk050lsUoQmxO5xv8CzMugLIz1eMUB
         MZ1EnMs3GDHXw4SjitxVD3QPIhYD3YTBOERRglGwwqGWB/JQhgtRne/m71dWska8i4gC
         t2bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517595; x=1798122395;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jRig7tAA0iP1ideZHVx28MUBfpIsbUvFu2JoNObxIbA=;
        b=nLy+Q7qx0HfaCS8aB74XlZ808D/5nWiSLWpBz/Bj8wBmFpd1kEci89qZsSpYqcJQq/
         Ybo7vjJHo0EY41jGxB2t8cPwXTeYAbcuj+uxppKBmn88/8oSthyP7Mq+UNkqiVj1vY0Y
         DwKd9r9JILV1awg4HEHKZlkGxU5DpinR7yRZb6vNRW9ibPn7VgrWOUmwLAIO4ZZwHGlK
         1aSNPWiwAbP3knQAPpJd9O/KGvKWlj6znxbv0u6z2inxj10Z0qU3e6BHcCdtNe9ffF5d
         eB8hlwhCq/0yomClOdcqbEIFbh6j0OUZuDkn5k0bGSiPvrJ28hdjqOytKDSUDRMEfgCe
         vfgQ==
X-Forwarded-Encrypted: i=1; AL+hErEz/O51lSAFLVr1AS0kk/l525nqiMA5d9hi0mM7r8sWx6dsBiY3G8OSnbSOG2AU/lTIxP+XVjiOhnQTHzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGque3Mp7lB5mk3RonBuvQNWIHFP9Jxt6cUUJiHck69ErgFRy7k
	uzEJV0wqs8taxZhWfDhPlXGSU5eadETcvNWuPL9hJVgNGYkfRbzCZ/YA
X-Gm-Gg: AZFdTZf55lRSz61DMxOnUWTdN0xlkmzg3s5ddsrVg6P77BiKvX+g0E60MbL1cHWt6NW
	svabqiOR8mnM9K4+JxQ0Ig941iBnvoJo1SIe3iGwuce1D8ce6hFnZ9b7QbT0rFJXWRPDrylQOKZ
	9ZX+bYxpYt2IJU8TbJySDUlmHq8OJDf5UQz11xGqamFEOa3miPY1tf8ccThEBfGuVZjsA5z3oeL
	b41RaaKLASgHUMnyiY3cn61WG4nLV8Owz4HdPdHy3DT+sKhjrL6yBZ+sBtdPJRdFNU6yBJW4W/I
	nxxiP0hQnZS3ewHAEt4UFbtGP0208s/Wu2xwz9hsVY7IElfryYKMWFGPwiFL/q16lkOtFmQW7TR
	Xl+vsKhvxtDNJ4Du3CK23aTodQCwQAA/u6Lg9nV/FzUTbuWkd+DcjLKFtPFnfH00n/5OsbP6S58
	oVpx1WK4TK4PqPcEKEXZyFRWp4K1If5qKoSQQHjaud0BvXtdVEUmGEplNQSJq0YZuXKb58Rnx6h
	a7nb/6lmDtVY/yDxOXrqH7Du0NeWrFyZGUqZbuI70HRpMaWf1TJLmrhlO0qQHCQKFbVLvaSIF8p
	6UMKVc8sx1sQNrwXc3kWd6D3+RsJyb5Nn+OtIYQJ7s+KXoEordKL5RXEGZwbDWSpm3X5ktwCi7F
	VRtZQIVPBTHUI1cxkWtpLEELUWMSICy823yfHK3sN6pZnn9Ee7b/i+R8WSTsECy6a/QUE
X-Received: by 2002:a17:90b:35c2:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b96fe842e7mr1497821a91.3.1797517594595;
        Thu, 17 Dec 2026 06:26:34 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm17076916a91.1.2026.12.17.06.26.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:26:34 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] Bluetooth: hci_serdev: fix RX teardown race and init/unwind order
Date: Thu, 17 Dec 2026 22:26:27 +0800
Message-Id: <20261217142629.2183686-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Hi Marcel, Luiz,

While checking hci_serdev teardown against hci_ldisc, I ran into two
remaining lifecycle issues:

Patch 1/2 takes hu->proto_lock for read in hci_uart_receive_buf() so RX
callbacks don't race with protocol close and hdev teardown while the
serdev port is still open, matching hci_uart_tty_receive().

Patch 2/2 allocates and initializes hu->hdev and the work items before
opening the serdev port and protocol (some protocol ->open() callbacks
such as bcm_open() and aml_open() already pass hu->hdev to bt_dev_*()),
delays setting HCI_UART_PROTO_READY until setup succeeds, and mirrors
hci_uart_unregister_device() on the err_register unwind path.

Both patches were tested in QEMU with KASAN, lockdep, and DEBUG_OBJECTS
using a virtual serdev controller (no physical BT UART hardware tested;
used AI assistance while auditing the code).

Yaohan Li (2):
  Bluetooth: hci_serdev: serialize receive callbacks with protocol
    teardown
  Bluetooth: hci_serdev: initialize HCI state before publishing protocol
    readiness

 drivers/bluetooth/hci_serdev.c | 52 +++++++++++++++++++++-------------
 1 file changed, 32 insertions(+), 20 deletions(-)

-- 
2.34.1

