Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897584;
	b=4SytBLG4gpNa0yEm720dhGpNpgJeVkKABCtOdd8m1QHFJP+uRyFLhFTek8YC9ZqOrsV/
	 rvhrRR9zMI5nKsPmR+ilU5tZKJQ8rqZxrxd67y09ibM872UNAf1Q+e0skNTmi1/fTYoP8
	 kJHQ7eaQ3GpQzB7grnBHjHPrFFHeVaFjZbw7Zf3O9fDQwzjCrPaEIfKSP/Oz7LMjydBKc
	 6sO0tZNUot643PLwqCy00tIg0cPogzmlnZ3aGeq+hWpG6WSh604zkGrAkrFgILq8U4Qiy
	 cqk5B9W/pNfy8/q2N0uvEOYY3+8snwfw7q198YVUZuRCoa0+o2kYZQ/3IyCctlh54Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897584;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qOeHOghiLGFHtxuWtO7u6V6LtqlncN+A7eol7f9viAY=;
	b=Z6FoE3dDvRYH40brWNXSAPQISUcT+6P774ELU9ClKhXVFsRsgkys8yTVtBwn6n/4HlIz
	 y3p6JfC7a6qxmwISXJtidb3sz5HNjFnDZirnnFqy/f9QDTN4bijb0/bQqwc7Oy67FiwIP
	 yUl+ARywCCoQxOYmf/tGTYYUGbBldXAlX9hXe7ItqFrFvq27y5E814eV+WzW9C53lVJuc
	 6tM11fsqS4b2IX1Rhu2iX2oBhAVPGIoduUvQg1lM8AGBCkbmT2Q6EMOMKwq3i6mSaLxh3
	 6j4Ij1O1p5YCRq/f0judExC+yyqWFVCfwrHX+PGmUAUcQKWfQMi+77cBnXrVCLWTrZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=TzOMC4N6;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD53606A686;
	Thu, 10 Dec 2026 10:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD53606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=TzOMC4N6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796897580;
	bh=6zVZIQHorAx5FRSRnyFmldJxbXKyr6x8/5vYYrEjdY0=;
	h=From:To:Cc:Subject:Date:From;
	b=TzOMC4N6P8aGHYDYY4Zo4jC5b1A2vqqQLSQcwn8GynbIzecG6ditg3dLS7/d0So3R
	 uGr4B3bkl8e2ryPFlc4vi0raC8bh3qXfeF02gRrzTNcJPfMvONFAdvWVneZWiRHTmY
	 OTDvoH50KuaexLdo9FIpkVsrtp73CiXVoJImATfk3EASCjECP7z+uHTZyHUrI777uS
	 0e1TLUgA5vXvVT9fA24XuijEJoJ3VDukIFuRWM6P0LrO2fGLX1t5tp64vzY4FOrEyC
	 FwR5aMUDsGDc6EufKKtj7g8Qz7auMi1AqrK0H88kiDE8mKxyIU0urC1FsAVdJkENtL
	 tdunW21H5QyCg==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 95A5117E0B59;
	Thu, 10 Dec 2026 11:12:59 +0100 (CET)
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
Subject: [PATCH v13 0/2] Add support for MediaTek MT6373 SPMI PMIC regulators
Date: Thu, 10 Dec 2026 11:12:17 +0100
Message-ID: <20261210101219.9931-1-angelogioacchino.delregno@collabora.com>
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
  regulator: dt-bindings: Document MediaTek MT6373 PMIC Regulators
  regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators

 .../regulator/mediatek,mt6373-regulator.yaml  | 137 ++++
 drivers/regulator/Kconfig                     |  10 +
 drivers/regulator/Makefile                    |   1 +
 drivers/regulator/mt6373-regulator.c          | 759 ++++++++++++++++++
 include/linux/regulator/mt6373-regulator.h    | 155 ++++
 5 files changed, 1062 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/regulator/mediatek,mt6373-regulator.yaml
 create mode 100644 drivers/regulator/mt6373-regulator.c
 create mode 100644 include/linux/regulator/mt6373-regulator.h

-- 
2.56.1

