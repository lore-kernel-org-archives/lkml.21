Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582427;
	b=NPfKzOQ1bb/prdrgQe+3IHPIZZLjzybGoTLcaV7tDjQ7SjeaegAg9fTE0eUz4k3rx5Xo
	 B0G/KwO/bDZm08D7Mt0tfjeHtpnrniItEjzHSzD3KhXfgeLJKVAEc8K0LwQJqsGrpAaKc
	 H6v832rG/cFGRN/gECC8+7KXuQAY03hor0PsfW8UOF2wGgH2ERGuoEKBpp6AyJRy88HDV
	 xcNDY0CXCXhDZPqo0IGiuTx+AMp2uKZHi1oyM1nDoSTggXad+ZfP1cWlqhU6NiNIDVlUO
	 SMiZbJ6SPnpZ//x6Fwu64G17nKe2MBHMrAt0/dwtSJ2W6DTDYHMF82YMy57EyaCag0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582427;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=0pulxldhftYElA7hYWYw8xqzgICSg54NTjk+/rmqk6k=;
	b=uKiTRsz8v2olbmj0JZbiE1705gd5VZPSQB3uYVsIKWr1z7S6bt99s900mPzbsTQ+1RYH
	 zxkqzKHfsD0GCbvu2dn2AGDvM1UcbvdQlUfXGTPvPhXIH76FyTOtZgLAE7GuKtRSQBH3B
	 OIAEkVivsPrmPJJLdR0kh+hZXEPFy9h1tlSvcdE638/1dApQonKCUut11K/Gin/MBHfjr
	 8cRDKP7FJGRRCi57vwybqtyFpbh31HUb335LdYiJ3Hrzp4bXQzzqb7r02Hl4O2lK+ApWZ
	 6IFlWyurv9giqv6C6VyB4LwW7RBRgliJpffcWqdcgyeQwj22DEy29dlnbQr/veEP3hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=xWJ4c6za;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8791606A32D;
	Fri, 18 Dec 2026 08:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8791606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=xWJ4c6za
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=0pulxldhftYElA7hYWYw8xqzgICSg54NTjk+/rmqk6k=; b=xWJ4c6zaPqxKeIwsvoxTUlSdBl
	nrOfdmfZ3nMnicaTrzgKcagZk6e3NuQrkEIQfFkIuNTrJs3jNfBJwBkjcpxcWK5tkJXAvKlLktp1k
	RPseuPqeBUk2vTxjAJJ85BjldMvFaGs04kJ3sAML7l737X+ifVuWNHKoE2OAQzmbi1B0=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xeTIi-00000000xt4-32kR;
	Fri, 18 Dec 2026 11:26:54 +0300
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
Subject: [PATCH 0/3] regulator: qcom-lcdb: Add support for PM660L
Date: Fri, 18 Dec 2026 11:24:58 +0300
Message-Id: <20261218-lcdb-pm660l-v1-0-8c4a50f55cc3@minlexx.ru>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDVpK5ngKmJBO2XEX1pEIu6uW
 H6L9y4I5JkClMkFng4OvMwRKk3A9M3ckWAbDVpqVFrlYjS2FeuEKEdhswItGueyXEIsVk+Oz+9
 W1b/D3g5ktncB9/0APzy6XW8AAAA=
X-Change-ID: 20261218-lcdb-pm660l-d396d6cff380
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Alexey Minnekhanov <alexeymin@minlexx.ru>
X-Mailer: b4 0.16.0

This patchset adds support for "older" v1 version of LCDB variant
(found on PM660L PMIC) to newly added LCDB regulator driver, which
currently only supports v2 / "newer" PMICs like SM8150L.

Although registers are the same, LCDB on PM660L (v1) is not fully 
compatible with the one in PMI632+ (v2):

 * Boost converter is programmed with 50 mV steps using a 5-bit
   selector, the maximum output is 6250 mV and the default headroom is
   200 mV; the newer blocks use 25 mV steps, a 6-bit selector, 6275 mV
   and headroom is 150 mV;
 * PM660L also lacks the LDO force pull-down used when disabling
   the newer blocks;
 * PM660L requires a workaround around the module enable.

Rework the driver in a way that allows extending with a config struct,
add new compatible to it. Describe new compatible in bindings. Add LCDB
node to pm660l.dtsi.

Patch 3 depends on the recent patch by Dmitry Baryshkov (dt-bindings:
mfd: qcom,spmi-pmic: add LCDB) [1], otherwise it will fail dtbs_check
for any DTBs that include pm660l.dtsi:

 arch/arm64/boot/dts/qcom/sdm630-sony-xperia-ganges-kirin.dtb: pmic@3
   (qcom,pm660l): 'regulator@ec00' does not match any of the regexes:
   '(.*)?(wled|leds)@[0-9a-f]+$', '^adc-tm@[0-9a-f]+$', ...
  from schema $id: http://devicetree.org/schemas/mfd/qcom,spmi-pmic.yaml

Pathes 1, 2 should be good to go any time.

These differences and workarounds were taken from the downstream
msm-4.4/4.9 qpnp-lcdb driver: 414471ad0825 ("regulator: qpnp-lcdb: Add
support for LCDB v2 module") [2], a5a1cb156821 ("regulator: qpnp-lcdb:
Fix LCDB boost voltage configuration") [3], 1054280e9939 ("regulator:
qpnp-lcdb: Add a WA to toggle SC before module_enable") [4] and
fadfa06fbf27 ("regulator: qpnp-lcdb: Disable the SC irq only for
PM660L V1.1 and below") [5]. The PM660L driver in that tree never
programs the LDO force pull-down.

[1] https://lore.kernel.org/all/20261217-sm8150-display-card-v3-3-19c16f1f2afe@oss.qualcomm.com/
[2] https://git.codelinaro.org/clo/la/kernel/msm-4.9/-/commit/414471ad0825423499e52c925839dd84f7f6f3ac.patch
[3] https://git.codelinaro.org/clo/la/kernel/msm-4.9/-/commit/a5a1cb15682103062ee921ab430492e55c0578dc.patch
[4] https://git.codelinaro.org/clo/la/kernel/msm-4.4/-/commit/1054280e99393992cc3760552fab5578f4e6673d.patch
[5] https://git.codelinaro.org/clo/la/kernel/msm-4.4/-/commit/fadfa06fbf27edbca1022a0b88ebcfd27018b590.patch

Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
---
Alexey Minnekhanov (3):
      regulator: dt-bindings: qcom,pm8150l-lcdb: Add PM660L compatible
      regulator: qcom-lcdb: Add PM660L support
      arm64: dts: qcom: pm660l: Add LCDB regulators

 .../bindings/regulator/qcom,pm8150l-lcdb.yaml      |  18 ++-
 arch/arm64/boot/dts/qcom/pm660l.dtsi               |  19 +++
 drivers/regulator/Kconfig                          |   6 +-
 drivers/regulator/qcom-lcdb-regulator.c            | 163 +++++++++++++++++++--
 4 files changed, 182 insertions(+), 24 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-lcdb-pm660l-d396d6cff380

Best regards,
--  
Alexey Minnekhanov <alexeymin@minlexx.ru>

