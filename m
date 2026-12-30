Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798661929;
	b=Hw5/G0BXUynK1bJjwFOZS/fqrAteO0K2vBVyVuVFJMU9F8P4vKVobaQLZgDFk2kFQy+v
	 +W1uO8pCuYdTnI1/XOJviGYjI2HQQqwst3lOn3ykFBPt360fZlfzn1kwEBNmSojiVFZ/0
	 rKPATI9qCGjU8nx24ejJDkbVie9xk0JPIJnfMs11C1tmRlRosLlCe4y8KZQx/HlQkW3Fb
	 N5hIlreuc5NNi02WwEeN+kEZUnrPJ9NWrpwkzayAZnAvtLuJJQHDqMODJ733OtAJnktVy
	 aG/Bl5GJN7muB4S1NLUu5wAFe7aEKwnMNeLtSBTbOMJo1aAoAD+oVWSqKMXvId1V+vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=hGimBQC3szVCz1qWfdMrSbmELREjwWlvTvBy1HWTu1g=;
	b=b0oZ5Fdcluns4WzYsiaQZaLHrciBrebjkQiADt+mxusvZ6zL0APJGM+BIuzRosaJXcv6
	 e82gImxgzDQiXKFn2NlPC37lyOSeJEFaNMInpgxKhBURo8wqEILI4E2aB19hSekRTh74B
	 CNi65EhM/CPSItVgA5Oqvy2nKIa+8gfvCJBbEzoarbNhxLaib+F6lVHxxEniA6ypKXm0o
	 uDwmDd3aU+497Kk8bAq/VEOt+iU+L8w7KcA5UiLXkpOaVj0pVzY/5Qfa5YifnsgU291O/
	 gKDpLHJaxY7t3yRp7tbLp1doURH3Y4xo1BbVcAYuUX7cumb5KxP/omazLBRyXsQWNBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bu9Aq+Wh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A48606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A48606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bu9Aq+Wh
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866530caba5so5217016a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:18:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798661928; cv=none;
        d=google.com; s=arc-20260327;
        b=dpEouuxqhZzWaDwlFbirgpIX9EqRinumJ8rEXhUem65REAGWzd977lPidZj++UPEXb
         vdpMYBbUmdElp+gE2OmUqvZvuFx/noJ9x9fswim4PLEHouj+v5o0yGCWvYj6zM83htMu
         kwnlKjtBMUbG638pZ3W3ULHVpkLP7LZOU2QyeRTSXnHM4rEyvLMcJFqs7n/ZfOFTzF05
         sU9EpXhTlKfqKrZJbQlPG8Jac4zFBKl1ydQsLo3YNhRlI9NSjacSGEAi7RzN5GKzB37l
         qaKS+eVKz2AuVu7Uq5R5q6JPv8Lwcwx7kQk/VoUY6Lf5W4zrq/zhhPeeEsWpfgmxFO39
         62LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=hGimBQC3szVCz1qWfdMrSbmELREjwWlvTvBy1HWTu1g=;
        fh=GALLMrPjtDjmg6R1CCEeAi+g1Cx85+B9rF2Sp4qlhqM=;
        b=GdPoX1GrGw+Q9kTsCldPw0PPlVXdqk2NyQ+0BBXhlT4pxeIyX1TlqTd8VJZMakX6jl
         N5Vp3XzHGDlsJSh4llymsYlRtGMZsQ4di1NNC+utYa3MsI9Yyb8jopOiT4mYFxiSWCGr
         tY6gwOj8cPn3uQ2t3YnIrrwV4XvCpNEV1HwQwIofgOGIHwUPX7jWKB5G3xaITBKI9f5z
         unDa+vMQdr3b5GgxkC2d7FID21IQYY4EJhy9faEGJC5LaCKqBTXkyLAxipWbyB2PlyBJ
         vLPaad0Xo1A/oOiEmB2T640ceLTmuqU/cFbTvl9KMUp3fN568FRmPcZ1In3JXmfTdCQY
         Ya6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661928; x=1799266728; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGimBQC3szVCz1qWfdMrSbmELREjwWlvTvBy1HWTu1g=;
        b=bu9Aq+WhSxFXR4D04x/Lyermpdz5ArdLWSeV9jS5F7RgYnf0xRx6pEbQvU0rEKIil0
         k6e4AtN++tL2htlThx4TTpCy6T9xN6hJp6PfaWfEaXNur70qH7X2T9z0MAahbFcE33mH
         IGlp3Sc8SreOSImjnGbuCpq2kyo6tRefq7g/4JaYXliAw9MtZvRBvson9lqPwp6hOrk9
         NwKdynkWF8m+YyBJJ6ehBtCDBpYi/XYtTWSNjDx+IqwbLRGBa9oa75htqad9DE1Eyi8I
         8V2M59cdgqQZh2d4KCHPSVmPWoxl+Dew56AeaUKG3VdLwFZrsYi+669Bf6Q63HI5CbQs
         oOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661928; x=1799266728;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hGimBQC3szVCz1qWfdMrSbmELREjwWlvTvBy1HWTu1g=;
        b=EdMo4zLsex7aTH8BkZIPb/JS7E3cfqjyKmJaRma9RgZTcwXHLqpg7mDCm+M5ysY2Sz
         mL2gqGzI7IRKRFljHOYLsr+vaB1mwpejNpu3gqAbvZxMGHp3EclmqsdNlEAy+ALpR8IQ
         KioksBpf9mSu3syqjqE+nYng5Xtdw0R1IeQHtusYsNratcAfIv1MUHlsFFxXhHax6t31
         45cl1WTPMS+OpKuD2CIezdlOys1+yW0RynRfCKIsvcRQPMISuskWODAP2Von1UDDRHb6
         SsKCg658bDctvgKbNmXH7A9EOcRjMVYcw/Tora3xwH137vOh6bV/oxu8f3eXGlIpOUKE
         ssaQ==
X-Gm-Message-State: AB4q+uGYLsKpnaQLiuQptH1ASO4o+UhS09eAHtusZHHBAdVnDRELXBfn
	wnPmn1Tx88a3wTy1w9FYoar490zTXjfqqCxfhRnDVisCQ0G82yloiR4q4DyKBTJjmwgCFJ34J+i
	/CYf/6rA2YtWJxUOl3SlhyalkytzydV8=
X-Gm-Gg: AZFdTZdA0zOqZdVC2b9PUU5HH1QQNSfQtIgk9Kv7HPKIRntz1NznV0oQIpj/CxDbiS4
	aPsurmlQQ6UKJNR/wIG91RvBGNWxxveSnf+hB6oNS5SRXnuKfJbQ2L5sJYs1/oNIWwWRXeKsWMS
	E1HMRWpJA+bThVAkFsFJqJEEugy4KEdQNw58SXWMBfvdUQ7pGKDKvWE1UR8IfDVhdoHIXwf9uJ1
	3i/ENO9mTajgEOHKpFGP3YgzBJpKjkSpzoxfLAvEr6LhPcnc5gBGlTbs3xiCYyDVJRW2WUz8meS
	fe+pTeC6lpPqhNy3MnH/f5iWYRs6ZY3BEahqVQBRRB46k3Qj70M9fADy2kYBTmqoci4QlC77gfK
	8lMS5NhF9wj2b2VU7q2ZdkiCv8jRNPYS3uhr3b20C5x4j2MzYHiH+2EjPAl++f/7mNPasPgOm4s
	TIoGiYc+Qg3qyAeYlcIg==
X-Received: by 2002:a05:6820:907:b0:740:3e63:3629 with SMTP id
 006d021491bc7-7403e633ce3mr18874013eaf.5.1798661928426; Wed, 30 Dec 2026
 12:18:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Wed, 30 Dec 2026 15:18:37 -0500
X-Gm-Features: Aa3M54r4cwMwpC8hf2IQDQPk4ylQLRFf_cmQjUJY6U42UM49ce3lygCTt4nPnh0
Message-ID: <CABb+yY1t0BJa9OHo767XM3gegKfR9y6dj4jtcrZmHwt5_Lk64w@mail.gmail.com>
Subject: [GIT PULL] Mailbox changes for v7.5
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	linux-arm-kernel <linux-arm-kernel@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jassibrar/mailbox.git
tags/mailbox-v7.5

for you to fetch changes up to 378d1cd62e071d086eec9aa9a0a480d432861fcd:

  mailbox: marvell-mhu: add Marvell MHU driver (2026-12-20 13:02:54 -0500)

----------------------------------------------------------------
mailbox: updates for v7.5

- core: add and document direct synchronous transmit API, allow
   #mbox-cells = <0> without custom xlate, match mailboxes by fwnode,
   serialize mbox_free_channel() against double shutdown, only reset
   txdone_method to POLL when supported, and downgrade missing mboxes
   property log to debug
- amd: add PL Mailbox soft IP controller driver and DT bindings
- apple: add DockChannel FIFO controller driver and DT bindings
- arm-mhu: initialize channel registers before controller registration in
   doorbell, and fail mhuv3 frame init if devres cleanup registration fails
- bcm: fix potential use-after-free during removal in bcm-flexrm and bcm-pdc
- google: add Laguna MailBox Array (goog-mba) driver and DT bindings
- marvell: add MHU driver and DT bindings for OcteonTx/OcteonTx2
- mtk-cmdq: wait for GCE to execute chained jump before completing tasks and
   apply mminfra_offset to error resume address
- pcc: complete transfer with -EIO on platform error and release probe
   resources on failure
- qcom: remove IPCC IRQ domain via devm to avoid ISR use-after-free, skip
   of_node_put() on phandle parse failure in IPCC, select REGMAP_MMIO for
   APCS IPC, and add MSM8952 APCS and Camano IPCC bindings
- riscv: convert SBI MPXY to direct synchronous transmit and validate shmem
   bounds in message send helpers
- sun6i-msgbox: switch to devm for clock and controller registration and
   synchronize IRQ during channel shutdown
- ti-msgmgr: return -EIO on queue error in ti_msgmgr_send_data() and use
   unsigned IDs in ti_msgmgr_of_xlate()
- zynqmp-ipi: fix CPU hotplug state and SGI error-path cleanup, drop
   redundant percpu IRQ disable, and put parent DT node after reading buffer
   resources
- misc: convert open-coded subsys_initcall()/module_exit() to
   subsys_platform_driver() across drivers

----------------------------------------------------------------
Aditya Choudhury (1):
      dt-bindings: mailbox: qcom-ipcc: document the Camano
Inter-Processor Communication Controller

Alexandre Rapaille (1):
      mailbox: Don't log an error for a missing mboxes entry

Anup Vishwakarma (1):
      mailbox: Serialize mbox_free_channel() to prevent double shutdown

Ben Levinsky (2):
      dt-bindings: mailbox: Add AMD PL Mailbox IP
      mailbox: Add AMD PL Mailbox soft IP controller

Breno Leitao (1):
      mailbox: pcc: Complete the transfer when the platform flags an error

Douglas Anderson (5):
      mailbox: Only reset txdone_method to POLL if controller supports polling
      mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
      mailbox: Find a matching mailbox by fwnode rather than device
      dt-bindings: mailbox: Add Google Laguna MailBox Array
      mailbox: goog-mba: Introduce the goog-mba mailbox driver

George Cherian (2):
      dt-bindings: mailbox: add Marvell MHU
      mailbox: marvell-mhu: add Marvell MHU driver

Guangshuo Li (2):
      mailbox: bcm-flexrm: Fix potential use-after-free during removal
      mailbox: bcm-pdc: Fix potential use-after-free during removal

Jason-jh Lin (1):
      mailbox: mtk-cmdq: Add mminfra_offset to the error resume address

Jassi Brar (3):
      mailbox: add direct synchronous transmit API
      mailbox: document direct synchronous transmit
      mailbox: convert RISC-V SBI MPXY to direct transmit

Jiawen Liu (1):
      mailbox: arm_mhuv3: fail frame init if cleanup cannot be registered

Lee Jones (8):
      mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
      mailbox: ti-msgmgr: Use unsigned IDs in ti_msgmgr_of_xlate()
      mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
      mailbox: qcom-ipcc: Remove IRQ domain via devm to avoid ISR use-after-free
      mailbox: sun6i-msgbox: Use devm for clock and controller registration
      mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
      mailbox: arm_mhu_db: Initialise channel registers before
controller registration
      mailbox: ti-msgmgr: Return -EIO on queue error in ti_msgmgr_send_data()

Michael Reeves (2):
      dt-bindings: mailbox: apple: Add DockChannel mailbox
      mailbox: apple: Add DockChannel FIFO controller

Muzaffer Kadir (1):
      dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible

Olivia Wen (1):
      mailbox: mtk-cmdq: Wait for GCE to take the chained jump

Peng Fan (1):
      mailbox: Convert to subsys_platform_driver()

Pengpeng Hou (1):
      mailbox: qcom-apcs-ipc: select REGMAP_MMIO

Prasanna Kumar T S M (3):
      mailbox: zynqmp-ipi: Fix CPU hotplug state cleanup
      mailbox: zynqmp-ipi: Fix SGI cleanup on request_percpu_irq() failure
      mailbox: zynqmp-ipi: Remove redundant percpu IRQ disable

Sudeep Holla (1):
      mailbox: pcc: Release probe resources on failure

Zhu Jun (1):
      mailbox: zynqmp: Put the parent node after reading buffer resources

 .../bindings/mailbox/amd,pl-mailbox-2.1.yaml       |   71 ++
 .../bindings/mailbox/apple,t8112-dockchannel.yaml  |   88 ++
 .../bindings/mailbox/google,lga-mailbox-array.yaml |  271 +++++
 .../devicetree/bindings/mailbox/marvell,mhu.yaml   |   61 +
 .../bindings/mailbox/qcom,apcs-kpss-global.yaml    |    5 +
 .../devicetree/bindings/mailbox/qcom-ipcc.yaml     |    1 +
 Documentation/driver-api/mailbox.rst               |  346 +++++-
 MAINTAINERS                                        |   19 +
 drivers/clk/clk-rpmi.c                             |    3 -
 drivers/irqchip/irq-riscv-rpmi-sysmsi.c            |    3 -
 drivers/mailbox/Kconfig                            |   45 +
 drivers/mailbox/Makefile                           |    8 +
 drivers/mailbox/amd-pl-mailbox.c                   |  378 +++++++
 drivers/mailbox/apple-dockchannel.c                |  367 ++++++
 drivers/mailbox/arm_mhu_db.c                       |   19 +-
 drivers/mailbox/arm_mhuv3.c                        |    7 +-
 drivers/mailbox/bcm-flexrm-mailbox.c               |    4 +-
 drivers/mailbox/bcm-pdc-mailbox.c                  |    3 +-
 drivers/mailbox/goog-mba-trace.h                   |  115 ++
 drivers/mailbox/goog-mba.c                         | 1193 ++++++++++++++++++++
 drivers/mailbox/mailbox-xgene-slimpro.c            |   13 +-
 drivers/mailbox/mailbox.c                          |  191 +++-
 drivers/mailbox/marvell_mhu.c                      |  233 ++++
 drivers/mailbox/mtk-cmdq-mailbox.c                 |   63 +-
 drivers/mailbox/pcc.c                              |   45 +-
 drivers/mailbox/qcom-ipcc.c                        |   33 +-
 drivers/mailbox/riscv-sbi-mpxy-mbox.c              |   39 +-
 drivers/mailbox/sun6i-msgbox.c                     |   73 +-
 drivers/mailbox/ti-msgmgr.c                        |    8 +-
 drivers/mailbox/zynqmp-ipi-mailbox.c               |   49 +-
 drivers/pmdomain/riscv/riscv-rpmi-device-power.c   |    3 -
 include/linux/mailbox/apple-dockchannel.h          |   31 +
 include/linux/mailbox/goog-mba-message.h           |  104 ++
 include/linux/mailbox/riscv-rpmi-message.h         |   17 +-
 include/linux/mailbox_client.h                     |    9 +-
 include/linux/mailbox_controller.h                 |   42 +
 36 files changed, 3759 insertions(+), 201 deletions(-)
 create mode 100644
Documentation/devicetree/bindings/mailbox/amd,pl-mailbox-2.1.yaml
 create mode 100644
Documentation/devicetree/bindings/mailbox/apple,t8112-dockchannel.yaml
 create mode 100644
Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 create mode 100644 Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
 create mode 100644 drivers/mailbox/amd-pl-mailbox.c
 create mode 100644 drivers/mailbox/apple-dockchannel.c
 create mode 100644 drivers/mailbox/goog-mba-trace.h
 create mode 100644 drivers/mailbox/goog-mba.c
 create mode 100644 drivers/mailbox/marvell_mhu.c
 create mode 100644 include/linux/mailbox/apple-dockchannel.h
 create mode 100644 include/linux/mailbox/goog-mba-message.h
