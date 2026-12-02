Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210459;
	b=DmLJtrEDpKZyCVOhsbHV8JfF++CtHlMq/OU5ME3uMQhrFCi5qtEXpA2U4PgYAqF6SATY
	 AbQrKHIbec92R02H6zi8ESgqAXHzaJDtcZyKaIsfZQ+AzxTHaI2y3qT3ZqOfRRKhexDY9
	 4cSiq96BZLoext2LAE5uMovwMddEkYgf6FmzVEwuUp++bOyNBMxfOBQqKywCL3f+IkY8Z
	 bG9k3641UIdwFcfqzptUIYtIrMhQ8Ix5H/x6rw+1n0ebngUlMDeI3/7hwS3WPfR+s/sz0
	 C5HsTO8odnIoIfKV/RTqubuRirX6sK+VrWV0imdeJ48aGgFsXSEsvWXIufBlBTwvVGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210459;
	h=DMARC-Filter:DKIM-Signature:Received:References:In-Reply-To:X-Mailer:
	 X-Lms-Return-Path:Message-Id:Cc:Subject:Date:Mime-Version:
	 Content-Type:To:Content-Transfer-Encoding:X-Original-From:From;
	bh=mtwwajPpqg/zxcqtDguf1Ns1Knn2F2De5uB/L6qRdD4=;
	b=DgK4Zk4gMznrDilbHuHUodSYw0uGIPjUjcFPV0dVDV0mDBGPnQYOKKGgIZ8edIo14+/j
	 S+mXvCZE2Yi3tOqzkzjWeW6ZRgeFIup6DqoV14kP1VKhkK1VpKll+TxSywcV07leDepri
	 7T5BZb4eck1o9Fn0auHId/ZEi9eA9eLpNnugwLYV7xVqEMwf1GWTZ3YNshR0n21U/XAjO
	 eiMjE0yAbuCfOw+OHUeAbLi8KvGQbrMjCEoUiIQIR5C5vdCAIS9Q/RQJl2Sct8HerXpD3
	 /V/OcbTPmkYOTnp2w2Ko2LxwmAP1fviFMXJerz4ZJ/ZjRFhocO7dYD9yX3IpBv2tUVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cipunited.com;
	spf=pass smtp.mailfrom=oss.cipunited.com;
	dkim=pass header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=cbhwNIXa;
	arc=none smtp.remote-ip=209.127.231.18
Received: from va-2-18.ptr.blmpb.com (va-2-18.ptr.blmpb.com [209.127.231.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A02606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A02606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=cbhwNIXa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2303200042; d=oss.cipunited.com; t=1796210453;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=mtwwajPpqg/zxcqtDguf1Ns1Knn2F2De5uB/L6qRdD4=;
 b=cbhwNIXaZ7mtFYsJ18THCDYCTibJYnDMD1ZEiw7ybumqnM2iWcNwO8EygETJv1xHlYqlwV
 AfVygErD+7J4QhBy72Q8yE3zYloB1byzdpWdv7sOw0l8pLoYDeiyAHAmd3dgKDJwXCKPa/
 kx+Ow88OMatnrtz7ZqED6FU8DrF44Gof294sdD5e/QmIy16V5tAZZoDKNL8xeERHL+TKgF
 oJuNUCbLdSTbC7xEiLuRDB0pi5XxcPzPnv6dGFHvscG95G1pXiIeJv7WbqtnPLIlcOu2Ul
 rFZMbUfPtwR9V5VmImwpciL9QVTvra2tG4LUiitgPhp/PTwqsvBgOLd+RQKiVA==
Received: from [127.0.1.1] ([1.192.71.178]) by smtp.feishu.cn with ESMTPS; Wed, 02 Dec 2026 19:20:49 +0800
References: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
In-Reply-To: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
X-Mailer: b4 0.17-dev-ce4c1
X-Lms-Return-Path: <lba+26b0fff13+888c2c+vger.kernel.org+rongrong@oss.cipunited.com>
Message-Id: <20261202-mips-ls7a-wdt-v4-4-4f98cc1fa3ec@oss.cipunited.com>
Cc: "Rong Zhang" <i@rong.moe>, "Yao Zi" <me@ziyao.cc>, 
	"Icenowy Zheng" <uwu@icenowy.me>, <linux-mips@vger.kernel.org>, 
	<linux-watchdog@vger.kernel.org>, <devicetree@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Rong Zhang" <rongrong@oss.cipunited.com>
Subject: [PATCH v4 4/7] MIPS: Loongson64: dts: ls7a-pch: Add miscellaneous clock node
Date: Wed, 02 Dec 2026 19:19:55 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
To: "Keguang Zhang" <keguang.zhang@gmail.com>, 
	"Wim Van Sebroeck" <wim@linux-watchdog.org>, 
	"Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, 
	"Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, 
	"Huacai Chen" <chenhuacai@kernel.org>, 
	"Jiaxun Yang" <jiaxun.yang@flygoat.com>
Content-Transfer-Encoding: 7bit
X-Original-From: Rong Zhang <rongrong@oss.cipunited.com>
From: "Rong Zhang" <rongrong@oss.cipunited.com>

The Loongson-7A has an internal clock source for miscellaneous
peripherals. The clock source is nonconfigurable and has a fixed 50MHz
clock frequency.

Add a 50MHz fixed-clock node with label "pch_misc_clk" to represent it.

Reviewed-by: Yao Zi <me@ziyao.cc>
Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>
---
Changes in v4:
- Move `compatible' on top (thanks Yao Zi)
---
 arch/mips/boot/dts/loongson/ls7a-pch.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/mips/boot/dts/loongson/ls7a-pch.dtsi b/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
index 1a0484fa2a96..1369f4f65a93 100644
--- a/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
+++ b/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
@@ -1,6 +1,12 @@
 // SPDX-License-Identifier: GPL-2.0
 
 / {
+	pch_misc_clk: clock-50000000 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <50000000>;
+	};
+
 	pch: bus@10000000 {
 		compatible = "simple-bus";
 		#address-cells = <2>;

-- 
2.55.0
