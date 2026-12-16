Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392240;
	b=4dZpqS47yg07IcADX46+OxW8/0sXvLYCZQxnHfuhAryu0lMInYRIlouHl8kpnXizfVMy
	 LMm42XRcIBt9760+OqwizDcq3oQfNxVKcbGl7NyRsjw2aHawdEoYGKAynKc5ca9E7R72l
	 5Nj25bh2u9dmk1IoQG13++82dSEGl6IQq/RQA4ETLroYRsPU+F9J6n09tj2vmMy/agWBp
	 sVHRf1vFUR3cSvOuALeqWKFgMh/901SyO9+Wo3WNvSidXsJFuAg13nJW8ymigU/3h9FRl
	 0spw5yikRLi30Ef7sCQvw86ki5ac7hGhQiQXo36WH0aXeFf4Y6KlDBdGP54muJ8pFWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=;
	b=zS+CwwlTcEDCCq6WQWUU9ksKtRxP01E+4tOzf/Zuqwiu8Xo3YCUUu+ogQOtLe6pGV54t
	 CLJe9a1EDx44V9wr6DxMNQNe9NHkm7eEV1894lH/YULy5BlLra4ZQ5wwq0EqClvNUPqvD
	 FE/9r5fGnQlGv5EoQQwyjiXgbFfv0yfxia6QT4wTkwMzAN9ZLKTOmoUPpIuF3525aaXkS
	 PQKlZO4uvqfEmu5hI4esZCc0pEgc2wBzviVSPWv+OUubHvaoVtrQ/urkIixoRnkId1CPy
	 zO9SCSitsgjRy5HNoIfrd2gWPQVl1PzEK/Q8vOHCz9iAKHFFdxtcLI6H2gD/y2RNhdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvkGIhDt;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0584D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0584D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvkGIhDt
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so804189b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392239; x=1797997039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=;
        b=PvkGIhDtjjS5/ky+ftK3fg+1f1I+lnwqc+OSNnO9URmUZ95zIXeDBYGDkkhE0M8aY1
         ydXc/burYF9LTMK0MM8X0b++jYTfGxCbN/8WO2YKs4+fReoGH76E9iFtSEhZn+vMR8MP
         /hjswe9IrlB4LNsUzq+zgZNW1pB6FXuVeEeUqZSIwJr/hek2FM6ad8anE/7Zcfr+zh/I
         L6aY5BqYnAAEZmXzM8I2A3Kr1TBlYIPBYtx2CvItpr/rAIWNVbmFcs3V7Jc4qZMQnhEo
         FHUl1GA+ghd/rhNZbv1MhwibETYjLdlOoUV3gmp3/VhwlC9ciGe2GbWd/20GFQ/0RL7E
         ZiiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392239; x=1797997039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=;
        b=Fl4gwOnQQk3QKZygSjfK4DOsYfarca9P2AjhSlIjBmrWoHbP1mSvm/Kb1mr2jmjRks
         OkuH2AxsQPvTdMFJpVU5Cv9WwSp0Ib9jIcwCba8weU/edj5D1cyb2zrrsaFO/xZzphLe
         AKpsB/ikyYYoWosPwSnK7iXqA4J7Ggq+oA7f9IQf10OBKlaPQRbjmvon9WgS1Zd84UBI
         U+p6bSZ45Kcxmkv00BFoT5GOR3XFLsHGN/fOZ1taryQ2ZO1emPiNQFsX9x8ABjMyB9SV
         6SlXi7aloQvwNwZWl4y+8dRQ+IXBx4KSy7i95y6IyH0Ywv4dUH3I0q8w6kG9/pxaCECH
         76uA==
X-Forwarded-Encrypted: i=1; AL+hErFWyF797fhniBnydKq9WJ6ULSF01rbwGhJuQig8PdiIhQrUqGi+M5wlryIzFLKaQvbaUNeY2R4gbL6RkrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQkUUdZ0wXkU9xCjgIi6t0XPBQl0w0CxfgBX9pi2qnXX773e5m
	MIBM1z4Aww/JkdOexcgHtxWrYGYvexiyJjOc/wWpNszYSuBNIXsw6EcT
X-Gm-Gg: AZFdTZc3NvKu8AKwWVZ1famZSNO+OydQcLURhaRStwNb7EMzbRD63UHUvscomo/6SII
	qdn6WBmjGQhRHRi0s9CvQDmKGtLNiG5hpwD5jYeYvjDlpmTZEfHf6KTDulDSFV+5rggV7kIkWlG
	tjZCZErxOywqm+msbP8vxgAs4sLGxsJixsJjnuL7P+8w5fufu4bh49Ix0vm32X8MFHGMko/hDl9
	4Z5T9ffmTYaYAXOTo0xMJdUZkUjY4nGqWGfiR8Gs08wXX3BqUY7UNypOrKe0rnyzybrli9mBEIq
	1ohZjffdQl7xcMjRDIUpA5GNwGrm86m3pOifJ87NXzCkxuRDM0LsJCtICgvUKGuLoznbbQq4TeS
	AWJ4yV7bitsUu2x4EwlAp47uIUgv95k0R9G5I8p95DZc6gQGrGLULlnCUvqd9thhTRtaIHI9mTX
	NioWzIW0ZHANk7u1x1+DhIDu/exJu1vVT/+8gUeXj2NLiQ6um0/+g3Ippbr/bmP+yEQkQofLNVa
	+9+ns/iY3TfO2kpSZd2zJa6+a+v8YIR/LQppW7JRKlNEvbg4h+V0n49wPJNfam7KdPzdWSVrHwT
	/dQFHRm0bwgQIrnhKJlqJ0pr1CnCUchrNIHMvHkTlt12PYD4dAVr0+Bug4ihU2P/cH+m
X-Received: by 2002:a17:90b:4a4c:b0:3b9:4665:f82d with SMTP id 98e67ed59e1d1-3b94c73a06dmr635089a91.7.1797392239168;
        Tue, 15 Dec 2026 19:37:19 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:18 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 0/3] remoteproc: Add ASPEED AST2600 SSP support
Date: Wed, 16 Dec 2026 09:06:56 +0530
Message-ID: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The AST2600 includes an on-chip Cortex-M3 Secondary Service Processor
(SSP) that can run fault-isolated OpenBMC offload workloads alongside
the Cortex-A7. This RFC series introduces the Devicetree binding,
remoteproc driver, and disabled-by-default aspeed-g6.dtsi nodes for
the SSP.

The SWVIC mailbox controller has been split out and submitted
separately as [PATCH v1 0/2] ("ASPEED AST2600 SWVIC mailbox support"),
which this series builds on.

This series remains RFC because firmware loading and start are still
gated pending two hardware clarifications from ASPEED:
1. When stopping or reloading an active SSP via SCUA00 (asserting CM3
   reset / clearing enable), is a bounded settling delay (such as 1 ms)
   sufficient to guarantee in-flight SSP DDR transactions have completed
   or been canceled before Linux overwrites the DDR window, or is there
   a status bit to poll?
2. Does the SSP have a separate SCU clock gate that Linux should manage
   via the clock framework, or is SCUA00 sufficient? (ast2600-clock.h
   currently exports no SSP-specific clock or reset IDs.)

Changes since RFC v1:
- Split the SWVIC mailbox binding and driver into a separate non-RFC
  series.
- Reordered standard properties before aspeed,scu and added a complete
  example to aspeed,ast2600-ssp.yaml.
- Cleaned up driver headers, Kconfig wording, and probe validation.

Validation (Linux 7.4-rc6 base):
- ARM and ARM64 COMPILE_TEST driver-object builds passed with W=1.
- aspeed,ast2600-ssp.yaml and its compiled example passed dt_binding_check.
- scripts/checkpatch.pl --strict reported zero errors.
- A prior lab build on an ASRock Rack B650D4U (AST2600 A3) verified ELF
  boot and bidirectional SWVIC doorbells using a cooperative-stop test
  firmware.

AI assistance was used for driver revisions and patch text. Hardware
tests were run by the submitter.

Prasanth Kumar Padarthi (3):
  dt-bindings: remoteproc: Add ASPEED AST2600 SSP
  remoteproc: Add ASPEED AST2600 SSP driver
  ARM: dts: aspeed-g6: Add SWVIC and SSP nodes

 .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi       |  29 ++++
 drivers/remoteproc/Kconfig                    |  14 ++
 drivers/remoteproc/Makefile                   |   1 +
 drivers/remoteproc/aspeed_ast2600_ssp.c       | 146 ++++++++++++++++++
 5 files changed, 304 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c


base-commit: 4083b4f1d813b8bf9ab46f41b85459b90a0e827d
-- 
2.47.3

