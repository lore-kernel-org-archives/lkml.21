Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173120;
	b=vKmTbEnEf07wWQmu0yhmxE5feNeVRvW1m0ROxn+BXj17pVI2vYBZw7QXBcB7CCmmw7rJ
	 aj0lxzzjz/NBirlpfcxud1aF82MMuu4yQD6LfYWmSiTJTR2V/7QJ543GrE1Tn9cToES0N
	 wq2NqFr+p7wvlurM3UWOTpN8MbG31CF8ln2TyAYPrX7CmHnI2FN1AuOrKEx6gByFRkgKr
	 6RVL02UheTXHmmu1YXrHByNlKu3Fkri/KjToA2RxHCetPG0zBKSdiOfW0+nTUpcyeq81Z
	 OAAB/BqZYZyxe+Ag/elxBvUXZoNu5/5jdpbqGtKv+GRq2g6tg0+plZu1nQOej8mcVTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=LxtBJOb8HIQZ3hMtHPOTByXJeoGs3BKEXaKurR5WfM4=;
	b=mqLNQDfYbWA4dDYQhVCbEMRTYQie0Myt+lCoqNITfxNtGqgRZOs749eJsNqyOLm4krrz
	 ChEbGuBvv1MbDJtzrdB5K/QxI5iyoWbJckRxJB5gj0B3OCbbjewApFjFBpE02V35cIcGA
	 wkVOmQcvz7k0rbSijn+S+AUigyHbEDKBv+xc11NMafCoJH0vYtK4GXck57TK16YYaZTm0
	 rTH9Hl6RqZ+cAfNeD4rjDOhlKlJxZE2CmwKCpSu3gtaTvDo8ipSztcRqPgNT3zwjl12OP
	 5YRedx1AA6f/1VTMaDAYimUGQOJ1F1oLfLiwbrg7GrEaX404c/cBNI2cCd91v38QWkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1V6vaGM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F2F606A31D;
	Sun, 13 Dec 2026 14:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1V6vaGM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED76D1F01562;
	Sun, 13 Dec 2026 14:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797173119;
	bh=LxtBJOb8HIQZ3hMtHPOTByXJeoGs3BKEXaKurR5WfM4=;
	h=From:To:Cc:Subject:Date;
	b=g1V6vaGM4GrDaw7yoOGCRykAYvERtXS3jzrltRDNPtarN+ZaqZ1aYWZo/6Mgtajz6
	 6g/8ONUVtill93ydGSnekMvC8e9A1E6X32PpSDAmSZewHBlpnkwldiRBS4y0kU0c2g
	 gi6Tpv4o/ImE9fbP+3rVVkHBmFVb5eShbv40BJ1tWHOQSdZ7iNEsUC8oOCZOWAwiQE
	 O/tX0lhmmRb4NVvCYhMPgI3EIxiul8LtXLchhrnHNxqucPRA+OT7BqSlr0q1rvGk11
	 +rHOhxoFLB+Q390+LifroY3HeNVGVTDPEgHOYb0vYjMZqjn5LeohoFYo+754iFEwV8
	 qoJCybfPLclVA==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: soc@lists.linux.dev
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] memory: drivers for v7.5
Date: Sun, 13 Dec 2026 15:45:11 +0100
Message-ID: <20261213144512.45253-2-krzk@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3859; i=krzk@kernel.org; h=from:subject; bh=LVi/OlqM03wrey7jgSOtQQTFuz+KUa0I7z1+/sHu5iU=; b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrHq94NqTKpFpCmGw0lL9wxh40YbWQpQKcW96n8 x2+QME3juOJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCax6veAAKCRDBN2bmhouD 11uiEACBduHb0At5LwiR+0YNBBAzEnHJt3ZdqGqsHMG1TAgJ+6xaqlkQFs/xvoMZixRM9syUMCI htI0SIvU2Ox+eLQTqRFWCpjO/hc947aXofkj6e5bFD4Vi4NTPyzv1exLiAdJhv9t/L9DNbiy2yR IaeuIaC3UUZCTHh9jfTeFHan13241y/sWtQN9Ld7taKLv3ulKZ0JuXiTkUYBOfSrAEZSGjn7Ezy 44rrlmqq84oEej7TTzEekwORdQsK/OieuJ4d3zVKw+cpDCvM7LYemmHdGt2EiTRydX+jx6rP/Q5 JAeCHoNKLbq4cKa22acEDRn/aSeBrD4bCPo7quG58F6JqLCN+iTKy2JvDHmwHXdH+zsnW49StTj xn1+Qb/KgQj6UMZPmXj8rFul1+yaVjXUQcFxs/4+fE+VbXdyg/ekxeO4849N/yzScl+Fmc3dmHG BMtsohuYoQ1D3ZVBSGxVKvXoEQncqQ1gLRSbUGiO2cTfAdtGGw8nsq5rwk9WMJ41vIl52BOUxP9 jkiOp/5hVQw/EdlkbzrYLoGxnlo3mzoNCZzblBgDGNYWxnDyH7mRTZTPNV/V498xiulpG5ID4aG pLgeqCGhp+fj9dOC1g8Y0vi8+OkHV6FH+87wt8t5hB5CCCsnVCJZzF/6qDmiw1WjtvlhE0fJ6JP 2pW/i8r+zEJ4XVQ==
X-Developer-Key: i=krzk@kernel.org; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Transfer-Encoding: 8bit

Hi Arnd and SoC folks,

All my commits were put on a branch based on v7.4-rc1 but Linus' tree got
conflicting changes related to devm_kzalloc_obj causing conflicts. Therefore I
back-merged v7.4-rc2 and solved the conflicts myself, so SoC tree merge should
be conflictless and easy.

The merge-commit with v7.4-rc2 is from today, so fresh, but all other commits
stayed for some time in linux-next.

Best regards,
Krzysztof


The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux-mem-ctrl.git tags/memory-controller-drv-7.5

for you to fetch changes up to e9f1c2dc354b19bfa2809e8348bdadc935eb89b5:

  Merge tag 'v7.4-rc2' into mem-ctrl-next (2026-12-13 15:33:41 +0100)

----------------------------------------------------------------
Memory controller drivers for v7.5

1. Several fixes for issues reported by LLM tools, many for old commits
   like the first addition of the driver.

2. Mediatek: Add support for MT6797 memory controller.
   Solve possible bus glitches on MT8188 memory controller by clamp and
   reset operation.

3. A few cleanups.

----------------------------------------------------------------
Friday Yang (2):
      dt-bindings: memory: mediatek: Add SMI reset and clamp for MT8188
      memory: mtk-smi: mt8188: Add SMI reset and clamp

Jiawen Liu (1):
      memory: stm32-omm: fail probe if runtime PM setup fails

Krzysztof Kozlowski (1):
      Merge tag 'v7.4-rc2' into mem-ctrl-next

Lee Jones (8):
      memory: atmel-ebi: Use non-devm allocations for of_update_property()
      memory: tegra210-emc: Stop timers on suspend and prevent training re-arm
      memory: stm32_omm: Depopulate child devices before disabling clocks
      memory: stm32_omm: Fix double FIELD_PREP() and clamp for REQ2ACK
      memory: stm32_omm: Avoid division by zero in req2ack calculation
      memory: stm32_omm: Shift and mask AMCR value in stm32_omm_set_amcr()
      memory: emif: Avoid __fls(0) and underflow in of_get_ddr_info()
      memory: emif: Clear invalid custom_configs in get_device_details()

Patrick Fischer (5):
      memory: tegra114-emc: Stop clearing EMC_AUTO_CAL_CONFIG
      memory: tegra114-emc: Use the full DRAM bus width for interconnect requests
      memory: tegra114-emc: Always restore the auto-calibration interval
      dt-bindings: memory: tegra: Add Tegra114 EMC channel registers
      memory: tegra114-emc: Program pad auto-calibration per channel

Roman Vivchar (3):
      dt-bindings: memory-controllers: mediatek,smi-larb: add mt6797
      dt-bindings: memory-controllers: mediatek,smi-common: add mt6797
      memory: mtk-smi: add mt6797 SMI common support

Triet Hoang (2):
      memory: atmel-ebi: Convert to DEFINE_SIMPLE_DEV_PM_OPS()
      memory: pl353: Convert to DEFINE_SIMPLE_DEV_PM_OPS()

Valentin Haudiquet (1):
      memory: mtk-smi: fail larb runtime resume until component bind

 .../memory-controllers/mediatek,smi-common.yaml    |   7 +-
 .../memory-controllers/mediatek,smi-larb.yaml      |  23 +++
 .../memory-controllers/nvidia,tegra124-emc.yaml    |  11 +-
 drivers/memory/atmel-ebi.c                         |  46 ++++--
 drivers/memory/emif.c                              |   6 +-
 drivers/memory/mtk-smi.c                           | 163 ++++++++++++++++++++-
 drivers/memory/pl353-smc.c                         |   8 +-
 drivers/memory/stm32_omm.c                         |  33 +++--
 drivers/memory/tegra/tegra114-emc.c                |  37 +++--
 drivers/memory/tegra/tegra210-emc-core.c           |  37 ++++-
 drivers/memory/tegra/tegra210-emc.h                |   2 +
 11 files changed, 321 insertions(+), 52 deletions(-)
