Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016399;
	b=H8o0wvThqX1ac/UbwDrddO8XjiyrSyClKWCVov5mxXzVkQC5PB60zTGgg8o86dmXQxPB
	 p4/VyLvpnlHh+qUSj/yZrnQenpGJ7LdA3KDQFZK+6aUyDbsbTlC1/UcJQV5OSqNdiCmtP
	 sbbptAA6MtlOmuuh05PrylVfx4yP90MaZVr1IZSNxzJhFDk8TEUkxIfMmgk0wolMCrBXd
	 GosCY62uPcY7y5EZGfqdGmOPgcUYjlfuhYgJT4qfywIeTd9F980/XrP92cwUDE54JWcfg
	 4WcB8Lhs7/Ois/lOYTs9Wc7jOC3DuLzEDMdH4jDd4REsd51mgvBvwEH1hIYWJChBnMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/qwAkVlt+WfQWGqpBD9qoMOystsv6nzrplz6qv2UTi4=;
	b=VNoGU+8QiYjNZw0c/G0AnNSctIFOwC+k6PFmT3vjRykvDWutZjjgGMgl/DxVnFsq4u5d
	 xn9/9uXQH+R+RkWKTn09HbHwp6YMeC47H0+NZWDp0E+TS0PP3m8WEEOCEzRgvog0OAPLT
	 tLP9eZhptKj9VMSQOV+tXjTNFZj6c922KVJuvBfxFxp4pWltus49Ii1HWM1ot21xDMNTx
	 kS0NAOlNtnm+elfWFv65fPEzuJhW+lBnx+y1RWMlzUnF1WYQd/olZGBQr+rKX130klyuQ
	 qD3HaHo9meqKqkw2BRocTnDQeOZ4JyCmo1imol/9Zv5bcVipvwY1MDhHH0kRX2UkfcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RZ35fRuk;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76387606A692
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76387606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RZ35fRuk
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38531c1a566so3412539eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016399; x=1797621199; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/qwAkVlt+WfQWGqpBD9qoMOystsv6nzrplz6qv2UTi4=;
        b=RZ35fRuk3sPdH35qGwE5+UppCquprhY4huRmbcFP9OWgLigNwlO6BEF/zmAvJLab/l
         /jZC0DZVI8GVF4GVwfdGcKujsiATk8tvl8o6egZ5Gy83lmAHTIfzEogHPHjPyJe0tINM
         ROfn/mBKFZUEsF4qDGfe0jKo1v2gUzcL3/adHEicA3QKvgcXlOYq8I2fephQZ0zF1EZf
         PgEtGviFFgdLVuNuuKKtum6boorknlOI0GeLip0femoYRJE+ViuTaFVzOVTdE8ogjO5t
         cZxnNAACtgqjDTQtmvsPI/yup8xnJxIL2i0voFd+0G+izzIIz/kCkOtX04UqfkLEJFdu
         NXjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016399; x=1797621199;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qwAkVlt+WfQWGqpBD9qoMOystsv6nzrplz6qv2UTi4=;
        b=OEm8LywVvXOonbcU/Rx/xldYVwkA/fKF9yr8GSur2XyVYZq17BTbYqNKpOQ9PCcu2v
         UObX4VLQmW2h4AXS2mrCvve84oS2Y3ElnkgBjSqLVT+56/TMuZKGPoHkPF8WAzjqrN5s
         DA/hlA7C91klpzIUc1l/84xFh7BpZ5Z+wePCTuY+lDRW+Y0V5uhXABtrnVDp5NOQuOy9
         6fsQXaQxOMGv0vTGRJRBZZJy3b4aQcZJJEKFdhmiCAC3wZIBHk5tkM833PdwijW/jiZi
         24lCmUp171BW6NvbkUL08sDA2n7tUB7ghpOc9vLo+PvoFA3K1MxGhQzP68RUSBt52tOk
         72mA==
X-Forwarded-Encrypted: i=1; AL+hErGmKJzjb4yXocW+b4T6+BPha92JJGovrIl+8jMdjp3nCFsdppEQk1062fVUYOa730wf15ZZ1wze91l1GzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAdp6SGFksuoWgQ+PwMGQ7t5i/Miu0ari6Lb5oqKTXh2+0xNSd
	d6qkFXhN/9oTYrsRN+YnPGlrvtGmFKU0DgS4CsdqJG0okIJqYB/uQeKKmA6BX3mdE5GEDlv3dfB
	lkh5ksHZ5DcxJopjhn2bARw==
X-Received: from dlgy19-n1.prod.google.com ([2002:a05:7023:c9d3:10b0:1b5:d4a9:9c68])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:510:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-389e35db517mr3903786eec.17.1797016398283;
 Fri, 11 Dec 2026 11:13:18 -0800 (PST)
Date: Fri, 11 Dec 2026 19:13:14 +0000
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
Message-ID: <20261211191316.1122535-1-ericchancf@google.com>
Subject: [PATCH 0/2] coresight: tmc: Add Embedded Trace Streamer (ETS) support
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

This series adds support for the Embedded Trace Streamer (ETS)
configuration of the Arm CoreSight Trace Memory Controller (TMC).

Unlike ETB, ETF, and ETR, ETS has no internal SRAM or system memory
buffer; it formats incoming ATB trace data and streams it directly to an
external output port (such as a USB trace bridge).

Patch 1 documents the ETS configuration in the existing arm,coresight-tmc
DT binding. Patch 2 adds ETS support to the coresight-tmc driver
(coresight-tmc-ets.c) and updates the TMC sysfs ABI documentation.

Eric Chan (2):
  dt-bindings: arm: coresight-tmc: Document ETS configuration
  coresight: tmc: Add support for Embedded Trace Streamer (ETS)

 .../testing/sysfs-bus-coresight-devices-tmc   |   3 +-
 .../bindings/arm/arm,coresight-tmc.yaml       |   5 +-
 drivers/hwtracing/coresight/Makefile          |   2 +-
 .../hwtracing/coresight/coresight-tmc-core.c  |  41 ++++-
 .../hwtracing/coresight/coresight-tmc-ets.c   | 157 ++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h   |   4 +
 6 files changed, 202 insertions(+), 10 deletions(-)
 create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c


base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.56.1.987.g2ec0ab4260-goog

