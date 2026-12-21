Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887956;
	b=X4/GNfy05isGI1RPfp1NjNX7FJXyvsaish/sRs+w8FYQAb1ZyOUEX+VjwcfQhf25mJDa
	 ZVUSDldhzCbWYGUUrr+YX9SRNqVaLK/+qdRHUbrAatmgwHjT1J6th6XJ6RbYcWM3dKxa6
	 qtxj3DIyfdC+4tzdXc0p0yGvIuD2TZFHxCdURUJlftMbMqipphvpHEvWfNVi1kO9iZnHQ
	 YPSf3tTB0hZwYscFhrjA48hJevuWXubfMwbw+sF7pTdyHtzQ1Wt6gUApjpsPHMHigWol6
	 sNYS8SXBXcW0OLesRoNPwpFNptMHFGLtloIe9sNZsHQCNuo1UZAvMfhAv/KuGXBxSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887956;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Organization:Content-Transfer-Encoding;
	bh=TZNNPaIN+1Y7mrDOps2jvDqiq+61l7/CORzB7PJ5HFU=;
	b=jGP2zcuaW2BnYvPEWjk29MZvVRyOm1N8No7h1yyGku6uzwo0a9YDQAvj+nzPy19SQeKd
	 HXu1uHn1R14muhJoCxKoBpuRgiqGUF2ZGxXBbGh4SJ1e5Fmg65vasuU51iRfRL+8lNOQ5
	 Mpp01zbamwIYsEdswuP/dOsbrwJwHG38BT9e5s5UOo373kCtIy40/u02HeWH5wjpzCfyc
	 3ZnKMU2z+wWbET9FXjUlfEoXOVSO/WAv3+G86JVR0aUwOj+CwbziyCNWjBFDt0FneLVSt
	 A5Fjtl4auKzkwy21AUmDxB/hdR9A50Nk9Fr97XTsJ8IzaaT88eoowrQEMrzUbBW+LBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gXyQzuFX;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9851B606A334;
	Mon, 21 Dec 2026 21:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9851B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gXyQzuFX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797887955; x=1829423955;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=TZNNPaIN+1Y7mrDOps2jvDqiq+61l7/CORzB7PJ5HFU=;
  b=gXyQzuFX5uj8bq6oyGv4aswY/YDKS+KeYu1ZbCgDx8wo+JlZi+dmQxwe
   BiCCxKajXfpjcAgw+iQoC4hJpYridAFzttd5RoowiopnhkfX+GcLm2WJX
   JAoh/tMcHl3nY00aFKIHwVEGQfL+PNw6HMW91YyB0YhjQe4e8H9s+ggKl
   v0BeEOkXirSfZDm6E6aSzq4MtmF9R40oX0EUFydhLPRTJ2tWGBEhWAwFH
   kTD3hhsjuTacAwLQPeBAdaQSKuVYaHrM9IMWpXYK2zmOpgobDge0+mrm4
   YQjRszSYqVQ7hiTBxDoeXjobwsFM47FY63pTloLnoYs825eZwvBR+DmWG
   w==;
X-CSE-ConnectionGUID: Z9K4DowzR+SHUrHFaFOzGQ==
X-CSE-MsgGUID: pBoHI3ZWTkWC8nNQ9cq+Ag==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6982451"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6982451"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:15 -0800
X-CSE-ConnectionGUID: ofgMDlvKQNWbnpPsjZGjUQ==
X-CSE-MsgGUID: KBaDzfOQRqGfmBjIDTkpVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20808659"
Received: from gklab-103a-129.igk.intel.com ([10.91.103.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 13:19:13 -0800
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
Subject: [PATCH 2/3] ARM: dts: aspeed: jncrp: Enable video engine and USB virtual hub
Date: Mon, 21 Dec 2026 23:09:27 +0100
Message-ID: <81e0bb10a1db226ab0b0f08d24c249b8ed14835c.1797890769.git.dawid.glazik@linux.intel.com>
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

Reserve 32 MiB of CMA memory for the video engine and enable the video
engine and the USB virtual hub, used for KVM over IP.

Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
---
 .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
index 1e85a22c2a33..8eae2b91feac 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
@@ -41,6 +41,19 @@ memory@80000000 {
 		device_type = "memory";
 		reg = <0x80000000 0x40000000>;
 	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		video_engine_memory: jpegbuffer {
+			compatible = "shared-dma-pool";
+			alignment = <0x01000000>;
+			reusable;
+			size = <0x02000000>; /* 32M */
+		};
+	};
 };
 
 &fmc {
@@ -312,3 +325,13 @@ &uart5 {
 &uart_routing {
 	status = "okay";
 };
+
+&vhub {
+	status = "okay";
+};
+
+&video {
+	memory-region = <&video_engine_memory>;
+
+	status = "okay";
+};
-- 
2.43.0

