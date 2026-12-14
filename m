Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260696;
	b=V+3EhI2Q7zTF/QHfs80CYezLROPGE12MtskHDVJELGDus3l+qPyLddaF1JEnvBtQhaMP
	 9uIPTR9Jetur+82U5TH0P23QCy9A3DBeYaJVdesC1HrQTAeHDr5LwruCBz59xUU52BnoC
	 k3y+sWWK06qa1B4JBsYXQrWyU1lXVXIxr4gONEVoRW+HG2/7neBNjVS+dg7viaF9EHSrb
	 +WRQ67EBenloGyRG4N111Al+P8VPIQs2WKGPbjF2Aku8ipqMQRtuebJyXCQuZQcQT1Mzh
	 emJUdoVpsGVRbfxt9kihAj/8vj25ztR7KoV4ItngDYEdfY611UxBV3Q+IBamf3e6Org==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vyfVqKLdTDBNNB2yIFREBxPc39avFNwzdoURNVPOFvo=;
	b=0uOSt7ZVqa60j1fZXeSGR1OZgf25t1wsZwXopY4LWmE3umqbkUUAsMa21RthyeutYV/z
	 h0gYJ0b88q8ig56e2JX6IpZHVMmlPUznPVPkgbs0sTw1ssf6KNYIuV7HWEBNoC6JB6o5R
	 TGFGLQmgxcJrZZAFYxbDCQqPSznMOMeeAH1JgvDwdIl0Z9W427iBfnL1mRs+knXOZnsh4
	 7BLbswdMU0xp1Oc/V9hygS0LbywLe+tD/9FmlBiabx3ORQSWCSt2yoUYviGbjeeCWFb/y
	 Ff02s5rJKLIeti+el11pZZeI26p44mb8JhDaxW8GEXvKIAv5NYpIg8vAr617CHBSsrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NlBGKDQb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873A4606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NlBGKDQb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C11021F01563;
	Mon, 14 Dec 2026 15:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260696;
	bh=vyfVqKLdTDBNNB2yIFREBxPc39avFNwzdoURNVPOFvo=;
	h=From:To:Cc:Subject:Date;
	b=NlBGKDQbW7+eguQ6hpWaMInOPBZxyzat93xP6QzsJaMNpQHj4LzIpWbdDpjfJGuRv
	 K+dxnSvJslvOy2Fip6w1/+VMdjwJD5fF4g2LKoOdnIVkPEP4ALvQ07jhKC663V6ie5
	 M2TSxWTaSQA6WFMr6Jowjpu4HUTr/B421x6CSWm7qfOP9QR2mZdlP7eoYf+lSlL7qt
	 rT8/mudkDeNkFrj1VIfQHa6TySokoQNMju8OjbhS34ChSWRLVNWYvgMW1t82bv6oCD
	 mf5w73w196eg9ie1YOSQHfb0C3e7vGTMTiIj7dKKU103dLs/CuL12InOJ3a1DRl4gW
	 xvmRp4K0mXvUQ==
From: Dinh Nguyen <dinguyen@kernel.org>
To: gregkh@linuxfoundation.org
Cc: dinguyen@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] SoCFPGA firmware updates for v7.5
Date: Mon, 14 Dec 2026 09:04:54 -0600
Message-ID: <20261214150454.860384-1-dinguyen@kernel.org>
X-Mailer: git-send-email 2.42.0.411.g813d9a9188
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

Hi Greg,

Please pull these commits for v7.5. For reference, the 3 patches that enables
FCS functionality of the SoCFPGA SDM throught the service layer firmware went
through 9 review cycles.

Thanks,
Dinh


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/dinguyen/linux.git tags/socfpga_firmware_updates_for_v7.5

for you to fetch changes up to 749f026d9275448157e858a418a2662154346b99:

  firmware: stratix10-svc: Keep the firmware node referenced during init (2026-12-14 08:54:52 -0600)

----------------------------------------------------------------
SoCFPGA Firmware updates for v7.5
- Add the SoCFPGA FCS driver that makes use of the SDM's crypto services using
  the service layer driver.
- Update the stratix10-svc driver to enable FCS
- Bound the FPGA buffer claim polling to prevent a forever service thread spin
- Keep reference to firmware node in stratix10_svc_init() until initialization
  finishes

----------------------------------------------------------------
Adrian Ng Ho Yin (1):
      firmware: stratix10-svc: bound FPGA buffer claim polling

Hang Suan Wang (3):
      firmware: stratix10-svc: increase args array
      firmware: stratix10-svc: add FCS crypto-service commands for Agilex 5
      firmware: socfpga-fcs: add Altera SoCFPGA FCS driver with SDOS feature

Zhu Jun (1):
      firmware: stratix10-svc: Keep the firmware node referenced during init

 .../testing/sysfs-devices-platform-stratix10-fcs   |  21 +
 Documentation/misc-devices/index.rst               |   1 +
 Documentation/misc-devices/socfpga-fcs.rst         | 231 ++++++
 Documentation/userspace-api/ioctl/ioctl-number.rst |   2 +
 MAINTAINERS                                        |  11 +
 drivers/firmware/Kconfig                           |  17 +
 drivers/firmware/Makefile                          |   2 +
 drivers/firmware/socfpga-fcs-core.c                | 856 +++++++++++++++++++++
 drivers/firmware/socfpga-fcs.c                     | 297 +++++++
 drivers/firmware/stratix10-svc.c                   | 247 +++++-
 include/linux/firmware/intel/socfpga-fcs.h         | 168 ++++
 include/linux/firmware/intel/stratix10-smc.h       |  64 ++
 .../linux/firmware/intel/stratix10-svc-client.h    |  16 +-
 include/uapi/misc/socfpga-fcs-crypto.h             | 136 ++++
 14 files changed, 2034 insertions(+), 35 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-platform-stratix10-fcs
 create mode 100644 Documentation/misc-devices/socfpga-fcs.rst
 create mode 100644 drivers/firmware/socfpga-fcs-core.c
 create mode 100644 drivers/firmware/socfpga-fcs.c
 create mode 100644 include/linux/firmware/intel/socfpga-fcs.h
 create mode 100644 include/uapi/misc/socfpga-fcs-crypto.h
