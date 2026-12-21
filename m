Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887952;
	b=BT4MBfHtD5lom9L+wSZx3JkQTgIoyWvGdbzmJyibFnwDTdd0G7vYCAa8jWyPYPcJWCgt
	 BQsBHr4+KSeru/Fb/dA65Gdy2ceMAzgTaWaD2amm0p24zCuk5n9XawrC2RqXqE0VPq1bR
	 dis5Xl/MipJ87eu90aizYiWxSn3HGPWeB3oPsBiGH3pxHJ4AUZrBNqQhT8Ez4X6GddeY3
	 vZKnsGlqZ3fnfJmIxAx2T/69ezYJKIgyuxB244Jxb0fOI0oYSs8zvifr6JZuYPyrEybU5
	 X+6exXMaVUl2/m/6r8ObKPqe9cs0jliObcm+QSN0wcbB2d2+7a80exDxEAVpDF8jrRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887952;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=eaO9WJtQwWa+rwWicG5zuECQSAsRAM/zN6SIDv5saRU=;
	b=Oi7sUgUJcdXo2xq+ZeftgC6JyyS+M4s36LCwZhSNzSA/rIur3pC3PkY1fUmusjGDsL8E
	 lDrzyHvM4Y9mIrSv2SF5QYn/S1WhGoxudIRGmoHn6X6nM+uCGQv9Pc+W61+0pnfiO+yO6
	 PRmBGd77df65Y4zes8Sj38qY3ET3xYfQz/JXZukHlykxrl3401PjhxF3n2ms1xHjt8C7A
	 mJ0wtbHE1ZDLLUpvnniAAFalozn3q8lnCrwVgEqe+W0hJq47hne3mCiQ9nHaoL4I0wQOu
	 05vKUmkFnJMpptEDqFx1UA+ba2BB7oEq1M5uTR7EPqFa+pXpaQd9NpJsCC/HyjiQV3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DjjxODW8;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BC2606A339;
	Mon, 21 Dec 2026 21:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BC2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DjjxODW8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797887952; x=1829423952;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=eaO9WJtQwWa+rwWicG5zuECQSAsRAM/zN6SIDv5saRU=;
  b=DjjxODW8P8oSgrMGU2EeVao8qlVihE/UrRgq6C02GLIkASKPhgtZxUw6
   KkUlhcle+RNnOSimZo3UW1E1ORvNXA6dXtH3QCNocJNeimLBfAb9qUHBD
   fPGxNfxeAVvxl6/jx/lM9G9KXosQNlajzwiJC0XknA8swPkDwWyBC2dQx
   4xpdQrMPnW4BgX36E1/3Hxjqvl2HJauIwdUHKijAVKTdX2TvFdFy50wLa
   LrQ4ixdq3Uq8iypDjitFHt5+YznvjoN9tu01nEol8lA4JLRCOJmb3z8Vc
   DRGTgkanq3bcw2bY9IldbQ/fHkBgqMZNiPPKXd0BWCLMGSOpxs+PixkGk
   w==;
X-CSE-ConnectionGUID: 0ijXQk8vRQy0dssE33lCkw==
X-CSE-MsgGUID: pqp/8cRhRXKSEFfkSVzRRA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6982443"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6982443"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:12 -0800
X-CSE-ConnectionGUID: GxEua86LQRuq0+Jyr6Vn/w==
X-CSE-MsgGUID: hPNaWCuXRaypl83O9NvB4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20808634"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:10 -0800
From: Dawid Glazik <dawid.glazik@linux.intel.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	maciej.lawniczak@intel.com,
	Dawid Glazik <dawid.glazik@linux.intel.com>
Subject: [PATCH 1/3] ARM: dts: aspeed: jncrp: Add front panel LEDs
Date: Mon, 21 Dec 2026 23:09:26 +0100
Message-ID: <609bd8e1fb9a6d07fa8e20363652ecdd61600598.1797890769.git.dawid.glazik@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
Content-Transfer-Encoding: 8bit

Describe the identify and the green and amber status LEDs on the front
panel, driven by active-low BMC GPIOs.

Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
---
 .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
index 1a8b7f4660ac..1e85a22c2a33 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
@@ -18,6 +18,25 @@ chosen {
 		stdout-path = &uart5;
 	};
 
+	leds {
+		compatible = "gpio-leds";
+
+		led-identify {
+			default-state = "off";
+			gpios = <&gpio0 ASPEED_GPIO(B, 7) GPIO_ACTIVE_LOW>;
+		};
+
+		led-status-amber {
+			default-state = "off";
+			gpios = <&gpio0 ASPEED_GPIO(F, 7) GPIO_ACTIVE_LOW>;
+		};
+
+		led-status-green {
+			default-state = "keep";
+			gpios = <&gpio0 ASPEED_GPIO(F, 6) GPIO_ACTIVE_LOW>;
+		};
+	};
+
 	memory@80000000 {
 		device_type = "memory";
 		reg = <0x80000000 0x40000000>;
-- 
2.43.0

