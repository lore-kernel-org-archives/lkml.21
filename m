Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747433;
	b=DYsLemMQ536kw8KIXJWvVd5LSm3QfRzEPddLEOC+KdG0h9u8gUMZjZExzA+tnJVs/amI
	 2nmONHAccJ3DOH8gljIT7dXk0QR9wMw6eEmmtKN2XaDei8uHlCggcxfYElqIYLWeds0GI
	 0LnkZiBWTUlyRvwGDB67YnKoQG/wlO7rll64jDKQfUmB/P+X7aTlDUJ4/PxL0NO+jUhQy
	 ip97b+9dz2UxqF6NNqbBpkDQdmWUTlg3tyxos0qAu9GwtCOVtXSEo4xxWnoc8o9Zy/1kG
	 Kz9LIhX4rzVjTSUnWJA16hcVYmr3+cz4n5gGxqyfl9I+aGXhQCJIruWa+DBC/zH5Opg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=MH6KunfFwJpBl25wOy/ElyGqt7f2NRy8eQl9LHCxYqE=;
	b=CBEGxvXEIcGkjzLcXToEAA1/YuouQXfoMCo92rRIEVucqBA4xchp7oCk9kEbgDv0MnEE
	 IMwd7gonC6W0C+nvJ/ENCX1AdwGh6g2RJAqOuqN9HeFKBehZeVkknBukuLcCcImZBnTx4
	 6G5e/eJve3E0DT/OuKYyqN/3f2uuekqLuvqfvm0eHEDEi0PardHd2kkoT7ZVRcxFJ/pT2
	 BXWz3Bio7BLXvi1pD7rU9ad83xQyGHJA+BQ8WCFyZ3GxM1NWs+NPMNTVZQ3PEWbetHTSf
	 nC269aiJsRCW3zSzDfzhfl9kzTjgoeBnjOxQCbYyhodLiXhYPf2JMDzhBt+0Yh4n1bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6QTdOJp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E084606A31D;
	Tue,  8 Dec 2026 16:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6QTdOJp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379831F00A14;
	Tue,  8 Dec 2026 16:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747433;
	bh=MH6KunfFwJpBl25wOy/ElyGqt7f2NRy8eQl9LHCxYqE=;
	h=From:To:Cc:Subject:Date;
	b=B6QTdOJpYrxrC5b1bPWGTfw5F9Y5PgyeF9RJ+6njact6exVDulskA7b1xD+MnLWlx
	 V49DMjMEQHy2LSd3pqp5hucQZdlh4BNqYhulqY8MLYBO/+8sbp+EDvGjxLps23rBuU
	 BeNea2L8HT2xTOKN6OHu17tgd0Oa9l8sEkOmb8NSeAQEL1VcVKzqlTP1taO4JSNjsx
	 EupQ7amrjAvrEP1VFLhkcC8cM+0AfeYjrxIxeACIPkOj6IC6W0Lt8wXIMgIg3QkF7r
	 HSi63nfeFLLTvh9vUj/PP+LHZ90yae33lR6ZwVunCaRP38RBrjSFtcVrpTe6eryEpb
	 WG0uo8PZETaWw==
From: Conor Dooley <conor@kernel.org>
To: linux-riscv@lists.infradead.org
Cc: conor@kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Jamie Gibbons <jamie.gibbons@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1] riscv: dts: microchip: add beagle qspi pinctrl configuration
Date: Tue,  8 Dec 2026 16:30:18 +0000
Message-ID: <20261208163018.3221072-2-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2987; i=conor.dooley@microchip.com; h=from:subject; bh=ja32RovheN5aUyUb+DMK3JVFDMZioI73wSu7ROC07+U=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNkSBrOqa7lsdP8c/v/Qf5Xw0SJFmag1te/XJs/Pq0mf9 dbTgnVKRykLgxgXg6yYIkvi7b4WqfV/XHY497yFmcPKBDKEgYtTACZS/46R4cav1RannbribjPG R7960skyY8q/jFKxfQnixvuaLPbl7WH4K+fs8jUk6+3+TT9mJ0+dHHtuwVRORkltnc0SO+ojPmf eZQUA
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit

From: Conor Dooley <conor.dooley@microchip.com>

The original beaglev-fire design used QSPI for the ADC and sdcard
support. Subsequently, the folks at beagle swapped it to SPI to avoid a
warning during boot about the inability to lower the bus clock rate
sufficiently to satisfy the worst sdcards. There is however no U-Boot
driver for the SPI controller, so use pinctrl make new designs behave
like the old ones, rather than vice versa.

Disable spi1 as part of this operation, since on new designs it was
routed to MSSIOs but has been replaced there by QSPI. Old designs will
lose spi1 without dts modifications - but nothing is connected by
default anyway so using it would require dts modifications to begin
with.

Tested-by: Jamie Gibbons <jamie.gibbons@microchip.com>
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
CC: Conor Dooley <conor.dooley@microchip.com>
CC: Valentina Fernandez <valentina.fernandezalanis@microchip.com>
CC: Daire McNamara <daire.mcnamara@microchip.com>
CC: Rob Herring <robh@kernel.org>
CC: Krzysztof Kozlowski <krzk+dt@kernel.org>
CC: linux-riscv@lists.infradead.org
CC: devicetree@vger.kernel.org
CC: linux-kernel@vger.kernel.org
---
 .../boot/dts/microchip/mpfs-beaglev-fire.dts  |  7 +++----
 .../boot/dts/microchip/mpfs-pinctrl.dtsi      | 20 +++++++++++++++++++
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/boot/dts/microchip/mpfs-beaglev-fire.dts b/arch/riscv/boot/dts/microchip/mpfs-beaglev-fire.dts
index a09371d9d064..41b6e476c5ab 100644
--- a/arch/riscv/boot/dts/microchip/mpfs-beaglev-fire.dts
+++ b/arch/riscv/boot/dts/microchip/mpfs-beaglev-fire.dts
@@ -6,6 +6,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/interrupt-controller/irq.h>
 #include "mpfs.dtsi"
+#include "mpfs-pinctrl.dtsi"
 #include "mpfs-beaglev-fire-fabric.dtsi"
 
 /* Clock frequency (in Hz) of MTIMER */
@@ -227,14 +228,12 @@ &spi0 {
 	status = "okay";
 };
 
-&spi1 {
-	status = "okay";
-};
-
 &qspi {
 	status = "okay";
 	cs-gpios = <&gpio1 17 GPIO_ACTIVE_LOW>, <&gpio0 12 GPIO_ACTIVE_LOW>;
 	num-cs = <2>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&qspi_mssio>, <&bfv_qspi_cfg>;
 
 	adc@0 {
 		compatible = "microchip,mcp3464r";
diff --git a/arch/riscv/boot/dts/microchip/mpfs-pinctrl.dtsi b/arch/riscv/boot/dts/microchip/mpfs-pinctrl.dtsi
index d37cabc6438a..0fd5acafbd47 100644
--- a/arch/riscv/boot/dts/microchip/mpfs-pinctrl.dtsi
+++ b/arch/riscv/boot/dts/microchip/mpfs-pinctrl.dtsi
@@ -164,4 +164,24 @@ spi1-pins {
 			microchip,ibufmd = <0x1>;
 		};
 	};
+
+	bfv_qspi_cfg: bfv-qspi-cfg {
+		 qspi-pins {
+			pins = <30>, <32>, <33>;
+			function = "qspi";
+			bias-pull-up;
+			drive-strength = <8>;
+			power-source = <3300000>;
+			microchip,ibufmd = <0x1>;
+		};
+
+		 qspi-gpiocs-pins {
+			pins = <31>;
+			function = "gpio";
+			bias-pull-up;
+			drive-strength = <8>;
+			power-source = <3300000>;
+			microchip,ibufmd = <0x1>;
+		};
+	};
 };
-- 
2.53.0

