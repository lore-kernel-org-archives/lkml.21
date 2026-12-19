Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697299;
	b=Y898usOeeo/eMa9kp3UqCsIIB+K15kCSEgSoIVAlNFV6urOWbUG7lQqELe94EkHuzJfw
	 RWduyXrvMnVzffdBOiJ0M7Vy9vaJcw5qV49rsqZXwoTJUMnskjxGbf0jpGUyV34YAHJfZ
	 a94/VhVMMddPdQdn37YglMN2MfhHelolxSRrLkgNA54ogCBku6KKAAAdD7XOP4uTuz+lZ
	 24ZF0e1ocvTdo9gbR7NQ+dEwqxJKSKWJyehQ3RMKgioSl7Ep6Hveoj+QktOZ4izZLTISd
	 +DHFMa3wLFurvF+HofDpyB8NAuArlDxJcfqn5DKB/5NW+5sZ0uxsePRFr4OBSSK3qtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
	b=1NLuNFIZOJnl/pI0NSA6r5KgYaFvSHSELARl5maXj2ejS/MXAVT1F2+SkEDh4dYrhjZR
	 YdLECFP1xGrKHs29ESZuwlv5KLuOWa/655dW8c/nX8zs9rJjX25vKAblsJ32FCxlHQlKy
	 Gj1CzwUZoXe51hg8BDGlIvZRFHpSK8V/VDr+/HqTDcQuWHvmtyZoN1k5U9rizp8PLySVc
	 1SaIMcaD5VXl7Rs/pwxyT943XTYBk7IMFwQz5AUdw8ivAIViEjCZTAmAiRyN3PH5fVRc2
	 ti0H8dE9bXCyqor2/J0wTsX+9NciQXi6JVwXN8I05IPRkVBbLX223tVzFHelwFCCWSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbEHSWRQ;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821ED606A6AD
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821ED606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbEHSWRQ
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-949589c1495so274785585a.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697297; x=1798302097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
        b=QbEHSWRQjIioKTWMOThgH7qIhCyEpBcrm5xWwNT9iO2QFEu/lZN5y/yYP/jnYxt4oD
         eWyW6Oej9I3guofwCwlBK3HFGIWWu4LxQnvtuq2fyECABDBZoRoUBn6TaDb2DZ9WoYPa
         hUAMKxN/GPnIKn0941tjZOc6MpUZ+pypNYEk1wrs+1kg/DFJkl9S403oz2Q+0KME8uPy
         fBut1dU7Wt1Q4CPE2C8CaxQ2A6VB8IW0mvSA90SVwweepksboWdqSVvU2LKB1LiL7ihY
         nGy9E0MkTxFr8T4Obw3719iyOL3JvtR3ZwB7xEv90MDbcA6Hl1o89jnYQ9OKoulI/C73
         A1xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697297; x=1798302097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
        b=IukNY4DPkmUpdRX85nO99cc+HAduvWYKlqw8Npcs58f4FPrzs5GxiWHDnq4VvvBvZl
         W1dffkwznzzkyXjiQ2ydZ3JaqYrSQjTNJV2wzorW23GIxVLqSuGR488m6B/nvXi9CjhV
         jNfquKY8GkvY4WPSYC4YVUVT6x7D7FzFTPWbbRWiCVyrCSoZBGuuB7X4lron8ywFu50P
         AEe2TsHSxdQsZM1Ww6oWDp/w/uZxh5dzA2nvXa8ByakIJqQ8l2VdBczjCgOFKYVqDheA
         U6LqN9L5MW1v2hGx6dGYi4nIfQHJj99kDK+5h8XpXOVRe2FO7yySJWGTJ+56kfvil+Q9
         FbRA==
X-Forwarded-Encrypted: i=1; AL+hErGmQRcX1PG/Oa0wgj9nB3fHdgHeRiFzZmj1SR2oMrMkF1zKhJIjW4ZpFL5Y9kSLG/TTzAMFKPan1Gd97/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvRhsC65YBFU9CA2+WGqkFCDk2JnUwkthag933Qat8PHrzE0yu
	pNZZT+4XNad5QNiKIT3jAYJTuYrRZxxTaYOmGhofnQV576bf7x6uXNJz
X-Gm-Gg: AZFdTZfFZ+oHTgPxjEuOmHBZ0P3oRh31L8Ru4fqbHWH8iIBWsHtSi+syC0xIXXeCbeC
	fR3OvxxEFswrIFp17GcZxjL/ohhcr0j2YVsjvk6bQ/8FJ3jPcTgtQRZl3aG+8fsk1JVrgWTLqGq
	MRhJX5L2YbMyVQUJL2ea+yrEAduicP9M8iAAdUfCRqRybvmz5jIGjIUYyCjL+WNPVzmbzjKnzUU
	cY8pbXxlSZh2Pbv8CThgBefC8ph9M/ReAqarZ2hVYg/X5Eggd+OVtyzy/656CscvdwGqTi5J4Dv
	YDSq+k0ZQBfxDcXgpRiwLd2O8RrQ0rjvyr9w1CCnmmAq3By3t4EnS6qYj1XEkTD5OaR1m2671UH
	jhYjRN2af5lPNYd8fmg9QzjF2nECjtdswSDsiiZjNewlIwN24LdDp/pD1UfO4EB1jP2CrkIuxT3
	rkfUYp6lqzFAeENbjNE1m/35s6AKxvB5oLaqBoH+yPAsWpSAJB/I51zId2CmruUV1JB9SD9l12c
	8dyl96CWtNQYFwdy2YlJvmyq1An71sXA63wqmdi3W3MhzdTpNzszuBBLwRs5lYvhlDflAX1lPJF
	2G8vyfuUBxcmOE6Iee8XaKokeNIJAcZl9Qk9CRkwUmGO0CroNqCaHhVyEaniMlmcpv5tXUaCbrh
	y
X-Received: by 2002:a05:620a:7001:b0:949:7dcb:c7af with SMTP id af79cd13be357-951dea60d44mr368850685a.64.1797697297306;
        Sat, 19 Dec 2026 08:21:37 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:36 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/3] hwmon: register inputs as IIO channels
Date: Sat, 19 Dec 2026 16:20:59 +0000
Message-ID: <20261219162102.25791-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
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

As Guenter asked in the HWMON_C_REGISTER_IIO RFC thread, this is a
simpler starting point.

There is no API for kernel drivers to read hwmon sensors, so e-paper
display drivers, which need the panel temperature from their PMIC, look
up a thermal zone by name.

Register the voltage, current, temperature and humidity inputs of a
hwmon device as processed IIO channels when its devicetree node has
#io-channel-cells, so that consumers can use io-channels without driver
changes. Only polled reads are supported: no events, buffers or other
attributes. Then add #io-channel-cells to the SY7636A binding, after
moving it to regulator, where the TPS65185 and FP9931 ones are.

An earlier version, using a driver flag instead of the property, was
tested on a PocketBook Verse (B288), where the e-ink driver reads the
SY7636A temperature through io-channels.

Patches 1 and 3 are for the regulator tree, patch 2 for hwmon. This is
based on regulator for-7.5.

Pablo Mazzini (3):
  dt-bindings: regulator: move silergy,sy7636a from mfd
  hwmon: register inputs as IIO channels
  dt-bindings: regulator: silergy,sy7636a: add #io-channel-cells

 .../{mfd => regulator}/silergy,sy7636a.yaml   |   6 +-
 Documentation/hwmon/hwmon-kernel-api.rst      |   7 +
 drivers/hwmon/Kconfig                         |   9 ++
 drivers/hwmon/hwmon.c                         | 138 ++++++++++++++++++
 4 files changed, 159 insertions(+), 1 deletion(-)
 rename Documentation/devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml (92%)


base-commit: e6581ea5f055e3bdbe2d8333c477f8c4f939e49f
-- 
2.53.1

