Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795410;
	b=vVnSwGKHfsih9i1IAudc3spZ6+FV6K85cNAiq6QVaGXFEx/C4FPGuEPY5Wwy1oCTcgSK
	 /48rKYhQMsBxdimi65OI5g9k3dgOvLP42DhHWNL8DKDczkHznYZcA9arN+tIpwKhp93j4
	 v55hSx/UwtTE6ZoXbZEf6K0bw1stAXtgDSUe29m1wrDxoWeK6qdALMXR8ulvD4cNbQckD
	 oBZNE7tvCi/Z6iNTmTbPr6zehS7aAy3bQf4LSmRYJ4LzcjfvDNnq+JT41ImbmgIMaiV9I
	 /qp+kF+VF8AZ/1bYQrkafQLORheIO2it5Cgj1LOp1AeEG6iM4QN0hios7ZefUoFRs/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795410;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer;
	bh=y8RKVcptxdSQhv2k+Hv0hqT+hKeuxx/NcvSGgmaoljw=;
	b=kYmC+f/ryrhfi++nLbAu8RxUtw2C5ZottTyjzk6peiWk+91LAigv4N9ABD5QMF0mUB88
	 nDFtMNDmSIa04cc2T3VIbWby46EnaBIfBeN9Me6sTiIpkBuEP7bSnJ+d3krXJhqPQxI0G
	 KKRyqpYO5aiVKSFma5nMSomCGDqc9oklEAxywsBWhPbyRrg/aNf5fX4bWNOFK74MnPO3K
	 mrhF2QvO1k+DZtncUShO5N1/y9btZj7z0tFOA+HL3kAF7A8k8Z4MNCgbwxYi5Qp4R08o0
	 ikArA7xVCsfvYncbxWdYLlb0OUB41uu3/3CcrUwNC+AY1c4/vfInBRR+9hWq/uiGk5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C954606A32F;
	Wed,  9 Dec 2026 05:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C954606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 9 Dec
 2026 13:50:07 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 9 Dec 2026 13:50:07 +0800
From: Cooper Huang <cooper_huang@aspeedtech.com>
Date: Wed, 9 Dec 2026 13:50:07 +0800
Subject: [PATCH v2] arm64: dts: aspeed: Enlarge AST2700 EVB kernel
 partition to 12 MiB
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
Message-ID: <20261209-ast2700-evb-kernel-part-v2-1-b141c4948ff5@aspeedtech.com>
X-B4-Tracking: v=1; b=H4sIAA7sGGsC/4WNQQ6CMBQFr0L+2m/aIkVceQ/DopSHNCqQtmk0h
 LtbuYDLmeTNWynAOwS6FCt5JBfcPGVQh4LsaKY72PWZSQmlpVANmxBVLQQjdfyAn/DkxfjIuux
 K2zRnGA3K68VjcO+9fGszjy7E2X/2oyR/9n8zSZYMPVSqPilb1dXVhAXoI+x4tPOL2m3bvtQOe
 fjDAAAA
X-Change-ID: 20261029-ast2700-evb-kernel-part-63b3c998ea6e
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, "Andrew
 Jeffery" <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
CC: Tan Siewert <tan.siewert@9elements.com>, Vince Chang
	<vince_chang@aspeedtech.com>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-aspeed@lists.ozlabs.org>,
	<linux-kernel@vger.kernel.org>, Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
	Cooper Huang <cooper_huang@aspeedtech.com>
X-Mailer: b4 0.14.3

From: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>

The 128 MiB flash layout of the AST2700 EVB reserves 9 MiB for the
kernel FIT image, which is no longer enough. With the LZMA-compressed
kernel and ast2700-evb.dtb built from mainline at
v7.4-rc1-132-g05441d697f7f using aspeed_g7_defconfig from ASPEED's
SDK [1], and the phosphor initramfs from ASPEED's OpenBMC SDK, the
FIT ranges from 10.8 KiB under 9 MiB to 69.1 KiB over it across
GCC 13.2, 14.2, 15.3 and 16.2.

The compressed kernel is about 84% of the FIT and the initramfs about
15%. The FIT grew by 65-72 KiB from v7.2 to v7.3 and by another
85-98 KiB up to the build above. Removing glibc libraries that the
initramfs binaries do not directly link against could save about
160 KiB, although this has not been validated. Even with that saving,
only about 90 KiB would remain free in the worst case. The mainline
builds also lack some drivers enabled by the SDK configuration, so
further upstream driver support may increase the kernel size.

Grow the kernel partition to 12 MiB, which leaves about 2.9 MiB of
headroom in the worst case above. Take the 3 MiB from rofs, which now
starts at 0x1020000 and shrinks from 82.875 MiB to 79.875 MiB; the
EVB rofs image from ASPEED's SDK is about 38.4 MiB. The end of rofs
remains at 0x6000000, leaving the u-boot, u-boot-env and rwfs
partitions unchanged and preserving the location of persistent
data in rwfs.

The 9 MiB layout matched ASPEED's SDK when it was added in
commit e77bb5dc5759 ("arm64: dts: aspeed: Add initial AST27xx SoC
device tree"). The SDK moved to this 12 MiB layout in August 2026
[2][3], so the device tree again matches the images ASPEED provides
for the EVB.

Link: https://github.com/AspeedTech-BMC/linux/blob/76457d3afe2bd4022ca82dd9eb8fc48b84f0e9ab/arch/arm64/configs/aspeed_g7_defconfig [1]
Link: https://github.com/AspeedTech-BMC/openbmc/commit/f6671e0eb6a2c542bf3162df7c69906df7b301b7 [2]
Link: https://github.com/AspeedTech-BMC/openbmc/blob/438e761ed38644b77ba704c984cb607649bf2724/meta-aspeed-sdk/meta-ast2700-sdk/conf/machine/ast2700-default.conf [3]
Signed-off-by: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>
Signed-off-by: Cooper Huang <cooper_huang@aspeedtech.com>
---
Sizes were measured with aspeed_g7_defconfig plus olddefconfig,
"make Image.lzma aspeed/ast2700-evb.dtb", and mkimage with the same
initramfs for every build. Full results:
https://lore.kernel.org/r/20261116051541.3503805-1-cooper_huang@aspeedtech.com
---
Changes in v2:
- Explain why 12 MiB and why the space comes from rofs.
- Add measured FIT sizes, the kernel/initramfs split and growth to the
  commit message.
- Describe the SDK layout history correctly.
- Rebase onto the current aspeed/arm64/dt branch.
- Link to v1: https://lore.kernel.org/r/20261029-ast2700-evb-kernel-part-v1-1-e6f52742c575@aspeedtech.com
---
 arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi b/arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi
index b54915f06efd..f54d53077538 100644
--- a/arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi
+++ b/arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi
@@ -16,12 +16,12 @@ u-boot-env@400000 {
 	};
 
 	kernel@420000 {
-		reg = <0x420000 0x900000>; // 9MB
+		reg = <0x420000 0xc00000>; // 12MB
 		label = "kernel";
 	};
 
-	rofs@d20000 {
-		reg = <0xd20000 0x52E0000>; // 82.875MB
+	rofs@1020000 {
+		reg = <0x1020000 0x4fe0000>; // 79.875MB
 		label = "rofs";
 	};
 

---
base-commit: c127302e0cd4e2c063146ecb827472a0f16b8732
change-id: 20261029-ast2700-evb-kernel-part-63b3c998ea6e

Best regards,
-- 
Cooper Huang <cooper_huang@aspeedtech.com>

