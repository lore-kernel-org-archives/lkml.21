Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323060;
	b=IWEZSq9zsxymS6jK+sDQNzy55jFkNXU7HH0uBZH81M+KFy0PZATAmYBU2dsKzu3OWD/7
	 qG1UMAqMSlsaRFF9LlvkgQ6iC/XQIxYAmg69ogm7Z0gJtyi/XXsoYh2G/DCIHm4IpwaVX
	 gZPRqayqbW1Wr6ZM3Ism3c67g89QL7C6gOttYiCvgpslPwFHs8vfzFRTM24DpXeAuQWql
	 sHJQSoehuB8pziEWpyHReSQUpM/cTYeArq2c6GwsLCf2ndKWZusCo2lldIYsc+7cOYk0O
	 laD9iIAegjBr5tu/pua5xbZ8jDUW6y5YBYca7azsHfXLULtE0JFIF+kbsfyoKohspyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323060;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=meNCS737m1DYrbWMVi685nYh8jdCWd/HaknFsOmCxK0=;
	b=D8T8iDAAHjPZlWJCGyb2mZ26PZXIpi4eZL6mM9wWeDpr2Rsx6p0OUd/2Kx1IZPZpSALr
	 PT/1HNVUp6xwpfPeGprJZbmfltgp/wBrO1nMQnzt0Mfdy88G+FLFMc98Fua/7kXjveECg
	 xt2yxJIXFlgV3Q7yHIhWE0GyOPJMy4LzhmqqU3FrNCiu5c0sdaIFsqcG+O5lGxiswy3Pt
	 NtQPjd40J8gd3+kj5gzH7lcfTDZDwkbS14ykNX4h2vqtEw11A+pA9eRNF+fk3jy1u9JVh
	 k0iKwb+LiZzRtMKFY5vNHDDZSy2bgsC9Ho8eF9Md2fhMm+en3rWcQDHXPLp6hCgz3YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSpBZcDz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8547A606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSpBZcDz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37D5F1F00936;
	Tue, 15 Dec 2026 08:24:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323060;
	bh=meNCS737m1DYrbWMVi685nYh8jdCWd/HaknFsOmCxK0=;
	h=From:To:Cc:Subject:Date;
	b=aSpBZcDz8VeCoZIAXd1wPbOdxvDNB0gfvvQLTc7Vfo5cu0jfhla8ADpKfPtDKeOQP
	 35ivHfA3qYSOKQiW/VQv8dn3YRtPbjvjQ4gJhI0Xj1FHiG30skrZ8CTxGEHgQ5gCTe
	 mxUcpCNTWHCgKVR5573TOzlMqV+a9znPnBeMEh/wujEDo/0tP3CZ649R8kA2IE1MBT
	 wSHyw4ZAN7eSxnq84ElKKIAkfncivXdLncm/qneh79gL2Y3NtRW05BDvnEikpDEa4A
	 hkBCJTuIS2MOoHv8OEwu8iLgjrGE+K8vVsftuw0fJyAlNUxp2Q1XiNVxCcbBukO2wS
	 +vgG8ahiUAAWg==
From: Abel Vesa <abelvesa@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] SPMI updates for v7.5
Date: Tue, 15 Dec 2026 10:24:11 +0200
Message-ID: <20261215082413.1217466-1-abelvesa@kernel.org>
X-Mailer: git-send-email 2.54.0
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/spmi/linux.git tags/spmi-for-7.5

for you to fetch changes up to f7e7b1765db0fa39dbbe4e64c8b9a1bbdc7b5756:

  MAINTAINERS: Update the SPMI subsystem git tree (2026-12-14 13:11:35 +0200)

----------------------------------------------------------------
SPMI updates for v7.5

This is the first pull request from the new shared SPMI tree on
kernel.org, which Stephen and I now maintain together.

Qualcomm PMIC arbiter:
- Fix a compile time FIELD_PREP() overflow seen on MIPS builds in the
  IRQ ID handling.
- Fix the driver data used by non-data commands, which still expected
  the arbiter instead of the bus since the multi-bus rework.
- Set the PMIC interrupts up again when restoring from hibernation, as
  the image is restored after a power cycle and a different kernel set
  them up meanwhile.

MediaTek PMIF:
- Retain the registered controllers so they get properly removed.
- Fix the SID bank calculation in the RCS interrupt handler.
- Set up the SWINF channel before adding the buses, so the slave
  devices probed from there don't end up accessing the wrong registers.
- Convert the RCS interrupt to a threaded nested handler, so drivers
  for devices on the bus can use threaded interrupts as well.

MAINTAINERS:
- Drop David Collins as Qualcomm SPMI PMIC arbiter co-maintainer.
- Point the SPMI entry to the new shared tree.

----------------------------------------------------------------
Abel Vesa (4):
      spmi: pmic-arb: Fix the driver data used by non-data commands
      spmi: pmic-arb: Set the interrupts up again when restoring from hibernation
      MAINTAINERS: Drop David as Qualcomm SPMI PMIC Arbiter co-maintainer
      MAINTAINERS: Update the SPMI subsystem git tree

AngeloGioacchino Del Regno (1):
      spmi: mtk-pmif: Convert RCS interrupt to threaded nested handler

Avi Weiss (1):
      spmi: mtk-pmif: retain controllers for removal

Chris Chen (1):
      spmi: mtk-pmif: Set up the SWINF channel before adding the buses

Haipeng Lin (1):
      spmi: mtk-pmif: Fix SID bank calculation in RCS interrupt handler

Jishnu Prakash (1):
      spmi: pmic-arb: bound id before using it as the IRQ ID field in spec_to_hwirq()

 MAINTAINERS                  |  3 +-
 drivers/spmi/spmi-mtk-pmif.c | 66 ++++++++++++++++++++++++++-----------------
 drivers/spmi/spmi-pmic-arb.c | 67 ++++++++++++++++++++++++++++++++++++++++++--
 3 files changed, 106 insertions(+), 30 deletions(-)
