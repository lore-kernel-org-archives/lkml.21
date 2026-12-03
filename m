Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317019;
	b=X8rYHkjJzL6qXMUYfgqaM8K59iZI65ZmzIVs+BOTYz8oSdwAT8aEChAwLutRn9D3ORvP
	 pNiZDLq0Oa+r/e+z/doDEsdGmtBs4nu7gHKTy1FoSJizlE7CQ/6hHclPw1ckXF39hc2Nw
	 HqcnXKisKlFmDiJqGux9nj9C16xUL5x325dZv2FgJHtFUdpI/UOKtAzChrjnEUlxPxyxy
	 LqO5LHV8u0CuLR6oalEOG2wJUNoAWF14LLQvdgL+BcdRBv17EkZdfOApyQu89ICg0jb4+
	 RahnvLhR5GnvxnifzzFOxBVu+Nt6MIX7UvfDY67JH26euYtnUh5NnQ3nRBpve+iQAqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XmZp9mnqfPhVEqqJgWHpG1AFyA2ZOr/k1kZUG0LpKgE=;
	b=RhmCC2m4tBMhRSeMeT8ADD77knheaLo1PgMZmjuxWCrR2+6SsARdS88SiNgrlS86+xGW
	 4mD0xbW3tLt8s7w4jI1AbhtJWTmoUhjjTUf3n+Rf3ePS8Em0I1X6RspZLwmUkpoDfnesb
	 MKHHD7nlX2yqdB+zKVR8r1KRav6p/6Nym8E1uyHwiQxI29O/AfuA+G6vk7teJR8bP//4O
	 6MYCx7ANIfCcicV3kHYtXxK6H6uSxu7/DAGiwNS11EGipxe9JAUb53A2SuyuF7X2vp50C
	 otZhTEpv3WcFn1byDxbY7T+dlpfAHuyiPB+9selNwlnfS2AMkj5t9moUDpXgjDBU7BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G8wh5Rdy;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511E9606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 511E9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G8wh5Rdy
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb61185057so92003135e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796317016; x=1796921816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmZp9mnqfPhVEqqJgWHpG1AFyA2ZOr/k1kZUG0LpKgE=;
        b=G8wh5Rdy13Y5USvnBohQlkWWLEFGBjQ/9tcbitErUVcomDz4T7sj2P4NqSMWdxMt6W
         mY33jm9L6rvRjiHunla2U3Y4jJ0dH1K9/fTWOpvwMam5qN91BuLBns4g1//3Fj+QDxvu
         ltoeJMptRk9/koUtOQaQ+slZq27ohgCVr9M3TTmEv4G6n00IFoc9+0oiD3C1YgpB344r
         tddoSTBNCg9RgYEg8GphT2srL6UBiMIFLc+dtuTCFrCFEb8x6NjYmB1r8AP+3nvIhz4u
         Jtd7O9I8Q/3wb50UNODWRJmqLE55yIePMw2SXzmBNT5m1iQ/yuCVDnsWvgHJUSPbPvJ1
         az9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317016; x=1796921816;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmZp9mnqfPhVEqqJgWHpG1AFyA2ZOr/k1kZUG0LpKgE=;
        b=D8THkUfld8+KboUIFfcuaB/zOVm62DY17aymPvVhLC6jDWJsFIIPgk0FVzhKPCu1pv
         N4ofSGTSXXrpfvtXu5hZG2h1cE0kKYVyukcv6hxpJpZQM+LHkhJ07cMsWdFkUB7hgALt
         af8WxkXp+t4oyEwauMC48OkZetkiXdsVevml5Sdt2C1p00EvxPg8bbmf/0tmlCT3Hlcf
         x7ETQSkM5GqQ8gRkqohJH5XUcMS2rzXSz72yvnFIsaB90IC29BqsB1rrWldpQQtdfWGW
         xWlcP/kDjxFHvIMyVDCh4NdZwAeKQYCy3gh2oBayFKqkvMKAqFjM7sRalCt/SPAU3GgL
         WgGw==
X-Forwarded-Encrypted: i=1; AL+hErEwAvE19oreUHl5SlXUpmWo5YwByCdnoD0dlhLJs9AGMRA0r00y9ByZbkjVe5UR5A9Qe/Zrdk+WM6hHbgs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jCLugwTXt60uBzqcHQivfS8bSe6nHSqpFhNSU9TrZJp8sVvYO
	TS+Fhn3a3SbGMQzU1I/TVRT+RMmoPq207o2SQ1bw6BPE7/OtsCDXamcStkcPxIVOSbM=
X-Gm-Gg: AZFdTZcbJzjyokwEEUbOIVyPaXsoHM/Xvp0mloPu2rKAnJh/TDarQ0Dn3TfsW/bCYRg
	NK8b3Ph7CLNPfodfXaVmWdtkoEkbk+hTFQpUutxDEGG3MhUgh+tpBwFEhFV7hvt1Xr1XAS2WIUJ
	LDVTCCt0Hj5m1W11NXt8ZzsbDJfGbhkadke668xTm6kT+3jcwgem6dfBGjhqBgcGkyYbFtzec5q
	sC9FbVFLxC/lDm5VeCIWXVnJB/ItBWrRgqlDwALtpqh5FMzgP+RvSyLF2CBI2kBBKiZ5bC26fp7
	0K9StzSihYeXOt2P+6qCMZykTBkg9FmhzDCuX1B/EZl0HjvsepRgAwdvLKKvDuP4QH5jCju6eGY
	O3WgzTwIKG0cvDWHf/jSvtb+5Kwrzs3z6dT6o9EwxbSUQ1QqvuZAjO5AzcxtAXaANCP+ZnGPhtJ
	okGkwogbW7s0O4sP5WTsnaNCuLLxX3N2co/UTLKx6mWtOnVe1rnEb2jgHj/X9OZn5su91ji1hep
	OQOSqvWApshv+tJekzio+yrxPgt58nq8eAPhAEQKPyDP9a7yRLNPFWas+rOqPjKcWOp71E+jKu2
	lOJG9utJ4Q2Q+MggQwS6a5KeFUUIYazgn8i5CJ+x/ACUtkjknzJUy8j6xDDnBPOd9QyemPG6r9p
	iUbHm1Revsvk=
X-Received: by 2002:a05:600c:a087:b0:4a2:5267:3cd4 with SMTP id 5b1f17b1804b1-4bb887c9fbamr911678225e9.3.1796317016398;
        Thu, 03 Dec 2026 08:56:56 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm135425405e9.0.2026.12.03.08.56.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:56:56 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	Frank.li@nxp.com,
	andriy.shevchenko@intel.com,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/4] iio: magnetometer: mmc5633: Binding, supply and mount matrix
Date: Thu,  3 Dec 2026 17:56:50 +0100
Message-ID: <20261203165654.54866-1-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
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

The MMC5603 and MMC5633 are listed in trivial-devices.yaml, but boards
need to describe their supply and orientation. Patch 1 gives them a
binding of their own. These bindings are also used by PebbleOS, which
is where the need came from.

Patches 2 to 4 add the matching support to the driver. I have no board
running Linux with these sensors, so they are only compile tested (W=1);
feel free to take only patch 1 if you prefer.

Changes in v6:
- Read the mount matrix before enabling the supply, to fail early on a
  bad one (Andy, Jonathan)
- Add Krzysztof's Reviewed-by to patch 1

Changes in v5:
- List the datasheets under the section in the tSR comment, and give
  tOp the same full reference instead of pointing at tSR's (Andy)
- Add Andy's Reviewed-by to patches 2 and 4

Changes in v4:
- Describe tSR and tOp where they are defined, citing both datasheets
  by revision, page and section, and drop the older tSR comment at its
  use (Andy)

Changes in v3:
- Reference the datasheet timings tOp and tSR in comments, with the
  tSR one in a new patch 2 (Jonathan)

Changes in v2:
- Cover the MMC5633 too, including its I3C connection (Jonathan)
- Add supply and mount matrix support to the driver (Jonathan)
- Drop the mention of the missing I/O supply (Jonathan)

v5: https://lore.kernel.org/all/20261124094632.8879-1-gerard@teslabs.com/
v4: https://lore.kernel.org/all/20261123202616.17334-1-gerard@teslabs.com/
v3: https://lore.kernel.org/all/20261123194943.57601-1-gerard@teslabs.com/
v2: https://lore.kernel.org/all/20261122190836.66111-1-gerard@teslabs.com/
v1: https://lore.kernel.org/all/20261122093412.71604-1-gerard@teslabs.com/

Gerard Marull-Paretas (4):
  dt-bindings: iio: magnetometer: Add MEMSIC MMC5603 and MMC5633
  iio: magnetometer: mmc5633: Reference the datasheet for the SET/RESET
    wait
  iio: magnetometer: mmc5633: Enable the VDD supply
  iio: magnetometer: mmc5633: Add mount matrix support

 .../iio/magnetometer/memsic,mmc5633.yaml      | 61 +++++++++++++++++++
 .../devicetree/bindings/trivial-devices.yaml  |  4 --
 drivers/iio/magnetometer/mmc5633.c            | 44 +++++++++++--
 3 files changed, 101 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/iio/magnetometer/memsic,mmc5633.yaml


base-commit: c44104f3642da720164042623e4832836aefdd8e
-- 
2.45.2

