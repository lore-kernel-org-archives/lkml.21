Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798478983;
	b=tJslGD9gF0qzOrtr1MuPMcJ7fsZjoE9jfiYlX1i+RiigymRuhTAqEd35K9Owciyo/QXy
	 dX5DiotdUqNlbOWAXRkqX1hSQRJx93Rtg8wry8Fjt/7hY5rrdB14F2g1Iyoucv/KANqBm
	 2LiWDWicKT8N5GZIJKv7BVzsJZ7wjDCp366S1tcLn8KpMRIcYqe0apTXdmPMlhqzPwo5p
	 5M0Enxejm6C4JYILMz0xrccHsztXzwyf8KW08UR8AK1hOX+JWCDJG89wh8eOGXDEpdsiP
	 LtN3XAzr1FZqyqoruE3xmXikz4c+rITfdR2sNzii2iXaVZTH7tdIi63yn4Gyhn7mwIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478983;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m3KN2gYczL8irLiCMh6vJsjTjWmr+nTb0Wgr/D32biY=;
	b=Lu7CYWkZRANw+qw2j9q08bSR7r6uEKE/a4N9FfLXVFx7wGZQnFjWYXBCnnMzykcoXlJA
	 D/1N269dNWAJn+ZhS0PpUYMVIM/Xo6WpPGVOubTm3eCxvHFPAIbvqaEJXUapxPJKRsvHn
	 MKTlrGPIY/aEZUvSaKEqNpWGqVeVtw5Z8lz2F6HyEZxyG21ypyihiqN22XMTxPSL/EoFL
	 6AATNf3zs7lK+/Hb775CrmUiln1lpLmUa/+UOpTXdXJ9+ouTlvK93Mxra+BrvUGzrsBhP
	 NwPo4DfKLc/U4mhCQr0Ix8ZI5BNWhtFe2vVrQOKdcQpfFP6BYZEBm6OGKh4rmwLHvwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKINBemT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F69C606A689;
	Mon, 28 Dec 2026 17:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKINBemT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798478982;
	b=JH1c+0TMyJsOJw0TyO3TCnoakGewhKTxSjoOjW1JtXV0cF0TMeillTfqKgDr89U8AopB
	 XfgM8m0SNYLqjbU0/CWbaEF0QeUTQOhio+ny3w2AYet155be1RWSzQnRzbwfd7fsjQQHF
	 bk71f6awMPZ7M/IuqoiLPvJzy5g4NxQMEBpm4ChkTsnwuvjYX2895EkYmwuzaa0dQt3bo
	 nKNwUcbhKJDc9nAcb8EpL5SJVXE3nWLZP1clnrwPvhwrfJ7FIyHgutK/3R5WBWCR3ylOR
	 aWwVGAyTJeMejCyaYKR2alemoTzdJ1SbGtu1/sfF2JhvgVVYc5yJsTG4TYDJ3YPoJ9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798478982;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m3KN2gYczL8irLiCMh6vJsjTjWmr+nTb0Wgr/D32biY=;
	b=RUf/E/iBvLD0GTjp9k6V0SmXggJl0MCYrKgMngCiGc2owCNJksq77Q7rYGi7R7ReIQxm
	 LCUEyQjH9Aj6vN7O+ga/JUgHBJELWcf0652LMfOfRSd/KFgjkjSvNyzFVoYVDnPd/tiuP
	 YsxYl4nQYj79vRj2bk8Tf36mYN+j1/Y2Nlm2/UAbRVruh4rC3NHPwklp3vERDLl+2GSrT
	 ioyCOZQ/SYPfFTbVgC8N26fHTHvtFKsXnxU+T7ruJcU5matTDDPwO0U/bgRBwAWnOHtLi
	 UTwqwX34wfEL1k6ryYolK4ggvEPxd+3GKfRhVNTDsIq4/84wfA26JICAIz3NKd8Cf5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 43CE31F000E8;
	Mon, 28 Dec 2026 17:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478982;
	bh=m3KN2gYczL8irLiCMh6vJsjTjWmr+nTb0Wgr/D32biY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DKINBemTK02nl7mAXA2vnnaLSyEwRF15XqHQOrFisoEOqoKPRw+iWctAGIFbnnSim
	 wF3ZIzzspOoER9+uII719y21kiOdFUswmy4ECO5+jbEq81s4K0+VC1DbARcy9lJAfH
	 UPnGCIaWRhUCbKvKF2qVxM/DCq41xuAAbmba8r4cltUQJVTMWN0C1x+28F0ZCLCvbT
	 GpOs8eN/nqQVTUKrZUifKljsJujoZgr36fI/MBHwyU/+wvKPsHNyHrrxJVh1icq0ip
	 2qAKJjxxQT0pHy68Wgl8zwcK0zajQQCyWi3thNRdbS4Qc1T9Izsztowsn5QJjaauVP
	 kej9vlkj6MgLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C76085843A;
	Mon, 28 Dec 2026 17:29:38 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Mon, 28 Dec 2026 18:28:48 +0100
Subject: [PATCH v7 11/11] arm64: dts: amlogic: Add HDMI TX PHY node for GXL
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
Message-Id: <20261228-meson-drm-create-hdmitx-phy-v7-11-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1255;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=Pc6fMck9yDqNMxgtKul9pGc+vBRYKQLUppdHyaBjVFA=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bRnFrPaOGs9cef+3goeE2Pvpb5YW2BWrdyxda0vIVz/
 rCu5wrpKGVhEONikBVTZOmfa3ni3eWjZ77uUU+BmcPKBDKEgYtTACaypJ3hn1XrR5HYtYxmO79O
 MLJ3KGn4W7uIufGsjUBQvNYCAcNYCUaG4/PUPPrvPxB59SOkly08r/+aVXqmypU/x4W8xNfM2r+
 fGQA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Describe the HDMI TX PHY as a child of the HHI system controller, with
the amlogic,meson-gxl-hdmi-tx-phy compatible and reference
it from the HDMI TX node through "phys".

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index 59e7c6bb31e5..d3009e0bb84e 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -328,6 +328,7 @@ &hdmi_tx {
 		 <&clkc CLKID_GCLK_VENCI_INT0>;
 	clock-names = "isfr", "iahb", "venci";
 	power-domains = <&pwrc PWRC_GXBB_VPU_ID>;
+	phys = <&hdmi_tx_phy>;
 
 	assigned-clocks = <&clkc CLKID_HDMI_SEL>,
 			  <&clkc CLKID_HDMI>;
@@ -336,12 +337,21 @@ &hdmi_tx {
 };
 
 &sysctrl {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
 	clkc: clock-controller {
 		compatible = "amlogic,gxl-clkc";
 		#clock-cells = <1>;
 		clocks = <&xtal>;
 		clock-names = "xtal";
 	};
+
+	hdmi_tx_phy: hdmi-phy@3a0 {
+		compatible = "amlogic,meson-gxl-hdmi-tx-phy";
+		reg = <0x3a0 0x18>;
+		#phy-cells = <0>;
+	};
 };
 
 &hwrng {

-- 
2.56.1


