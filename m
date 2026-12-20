Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791130;
	b=OoeiXwGJhtJYG9kxmpO8hloS5hj+S4mncaxm0R4h7M3eXVvJG8ggzbYlkQ0omeJFqf5E
	 nRJ0+vIxaptdZgBl+ITvTw1PzwpFalTqFOrv6c2nsNfBM0iDDoFvlMUxlFPIBa5RTD7MV
	 NFdsLL6B0/7BDe5pI7JH//aiWbE7ug39SAIHuXGlBnwXMi3DJGPdSWncX0v1orCxmMD6G
	 Nt3oBMAfXryczcK9Ac+jSg+d3h4VZmxP2uF7NPlTBlU6CqjoWgaO7cm+ACaCSoNR2m5k9
	 lXPlJcpXydq3CscFIqeAbB+cgWQaoavr09BgBKZ/iaZ7jU22oZNEW0iiOpbCqxoXiYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6MlsMvrSRJNlYa401O/zcdBPnJiJ6mwTkMJcXbV/1wg=;
	b=kJ6leUO+lwEZeO1boPCTBPi6qiaOZ0tnDXd5f4/AyyJIeqvRGDeA64nUCFXM9r78/hrW
	 CCyt4iTAiMnbOLASyXb82r6JXiZz3cjGBkP0fK0nQR05UOlgoW/e8B2VQJbDFfcTU75JF
	 pZnZtx+dLywwgeFq8RLJV8Lis6DMIHSNf/VT1vIPmG+SwMVXZ1tqzpJgsCFV5ec9eL67D
	 Q2cFT/gtv+FY4D2VPmTSbYbTPvX1chcqhi//R0uN1L/TEUeQmthRi4ANNgYiSDbp6gGOR
	 bqZVi4K+9zKzp/ngVh1SZl4/FnjMEO/gRn1jsYyUWLGvqN0+HLcZRARnkU0jYUSOqkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fOSUG3cl;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAF5606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBAF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fOSUG3cl
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso2015875e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791128; x=1798395928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6MlsMvrSRJNlYa401O/zcdBPnJiJ6mwTkMJcXbV/1wg=;
        b=fOSUG3cl35fePT8IkqDEjNceFuHN9U3iCpJF99yKP7CyjR7wTL7EWo+ZpXyUcYs68m
         tbD2XXFfHH/cZ4/Wm8zIW/cg0AdITnsc/sMK2etFVdMTWfJJyR/iT0UUCdqvjAQ4JsSo
         SDHHGiVGFVDwMc0tez6jEftQl5E2gYG+l0DQynlI5dldvD+b24n8e8Xiro8bFbsr+10k
         ESw2S3Yjty2p1zsu8vG+dlb8mQdj5pFbQhkYYSIxZ9BDr5+0AeqwWwyJ1acOReBLK9zs
         o6rbUh49ckAN25i60EvmuoPrWFDbfymwMaHPJWfkwR/KwS3FNv2qCZOV3TCF4tbIfOdk
         B2pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791128; x=1798395928;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6MlsMvrSRJNlYa401O/zcdBPnJiJ6mwTkMJcXbV/1wg=;
        b=AQ840by6wycZ5jwF0o5potEwehq5fF83w+tVNHoaZrT0l8imvC7s/10wipvDDgMkAq
         rhpBsWtwUmJtLntA6ryKiDo3j9aMhbzRwVkSK9HtacHDr8GQ/4WgWpW241li1MBLKPkI
         +RiV9Qe7xB2BFItP9F7NexXW52BZnOAZYhr006ji+mYv6My7lhGmZ+riU5DiqC0JBFgJ
         LsPL/q2ZleuBd2RiXxnNp+rIgO4tXk04GFeMUMyBUZvTud5zH5UN6qsJ7y/ilKlyOyd0
         T3Ckj4iFr+Xf/wVFjghN3Rm04taqfoZDrHplaUjAhClWRvItS14Ce/wWiwsJMvKcJLFo
         ZpLQ==
X-Forwarded-Encrypted: i=1; AL+hErFzWaoUQidN4TNQDxI07kgC3JfthdZ0wshejSwlq6ix7xXQTAnZuIgZ8JSWCtkwttC2IMSBXMLaR5ukolU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxdF3D0yVpiPVgEU1YxJst92XFpDdsVDnvXmfLZwIh5bSQsHsb
	Lg/6LHfMVeo4LeELhTnYyQlPJ5ISdyovm2LeMdtAkrNgmBeQ1+ITkeam
X-Gm-Gg: AZFdTZdXKTAndFrqy1/03z2bYqAqp8JcVCwwx6JNAPgFxJzXMmEPAPR/S4ou2pYEMcp
	ZfaltGHPbHMb2OD15ex+QnWUFBvAj3Y/Mj0ZrPkQZl9I63vdbyTpgVY62Nnlu2CpKPF10m6R+Au
	M5zE/E1nCC96iH5Ktktj3FXYhF9U5b/Xw/A7/9xyMLMYUUq1evjfesoUJL1oOS6Fz6zNZIX7shw
	sIexczjxFTUaFgqrnOJYapRrBWV13YWbj6PVTK5VnwCb+hAM33HYXeYp5vWA+VUJ2tGQAniYmx3
	K57g3rXtq9SMbKHkxHo+iEsmwOjbLqbefLa2xag/eNiTOn+6rLgqBm02UhzKiUAIsPGomTVQJWr
	Q1tptS373Rz9Q9VFcx4nZ/b3Yagd8jc1cpdhOCZHr5ecQwLa2yPGZnyZ0BPi4ErCy63h6d2mOcB
	2SZ+7jef8gvEcu0eXUt7q0pDcHzYALsXfHoyWByIzzVL3dAN1UB2Ce0ujh7TzpWcmV9XHdF2czh
	xptj8Ku3r1hB+yb0MocgERg3XKSHqZxjvUAEpTp2FvzCNOd2Rx+i240qqJqeZn5fI6MuauYgvnN
	ASthaYityGQSM4Vzo3dmKOSTtpHEVi8/tWxR2rWJeNwSIgP9bA==
X-Received: by 2002:a05:600c:638f:b0:4bd:b9c9:535 with SMTP id 5b1f17b1804b1-4bdb9c90a23mr41842245e9.35.1797791128009;
        Sun, 20 Dec 2026 10:25:28 -0800 (PST)
Received: from fedora ([102.210.29.17])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm145804095e9.1.2026.12.20.10.24.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:25:27 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>,
	Petr Mladek <pmladek@suse.com>,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 0/4] serial: touch watchdogs in nbcon write_atomic()
Date: Sun, 20 Dec 2026 21:24:14 +0300
Message-ID: <20261220182422.29287-1-bramwelbarack89@gmail.com>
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

In emergency context (such as WARN()), nbcon flushes pending records
synchronously via ->write_atomic() with preemption disabled and IRQs
potentially masked for the entire backlog. On slow serial consoles,
busy-waiting for each character while flushing a large backlog can
outlast the hard lockup threshold and trigger a false lockup report
or panic.

Commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs in
write_atomic()") addressed this for pl011 by calling
touch_nmi_watchdog() at the end of write_atomic(), matching 8250.
Extend the same fix to the remaining serial drivers that implement
nbcon ->write_atomic(): imx, qcom-geni, tegra-utc, and sifive.

Compile-tested only with W=1 for arm64 (imx, qcom_geni_serial,
tegra-utc) and riscv (sifive).


Bramuel Barack (4):
  serial: imx: touch the watchdogs in write_atomic()
  serial: qcom-geni: touch the watchdogs in write_atomic()
  serial: tegra-utc: touch the watchdogs in write_atomic()
  serial: sifive: touch the watchdogs in write_atomic()

 drivers/tty/serial/imx.c              | 3 +++
 drivers/tty/serial/qcom_geni_serial.c | 3 +++
 drivers/tty/serial/sifive.c           | 3 +++
 drivers/tty/serial/tegra-utc.c        | 3 +++
 4 files changed, 12 insertions(+)


base-commit: 872dff658024d3f51937dc9936755a66aac1237d
-- 
2.56.1

