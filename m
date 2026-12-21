Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887959;
	b=EsCn38Zu3wdAcYcp9xvwhUrn3Ifqzhw9hdTwxbPbxPuPOJlKUYBb96JvZFcy1s6eBYWt
	 MGpWD3BxHtPDpixS8JSDVqb8kClLs6DbWdpUCfjU0V6Xa5vAzD/AqR+Komg0YjYN+55Ud
	 s6S9IeiwJsnt6atwAaNgu5fEAg/m60AnDZq+1ekgK0rUdsF1lu3jhJdenMg52xmtypy5G
	 3fpsTHw4wle1xdJObs7vUu/35WuIQKE7houW/Q288ffeNnQ8JBKpVSPnmRkmOmGnwQYlr
	 Qm2og7gkQxYA+pp0J/tZcYscI+TgoWllPvspxJDQOd9gTHp7N1Db7iPS6PpXn6c6K5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887959;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=Lrg2V5KWU7W0q+qKfw96Hytgsu90ya9lZ0yDodc1vPo=;
	b=djTyOQ78/vsvWYnu9OIORG+8jGwdF8IDnxA2LVc27GplCGUFIZbTzwX9tQ5xgodxnBax
	 xoU3bFOmuonW5+/3kxG/EsrRPdJF+ceg8Tit7O6WDaXbsAkJZ7TedKP9SQFAeUXfIo9Xx
	 IfVxjtCjAP1yL8XDAOpera1VBCdkxiDKADkhMOScpC6C2Q3dYWbBeCPQssEmMNZ7Cedj2
	 yIfPZiDE5ELjO+iHLDbwansuEzWAY994FNRIjr6kzgFtY7oZmLB2mafHit8OwhW5gVZjg
	 sjS3JtbU+1uSrdVtTbBhcctrwXFIZneLYHyIli1Yi1HdH0oeFFh1ZYoorYmJr/NcoZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZCms+DIX;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B663D606A31A;
	Mon, 21 Dec 2026 21:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B663D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZCms+DIX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797887959; x=1829423959;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Lrg2V5KWU7W0q+qKfw96Hytgsu90ya9lZ0yDodc1vPo=;
  b=ZCms+DIXeY8cZb992lC4r0Q0ar3yVXABVUXF+7QKme+gJXFeDk2aokvG
   LSdPwDiYZO9nrvIcdW3KhIKJycwxVUhvGb9WTcQPj/Q+XhxSVzmCzHwLW
   aNgptzx2Gf6lK9rQ6RUhPp62Ykq1n5/4elwBpLEkXs/5J3/q8Y5wq+9cI
   yQ0ULOjoa5JIB2oHDsXdNjk8NKSARs7jlMZ0am62VrqUL9nosoRuLtd4c
   Vj1Mc74R32ESk8789nyq3pZYlQMlNgj0MeAJzOR7c874VhJq663J76/mq
   s4ucLC35BbGX/vwC0+Obsz8IQR4QqHabY5cQo77w+S6+mLUnnmOP1T3F4
   Q==;
X-CSE-ConnectionGUID: HkL/m2m6RySxe/OkimejBA==
X-CSE-MsgGUID: EDVyo6ksQCadImwrNTOpLg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6982458"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6982458"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:18 -0800
X-CSE-ConnectionGUID: sJ/AS4BhQRCBl1U0jk7bVg==
X-CSE-MsgGUID: wZo+bJSdTeuohvtCHSA2Eg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20808686"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:16 -0800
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
Subject: [PATCH 3/3] ARM: dts: aspeed: jncrp: Add host BIOS SPI flash
Date: Mon, 21 Dec 2026 23:09:28 +0100
Message-ID: <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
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

Describe the host BIOS SPI flash connected to the SPI1 controller, so
the BMC can update the host firmware.

Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
---
 .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
index 8eae2b91feac..3cdb90ff999a 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
@@ -300,6 +300,25 @@ &sgpiom0 {
 	status = "okay";
 };
 
+&spi1 {
+	pinctrl-0 = <&pinctrl_spi1_default>, <&pinctrl_spi1cs1_default>,
+		    <&pinctrl_qspi1_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		label = "bios";
+		spi-max-frequency = <25000000>;
+		spi-rx-bus-width = <2>;
+		spi-tx-bus-width = <2>;
+
+		status = "okay";
+	};
+};
+
 &uart1 {
 	status = "okay";
 };
-- 
2.43.0

