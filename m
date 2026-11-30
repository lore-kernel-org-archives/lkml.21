Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066284;
	b=HX9fe1WzZX76RLrA8sKsrIjlW6r1rCbdGt+IRi97ShG1N6/4bqvzT5QxxmYA9XK+R8mS
	 10lah6N2HYqbZ9jBJb9AgCkOfbK9atvR/+pix/TUtzBChtiBJHZxIrLMdfotmaYpfYoM3
	 KC/78o+1AMqx0BDo7qru/4R2jFmWBwCl7xzgJQ0cIa3G9LEd2c5xCp7h3YLx/HZISPd6/
	 w8rQLs00VsxVOG3Lbg+j8m/EaOB4tekJNoHn/H/eqgNmw8fCzatpKtOK6gwpMTZ4x5tKt
	 4HQm1+uusk6wkUSloJuh0GpQSfm0zOKCdw+BdDd4YnHlpCY66m0ysSj79AHKJfKzIIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9zxhadwYlyrzQBkjP2hMorDUgRJ4kh1b9xiUy5J4kU4=;
	b=lMxh4lxg/Q9jJx0yTHWCOkjGs9Y1Z+ufuaE2p3uXScZgmu0oIV+uUwRLO0/G+F+K65+/
	 HfWJXnh6blzQt1pQkDhB4tIgADKrpginyYS969lLG3ofk/1CZAjx5gaLfrS7uJ2WpiI3R
	 eDpBhe3OJ6nE7s9i1DNvkwWJg/+zoEh+Kd0d6u0t6n2E9S6IZsAo9LEHWABtv43vCXkN4
	 RQzisLw8QrzsngCDWu1+uzRLbd8Ei0f2Gcwzp+vmUj1TwdhsUlb7yDlxW4rT7UPAeLxth
	 4prMADYsRmks672wDl/g6o5bOFbejlUx3ILFy+D72Tu1IK0+xuhsM3ilTauDJiSO5wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETl9RbzA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B68C606A31C;
	Mon, 30 Nov 2026 19:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETl9RbzA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FDD21F00896;
	Mon, 30 Nov 2026 19:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796066283;
	bh=9zxhadwYlyrzQBkjP2hMorDUgRJ4kh1b9xiUy5J4kU4=;
	h=From:To:Cc:Subject:Date;
	b=ETl9RbzAD5mP2JJS8k9kd7SCu6yY6/K4y/dPkkjKSXUu36FXiTSoh2t3vnR6v+znC
	 tcDH55Af8WPKrkqM/A/+h8IDmuqNXVIsD12MGCVkuWifdPurHyF0hblXEK4+TNFYaD
	 00Uu3VJYEnGwLtbNQbWQHmGtc9JknX5QPZHr6Mi+AX1jrcnLSsi9hO304QbS077ggE
	 +U8eo7SondivTaHnmZ/352dONWzAKZW0QS8Au74ixpapVldIM15doDoXzjuhju3wP4
	 5G27ZM0pBLxc13XFPTcOGzppQl3BfT9QRmbofK/x8hr8pi0oUi1Az9wQuY0ZgMqlUG
	 CeTf018jVz4Qg==
From: Dinh Nguyen <dinguyen@kernel.org>
To: bp@alien8.de,
	tony.luck@intel.com,
	yazen.ghannam@amd.com
Cc: dinguyen@kernel.org,
	rounakdas2025@gmail.com,
	niravkumar.l.rabara@altera.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCHv5 0/4] EDAC/altera: Add support for Agilex5 platform
Date: Mon, 30 Nov 2026 13:17:50 -0600
Message-ID: <20261130191754.3570042-1-dinguyen@kernel.org>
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

This series add preliminary EDAC support for the Agilex5 platform. The
EDAC module on the Agilex5 is a bit different from the previous Arria10
and Stratix10 platforms in that it has the full 7 interrupts.

global_sbe    - aggregate single-bit error (chained, drives IRQ domain)
global_dbe    - aggregate double-bit error (chained; DBE is no longer
                delivered exclusively through Asynchronous SError)
io96b0        - IO96B0 DRAM controller ECC
io96b1        - IO96B1 DRAM controller ECC
sdm_qspi_sbe  - SDM QSPI single-bit error
sdm_qspi_dbe  - SDM QSPI double-bit error
sdm_seu       - SDM single-event-upset

patch 1/4 : dt-bindings: edac: altera: agilex5: document new edac support
Introduce a new dt binding "altr,socfpga-agilex5-ecc-manager" that is
specific to the Agilex5 platform. Document the 7 interrupts.

Patch 2/4 : EDAC/altera: use flag to differentiate 64-bit platforms
Use match data to provide a method to differentiate different platforms.

Patch 3/4 : EDAC/altera: Add support for Agilex5 ECC manager
Modifies the Altera EDAC driver to support the Agilex5 platform.

Patch 4/4 : arm64: dts: socfpga: agilex5: add support for the ECC manager
Populates the base Agilex5 DTSI wit the EDAC IP.

Thanks,
Dinh


Dinh Nguyen (4):
  dt-bindings: edac: altera: agilex5: document new edac support
  EDAC/altera: use flag to differentiate 64-bit platforms
  EDAC/altera: Add support for Agilex5 ECC manager
  arm64: dts: socfpga: agilex5: add support for the ECC manager

 .../edac/altr,socfpga-ecc-manager.yaml        |  90 +++++++++++----
 .../arm64/boot/dts/intel/socfpga_agilex5.dtsi |  69 ++++++++++++
 drivers/edac/altera_edac.c                    | 103 +++++++++++++++---
 drivers/edac/altera_edac.h                    |  30 ++++-
 4 files changed, 252 insertions(+), 40 deletions(-)

-- 
2.42.0.411.g813d9a9188

