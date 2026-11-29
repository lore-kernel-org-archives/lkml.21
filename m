Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795973873;
	b=Dcb9aWCmuVQ2+4HSN5VtpRr5Sm7Ets0AcOKbcEFxynunsdoY6ju7cc8GRNH9Ywlljizc
	 4dAlHiImdAmNn3lJohr70jKDJKKsRzqA/6IGnyrBOW81J8dfm19XYd6sg8MKgSOaqEbNM
	 7zkvTvwb6gB0CVzT5XPzUQwbO1QwkVP3UQrXTVoxfACPy9Z/RbbuBA/jEEk6dL1dwsJ3l
	 Q/GhrZOCZbOtJl1BBAQw/7aXz8eHd0M14OGFrFM5m/sZpBsYI9e4iV1K/TeHZYYbP8YIF
	 N7I3peUvMJHL+d9wsjUxvRJ6ngJ29zdzYCVv4X18rhNUFrqPVo1WqkEVv3uhwbucWZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973873;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=F+QNLxC6aokr8pe9MoveOD7zEj6TmToK/t9T78S+lFI=;
	b=rTddNTdg1v9YJaF1qZ5tSSPn/voKY0O6SHIVSaJrdm9Q159kbipGAKNr2SnOSd8Rakkw
	 0Hd95RfcHBuZQQ05SomBHbgZ20ajt47THJyFwNofRCTzjifdHNJob3BQ0TVpfcOiDEidK
	 K4lzVz7cJIamO6vH8VbN2zTRxb7B4mYErctnno+CCihsem3BVqfn6oGUgF+I62/OcV0ah
	 Z0C7BzIbQLcCoxQuyl4DoBkRezCwfcCqgsUCyhfxn2CKFJbGMj9/VQ5QUwUVdtuAw+DLN
	 mGMFvGgS1OwJQ9YCX9ImmRXiT9kMUbwjz4DwbrzzaTzh6c60LNGTI0IckSnqfiBY4Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Z9FFnL39;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09243606A32F;
	Sun, 29 Nov 2026 17:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09243606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Z9FFnL39
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jcvW10JkCzMl0T;
	Sun, 29 Nov 2026 18:37:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1795973869;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F+QNLxC6aokr8pe9MoveOD7zEj6TmToK/t9T78S+lFI=;
	b=Z9FFnL393GZUeZbzWobDrPnR5FA2Y+IKq1QCpwvkdwj4S3m+apApOObm9R6FVjSwGj2Ldc
	xGD+OoEmzqPhV820CA3bd/kbOc4Yd6xb23qcfx7ngUbhQMDxCXsu3dFqr2toowUmPg6aa1
	xC56R7fpHBh9w5i1GGhzOwt29TEPLq6cBr4oCW7Aoe2cVnhjpp4dOXBoMzi8/n3QyESQc9
	PlhRsdb8QMwnTQG8VV2MzHHX/XswljNgmUQTxRE5iFn7OUwRI0AxKH+T0AYk2PEYiSzwUp
	48SXEPouyG64qGPnkoz5Pzaqc7iy6YHp+5Jay8Mamz9KrsfolbqlWA5Dv8FhyA==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-phy@lists.infradead.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Hai Pham <hai.pham.ud@renesas.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Phong Hoang <phong.hoang.wz@renesas.com>,
	Rob Herring <robh@kernel.org>,
	Tam Nguyen <tam.nguyen.xa@renesas.com>,
	Thanh Quan <thanh.quan.xn@renesas.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Vinh Nguyen <vinh.nguyen.xz@renesas.com>,
	Vinod Koul <vkoul@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH v2 3/3] phy: renesas: rcar-gen5-mpphy: Document how to obtain firmware
Date: Sun, 29 Nov 2026 18:37:05 +0100
Message-ID: <20261129173739.282027-3-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129173739.282027-1-marek.vasut+renesas@mailbox.org>
References: <20261129173739.282027-1-marek.vasut+renesas@mailbox.org>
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
X-MBO-RS-ID: 4a391888eee48f9c7fb
X-MBO-RS-META: tg6jb434aphw93th39woteaikhudz8dh

Renesas R-Car X5H (r8a78000) contains a Multi-Protocol PHY, which requires
firmware to be downloaded into it. Add documentation on how to obtain the
firmware in correct format.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Biju Das <biju.das.jz@bp.renesas.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Hai Pham <hai.pham.ud@renesas.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Magnus Damm <magnus.damm@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Phong Hoang <phong.hoang.wz@renesas.com>
Cc: Rob Herring <robh@kernel.org>
Cc: Tam Nguyen <tam.nguyen.xa@renesas.com>
Cc: Thanh Quan <thanh.quan.xn@renesas.com>
Cc: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Cc: Vinh Nguyen <vinh.nguyen.xz@renesas.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: linux-renesas-soc@vger.kernel.org
---
V2: New patch
---
 Documentation/phy/index.rst                   | 10 ++++++
 .../phy/renesas-rcar-gen5-mpphy-firmware.rst  | 33 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 Documentation/phy/index.rst
 create mode 100644 Documentation/phy/renesas-rcar-gen5-mpphy-firmware.rst

diff --git a/Documentation/phy/index.rst b/Documentation/phy/index.rst
new file mode 100644
index 0000000000000..f61cf6f1c459e
--- /dev/null
+++ b/Documentation/phy/index.rst
@@ -0,0 +1,10 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+===
+PHY
+===
+
+.. toctree::
+    :maxdepth: 1
+
+    renesas-rcar-gen5-mpphy-firmware
diff --git a/Documentation/phy/renesas-rcar-gen5-mpphy-firmware.rst b/Documentation/phy/renesas-rcar-gen5-mpphy-firmware.rst
new file mode 100644
index 0000000000000..ce2fba03de0da
--- /dev/null
+++ b/Documentation/phy/renesas-rcar-gen5-mpphy-firmware.rst
@@ -0,0 +1,33 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+====================================================
+Firmware of Multi-Protocol PHY for Renesas R-Car X5H
+====================================================
+
+Renesas R-Car X5H (r8a78000) has a Multi-Protocol PHY, requiring a specific
+firmware download during startup.
+
+However, Renesas currently cannot distribute the firmware free of charge.
+
+The firmware file "MPPHY_fw_offsetaddr_data_ver4p01a_patch0a.xlsx" (note that
+the file name might be different between different datasheet revisions) can be
+found in the datasheet encoded as spreadsheet, and as such, the file's content
+must be converted back to binary form. This can be achieved using the following
+example script:
+
+.. code-block:: sh
+
+	$ libreoffice --headless --convert-to csv MPPHY_fw_offsetaddr_data_ver4p01a_patch0a.xlsx
+	$ tail -n +3 MPPHY_fw_offsetaddr_data_ver4p01a_patch0a.csv | cut -d "," -f 3 | \
+		sed 's@0x\(..\)\(..\)@0x\2\1@' | xxd -r -p > rcar_gen5_mp_phy.bin
+
+Once the text content has been converted into a binary firmware file, verify
+its checksum as follows:
+
+.. code-block:: sh
+
+	$ sha256sum rcar_gen5_mp_phy.bin
+	d9352ba55f095b7f5adaa3f2bce93f5c58eee310b0faf39c290cb5885e1aa7b8  rcar_gen5_mp_phy.bin
+
+The resulting binary file called "rcar_gen5_mp_phy.bin" should be placed in
+the "/lib/firmware" directory before the driver runs.
-- 
2.53.0

