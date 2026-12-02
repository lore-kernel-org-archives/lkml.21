Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210452;
	b=dgF0LizX+tVuR4j7M1pj/gbCHt+uedrcoUWIqEIgXE696GD7s1Nvt1JPT7Rni15MNOzm
	 vZM6REbj0yabe7vWpN3jj1++AdNWbIuO6ejKwSS61/KODX4oTDUl0j9oX3u0+ah3o78Np
	 Ym2kM+o2/j8NMNTQ+W2rVpChYscYtF7xrFMSQ5ccxbWCoR4ay1sz3Fc+5PjM/PSyo3u0Z
	 5jyce3pgNA1kz3C/TqDEoq89FNxC007U+JNGC64hJvswjjH/bxzW7LA3KaKGcDUhbF3oQ
	 zoEUqbD7+o/hy1CcswidftafqFFZkeDRuycO+NVK8f6dSr5DdaFp3Qqbor+R7Ph9kFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210452;
	h=DMARC-Filter:DKIM-Signature:Cc:X-Original-From:In-Reply-To:Received:
	 Content-Type:X-Mailer:From:Message-Id:X-Lms-Return-Path:
	 Content-Transfer-Encoding:To:Subject:Mime-Version:References:Date;
	bh=haS4pNMIbV0FeZB0f+udav1mKC4zCxBB23/t2ZQ+5w0=;
	b=JrmIIue7Q3Bg+lRa23BXMB8f6J+zxCgf9901Wna4aRwg+FzvENVuJjDjTB2pxpacF8Sx
	 I5nPBR5H5LMMLaNw9cPjxi2hf7jAoHxoGY7HD5WeK538DkTCmJccW6MQnkT4kFqJxlz5Z
	 udldkWjAZj63wFZUE6BK3CkXE/i1cIkA6IlAIsVIIwOygBNeFTwBRLkDdt8nfkGyl2yts
	 noJxu4OzHv6GY0baRrC3zzYkwTR4Ejh/dRLNQxAsnY6Z/pYwtZp0rfcimo5/0E9pa/vnW
	 67JWA/+R108LUBeoaRBSlScIz02X5w1ahYKUk8Q7/BOudzlUUyM39vDTBbOrTuoh61w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cipunited.com;
	spf=pass smtp.mailfrom=oss.cipunited.com;
	dkim=pass header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=lgJI89U9;
	arc=none smtp.remote-ip=209.127.231.55
Received: from va-2-55.ptr.blmpb.com (va-2-55.ptr.blmpb.com [209.127.231.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE13606A680
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE13606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=lgJI89U9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2303200042; d=oss.cipunited.com; t=1796210448;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=haS4pNMIbV0FeZB0f+udav1mKC4zCxBB23/t2ZQ+5w0=;
 b=lgJI89U9+TUxUNbUYXdVsChB+sRIpA152jjdZDBukxV6yX4i6UV4ueJGz/dFw/0MbPGgnO
 NaLsqeeWkgli63G5+zWGqfFUUkRzgvTS8SrvmmGZPrNaYZRWoa0FrVsw89us2ZTcx9QCKU
 btghTSDpQ4dr/dyrfxC8i8/LnFeJpjiff3QLS38//veTXYa5jGs0vSpTztmB4otmwXlvaz
 iWckWq/Sbktl7BiWFbHp1rfvGhU73SKQMIZh6lluLAd8IR2L9vLUI9P8Ww9wxk9ji5PbF5
 S+IgEMo236PPNlXCn1mPjILBkwxVKuUA7NhF6JqlLEBoFalmWfHr64NiR0lWfw==
Cc: "Rong Zhang" <i@rong.moe>, "Yao Zi" <me@ziyao.cc>, 
	"Icenowy Zheng" <uwu@icenowy.me>, <linux-mips@vger.kernel.org>, 
	<linux-watchdog@vger.kernel.org>, <devicetree@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Rong Zhang" <rongrong@oss.cipunited.com>
X-Original-From: Rong Zhang <rongrong@oss.cipunited.com>
In-Reply-To: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
Received: from [127.0.1.1] ([1.192.71.178]) by smtp.feishu.cn with ESMTPS; Wed, 02 Dec 2026 19:20:45 +0800
Content-Type: text/plain; charset=UTF-8
X-Mailer: b4 0.17-dev-ce4c1
From: "Rong Zhang" <rongrong@oss.cipunited.com>
Message-Id: <20261202-mips-ls7a-wdt-v4-2-4f98cc1fa3ec@oss.cipunited.com>
X-Lms-Return-Path: <lba+26b0fff0e+63cc74+vger.kernel.org+rongrong@oss.cipunited.com>
Content-Transfer-Encoding: 7bit
To: "Keguang Zhang" <keguang.zhang@gmail.com>, 
	"Wim Van Sebroeck" <wim@linux-watchdog.org>, 
	"Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, 
	"Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, 
	"Huacai Chen" <chenhuacai@kernel.org>, 
	"Jiaxun Yang" <jiaxun.yang@flygoat.com>
Subject: [PATCH v4 2/7] MIPS: Loongson64: dts: ls7a-pch: Add missing #address-cells to pic node
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
Date: Wed, 02 Dec 2026 19:19:53 +0800

The pic node of Loongson-7A lacks an #address-cells property, causing a
lot of dtc warnings about them falling back to 0.

Add the missing #address-cells = <0> property.

Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>
---
This series will modify ls7a-pch.dtsi here and there, so I fix the
pre-existing warnings to make me more comfortable.
---
 arch/mips/boot/dts/loongson/ls7a-pch.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/boot/dts/loongson/ls7a-pch.dtsi b/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
index f304f99946f1..71d4c882d3f6 100644
--- a/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
+++ b/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
@@ -17,6 +17,7 @@ pic: interrupt-controller@10000000 {
 			interrupt-parent = <&htvec>;
 			loongson,pic-base-vec = <0>;
 			#interrupt-cells = <2>;
+			#address-cells = <0>;
 		};
 
 		lpc: interrupt-controller@10002000 {

-- 
2.55.0
