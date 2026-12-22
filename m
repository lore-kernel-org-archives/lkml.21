Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923583;
	b=xUbLaBEwWcbMapRW09W0F0+vE+K+tCo/1ch15GPTS0wSuWlHV9zCT17Wa1JgFqp3v58T
	 KXwfGWnkm5tjjs4lngOJPUyKvwsUHqoURgrSe66Rf7mE//6u5dIblc5/T0ivRlD9vtP2D
	 flFTWvpOjYiU59U5RKNX6BKmjp1d4Nqe1EaYZbwt7FIkMqwPr+zq52fJZQDsFmjM2N7zy
	 Q0ZU49Oh+U0EEakktlbtwLlpA5tWzVs026R3gNvFDJT8K0Ra9kYIejQoCqkOm7g5vU/Bf
	 y+f6+nG3xDFvXoN6D6Sxy/oSY3qEI/5zkV/FDtxs3xo6Q5Xk8bsATwQTMV9DOUn/zIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923583;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GqYmxPSYwIgAJMXl9kCXYEow8FIgH93SQBlgHpCIVzg=;
	b=PP0c1OXSbJmD28cPrNWXHGYbnjD1Tl4mwz/GZcOc9hfEfKWxSJ94JaySlGu5zYzQVQuG
	 /7IkHlFOTHGH4DeAh+vF07GdiT2ZVgTdfs4CWGciPPDq2CWzuv9oSxDwMnfiGT2g3QuHl
	 bTwkcuvNal2AlDlc8PLvVWzZiMOChWAHxPKf2MGOiNrr/FzArU1v2Sneup4ohNyWdYXHU
	 e4I7/lvJV8DeH2gZq4YhK15ZEU1F1NuF3UEasAJSpsPV9W4R2DDXBCixsb0AvQvz6fneL
	 ODMAIjNNELRp1QHxgyojCJzyzYqTGUGpcC24SevAByeib2nNGzvRdWuiir3RRmU7shg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.49
Received: from out28-49.mail.aliyun.com (out28-49.mail.aliyun.com [115.124.28.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2741F606A333;
	Tue, 22 Dec 2026 07:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2741F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436504|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.166169-0.00121489-0.832616;FP=16569187477912038579|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kTVD45e_1797923571;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kTVD45e_1797923571 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 15:12:57 +0800
From: Kyle Switch <kyle.switch@motor-comm.com>
To: andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	mmyangfl@gmail.com,
	horms@kernel.org,
	linux@armlinux.org.uk,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	david.laight.linux@gmail.com,
	ming.xu@motor-comm.com,
	xiaolin.xu@motor-comm.com,
	jianmin.wang@motor-comm.com,
	wei.zhang@gl-inet.com,
	sijia.huang@gl-inet.com,
	robh@kernel.org,
	willemb@google.com,
	mail@tioan.org
Subject: [PATCH v20 net-next 0/5] net: dsa: motorcomm: add support yt922x driver
Date: Tue, 22 Dec 2026 15:12:46 +0800
Message-Id: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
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

This patchset mainly adds support for the yt922x series to the dsa driver.
Currently, only the yt9224 in the yt922x series is supported, and the
corresponding tag handling for yt922x is added.

At the same time, it optimizes the max ports boundary check in the
existing code, and initializes the dsa switch based on the chipid.

changes in v20:
Patch1:
1. Remove the yt92xx_series_lookup() interface and add series_mode
   defined in yt921x_info to locate the yt92xx_series information.
2. Adjust the macro layout by moving YT921X_AGEING_TIME_UNIT to
   the FDB definition location.
3. Add a max_ports range check.
patch2:
1. Remove unuse max_ports check.
patch3:
1. merge YT922X to motorcomm,yt921x.yaml.
patch5:
1. Modify the MTU configuration process: because it is a global
   configuration, only configure the CPU port, and it is not a
   multiple of 1024-configure it to the smallest integer multiple
   rounded up. For values less than 2048, configure to 2048.
   For values greater than 9K, return unsupported.
2. Change yt921x_needs_extmode_check() to an inline function.
3. Add autonegotiation completion check when getting PCS link
   status.
4. Add exception handling logic instead of returning directly
   when yt922x_sds_phyaddr_get() fails.

changes in v19:
1. Move mdio-reset to before the chipid detect operation in patch1.
2. Add mdiobus_free operation if max_portscheck fails in patch2.
3. Add yt921x_mbus_int_cleanup if mbus init fails or the driver exits in
patch6.
4. Add teardown interface in patch6.
5. Add MTU configuration interface in patch6.

changes in v18:
This series adds yt9224 driver support and includes several fixes and
cleanups for the yt92xx driver.

Patch 1 updates the commit message, improves the chip lookup series
failure logging to print the failure reason instead of a potentially
stale chip id, aligns the data types of ageing_time_max/ageing_time_min
with dsa_switch, and removes the YT92XX_MODE_YT922X definition (to be
re-added when the yt922x driver is introduced).

Patch 2 updates the commit message and adds max_port check logic.

Patch 3 updates the commit message.

Patch 4 adds the yt9224 driver dts.

Patch 5 improves the format comments for the YT9224 tag.

Patch 6 improves the commit message, adds BX100 handling, and adds
some code comments.

changes in v17:
1) Rebase.

changes in v16:
1) Add missing break in switch case to prevent fall-through in
   yt922x_port_config()

changes in v15:
1) Revert the use of GENMASK_U16() to replace GENMASK(), so as to
   facilitate adaptation to scenarios with more ports in the future.
2) Group functions with the same functionality together in mdio_bus.c.
3) Remove meaningless code comments.
4) Renaming parameters in yt922x_pcs_get_state().
5) Add neg_mode and advertising handle.

changes in v14:
1) Replace the goto-based skip_extmode_check path with an early
   conditional in yt921x_chip_detect().

changes in v13:
1) Fix a compilation error in patch1 only.
   The change is limited to the yt92xx_register_switch function:
   - Replace yt921x_priv with dsa_to_yt921x_priv
   - Replace to_device with yt921x_priv_to_device

changes in v12:
1) Rebase the code.
2) Delete origin patch4 and patch5 about MIB init and remove operation.
3) Optimize error message logging.
4) Add documents about yt922x tag.

changes in v11:
1) Initialize ctrl variable inside yt922x_port_up().
2) Update maitainer for new file.

changes in v10:
1) Rebase the code.

changes in v9:
patch 1: 1) Add a dev_err() when chipid mismatch.
patch 3: 1) Using GENMASK_U* to replace GENMASK

changes in v8:
patch 1: 1) Add a lock operation to acquire the chip ID during the probe()
         stage.
         2) Remove meaningless changes.
patch 3: Modify the changelog description.
patch 6: 1) Remove sds_init() in this patch.
         2) Code refactoring, including yt922x_sds_phyaddr_get() and
            yt921x_needs_extmode_check()
         3) In yt921x_intif_ext_write() and yt921x_intif_ext_read(),
            add a boundary check for phyaddr. The reason is that the
            phyaddr of the top ext register is 9, so max_ports should
            be used for the check to include it.
         4) In the yt922x driver, added initialization of yt921x_port
            for exporting priv.

changes in v7:
patch 1: Fix the series_lookup() redundancy issue.
         Fix the dsa->priv initialization and the code style issue.
patch 6: Move psc definition to yt921x_port
         Fix psc_get_state() and an_restart().
         Use the existing yt921x driver interface for the duplicated
         logic for chip_reset().
         Move the yt922x_cpu_port_set() to chip_setup_dsa() to align
         with yt921x function.

Kyle Switch (5):
  net: dsa: motorcomm: initialize dsa_switch based on chipid
  net: dsa: motorcomm: use max_ports in series for port bounds checking
  dt-bindings: net: dsa: motorcomm: merge yt9224 into yt921x schema
  net: dsa: tag_yt922x: add support for Motorcomm YT922x tags
  net: dsa: motorcomm: Add support for Motorcomm YT922x

 .../bindings/net/dsa/motorcomm,yt921x.yaml    | 116 ++-
 MAINTAINERS                                   |   4 +-
 drivers/net/dsa/motorcomm/Kconfig             |   7 +-
 drivers/net/dsa/motorcomm/Makefile            |   1 +
 drivers/net/dsa/motorcomm/chip.c              | 670 +++++++++++++++++-
 drivers/net/dsa/motorcomm/chip.h              | 131 +++-
 drivers/net/dsa/motorcomm/mdio_bus.c          |  41 +-
 drivers/net/dsa/motorcomm/mdio_bus.h          |   4 +
 drivers/net/dsa/motorcomm/pcs-922x.c          | 312 ++++++++
 drivers/net/dsa/motorcomm/pcs.h               |   1 +
 include/net/dsa.h                             |   2 +
 net/dsa/Kconfig                               |   6 +
 net/dsa/Makefile                              |   1 +
 net/dsa/tag_yt922x.c                          | 128 ++++
 14 files changed, 1385 insertions(+), 39 deletions(-)
 create mode 100644 drivers/net/dsa/motorcomm/pcs-922x.c
 create mode 100644 net/dsa/tag_yt922x.c

-- 
2.25.1

