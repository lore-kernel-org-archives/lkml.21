Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477641;
	b=w/VadqpS/rTJ+FcEId1n7vh7dCYiES/39yCcWuB+FbfloyfBfQE3ZeTseiPN9W5b2eLD
	 SV0eX4venus4Lpc2e8v+KvsZUqtgMbmQCrOfYmlDbEmUeMYloei7EKyOBdVLrRKVGHwt8
	 TlBCVOs98OEOvW5hlBb7FLhHdAX+jzoyOPKp9d3ug3S41bovO8OTSeRbJwTQf546U0r5W
	 6Fs7uBNayfGaOxB+e03/TG9oobv4hd0uvHjolSvcO1vQ6g0aYmjuN40Xzeo3AfRHozT6/
	 QoVeA75Aw6vCvevky6FXzznIhZZiW609B15WUncDawHBqy8te6Y703Ge+8HSXFWg02Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477641;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:From:Subject:
	 Date:Message-Id:X-Original-From:Content-Type:To:Cc:Mime-Version:
	 Received:X-Lms-Return-Path;
	bh=6FzrdDHYiZwb+jJnZv1w2MVicIu1vtdALYI4KfQp1Go=;
	b=H3/pVM2sJybuW4/w4Sw6oRCs+5Uw7m7lvS3dkFZMIfVwhYJb9nF2qX66q0AErKEGZjnq
	 dEPcPccXvgDfxoDID434vQkBdvCS89EYfl/l0S1juXiJ2zjqwFVHyiKz08G8WxLpg/FOM
	 +TQJhwJXQqWuAC7bKOl2qxaEL44amoNTrQgJm2O+1IR9IWo6+dy3Q/kWn63GltJhQB2og
	 7ot6MQuAO0xjHU/E7iAWPhh1RkE5DxHoZYGVq0/nhpRUBBXGcxFpEK8bGTf78gFPIe3F1
	 klmiP/eJpEhm6IFUI9bc0cPsBopXHfbpz4DudiB4ViaRa3Ub5NngcZh4nCGmo7+BlwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bedmex.com;
	spf=none smtp.mailfrom=bedmex.com;
	dkim=pass header.d=bedmex-com.20200927.dkim.feishu.cn header.i=@bedmex-com.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=GJCL9xCv;
	arc=none smtp.remote-ip=209.127.231.56
Received: from va-2-56.ptr.blmpb.com (va-2-56.ptr.blmpb.com [209.127.231.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D34606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D34606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bedmex.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bedmex.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bedmex-com.20200927.dkim.feishu.cn header.i=@bedmex-com.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=GJCL9xCv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=bedmex-com.20200927.dkim.feishu.cn; t=1797477634;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=6FzrdDHYiZwb+jJnZv1w2MVicIu1vtdALYI4KfQp1Go=;
 b=GJCL9xCvW0ZS4L8fePdD253k1s6H/rE1VjioGcLI5aewa3x4oZxPCESIm9Huo9VYVM1J/L
 3s/0hrAT9eUuZg2BcmObWvmQ52i+Evrx2O1Wplpkir5ctk04jK8qs2R6X0YOr6ShZLZbQK
 p4swbyLj8prPwyu9XxMCwtdg61HsSvBaNSpSbv0dJa0T2/ttQsWcNaBpeR6+92TQSHWaAF
 V0bPMEy/TW/CA0R9yJRzSO0JUmg7br2I8pMIW9Fm5OQi2j6UNypqnexFk9IH2mloZ8dTZq
 qDMtl8cEdj6hYnHPa98pzOmGPYZnz6i56PAbcTQjXon88nuoeeR75R1PEbiIyg==
Content-Transfer-Encoding: 7bit
From: "Yanli Yang" <yanli.yang@bedmex.com>
Subject: [PATCH wireless-next v6 0/3] wifi: aic: Add AIC8800D80 and D80N SDIO FullMAC driver
Date: Thu, 17 Dec 2026 11:19:35 +0800
Message-Id: <cover.1797474519.git.yanli.yang@bedmex.com>
X-Original-From: Yanli Yang <yanli.yang@bedmex.com>
Content-Type: text/plain; charset=UTF-8
To: <linux-wireless@vger.kernel.org>
Cc: <johannes@sipsolutions.net>, <robh@kernel.org>, <krzk+dt@kernel.org>, 
	<conor+dt@kernel.org>, <devicetree@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, <zhirunliu@aicsemi.com>, 
	<dijiaxu@aicsemi.com>, <chunqiuliu@aicsemi.com>, <zilinwang@aicsemi.com>, 
	<cindywang@aicsemi.com>, <liheng.wei@bedmex.com>, 
	<yanli.yang@bedmex.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Received: from [127.0.1.1] ([36.141.79.164]) by smtp.feishu.cn with ESMTPS; Thu, 17 Dec 2026 11:20:31 +0800
X-Lms-Return-Path: <lba+26b235500+c5cdc4+vger.kernel.org+yanli.yang@bedmex.com>

This series adds an SDIO FullMAC Wi-Fi driver for AIC8800D80 U02 and
AIC8800D80N devices. The initial interface is station mode, using
cfg80211/nl80211 on 2.4 GHz and, when reported by the firmware, 5 GHz.
Firmware loading, SDIO transport and network-interface lifetime are
managed by the same aic8800_fdrv module.

Changes since v5:

  - remove the unsupported non-station, beamformer host, radar,
    preallocation and RF testmode implementations from this baseline;
  - remove the downstream power-control, 5 GHz, receive-path and
    allocation feature switches; keep necessary power handling in the
    normal SDIO path and determine 5 GHz support from the firmware;
  - remove the functional #ifdef branches from the C implementation and
    use DEFINE_SIMPLE_DEV_PM_OPS()/pm_sleep_ptr() for system sleep;
  - remove the old commented-out statements, /// comments and @brief
    file-header tags, and correct stale command-buffer ownership notes;
  - reduce the driver directory from 63 files / 34,051 lines to 48 files
    / 20,294 lines;
  - remove the optional out-of-band wake interrupt and device-wakeup
    GPIO properties and examples from the binding;
  - cover the binding in MAINTAINERS and fold the former integration
    patch into the FullMAC driver patch; and
  - rebase onto cf8d283d5db69d013f68d308a08494e48075f6a6 and update the
    build validation for the resulting source.

The series now has three patches:

  1. vendor prefix and SDIO binding;
  2. firmware protocol, SDIO transport and chip support; and
  3. cfg80211/TX/RX implementation, Kconfig/Makefiles and MAINTAINERS.

Scope and remaining review points:

  - Only the SDIO station path is exposed. Shared firmware protocol
    identifiers and layout fields remain where required by the ABI.
  - Out-of-band wake lines are not consumed or documented in this
    revision. The driver uses the SDIO interrupt path.
  - Devices are matched through SDIO IDs. This revision does not add a
    board DTS or an OF match table, so the review question about an
    in-tree user of the compatible remains open. The binding has been
    reduced to the function node and its shared compatible.
  - The hidden AIC8800_SDIO_SUPPORT transport symbol, some @ref markers
    in protocol-header comments, and two local constant-false nonblock
    branches are still present. This revision does not claim that all
    cleanup review points have been closed.
  - Firmware binaries and chip user-configuration files are not included
    in this kernel series. They are requested below aic/aic8800d80/ and
    aic/aic8800d80n/ in the firmware search path.

Build validation on the current source (2026-12-15):

  - GCC 16.2.1, i386, allmodconfig, W=1: all 19 AIC C files and the
    combined driver object built without warnings or errors. A separate
    minimal dependency configuration also completed vmlinux/modules,
    modpost and the ELF32 aic8800_fdrv.ko link.
  - GCC 16.2.1, x86_64, allmodconfig, W=1: the AIC directory object build
    completed without warnings or errors. This configuration was not
    used for a complete kernel or final module link.
  - Clang/LLD 22.1.8, x86_64, LLVM=1, W=1: a minimal dependency
    configuration with firmware loading and PM/SUSPEND enabled completed
    vmlinux/modules, modpost and the ELF64 aic8800_fdrv.ko link. There
    were no AIC warnings or errors.

The i386 dependency build reported unused-but-set-variable warnings in
arch/x86/mm/pgtable.c and net/ipv4/igmp.c; the Clang dependency build
reported the latter warning. These diagnostics are outside this driver.

Packaging validation (2026-12-17):

  - The binding passed dt_binding_check, schema validation, example DTB
    validation and the strict DTS example style check.

Functional testing has been performed using the current driver source.
The v5 hardware/performance results are not presented as validation of
v6. Sparse, smatch and coccicheck were not rerun for this revision.

Previous version:
https://lore.kernel.org/r/179481380235.4.7388336477392853157@bedmex.com

Tool assistance: OpenAI Codex assisted with code cleanup, review, build
validation, commit descriptions, the cover letter and patch preparation.

Zhirun Liu (3):
  dt-bindings: net: wireless: Add AIC8800D80 SDIO Wi-Fi
  wifi: aic: Add firmware protocol and SDIO chip support
  wifi: aic: Add the AIC8800D80 and D80N FullMAC driver

 .../net/wireless/aicsemi,aic8800d80-fmac.yaml |   50 +
 .../devicetree/bindings/vendor-prefixes.yaml  |    2 +
 MAINTAINERS                                   |   11 +
 drivers/net/wireless/Kconfig                  |    1 +
 drivers/net/wireless/Makefile                 |    1 +
 drivers/net/wireless/aic/Kconfig              |   16 +
 drivers/net/wireless/aic/Makefile             |    3 +
 drivers/net/wireless/aic/aic8800_fdrv/Kconfig |   28 +
 .../net/wireless/aic/aic8800_fdrv/Makefile    |   30 +
 .../net/wireless/aic/aic8800_fdrv/aic_bus.h   |   83 +
 .../aic/aic8800_fdrv/aicwf_chip_8800d80.c     |   71 +
 .../aic/aic8800_fdrv/aicwf_chip_8800d80n.c    |   71 +
 .../aic/aic8800_fdrv/aicwf_chip_ops.c         |  151 +
 .../aic/aic8800_fdrv/aicwf_chip_ops.h         |  104 +
 .../wireless/aic/aic8800_fdrv/aicwf_cmds.c    |  623 ++++
 .../wireless/aic/aic8800_fdrv/aicwf_cmds.h    |  123 +
 .../aic/aic8800_fdrv/aicwf_compat_8800d80.c   |  242 ++
 .../aic/aic8800_fdrv/aicwf_compat_8800d80.h   |   17 +
 .../aic/aic8800_fdrv/aicwf_compat_8800d80n.c  |  400 +++
 .../aic/aic8800_fdrv/aicwf_compat_8800d80n.h  |   17 +
 .../wireless/aic/aic8800_fdrv/aicwf_config.h  |   22 +
 .../wireless/aic/aic8800_fdrv/aicwf_defs.h    |  391 +++
 .../wireless/aic/aic8800_fdrv/aicwf_main.c    | 2471 ++++++++++++++
 .../wireless/aic/aic8800_fdrv/aicwf_main.h    |   18 +
 .../aic/aic8800_fdrv/aicwf_mod_params.c       |  552 ++++
 .../aic/aic8800_fdrv/aicwf_mod_params.h       |   47 +
 .../wireless/aic/aic8800_fdrv/aicwf_msg_rx.c  |  926 ++++++
 .../wireless/aic/aic8800_fdrv/aicwf_msg_rx.h  |   12 +
 .../wireless/aic/aic8800_fdrv/aicwf_msg_tx.c  | 1411 ++++++++
 .../wireless/aic/aic8800_fdrv/aicwf_msg_tx.h  |  106 +
 .../aic/aic8800_fdrv/aicwf_platform.c         | 1483 +++++++++
 .../aic/aic8800_fdrv/aicwf_platform.h         |   85 +
 .../net/wireless/aic/aic8800_fdrv/aicwf_rx.c  | 1533 +++++++++
 .../net/wireless/aic/aic8800_fdrv/aicwf_rx.h  |  357 ++
 .../wireless/aic/aic8800_fdrv/aicwf_sdio.c    | 1873 +++++++++++
 .../wireless/aic/aic8800_fdrv/aicwf_sdio.h    |  189 ++
 .../wireless/aic/aic8800_fdrv/aicwf_strs.c    |  257 ++
 .../wireless/aic/aic8800_fdrv/aicwf_strs.h    |   27 +
 .../net/wireless/aic/aic8800_fdrv/aicwf_tx.c  |  864 +++++
 .../net/wireless/aic/aic8800_fdrv/aicwf_tx.h  |  115 +
 .../net/wireless/aic/aic8800_fdrv/aicwf_txq.c |  797 +++++
 .../net/wireless/aic/aic8800_fdrv/aicwf_txq.h |  251 ++
 .../wireless/aic/aic8800_fdrv/aicwf_txrxif.c  |  446 +++
 .../wireless/aic/aic8800_fdrv/aicwf_txrxif.h  |  131 +
 .../wireless/aic/aic8800_fdrv/aicwf_utils.c   |   26 +
 .../wireless/aic/aic8800_fdrv/aicwf_utils.h   |   29 +
 .../net/wireless/aic/aic8800_fdrv/hal_desc.h  |  108 +
 .../wireless/aic/aic8800_fdrv/ipc_shared.h    |  346 ++
 .../net/wireless/aic/aic8800_fdrv/lmac_mac.h  |  435 +++
 .../net/wireless/aic/aic8800_fdrv/lmac_msg.h  | 2858 +++++++++++++++++
 .../wireless/aic/aic8800_fdrv/lmac_types.h    |   14 +
 .../net/wireless/aic/aic8800_fdrv/sdio_host.c |   96 +
 .../net/wireless/aic/aic8800_fdrv/sdio_host.h |   39 +
 53 files changed, 20359 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/aicsemi,aic8800d80-fmac.yaml
 create mode 100644 drivers/net/wireless/aic/Kconfig
 create mode 100644 drivers/net/wireless/aic/Makefile
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/Kconfig
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/Makefile
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aic_bus.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_chip_8800d80.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_chip_8800d80n.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_chip_ops.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_chip_ops.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_cmds.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_cmds.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_compat_8800d80.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_compat_8800d80.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_compat_8800d80n.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_compat_8800d80n.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_config.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_defs.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_main.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_main.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_mod_params.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_mod_params.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_msg_rx.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_msg_rx.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_msg_tx.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_msg_tx.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_platform.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_platform.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_rx.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_rx.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_sdio.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_sdio.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_strs.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_strs.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_tx.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_tx.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_txq.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_txq.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_txrxif.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_txrxif.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_utils.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/aicwf_utils.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/hal_desc.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/ipc_shared.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/lmac_mac.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/lmac_msg.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/lmac_types.h
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/sdio_host.c
 create mode 100644 drivers/net/wireless/aic/aic8800_fdrv/sdio_host.h


base-commit: cf8d283d5db69d013f68d308a08494e48075f6a6
