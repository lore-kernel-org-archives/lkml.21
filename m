Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255436;
	b=0HXgQY9MIUc1s3W+0k1oyUKiW0+iPTPgda+MLa6EZWgdBo1SuVcOpn7q3KWz0hufpSX9
	 4VDeiNAeMBLvU1WWP1KZGZWv9qHpLvSnGJSsvjy7xIbD1ceGofxBwCLR3hqqQCduwZEK6
	 MeUDdHe7P0mmVZDRNXM8l9fYLvbFuG5XoBYxCRPF1i9TJJKgtSxw2lJmycSphjbDczPRy
	 OGMwtf8CUuyk7SSfT+v28SaLMUB6QL77ZgDM3oXFRoYZNFgBBAavLggBIexTioKBl6Zu/
	 +9CKTXxxMjHN5B1Fk8G4NrpeUhlfeyuYUqJqWzWSh9KPIF2xDU/a32mjTOyOWght31g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255436;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=T+pv5SxddygZXTooBJ4Os4SyCoZ0nP0J9QhGCHEAkDg=;
	b=eiLJb1Y5tIfVQ4/5hcqbc+3FbMbXfhtf8Z6un9kziziIfGzBUkJBDdU1CkcOSWgJnqye
	 FYS82kEB5G4MaZgUHkg3dn9MX/qCJuoaqYxHlc+q1GbPUDypIVQ0bMU0Oud3+QdVs9r9a
	 6YzVxwkMengibXlykNzCr1KoGqfv79IKPtWK1ZX9H8VfIz0+QbqpuYL0oN6Z96UmmGmOi
	 1ewJo4CBQsJZc9pxBW2ktqtIaQUVvBB1wOqHILY32Vy3Z+RzHu61JwJTe6atnqgCQOwdd
	 79zuQBJMzzJa0p/IyrxX5hUrHZsYzyzqEqvRL+k11iCyom2IjZrndrZn4uUTySxNOFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=WjZ7ur0z;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56F5606A31D;
	Mon, 14 Dec 2026 13:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E56F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=WjZ7ur0z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797255434;
	bh=G6797o3TI6IthFLlIunmGzXeeb3hLG61Kz4vxLNepUs=;
	h=From:To:Cc:Subject:Date:From;
	b=WjZ7ur0z/OKVqHPwDPjfCgjsM0jKNFucXOjHnV4GIVEpcnzJSKEk9mxPz+eii9M92
	 9yB5y9NmwjH9pMsCyyuK1d+y/VhpOrSjIl9R6T6FOEU0oSvXg8WgGc0wFnnyOll008
	 msAVjQh+gbwt7ZSF1CBvpYC4ExNBuWzdyctsZcqMH9ZJb4Hf2GEN56oCE4a0tSEj9+
	 TqjOHD/BNwYeN7HIBUsYtVv8jjemE5mIe2cOx2A9YtWECaWtyTwNM3DJeGIwmFsEEW
	 9O09rQYKK/pQ6z20/BA4YfLIJdcSBJw6FUII1qK26DzWSFZdjavJnq8wX6NQojq1Ll
	 nrHu9aYMzD52Q==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B3C5917E03CA;
	Mon, 14 Dec 2026 14:37:13 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: lgirdwood@gmail.com
Cc: broonie@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH v14 0/2] Add support for MediaTek MT6373 SPMI PMIC regulators
Date: Mon, 14 Dec 2026 14:37:08 +0100
Message-ID: <20261214133710.2161662-1-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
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

Changes in v14:
 - Removed unused variable leftover
 - Fixed VMCH EINT polarity disguised as pulldown (after rechecking,
   that was not controlling regulator pulldown, but only polarity of
   the eint)
 - Added missing MODULE_DEVICE_TABLE (oops..)
 - Removed ULP mode support from both driver and binding (not enough
   info to actually implement that, and it actually was a development
   leftover)
 - Added missing IRQ_DOMAIN selection in Kconfig for REGULATOR_MT6373
 - Fixed set_ocp rejection error value, now using -EOPNOTSUPP

Changes in v13:
 - Fixed minor typos in various descriptions in the binding
 - Added vrf18-aif, vrfio18-aif to vs1-ldo1-supply description text
 - Migrated to use the (finally) newly introduced SPMI subdev helpers
 - Fixed the commit description to indicate the correct number of LDOs
 - Reworked the VMCH EINT regulator handling to avoid race conditions
   during enablement or disablement and to handle pulldown/pullup
 - Added locking for operations requiring unlocking/relocking with an
   unlock key
 - Fixed error path for mt6373_irq_remove devm action, as it would
   previously call irq_dispose_mapping() twice
 - Rewritten overcurrent interrupt handling to use the API provided
   regulator_irq_helper with REGULATOR_OVER_CURRENT, which allowed to
   also remove the custom interrupt handling and delayed_work (which
   needed fixes anyway, but then now the helper resolved that in a
   nifty and simple way)
 - Fixed regmap_bulk_write() call to explicitly use the number of 
   registers to write to instead of a sizeof(buf).

This adds support for the regulators found in the MediaTek MT6373
SPMI PMIC, used in board designs featuring the MediaTek MT8196
Chromebook platform, MT6991 Dimensity 9400 Smartphone platforms,
and the MT8894 Genio Pro 5100 AIoT platforms.

This series was split from the previous one that was sent (way too
many) months ago as

[PATCH PARTIAL-RESEND v12 0/5] Add support MT6316/6363/MT6373 PMICs regulators and MFD
https://lore.kernel.org/all/20260511101355.122478-1-angelogioacchino.delregno@collabora.com/

...and hence getting versioned as "v13".

For the history between v1 and v12, please look at the cover letter
of the previous submission, which included both the MFD driver and
the regulator driver for MT6373 regulators.

AngeloGioacchino Del Regno (2):
  dt-bindings: regulator: Document MediaTek MT6373 PMIC Regulators
  regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators

 .../regulator/mediatek,mt6373-regulator.yaml  | 130 +++
 drivers/regulator/Kconfig                     |  11 +
 drivers/regulator/Makefile                    |   1 +
 drivers/regulator/mt6373-regulator.c          | 762 ++++++++++++++++++
 include/linux/regulator/mt6373-regulator.h    | 155 ++++
 5 files changed, 1059 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/regulator/mediatek,mt6373-regulator.yaml
 create mode 100644 drivers/regulator/mt6373-regulator.c
 create mode 100644 include/linux/regulator/mt6373-regulator.h

-- 
2.56.1

