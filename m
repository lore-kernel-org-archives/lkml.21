Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414238;
	b=0x5iAPeOIrqli2DuBk0zjfTKIZN2XIaI6JKy+YxjOAawf2gdK2eadSrgUP5iYc2rPK4U
	 jxzv/9Mwq6pg2Ukk5lmYY/3nHeSe+F9Gc5qN4TmzX48GBv7EoDcoYMMGXx6mCWLrdDYic
	 4A+9o/Th6k2goU9bRqr1tkE8voUVHXQMwGmkcmZy5A3njR7ZDB8zLoTLHca+F7EcTZU/L
	 ufCEH7e8MOBvpOskWE1FxtQOq3wk4I9hjC2/XVghLMnJUiLTVXXKmjnsTNWA8GIQRDaYM
	 z35KinbdXUlHLxdDzeGxAzM43ob/8MOO0iNGYEN3VyNNdsp2Zo0l6oWI/E2fl6xTEkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=w83MKPg0A/CKPbOuOfdFAmMIx3UrF8xXhrhiyiSpak8=;
	b=MNuLBPImvf/jwWa/VfEOUdqAWWpvbF6DmAQl1OzjwuGkxC7nrtJHDX2Xyf609s7Wqt9z
	 i0WphDXjbcbFSJ/9siLXmW6yIVp2KtIbarrgetncsAdLicEyeQsrHRuyq9TCUE/+OCklx
	 ouorIlxvGcGOhXe5jO6mJd+rfi0i09SFRXSDmlavarT8FcgmuK17x+xu9I/6SViTecLoH
	 RVJh+H850tf2j4C7wk9jFm6ARQJW82HC8IUn/C8m7G2J7srwg9I8G1w0KAfDGMhLxWY5a
	 tylEzNTUYITEG0eju1FDJnjZXkRQMD2Mvl6Xeiy6KgXLo2XVwL0Z7Rv8FVi4ZRNE4lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vamshigajjela.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H86H0FaE;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F833606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F833606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vamshigajjela.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H86H0FaE
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8520e83f715so1914666a34.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414236; x=1798019036; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w83MKPg0A/CKPbOuOfdFAmMIx3UrF8xXhrhiyiSpak8=;
        b=H86H0FaETIaR1tILQxhL3ZUrrrjVIR0QK3tgNYi/XRX9jn4mbv0Ifz4a7hh+u4PQfb
         gvTIwQ+qapRIzm7dwlRH2pfgvfgWBkwRbxi2i8oIh3c/tF/+6VVq8KlxK0B20eIZFxrv
         +cyYSLof6PiOTHicgMDS7zeF0NMtK081wO98wgdhbDrwIvKMPDVnKRqJ/e8VKhUoLeeQ
         VSnGUuYLQOcI2Z3eCX/ICosdmxsAaZsqUxOsOZeDcVI/nPUitt8MapQAXoBpdKan/cBI
         wTysqjwzEOvsEYsaUBARVhw2WZJ0WfFFRxUCfbgtg5rMDllb7pktpQ1S3vFzddDkxWzD
         dqIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414236; x=1798019036;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w83MKPg0A/CKPbOuOfdFAmMIx3UrF8xXhrhiyiSpak8=;
        b=BRLvHcaX/nAKJsZmpaMuKPyvoIAIH72A/EstEz2NDNrOMJ5SInuL2m+YjAp1EyzLgH
         AmQZusmlsTJZQ706jEIQsLk7evvoE2H9/g0ZQUp/9wAqbT7L3+HibtKDyQl3QTedpq9X
         WDupxj9YY4Movll9sRASABKB5KNRtFQ/u+K2rXs9CYUrqdrMt6f/mBnQjPVLAgEiZPNZ
         wwTXAamBBegloJG/+ENEENnc2x0zCZJ2qT6ANBE+NuAjaIm6dQuZx3/Sf9ZlinuLXTdx
         DVAwL1piTHh/YCSDB68+LThElWzXzxWHSVa0nhct78ZjqvH0F5feOdK0lAr3eK3njQFA
         yxOQ==
X-Forwarded-Encrypted: i=1; AL+hErFAsT2rDMMhAEW6VysFHckZnp352TQTY1VVrGLJLoDNp27FxQzTK+F5fLLgQu1P5w5ZkxFXXveSJejRBCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/uxo+09PnWPcbkEsgH2bJN8BCTQ/PpgsyAwi3U8r2RWsb81+z
	NGEL7soUkMh9RtrynvFlYb8HE89lPPsT/zsTiodML1jVLV5OF4FOQJmV7bgbXzN5QJUmzTk/2lD
	TC3hd+PIksvAoJSxO1qXpScYMAxXK/wDCMA==
X-Received: from jagi13-n2.prod.google.com ([2002:a05:6639:4d:20b0:624:42b6:ddc4])
 (user=vamshigajjela job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1e8c:b0:71a:fb0f:810b with SMTP id 006d021491bc7-71ff0dcef59mr964801eaf.29.1797414236313;
 Wed, 16 Dec 2026 01:43:56 -0800 (PST)
Date: Wed, 16 Dec 2026 15:11:41 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216094143.440240-1-vamshigajjela@google.com>
Subject: [PATCH v3 0/2] spmi: Add SmartDV SPMI controller driver and bindings
From: Vamshi Gajjela <vamshigajjela@google.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Doug Anderson <dianders@chromium.org>, 
	"=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Peter Griffin <peter.griffin@linaro.org>, 
	"=?UTF-8?q?Andr=C3=A9=20Draszik?=" <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Jim Wylder <jwylder@google.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	google-soc@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Vamshi Gajjela <vamshigajjela@google.com>
Content-Type: text/plain; charset="UTF-8"

This series adds Device Tree bindings and a controller driver for the
SmartDV Technologies MIPI System Power Management Interface (SPMI) master
controller.

This IP is integrated in Google Tensor SoCs starting with the G5
generation (codename: laguna, canonically written as "lga",
"google,lga-spmi") to communicate with on-board Power Management ICs
(PMICs).

The controller supports MIPI SPMI v1.0 and v2.0 non-data bus commands
(RESET, SLEEP, SHUTDOWN, WAKEUP), register read/write, extended register
read/write, and extended register read/write long transfers up to 16 bytes.

Patch 1/2 documents the Device Tree bindings for the Google LGA SmartDV
SPMI controller ("google,lga-spmi").
Patch 2/2 adds the spmi-smartdv controller driver.

Changes in v3:
- Binding (google,lga-spmi.yaml & MAINTAINERS; dropped Krzysztof's
  Reviewed-by due to schema changes for re-review):
  - Relaxed "resets" from required to optional (Tensor G5 has two
    instances of this controller IP: one exposes a reset line to the AP,
    while the other has its reset managed internally by firmware; in v2
    only the AP-reset-exposed instance was considered when marking it
    required) (Doug Anderson).
  - Added optional "interrupts" (maxItems: 1) and "power-domains"
    (maxItems: 1) properties (Doug Anderson).
  - Updated example node to an actual Tensor G5 controller address
    (spmi@3a1b0000, reg = <0x3a1b0000 0x200>) and exercised interrupts,
    clocks, resets, and power-domains in the example (Doug Anderson).
  - Added google,lga-spmi.yaml under "GOOGLE TENSOR SoC SUPPORT" in
    MAINTAINERS while keeping "SMARTDV SPMI CONTROLLER DRIVER" for this
    third-party IP (Doug Anderson).
- Driver (spmi-smartdv.c & Kconfig):
  - Scoped Kconfig with "depends on ARCH_GOOGLE || COMPILE_TEST"
    (Doug Anderson).
  - Switched reset acquisition to
    devm_reset_control_get_optional_exclusive_deasserted() (Doug Anderson).
  - Replaced hardcoded prescaler in smartdv_spmi_config with max_scl_freq
    (2.4 MHz for google,lga-spmi, defaulting to the 26 MHz controller/MIPI
    SPMI limit) and compute prescaler dynamically from clk_get_rate()
    (Doug Anderson).
  - Lowered busy-poll timeout (REQ_COMMAND_TIMEOUT_MS) from 100 ms to
    10 ms (Doug Anderson).
  - Cleared stale command/error RW1C bits in IRQ_STATUS in probe() and
    after disabling MASTER_EN on transfer timeout (Doug Anderson).
  - Added defensive transfer length bounds checks (1..16 bytes), cleared
    RD_ERR_INDEX before reads, renamed __buf to buf, used
    guard(spinlock_irqsave)(), and aligned invalid-command log messages in
    read/write/cmd paths (Doug Anderson).
  - Logged sid, opc, saddr, bc, and irq_status on timeout and dropped
    trailing period (Doug Anderson).
  - Trimmed probe-only fields from struct smartdv_spmi and dropped unused
    platform_set_drvdata() (Doug Anderson).
  - Dropped "_MASK" suffix from single-bit BIT() register field macros
    (Doug Anderson).

Changes in v2:
- Dropped v1 patch 1/3 (vendor-prefixes.yaml) since no "smartdv,*"
  compatibles or properties remain in Device Tree.
- Dropped standalone and fallback "smartdv,spmi" compatible; use only the
  SoC-specific "google,lga-spmi" compatible and renamed the binding to
  google,lga-spmi.yaml (Conor Dooley).
- Dropped all seven "smartdv,*" DT properties and moved the per-SoC
  CONTROL register parameters into of_device_id match data
  (struct smartdv_spmi_config) in spmi-smartdv.c (Conor Dooley,
  Krzysztof Kozlowski).
- Dropped "clock-frequency" and free-form clock text; made "clocks" and
  "resets" required alongside "compatible" and "reg", and switched the
  driver to devm_clk_get_enabled() and
  devm_reset_control_get_exclusive_deasserted() (Conor Dooley,
  Krzysztof Kozlowski).
- Updated company name in descriptions/Kconfig to "SmartDV Technologies"
  (Krzysztof Kozlowski).
- Removed <linux/mod_devicetable.h> include and changed sentinel to "{ }"
  in smartdv_spmi_of_match[] (Uwe Kleine-Koenig).

Link: https://lore.kernel.org/lkml/20261115180147.1208082-1-vamshigajjela@google.com/

Vamshi Gajjela (2):
  dt-bindings: spmi: Add Google LGA SPMI controller
  spmi: Add SmartDV SPMI controller driver

 .../bindings/spmi/google,lga-spmi.yaml        |  68 +++
 MAINTAINERS                                   |   8 +
 drivers/spmi/Kconfig                          |  11 +
 drivers/spmi/Makefile                         |   1 +
 drivers/spmi/spmi-smartdv.c                   | 517 ++++++++++++++++++
 5 files changed, 605 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
 create mode 100644 drivers/spmi/spmi-smartdv.c

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog
