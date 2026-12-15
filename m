Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340956;
	b=z59yfDq7VR+RKyKX+wzixIQPzeuxR7z3BbwWOKSUe5QXcghI7Zu+1VBliO0AgYsrDKpu
	 ntixF7DSnfUO3AC3f1g3FEOi2rTZkD1+VWz+91LaQCrM4hnJwv63U1pYoMhIoJRXA1/M2
	 G6tZw82XaHIB8W3rwF8ChEXt8xh0V3Z3xDjs3R/X92uG5xU0D/AjdBsErQnd2v98phwH9
	 SGr9EbwOlCJSyfnQbRIr0qTt8HTqm1ASqJH8Qj7v4BPqKKssZnGx8O9Tz0hiWjqtCAAkD
	 3Iu7Q67Xi23dePGmRZyL73wIw8Sy7Hp9/jpG1HId6tcFOOnFt+ygs0kq3700LcLfy3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ykzj8O7bKpvNYiaiQsLHdO3xZ4nT82iKN46jSw/lkfg=;
	b=WlK7F3MozPr21Fw5WXO2EsjlVTiIucWWrv7WY3ZsiASU1xByP9iP617BbyTJ41DVVoOY
	 117AzzYc0xn26czEgiJFqXnh6vEhT0LnjkW4EFfqlxpAfX/XsUHQZpt8pyyY7VKvbeDim
	 NgcwBS2PiQx6aVKP81en/Ppp00JfQOZu53T9eG6QDLyLRCq9DY5SCXbYiDlMsMFyhRpP6
	 cbn82hDSsBxquNoZx37Be0R6wFboU3eprZBagsUqwXcqig7c/mBVSAztfpK2LOWY1Nki2
	 m/C7NEe7ycknWXc45cKcrstNGcWEybXxhk/K8g1mV2rC9Oha9wOxd6ap0ng84+Eb5ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l8rodQUp;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E210606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E210606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l8rodQUp
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so978362a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797340955; x=1797945755; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ykzj8O7bKpvNYiaiQsLHdO3xZ4nT82iKN46jSw/lkfg=;
        b=l8rodQUpK+60INguI3OX6nehpAByIpMqr2Kcm4wOwdSp96eZel49anMt8lQLT+s7Dk
         j7esC1AJk6eLPPFi8M/QObR3eXXJnMg68pPt+M3XtYXkHhyvFCxexDVTN7e86LKxG1Ti
         ywTJFV1RnW3rgqF+KQqJ4gPDdS/hFz89NOjOP6ueGhIXesR/W0znrRWR9Nw0S+D8nUoH
         3LUXlfgSCwvsGiB1VI/G0NnIHB3n0O6memqUzjU4JWL+yBMH4xftUkJ7cFqBDkUkUON2
         fFNloox2YzS7HxxXJWTXTrTflm8DmK1DQ7czLqfJFCyy2a1Gdwa2GoY37yMXubt8jG94
         QhPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340955; x=1797945755;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ykzj8O7bKpvNYiaiQsLHdO3xZ4nT82iKN46jSw/lkfg=;
        b=uuTPbJ0vKA7VpjS3j2kcEuZDQRmVF0JRZ6mWSXypJ0bjS2rllLRS+DDLrRK4L4Nfms
         ZwpbMjiIuinYH+/7LejlQ9xDDzSND4Yy/l30mVy9I+7IipjxkNTUDWv8ao/6R2jlatUU
         wAZKR2z3ajegD8Rw00ZlKwHFKPrwuQ3NchTXdSmVoBa+eHNJhsmuflzd6CiDR9vSl7Yg
         rHpdoqtBnlT3J+NpjWFycRipIcwaVXKS6EM4mwKMx08NPDjY7JtQ45G8AW6hRrytUhxB
         FjzqQ/tdPjBK98B88VMRbhmvdk0016MFwMkt8Vxm7cbAOYGsahrMs/wdvDpCtbyQidTo
         wwgA==
X-Forwarded-Encrypted: i=1; AL+hErHKzb5EFzfu634cu10Tiey6PbiPfKB26ntHQCEATNEbT51o1TJ7VPU8s2jpmQ/Ss1ioY2dLGsCPIOie9fM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvS9/7UCGL0x+c5HLXjM5fEijOLZ055BWkt5NcGjl1h9/nOdhd
	ZIh/XGy3eoUBBn9s/kxBSJ5KzODtLH0nT4SXHeHVcY5VQbg7/zje3u/iRu8mEeoEofLSi4UZCJ/
	y6ZeZGgRWW3fmnzVibcBPqQ==
X-Received: from pgvc25.prod.google.com ([2002:a65:6199:0:b0:ce1:cd5c:2b87])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:4309:b0:3e2:28f0:b360 with SMTP id adf61e73a8af0-426df0d17f9mr1809441637.0.1797340955116;
 Tue, 15 Dec 2026 05:22:35 -0800 (PST)
Date: Tue, 15 Dec 2026 13:22:30 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215132233.3017967-1-ericchancf@google.com>
Subject: [PATCH v2 0/3] coresight: tmc: Add Embedded Trace Streamer (ETS) support
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

This series adds support for the Embedded Trace Streamer (ETS)
configuration of the Arm CoreSight Trace Memory Controller (TMC,
DEVID[7:6] = 0b11).

Unlike ETB, ETF, and ETR, ETS has no internal SRAM or system memory
buffer; it formats incoming ATB trace data and streams it directly to an
external output port (such as a USB trace bridge).

- Patch 1 documents the ETS configuration in the existing
  arm,coresight-tmc DT binding (no schema change).
- Patch 2 extracts the common TMC sink enable sequence (TMC_FFCR,
  TMC_TRG, tmc_enable_hw()) into tmc_enable_hw_sink() in
  coresight-tmc-core.c.
- Patch 3 adds ETS sink support in coresight-tmc (sysfs mode, no
  miscdev, omitting buffer_size) using tmc_enable_hw_sink().

Changes in v2 (thanks to James Clark for the review):
- Extract the common TMC_FFCR / TMC_TRG / tmc_enable_hw() sequence from
  ETB, ETR, and ETS into tmc_enable_hw_sink() in coresight-tmc-core.c
  (new Patch 2/3).
- Use guard()/scoped_guard(raw_spinlock_irqsave) in
  tmc_enable_ets_sink_sysfs() and tmc_disable_ets_sink() to avoid goto
  and manual unlocks.
- Fold buffer size and max_burst_size initialization into the existing
  switch (drvdata->config_type) in __tmc_probe(), and generalize the
  buffer_size ABI doc description from TMC-ETR to TMC.
- Keep tmc_shutdown() matching the existing ETR pattern as discussed on v1.

v1: https://lore.kernel.org/all/20261211191316.1122535-1-ericchancf@google.com/

Eric Chan (3):
  dt-bindings: arm: coresight-tmc: Document ETS configuration
  coresight: tmc: Extract common sink enable helper
  coresight: tmc: Add support for Embedded Trace Streamer (ETS)

 .../testing/sysfs-bus-coresight-devices-tmc   |   3 +-
 .../bindings/arm/arm,coresight-tmc.yaml       |   5 +-
 drivers/hwtracing/coresight/Makefile          |   2 +-
 .../hwtracing/coresight/coresight-tmc-core.c  |  55 ++++++-
 .../hwtracing/coresight/coresight-tmc-etf.c   |  10 +-
 .../hwtracing/coresight/coresight-tmc-etr.c   |  11 +-
 .../hwtracing/coresight/coresight-tmc-ets.c   | 141 ++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h   |   6 +
 8 files changed, 205 insertions(+), 28 deletions(-)
 create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c

-- 
2.56.1.987.g2ec0ab4260-goog

