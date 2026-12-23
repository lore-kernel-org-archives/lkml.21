Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047123;
	b=G89mhzVDqSPhpSqhJruI/0tTbwGvm0bbq+V8KolsBal6Tjz+fXnAFNJ1dfWsaFyKdQsx
	 mGqtvrr/iMKlkghpBp3Hlw3qbOMIZHIzHhrrzXFWQup/dUK+2MVkbhP1vavN2UDXcYX95
	 pazFkARH3tXned9rq9kncMPKRhP0Pz0Xa0vLgfHAW7squsOGJ3k/mu/J2cg0015+W/Xqn
	 F0Nq2xjqDlJ+GvAFrcdlDS/hnZYGSkpwi4iZF/rwuPIc73onpd22V6ugDKDWte3111khA
	 1h88Liv7ePrShkCy05hgVfpXDPw/t7WMJeIo0ulHu1yW6b5U4W+B/e22rZN0EiLvJPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y2lgfO9oHcZ8vt9w+kpzIw9cDQBzaJbpBwo3yxHZfl8=;
	b=wqJPnqWKtpbUwZ/miQ911UKx+IvcDyFee8WNyEOHJR2MyI/mGo2OoCXAkVavMja5IzcD
	 B2SU8PDVf/MPi9WX2ud8a/EnlzCN0mDO7BGuGpgyxwxiYPp+H4POxgF7DhbQ2gukZn87g
	 Q75hYOgFzkvhQqhZrZZeQs9hRWGzye3s2lNBtLlMA5RKQTQMb8D0OLuZb9ZFhIeeW4vqY
	 OOESfD5bVYk/xySnefV+vqAdI4Lm9WldiOuh/0MH/Ecy4SjeUosorIvlGlOw75Pwt2T1y
	 R5pao3QAVwjzD5rFLFCCOGXcaIq9ipoz4FAWGpore/OUa728Ba8CSSg9UVTF2Odil5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLgr63AA;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D741B606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D741B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLgr63AA
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso3667699c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798047122; x=1798651922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y2lgfO9oHcZ8vt9w+kpzIw9cDQBzaJbpBwo3yxHZfl8=;
        b=jLgr63AA30980Vi6bdpHpUZZlkv26MJc9MPGMLdnGr+Z3rM5dNF63Adwpzxzhetij8
         uGL19r365T4/qf5qVpdXnwowZBalcnZuD3bvTVzZSl4/TR1DB5yl1Ipt46pJXE1A70CQ
         DEl5RMQ6/Fv/rC2/h3Kl4gHQjDxzZ2Ds0Gqs37qorxaG/gn0GNz1x0D0qRu92EPw6Nho
         1sLKQ+kkYdWZf1SEFMqqRBFQWkL30v3ohAXlNsOtUTqFOUCLyX1VJ+z563NsnMU9HdWw
         BkHpXCir81UDPsFVBHsFU6YI6wGLXur8sgPnU6V8r7Pi0P0NC9U5xzH8AkdIBU0eIvhE
         VSBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047122; x=1798651922;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y2lgfO9oHcZ8vt9w+kpzIw9cDQBzaJbpBwo3yxHZfl8=;
        b=Vrm9pEBkljzbcHxBq+FtRkH8l86RLyWKFE/jGyO3TxMC23L+xa3kECBiOy9kto/XhJ
         vWCrKqy5jRMFBRjBLojQASZYP88gopXBhv+7DpL0LqE58MCe3UB3yJIY1iiSRGaOy3Qs
         7JgM8/akXvR0jD5/95c0i0kPHC1O8Db58GPZQZJm0nJqrVJ3OTNJ/aOLQYcTSMgljcQ3
         /4ZJX4muh2uTpRE8fyBUsXTGeRrfA17jv+mHjB2Rb42/zoc24iNAOYijymmWp3gb2CY3
         bMyi2PXm+HnZEQWa4pBvTqiOlRfJECW8Kcyj5p3xCqo3dzFB2FdkKlKArbrG+oh+GdUS
         e6iw==
X-Forwarded-Encrypted: i=1; AL+hErEbFTF7gaLnG+C9ddK40spgK39td1+s7KU9mgADGTjjK/Q2Wd34yBVKoqhsx0Cjc4Z0HTG6vy6P3M89td8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwNF4aCFW5a3nJTbgO+EQ33Xuj5mJo7a8oNuNj5E96ZJKm6K6D
	CLxHXPhes+Usxkg+T+YOaN+HGBTLQ/d5RQdNK2FcBWYhEaQ++awbKzkR
X-Gm-Gg: AZFdTZfW1wXcS4TNMWFfLeuTo++t5Etp846drmmhc2yEZaFhRgUdcUGNys3WHtWXRx+
	8nEeZfIuyd5PvuP1mVkVKUgC0MmmLQZZoLWZRuZut/nYdsWvPFmKOeufWQGTz6O7Jv+sHCuYk52
	DCZn7h/ytuRo0QvzYOCD+VEnS+b5FwQQlE3lwpIej5vhqD+WS2zhPE5WbCDu+Ov0HnH6ipODA88
	E96HBnDu1f+8DVE1cJ5KjeW1Df0URqGiIuyhIt1m+tUI2rMKcwDCWMfC0AvQ2KoOhdh2lziHF1y
	Ik7DCJXhfXF3Iaopgi+nTKtqn+z+cy3HCl/cPBEqvF5okBantZODRdEDL3D3eJ7+PvpKRPG2IHH
	2y6nyjzMPR1/l4NlOmwV9Q5Dd+frxcRiyuS5M0ot58l8Vwm5m87sdddc085FzpVQHirAjITrGNJ
	zW1qxuaL6glSAIL16+YQihnKuZFuGbYVnjIZYSDLB/4qYWozQrzhvkt8vDawbc1PzEzlI1xJlpu
	ZBHzWLN6eAsUWWcW6av8dmfMQAeM8Ykm3taFHRYeH7TKiYtczpaT1jDzIsiN6Yct7GQpzfISQdh
	LMV1oxKgVRGA6oAT3/SQNAKt39YbqNuZYqSGOud/zk2kB6Z87qgso5vSDCu0O/VYb+0tSsbmAn0
	Cqhkx9agq3tkwp85MY0du009Rf0xDgsO2tf7YgJ1L
X-Received: by 2002:a05:701a:6958:20b0:1c3:b66d:e147 with SMTP id a92af1059eb24-1c9b7db1eb8mr5814457c88.23.1798047121876;
        Wed, 23 Dec 2026 09:32:01 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:c46:a473:cdc:7e2b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm47621922c88.8.2026.12.23.09.31.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:32:01 -0800 (PST)
From: Franco Biasin <franconbiasin@gmail.com>
X-Google-Original-From: Franco Biasin <franconbiasin+kernel@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Franco Biasin <franconbiasin+kernel@gmail.com>
Subject: [PATCH 0/2] media: i2c: Add OmniVision OV12A10 sensor driver
Date: Wed, 23 Dec 2026 14:31:37 -0300
Message-ID: <20261223173139.3673586-1-franconbiasin+kernel@gmail.com>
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

Hi! this is my first contribution attempt. I'm trying to add support
for the rear camera of a Mi A2 Lite running postmarketOS. The bulk of
the work was done by Claude Opus 5.5. I read all the code and ran as
many checks as I could.

These patches add a devicetree binding and a V4L2 driver for the
OmniVision OV12A10, a 12 megapixel 1/2.8" image sensor with a 4-lane
MIPI CSI-2 interface. It is the rear camera of the Xiaomi Mi A2 Lite
(daisy, MSM8953).

The driver supports 4096x3072 and 2x2 binned 2048x1536, both at 30 fps
in SBGGR10, with exposure, analogue gain and vertical blanking controls.

Testing: on a Mi A2 Lite with qcom-camss and libcamera's simple
pipeline handler, on a v7.1-based kernel. The sensor probes on cold
boot, both modes stream at 30 fps, 20 consecutive capture sessions power
the sensor up and down with balanced regulator use counts, and switching
between it and the front ov5675 (which shares AVDD) works. On media/next
the series is build-tested only (W=1, clang), and the binding passes
dt_binding_check.

The board devicetree for the Mi A2 Lite is not part of this series: it
needs the MSM8953 CAMSS node, which is not upstream yet. I will send it
to linux-arm-msm once that lands.

Claude (Anthropic) was used to review the driver against media/next,
port it to the current pad op signatures, remove duplicated register
writes, make the supply power-up order explicit, check the frame timing
against OmniVision's reference driver in Xiaomi's open-source Redmi 6
kernel, run the tests above on the phone, and draft the changelogs. I
have reviewed all of these changes.

Franco Biasin (2):
  dt-bindings: media: i2c: Add OmniVision OV12A10
  media: i2c: Add OmniVision OV12A10 image sensor driver

 .../bindings/media/i2c/ovti,ov12a10.yaml      | 109 ++++
 MAINTAINERS                                   |   8 +
 drivers/media/i2c/Kconfig                     |  10 +
 drivers/media/i2c/Makefile                    |   1 +
 drivers/media/i2c/ov12a10.c                   | 612 ++++++++++++++++++
 5 files changed, 740 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
 create mode 100644 drivers/media/i2c/ov12a10.c


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

