Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631431;
	b=41n0911pmFoKnEWjZtxL0o57iT6pw9eEB8hukBKLj4SqLoHKQ9PmFJ1fao8fi55dG8mu
	 awAOIMwGpcyUFpAGnVxmT7Q+eEIfZOX0cAqH8wR6smKDCg3oDZ0kcZ4QOfjcBX2ULm7Kf
	 qIJEK/qIiUugmiXiOXHBj8Yvncp1tIgWy67A50k2fBTPV1CBIB7aDSMQFkt2ukax0Ebu+
	 De4Zc8JhWqYSt3ZXfrbzQqQ1IioynewNodkNZWCaOYvD3f/OGr0mZCrIwOoV8+9AqLoRb
	 lbxUiGaGLCddi0GfPIV8wmlxBJtIVZBusaiYt6yqX4XY5ajJsj0vZCn6U2SANoBZB/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631431;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=TzPLHxVtMIwQFv3EW9MGCUAO4Ovm9xQvPTArpm6KqIw=;
	b=dzyBuZTQfrFfEi7cAr2/XmmJp0o8TxjzmF6S7zeOnPZPpBtXFGXL6akJu/gegnlO5dNR
	 rbxScRi44/vlwvQhIoTkmLYkHYfoDlgij6y5xajQeHZRpTfm0R2T2DZB7L6URns5S+Mi4
	 B+cJqHe7BXYgWKVG1urdA4ZXFv3bYZFn1Lh7mQiTDyjV3qtFz0kGE/kzyVuwpdhbD83aX
	 QZ3CCpF0g+XSCPEmP2QaV6W5IY7X5Pp6X6O4J/YjfyMRxpKzm9oPOUqX7bHISeZ6PEFUA
	 wjk5Jx3+QMI9qhtPDqNg7t2JbeTh9WWLoGQxLH7Iykrl9wgeykZXwNAnrpWQoCH0siw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=TK3ilHxy;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E17606A32F;
	Fri, 18 Dec 2026 22:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E17606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=TK3ilHxy
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jrhW728VGzMlkw;
	Fri, 18 Dec 2026 23:03:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797631427;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TzPLHxVtMIwQFv3EW9MGCUAO4Ovm9xQvPTArpm6KqIw=;
	b=TK3ilHxy5TjL13AsaDzeqD6QJq2LE4/9n8rGKPYythzi08iMA6CD8R6EWHB9RMbWMniqJr
	ZKeSji/D9zLLER42pzLmMkmDQyz7/zmmRKhjNYITzzUJpfCzIFRli03tTF7yvP/GnNQBhK
	Ff00ANHbpxGnFxRzzpc+vg5xLW7QCD5b6CoGEUZ6CShhonXw1yx4n2quad/N9SEoHvrsjk
	t4ezU2DGKPPQlajr0SNKBicJn0GKQM03toUsty7wnVWFYJtmcvP4frXg8ufd8luvLUitlA
	zzFX1ASoVhiXR6pswmDryEotEfsBydCNyA8L7D/LlzO+RFLbICdrE+pQ1FdqiQ==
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
Subject: [PATCH v5 3/3] phy: renesas: rcar-gen5-mpphy: Document how to obtain firmware
Date: Fri, 18 Dec 2026 23:00:58 +0100
Message-ID: <20261218220333.547237-4-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218220333.547237-1-marek.vasut+renesas@mailbox.org>
References: <20261218220333.547237-1-marek.vasut+renesas@mailbox.org>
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
X-MBO-RS-META: 8bmzh46foiwnq4db1zn8u6jg554pw8as
X-MBO-RS-ID: aff2997a55977768d3a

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
V3: Move documentation from Documentation/phy/ to Documentation/driver-api/phy/
V4: No change
V5: No change
---
 Documentation/driver-api/phy/index.rst        |  1 +
 .../phy/renesas-rcar-gen5-mpphy-firmware.rst  | 33 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmware.rst

diff --git a/Documentation/driver-api/phy/index.rst b/Documentation/driver-api/phy/index.rst
index 579cfe3b7b82f..c53e7eee3bbc5 100644
--- a/Documentation/driver-api/phy/index.rst
+++ b/Documentation/driver-api/phy/index.rst
@@ -7,4 +7,5 @@ Generic PHY Framework
 .. toctree::
 
    phy
+   renesas-rcar-gen5-mpphy-firmware
    samsung-usb2
diff --git a/Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmware.rst b/Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmware.rst
new file mode 100644
index 0000000000000..ce2fba03de0da
--- /dev/null
+++ b/Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmware.rst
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

