Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370213;
	b=BUmhbFpG8++CJ1jnq8EuR1uY5A8gCAtEzbUvbd405tb2I+UvgSrAQYKNoLHJyR79gMep
	 rP/qgfY6VFdNwJTnMpxGMfN9LNIbmTjQFBDDowvgT1q+7l/1w5uPIv/0lXyPsat/fR066
	 Zg6bioA6OHi9oF99i2LSKeOfo97RCjMsVBPSGw9jgQoImsvA0dikW72I83Fuq1apteFYr
	 q3bJw/bRWalgHBki+XcQRK7/5fUebqk/n8xCiGq+gTggfsjWt7LxrOS1OF0iFw3+cKGKY
	 gde521p6V8XSUK5iNDuuxifkhggMw6hp+s60CPfTKlamEdmPl477p+gssN8kFmY1pkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2LyOnJtTRyZrW1XA+WsGzz98ClmnRlzQRPMbLLkNDmM=;
	b=yeHZK2lC149Udl5ROZzh2DAR6EKq5I3j+wd8/1iEVaPkTcphoDmA+DkN7js4MzXmMPuz
	 dnCJj4ov0Xf+zmlKeBcCburVg1Rm8NSB6iDaoHzfH/WyciJ5ElQYIUdhbBkuSh7OmmhgH
	 JN9KQLmG2f7ODSRRII0lHwWpk/s93KMI4LciActB2afFz6iBRXaccrgdaQKFupUIf1Jol
	 bn/BEl2F4Mf40ib7gkxZZXaBVmy700nb1oYxPn1jw7QW0SBGUXB1K/7R8J0FNF9LKxEE0
	 yBQFEJEeTW9dGlLlC1Pr9o7FA0XxZODnzh5qEicOh4khn8Osl+HDCiltWZfpIxLkjbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWnj2UGb;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD582606A682
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD582606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWnj2UGb
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so5714985e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370211; x=1796975011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2LyOnJtTRyZrW1XA+WsGzz98ClmnRlzQRPMbLLkNDmM=;
        b=ZWnj2UGbTNNv+ygvWSZiUX6LDWfUA/T5PTnIogL55Kt1e1+2yAJWC//nQAUiYKh/6W
         rbgtjgKotiBDlqd+ckW10ORLmT3UVc+tUxLEps2FpuSAoZFOAiNUXoCnlU0VQZRJMQbU
         IUiOrxQTte1xtH0vQLg16FNsa5jio1Ye9pK3GYBUWxmFgZmenQhPtYnrZj1kWpw+4S94
         p3ZLKIkYkthfgzhvZkpoC57DK2/WGxhSDQ3NX6DLWaqF92DT0dG65xZSQVfmlzpiY2GN
         uTkuQXpepTSuuezTnU7Ag/eZEAz5r05TRPVaIzdGyWQGb5mEgpaISJtvJ00Mo+TI7eua
         vEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370211; x=1796975011;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2LyOnJtTRyZrW1XA+WsGzz98ClmnRlzQRPMbLLkNDmM=;
        b=DY6t5w19E+WH8NaIXavtDxpn0uDQhYeBWCaZ10MwaQS3UJKzvCFAYsUO2dZ4dp5KsA
         izjkL8HIF1CYlss+oZyZ6Ug6opqLT0yBFqWCOZoaqHTptjC5C3jmPd7nbHk1d6eFkXzm
         r2dYC6/me5y0cwrtq1T+ufqy/LSHODPsjlgvOTPC15xa5Uy4o3jgoIYtrH6KuMZt+rmf
         pI2q8sIYMZ2n6+rpdfFYj/7LOb6o0FWfcit89urrs4NJ0h0d/2EmW2zS2afz5zeCI2HH
         OZTDzlCkx/v5uSPdD7hpXEnVmcIlMyQLs2300Z654PTjV6TLYSnPhwAqZGO/Dz5nPWD6
         /YAg==
X-Forwarded-Encrypted: i=1; AL+hErH0OnOMbnvDT5TlB/XdbwbC2Cjr6HUwEUqx65lxFCQ9Qs3shOs/ZlWatn/c9cT0YFQkkvJMQdEf+MHrYn0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SqUDwa6t5QL/pQOaZufa8eIQkfk6EPDBoTF54CoLka1/91Tkj
	9+jbKZflBUPuYHNRKRxojeVEiXHqt/zsbsOYXFB6i7SnIyT/rdBSdbz+
X-Gm-Gg: AZFdTZctzHgkH6DuCEGuoMiJP26AnG0XvdG2nd7XeKlAn2SM565A7benhvqYTyRq2Gi
	Fp2KRq9b3ges8bSEfXI4GDteXVGjVK5/CtBh18qL0Gay47hQRxyQXlCQbsgwhrFGrOqoReskLrs
	eGMpz3Q61JoJjalo6jiKyP9zH6CdnBmY951tURZBSSXf12cWglrM76ADR6Fu6KqmuZwZlbGrVu5
	2hvJ09aNKWXhkKsB5zkvzKsaeC+kIiliDKipRhPScrglbfH28FTBCEmXCgugpDAdaAovlMTiWnq
	nwG9FnuHbohHjfmENYYOzaNHaNZgLXr+F/3fKZOwihPyHbRiwjmZ07MJUAv3+p4eCUdr5tlX/tg
	W65NHCKcEFvtrtMRTm1daJ5jemG0APSiYnQkopiunAljugMPNiHm1M5iEoWZrADCdwuKZv5ZnWj
	H+E6BkT82HZe1PStRjmsVjdx9Y1i6D5GTCFqzPseEQOEPV6mxnoLmlIqli78SAbMliTg5rAvG1U
	FOi8n9Cy6BEyn7Qx6TGqntFhzcoIRw8RaNyCbx++RBuS05gHN7j3kdjniPQNxJhCXHd2Z8LVYvn
	GOER+MX2Y5WLbAwE1Pj6hNpKWENkKlRVuCHfMXWHJQDIEohVIFmF6j/BjPIPwbz516oJNnHS03W
	kNKELa3UsGuzSbAG0Nx0ZKS7j2ztqu8VO6X1gc39qrU6a
X-Received: by 2002:a05:600c:8b33:b0:49f:e8bf:8f9b with SMTP id 5b1f17b1804b1-4bbeb6ec9c5mr17768435e9.4.1796370211022;
        Thu, 03 Dec 2026 23:43:31 -0800 (PST)
Received: from thinkpad16.ts.appmire.be ([94.110.48.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm129692405e9.1.2026.12.03.23.43.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:43:30 -0800 (PST)
From: Jeroen Trappers <jeroen.trappers@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	sven@kernel.org,
	j@jannau.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	neal@gompa.dev,
	towinchenmi@gmail.com,
	konradybcio@kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeroen Trappers <jeroen.trappers@gmail.com>
Subject: [PATCH v2 0/3] Apple T7000 (A8) die temperature sensors and thermal zones
Date: Fri,  4 Dec 2026 08:43:25 +0100
Message-ID: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Apple A8 has no thermal zones in Linux today. Unlike Apple Silicon
Macs, it has no SMC doing thermal management in firmware; on iOS the
kernel reads the die sensors itself. With nothing reading them, the
only protection is the hardware failsafe (SoCHOT) at 120 C.

This series adds a binding and a driver for the A8's five die
temperature sensors, in two blocks: two sensors in the power manager
(PMGR) and three in the CPU complex (TCC). It also adds thermal zones
in t7000.dtsi on three of the sensors. The zones throttle the CPUs
from 70 C, with 90 C hot and 100 C critical.

The register interface is the one iOS drives (AppleT700XTempSensor):
 - only 32-bit accesses;
 - a freeze / read / restart of each sensor's accumulator;
 - no writes to calibration, alarm or SoCHOT registers;
 - the per-sensor offsets from the tempsensor0..4 nodes of the iPhone 6
   device tree.
The driver is adapted from Berkay Kösebay's out-of-tree A9 (S8003)
driver for the same block.

Changes in v2 (all from the Sashiko review of v1):
 - Binding: each block is its own node, with its own compatible
   (apple,t7000-pmgr-thermal and apple,t7000-tcc-thermal) and the
   sensor index within the block as the cell. This replaces one node
   with two reg pages, where the TCC page was optional.
 - Driver: an accumulation interval is never cut shorter than 100 ms,
   so fast polling cannot starve the accumulator. In v1, a read that
   found no sample still restarted the interval.
 - Driver: a sensor without a valid sample for 5 s reads -EIO, and one
   disabled since probe reads -ENODEV without being restarted. v1 kept
   returning the last sample forever.
 - Driver: a sensor is only started once a zone using it is
   registered. Sensors no zone uses are not written at all; v1 started
   and then stopped them.
 - DTS: both CPUs are in the cooling maps.
 - DTS: the commit message explains why TCC sensors 0 and 1 get no zone
   yet.

Testing on v2, on an iPhone 6 (N61): the driver is byte-identical on a
7.3-rc1 based kernel, the iPhone 6 port this work comes from. That
kernel's n61 device tree has the same two sensor nodes and zones, plus
a GPU cooling map for a GPU driver that is not upstream. The v7.4-rc5
tree itself was not booted.
 - Both nodes bind after a cold boot. The zones read 31.5 / 29.0 /
   29.8 C idle (CPU complex / SOC0 / SOC1).
 - 2000 back-to-back reads of the CPU zone return no errors.
 - The unused TCC sensors 0 and 1 keep the CTL0 value the boot chain
   left. The three used sensors accumulate while bound, stop on unbind,
   and start again on rebind.
 - Two busy cores take the CPU complex sensor from 33 to 62 C in 5 s.
   It is back at 34 C seconds after the load stops.
The 70 C throttling step was tested on v1, with the same zones and
trips: the CPUs stepped to 1128 MHz and held 67-74 C. It was not
repeated on v2.

On v7.4-rc5, all of these are clean:
 - a W=1 arm64 build;
 - checkpatch --strict;
 - dt_binding_check;
 - CHECK_DTBS for every t7000 board.

v1: https://lore.kernel.org/r/20261203155600.3911447-1-jeroen.trappers@gmail.com

Tool use (Documentation/process/generated-content.rst): the series was
written with an LLM coding assistant over a longer working session. The
assistant drafted:
 - the driver, adapting the A9 driver to the A8 offsets and the iOS
   register sequence;
 - the binding;
 - the device tree nodes;
 - the changelogs.
Under my direction, it also ran the on-device tests and the build and
schema checks, and made the v2 changes. A separate LLM review pass, with
the review prompts Sashiko uses, found an issue that was fixed before
posting. I have reviewed the series and can answer for it.

Jeroen Trappers (3):
  dt-bindings: thermal: Add Apple T7000 die temperature sensors
  thermal/drivers/apple: Add T7000 (A8) on-die temperature sensor driver
  arm64: dts: apple: t7000: Add die temperature sensors and thermal
    zones

 .../bindings/thermal/apple,t7000-thermal.yaml |  57 ++++
 MAINTAINERS                                   |   8 +
 arch/arm64/boot/dts/apple/t7000.dtsi          | 130 ++++++++
 drivers/thermal/Kconfig                       |  13 +
 drivers/thermal/Makefile                      |   1 +
 drivers/thermal/apple_t7000_thermal.c         | 295 ++++++++++++++++++
 6 files changed, 504 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
 create mode 100644 drivers/thermal/apple_t7000_thermal.c


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
--
2.47.3

