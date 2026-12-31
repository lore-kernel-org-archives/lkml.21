Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708267;
	b=x5plLECWUpjK3BCk+gUxlTSl9brOyd0ntWEW4UsnXwe2+r1St6IkjfXZe/rd3AnGqSEJ
	 dhSxT+XxSVHeRqi5sPSDMbuDqGXZPHPrP0wPTXbgkLHZcXQ6r/n1D3ossGHcqN9L2yeSR
	 SC8lmSgOueFS7iGJVvBRXOF//aRTUR/LZdj1neAQJHrabBhTOES9pFTUBokIUXrPOrbAW
	 pu11uFtR1BbdCZAX5bpKpjmQPurIIjkGhYyfYwdekyylzobJ3jRidC2Fi5P/CfEd1Hr7H
	 mt0OjFTWuR0IszuHI3LVXUVe+zKPpNIqQqndNcpbytGbCe1rcsjoJpqiv7imOjPl+1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708267;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dq0ZYoM7U+G4cOFpcgJO5CyrXjZzvekjYze9uda/nUw=;
	b=NzmQcWjjUHhV8yMN4GCtdUXWhWyQREiRb1OL7hGm5vychJ4ot/M/ILWpcEl/1at2UWBu
	 noTeGVQQsHVykrU2h2rYZAHwBQxj5ImUgJnfwtW9GsyM43MGn3rKBlfESFGEnG/hWqJlq
	 oDrwocWmjJtJQZ/46hB/C+ZBSmSSGTVhVWT+BxFpAw6idLtU92fLk24uL0cWeLd1NR3Uo
	 Q7whSwhVXASAmxC9KXSfiW+5henGQ3WAHsjDt6UY3QFoM5W8NWEHR3+lQAFxbXQ/JuUb9
	 iI4MXW3+SxEaORhZLfactKUbwwXiMAvrTzHZwr8AzmJpczPl6GP5HDvRXI+atZqUnUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.75
Received: from out28-75.mail.aliyun.com (out28-75.mail.aliyun.com [115.124.28.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED77606A686;
	Thu, 31 Dec 2026 09:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED77606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06712908|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.306198-0.00148837-0.692313;FP=16767309023564881650|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=18;RT=18;SR=0;TI=SMTPD_---.kaHQPTY_1798708250;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kaHQPTY_1798708250 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 17:10:56 +0800
From: Kyle Switch <kyle.switch@motor-comm.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	Frank.Sae@motor-comm.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: ming.xu@motor-comm.com,
	xiaolin.xu@motor-comm.com,
	jianmin.wang@motor-comm.com
Subject: [RFC net-next  0/4] net: phy: Add driver for Motorcomm Quad 2.5GbE phy
Date: Thu, 31 Dec 2026 17:10:46 +0800
Message-Id: <20261231091050.539312-1-kyle.switch@motor-comm.com>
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

This patchset mainly implements the phy8824 driver. The phy8824 is
an Ethernet PHY that provides one 10G SerDes output to four 2.5G ports.
The driver mainly covers two application scenarios:
 1. external PHY8824
 2. PHY8824 embedded in a switch.
The patchset mainly consists of three parts:
 1. the DTS for the phy8824
 2. a generic template testmode configuration api.
 3. the phy8824 functional functions.

changes in v32
1) Fix the issue where read_poll_timeout holds the bus continuously,
   blocking reads/writes from other devices
2) Fix the error/exception branch handling logic for power down/up.

changes in v31
1) Modify the check range of the reg property in the DTS.
2) Remove the reserved DUAL_TONE definition.
3) Modify parameter check logic to require dual_tone for
   TESTMODE4 only.
4) Update the kernel-doc comments for the yt8824_soft_reset().
5) Add helper phy_package_get_base_addr() in phylib.h.
6) Use phy_package_get_base_addr() to identify the index of the UTPs.
7) Fix YT8824 sibling port probe returning 1 by normalizing
   the positive package_validated value back to 0.

changes in v30
1) Modify the dts reg validity check in patch1.
2) Add pma testmode4 dual selection in patch2.
3) Move the share register to the yt8824_config_utp_top_ext_init_paged
   interface to avoid repeated configuration in patch3.
4) Modify the code comments to keep them consistent with the code.

changes in v29
1) Add allOf/if-then constraints to the binding so reg is validated against
   motorcomm,package-mode, instead of only being described in prose.
2) Optimize the commit message for patch1.
3) Remove GENMASK() in uapi/linux/mdio.h and replace it with plain hex.
4) Rename genphy_c45_template_testmode() to genphy_c45_pma_test_mode().
5) Modify the PHY8824 register layout.
6) Add utp_shared_initialized to track whether the UTP shared register
   initialization has completed.
7) Add package_validated to indicate whether package initialization has
   actually completed.

changes in v28:
1) Rebase.

changes in v27:
1) Remove unuse macros and "," after yt8824_read_page() and
   yt8824_write_page().
2) Modify the function description for yt8824_restore_working_status()
   and yt8824_config_init().
3) Add UTP power up operation after init success in yt8824_config_init().
4) Set sds_initialized to 1 in resume.

changes in v26:
1) Rebase

changes in v25:
1) Correct the naming of some register name macro definitions used for
phy8824 initialization to follow the conventional naming style.

No functional change.

changes in v24:
1) Fix the typo during sds init.
2) Add priv->sds_initialized to indicate whether the SDS extended
registers shared by the four channels have been initialized.

changes in v23:
1) Remove meaningless comments in driver.
2) Using #define to replace magic numbers during PHY8824 init.

changes in v22:
1) Using motorcomm,package-mode to replace phy-mode in DTS.
2) The corresponding parsing has also been updated, using
   "motorcomm,package-mode".

changes in v21:
patch 1: 1) Add maintainer for motorcomm,yt8824.yaml.
    2) Using 10g-qxgmii instead of usxgmii.
patch 3: 1) Change the usxgmii space to serdes space.
         2) Add lock operation during phy-package init in probe()
         3) Add check for whether auto-negotiation is enabled
         when updating the link status in read_status().

changes in v20:
patch 1: Add phy-mode description in properties in motorcomm,yt8824.yaml

changes in v19:
patch 2: Replace the int type with the u16 type for test_mode.
patch 3: 1) Merge yt8824_utp_normal_test_mode_paged() and
         yt8824_utp_invalid_test_mode_paged() into 
         yt8824_utp_set_template_test_mode().
  2) Add a fatal error return when phy-mode is missing in
         the DTS.

changes in v18:
1. Split the template_testmode() into a small patch 
   and optimize the implementation.
2. Optimize the definition and initialization of 
   interface_mode by adopting the existing approach.

changes in v17:
patch 1: Remove redundant description.
         Use phy-mode instead of motorcomm,interface to describe the
         interface.
         Add the required checks.
patch 2: Use phy-mode to get interface mode.
         Need return after init configuration is done to avoid falling
         into the error path.

changes in v16:
1. Add DTS documentation.
2. Fix redundant initialization.

changes in v14:
1. Refactor the error return path to preserve and return the initial error,
   rather than letting later errors mask it.

changes in v13:
1. Fix the lock release issue on the error path to prevent potential
   deadlock or resource leak.
2. Add a func yt8824_restore_defaults() to restore configuration on
   the error path,ensuring the hardware/device is left in a known
   good state upon failure.

changes in v12:
1. Refactor the yt8824_read_status() function to ensure proper state
   synchronization between hardware registers and the phy_device structure.

changes in v11:
1. Clean build_clang warning.

changes in v10:
1. Within the interface that swaps to the USXGMII reg space,the lock
   include shared_lock and mdio mutex must remain held throughout 
   the entire operation and should only be released after all steps
   have completed.
2. Improve the template interface in phy-c45.c
3. Fix the handling of some failure paths.

changes in v9:
1. Add shared_lock mutex prevents UTPs from interfering with each other 
   due to swapping reg space.

change in v8:
1. Clean up format warning.
2. Fix exception handling code logic based on Sashiko/Gemini.
3. Remove interrupt/handle function

changes in v7:
1. Refactor the using of mdio lock
  In all cases of swapping to the USXGMII side interface, lock the MDIO bus
  at the beginning, switch to the UTP address space after the operation is
  completed, and then release the lock.The purpose of doing this is to
  ensure that it will not affect other UTPs operating in the UTP address
  space.
2. Rename YT8824_RSSR_FIBER_SPACE to YT8824_RSSR_USXGMII_SPACE.

changes in v6:
1. Add  test mode helper in phy-c45.c
2. Refactor the using of swapping paged for utp and fiber

changes in v5:
1. Fix diffs issue which caused by unexpected whitespace.
2. Fix "exceeding 80 columns" warning.

changes in v4:
1. Remove motorcomm,yt8xxx.yaml, will update in other patch thread
2. Fix locking issue. Since every interface requires switching of space, 
   the bus is already locked during the space switching process in
   phy_select_page(), other operations within the interface cannot 
   be locked again before unlock in phy_restore_page().
3. Fix warning log identified during the inspection process using
   checkpatch.pl.
4. Fix the way of using common api in phy_package.c


changes in v3:
1. Using common apis defined in phy_package.c to handle shared top
extend register space.
2. Add dts demo in motorcomm,yt8xxx.yaml.
3. Fix unnecessary redundant judgments.
4. Fix BMCR registers operation using magic number.
5. Rename function based on its approximate functionality.

changes in v2:
1. Remove duplicate code and replace it with existing api.

Kyle Switch (4):
  dt-bindings: net: Document Motorcomm YT8824 PHY package
  net: phy: add genphy_c45_pma_test_mode() helper
  net: phy: add phy_package_get_base_addr() helper
  net: phy: Add driver for Motorcomm Quad 2.5GbE phy

 .../bindings/net/motorcomm,yt8824.yaml        |  113 +
 MAINTAINERS                                   |    2 +
 drivers/net/phy/Kconfig                       |    4 +-
 drivers/net/phy/motorcomm.c                   | 2233 ++++++++++++++++-
 drivers/net/phy/phy-c45.c                     |   54 +
 drivers/net/phy/phy_package.c                 |    6 +
 drivers/net/phy/phylib.h                      |    1 +
 include/linux/phy.h                           |    1 +
 include/uapi/linux/mdio.h                     |   19 +
 9 files changed, 2430 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml

-- 
2.25.1

