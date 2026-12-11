Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003749;
	b=UZNGJrFAdsFkVIqrzMoyLZ9taPSJXzQ98ZN7Mc2Byfdr5bX860+5dw/c0BjZl/IcSHeR
	 TFkSAYz8nlwgECMXrrwOhu/0H++OLuZiElnPDsmWz82tdazw9sYocypzdmmFz6A5UtVkl
	 TUoXfRnJCW2JzsBMSva/S5FraTVML6KvxaccY+4rW6O8Fdx9L+gWt+2TU+1Bd7SAdEjEm
	 WdGfSH7y8Ewa5pRryHwv8FvlcPQJM7RiMFWxXm9SdCyGnTWD+nabCzfbIEeBWjWrIcPry
	 k9GU+DP7UfmDtlL0b8n3C/uOJeRo/RJ0XS0Kyg/nP0BXcmbr2GgfA9wQy8Qnmdy3nBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003749;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=bHeIMxlXg5ZN7Ea4B17d5hHLmwQR0LRHHdNbXIxMYgU=;
	b=vLVRVoUkWbfbpOmPkxA+dVeYfFS4GZGxPx0x5n5gA9w1/K5BXssshJ2FvV9p5Op6NLFO
	 S+jOb7BukBWpfq53XduX/wtKoC/bH5WI/48M+h14FkRTR5sETn0CgnHI1q2ulF1heQKUn
	 RuQMnZ2557/YIHL8ySxMJx98hue9Y0RaznrFrRj0W9eu/HlK3dBUOtcI4/46zRRPWzmpR
	 YKLZ36niN7+QNXvsFxQCdmyGX4WN2fUroXDPp1wR5+kZht+F7IyJ+Ah49SRSyvKl/uLt6
	 6/H5r0SeSQI7DRt3788rINmwx6+KVTaxgua3x5QNAv0TFe1WbkgjoH35/+W9jSC807A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Iqi0lVDV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCA4606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Iqi0lVDV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 268DE1F01562;
	Fri, 11 Dec 2026 15:42:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797003749;
	bh=bHeIMxlXg5ZN7Ea4B17d5hHLmwQR0LRHHdNbXIxMYgU=;
	h=Date:From:To:Cc:Subject;
	b=Iqi0lVDVLe2OqFHoGYMftAlFHBWwaf3zwK5SN4U9R9YYCWuRLhv0b84PCCa6KTkeB
	 L5qBF5C18PQObn5lKbuDKnF0ETHlY+k8lCBXgBD2K7HTfoJr4lVo/oZJ3VkCUsnYr8
	 lLwy/Zf/dAtDwLbl1FXqntqBRnTO92Rfrxq5R+io=
Date: Fri, 11 Dec 2026 16:42:27 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Arnd Bergmann <arnd@arndb.de>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] Char/Misc driver fixes for 7.4-rc7
Message-ID: <axwZ49m9Mssa_jpr@kroah.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 141b164bbe186423e295b139e40e8e2d11cf1341:

  Merge tag 'char-misc-7.4-rc4' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc (2026-11-16 08:02:58 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc.git tags/char-misc-7.4-rc7

for you to fetch changes up to 75220eba33990c7acf3c66c8035384adedf64bc5:

  Documentation: embargoed-hardware-issues: remove Konrad from the document (2026-12-07 21:28:47 +0900)

----------------------------------------------------------------
Char/Misc driver fixes for 7.4-rc7

Here are a a number of different small driver fixes to resolve reported
problems for 7.4-rc7.  Nothing major, just a good set of fixes
including:
  - rust binder driver fixes for a bunch of issues recently reported
  - fastrpc bugfixes
  - nvmem driver bugfixes
  - slimbus driver fix
  - documentation update for embargoed hardware issues people

All of these have been in linux-next for over a week with no reported
issues.

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

----------------------------------------------------------------
Alice Ryhl (8):
      rust_binder: report EINVAL for unknown handles
      rust_binder: treat ESRCH as BR_DEAD_REPLY instead of BR_FAILED_REPLY
      rust_binder: validate handle in get_node_info_from_ref()
      rust_binder: read u64 pointer in BC_FREE_BUFFER
      rust_binder: clamp write_read buffer sizes to usize::MAX
      rust_binder: reject transaction sizes exceeding usize::MAX
      rust_binder: align scatter-gather buffers to u64
      rust_binder: use u64 for node and handle reference counts

Anandu Krishnan E (3):
      misc: fastrpc: remove dead context drain in fastrpc_user_free()
      misc: fastrpc: drop the DSP-response reference on channel removal
      misc: fastrpc: fix context leak and hang on signal-interrupted invoke

Changyul Lee (1):
      slimbus: messaging: hold lock until transaction is completed

Greg Kroah-Hartman (2):
      Merge tag 'svc_fix_for_v7.4' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/dinguyen/linux into char-misc-linus
      Documentation: embargoed-hardware-issues: remove Konrad from the document

Guangshuo Li (1):
      slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown

James Hilliard (6):
      nvmem: layouts: onie-tlv: check both field header and value bounds
      nvmem: core: validate DT cell bits before allocating the name
      nvmem: retain the provider node until device release
      nvmem: drain keepout and cell post-processing accesses
      nvmem: exclude disconnected providers from callback admission
      nvmem: release write protection when the provider disconnects

Jianping Li (1):
      misc: fastrpc: avoid duplicate DMA mappings in fastrpc_create_maps()

Krzysztof Kozlowski (1):
      firmware: stratix10-svc: Use proper atomic to fix possible double free

Nguyen Le Duy (1):
      rust_binder: make work items of a deleted node a no-op

Sanman Pradhan (2):
      nvmem: core: reject reads and writes beyond the device size
      nvmem: sprd: fix out-of-bounds read in sprd_efuse_read()

Stefan Ghetu (1):
      nvmem: imx-ocotp-scu: assign nvmem_cell_info::raw_len

Vinayak Katoch (3):
      misc: fastrpc: fix NULL rpdev dereference when session alloc fails
      misc: fastrpc: fix init ordering race in rpmsg probe
      misc: fastrpc: make put_work scheduling lock-free

Zhengping Zhang (1):
      nvmem: airoha-smc-efuses: Fix the SMC function ID for eFuse read

 .../process/embargoed-hardware-issues.rst          |   2 +-
 .../pt_BR/process/embargoed-hardware-issues.rst    |   4 +-
 .../sp_SP/process/embargoed-hardware-issues.rst    |   2 +-
 .../zh_CN/process/embargoed-hardware-issues.rst    |   2 +-
 .../zh_TW/process/embargoed-hardware-issues.rst    |   2 +-
 drivers/android/binder/error.rs                    |   6 +-
 drivers/android/binder/node.rs                     |  50 ++-
 drivers/android/binder/process.rs                  |  15 +-
 drivers/android/binder/rust_binder_main.rs         |   5 +
 drivers/android/binder/thread.rs                   |  26 +-
 drivers/firmware/stratix10-svc.c                   |   3 +-
 drivers/misc/fastrpc.c                             | 349 +++++++++++++++------
 drivers/nvmem/airoha-smc-efuses.c                  |   4 +-
 drivers/nvmem/core.c                               | 237 ++++++++------
 drivers/nvmem/imx-ocotp-scu.c                      |   7 +
 drivers/nvmem/layouts/onie-tlv.c                   |   9 +-
 drivers/nvmem/sprd-efuse.c                         |  17 +-
 drivers/slimbus/messaging.c                        |  10 +-
 drivers/slimbus/qcom-ngd-ctrl.c                    |  12 +
 19 files changed, 522 insertions(+), 240 deletions(-)
