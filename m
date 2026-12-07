Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631053;
	b=DA8wKGqqYZwLaUDUOtS/d2EXtqAaKoe6NsuWAFbpwMeiHqu5cbB8nFv/MkNmD+MHNgPU
	 7Ub0/A89wi4NTaocVzm1De/yUhlUfgx08Vexp3nXyd8wzu9sZQeJ6VvwVFA4l/DgSS3iu
	 y+cPmGyyjDgE3fwBB8ZuBSNlCMfX2Kc2oA1sa2W+VvMIhKeQcXreWUOsFTt1ptI5U1kjn
	 Qqw/0QwMdggntzJUFXkhpYuShAp8QG3ge8sO4U+tlV8iMm5ef5DLfG8Ed6yPRlVahL/QN
	 yZGaCtzISvtLsAjvet9SU+ZrgBDG63AJiEgVJXarFtHYrSEwH2bNpTpa5mOgU7W8kWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631053;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=XKFCPtY/rD04AVxy176GvxubYnbRzQdv/QT3Kn7AdXo=;
	b=jYPffrgcA37Y8woHIhLfDACucLYAsV67dkTx40Vg3zA/Y08xt4aFhhln3q9/vF+Mt+2t
	 IK7oRTvdRYxAkcPiS8YR0va6sfXGsOBVwNWyyNArztY6gC+m4BBKKVpTTX3vNWPR/1ZmD
	 izYcLAZY4cMBuPTGsC57w8w205w2RkbbtqKDAbBStiMJ2DPbBHNkMsPEdCfikjF2b+dCQ
	 SzymhmktZwNDguEtkOB4Y1RU5+43wK/f/RXVLKp12/Z1ek1FDzAV109Te/cYm1/s75fXJ
	 /gUcxE4qBFn2wrBYDqwtg67aDzOgaHVIQDNk5KySsDkPxOj7TtZNoDno5zUsTF7Y8jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=HHXWp9l+;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=SdUZBGjT;
	arc=none smtp.remote-ip=23.251.234.50
Received: from e234-50.smtp-out.ap-northeast-1.amazonses.com (e234-50.smtp-out.ap-northeast-1.amazonses.com [23.251.234.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337FB606A31D;
	Mon,  7 Dec 2026 08:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=HHXWp9l+;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=SdUZBGjT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1796631052;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=AiTAh8A0k5lDpV2258uJsOWAMPvsHfazIyRhu3z2Gn0=;
	b=HHXWp9l+ion9S6+D4kpWYHXTFsL2NDldLSzBhhE9iocSM83eQeS/oGPPQDSgm/Ri
	jQBvO1jk59mSjZbaEQfVZiA4DcjLMusvts+HdV8mb+cLabWkA5cQIA9tWwGVYwiGKOp
	dUZgB7eIJ3J5ZsqG4C592dnetnfo7aELo64WIyms=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796631052;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=AiTAh8A0k5lDpV2258uJsOWAMPvsHfazIyRhu3z2Gn0=;
	b=SdUZBGjT+NLhhC7YsMdbuyBBBV47sLdY1uax3KPFUW2x4uafqTJ7XzZ+VsS3oFev
	+2Dgg2RgpnN6LyD8tzYNbgCxPj+JKLKZA5Qi9U4UEcGn9y1wfEMjnJtS2KWolKil61o
	isNq42SNpW8SGAYqMadwNLWb4qheEPai7IUE2DOA=
In-Reply-To:
 <010601a24f88001b-f0eb73dd-860d-4126-9f20-42ef26134a1f-000000@ap-northeast-1.amazonses.com>
References:
 <010601a24f88001b-f0eb73dd-860d-4126-9f20-42ef26134a1f-000000@ap-northeast-1.amazonses.com>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: andersson@kernel.org, konradybcio@kernel.org
Cc: daleyo@gmail.com, abelvesa@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: Add the ten-core Surface Laptop 7
Message-ID: <010601a24f8e3e28-f3a76c20-7626-424a-a6c5-0cd96b017ae0-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 7 Dec 2026 08:10:51 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.07-23.251.234.50

The 13.8-inch Surface Laptop 7 ships with either an X Elite or an
X Plus processor. On the X Plus unit the twelve-core tree causes
PSCI CPU_ON to fail for MPIDRs 0x10300 and 0x20300. Linux leaves
both CPUs present but offline.

Select the SoC description in the =
individual board files and share
the Romulus wiring. Build a regular and an=
 EL2 DTB for the Plus
using the ten-core X1P64100 topology.

Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
Tested on the 13.8-inch X =
Plus with the downstream Surface drivers
and EL2 boot setup. All ten =
expected MPIDRs are online, and a Linux
KVM guest ran userspace on both =
vCPUs. The regular and EL2 upstream
DTBs build and pass the board schema =
check. Both Elite models produce
byte-identical DTBs before and after these=
 two patches.

 arch/arm64/boot/dts/qcom/Makefile                 |  2 ++
 ...oft-romulus.dtsi =3D> x1-microsoft-romulus.dtsi} |  1 -
 .../dts/qcom/x1e80100-microsoft-romulus13.dts     |  3 ++-
 .../dts/qcom/x1e80100-microsoft-romulus15.dts     |  3 ++-
 .../dts/qcom/x1p64100-microsoft-romulus13.dts     | 15 +++++++++++++++
 5 files changed, 21 insertions(+), 3 deletions(-)
 rename =
arch/arm64/boot/dts/qcom/{x1e80100-microsoft-romulus.dtsi =3D> =
x1-microsoft-romulus.dtsi} (99%)
 create mode 100644 =
arch/arm64/boot/dts/qcom/x1p64100-microsoft-romulus13.dts

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/M=
akefile
index 88230c4e00..14beea4b65 100644
--- a/arch/arm64/boot/dts/qcom/=
Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -521,5 +521,7 @@ =
x1p42100-lenovo-thinkbook-16-el2-dtbs	:=3D x1p42100-lenovo-thinkbook-16.dtb=
 x1-el2
 dtb-$(CONFIG_ARCH_QCOM)	+=3D x1p42100-lenovo-thinkbook-16.dtb =
x1p42100-lenovo-thinkbook-16-el2.dtb
 x1p64100-microsoft-denali-el2-dtbs	=
:=3D x1p64100-microsoft-denali.dtb x1-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	=
+=3D x1p64100-microsoft-denali.dtb x1p64100-microsoft-denali-el2.dtb
+x1p64100-microsoft-romulus13-el2-dtbs	:=3D x1p64100-microsoft-romulus13.=
dtb x1-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+=3D x1p64100-microsoft-romulus13.=
dtb x1p64100-microsoft-romulus13-el2.dtb
 x1p42100-microsoft-sp12in-el2-dtb=
s	:=3D x1p42100-microsoft-sp12in.dtb x1-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	=
+=3D x1p42100-microsoft-sp12in.dtb x1p42100-microsoft-sp12in-el2.dtb
diff --git a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus.dtsi =
b/arch/arm64/boot/dts/qcom/x1-microsoft-romulus.dtsi
similarity index 99%
rename from arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus.dtsi
rename to arch/arm64/boot/dts/qcom/x1-microsoft-romulus.dtsi
index 9f45ad9305..d364596fd8 100644
--- a/arch/arm64/boot/dts/qcom/x1e80100=
-microsoft-romulus.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1-microsoft-romulus=
.dtsi
@@ -9,7 +9,6 @@
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
=20
-#include "hamoa.dtsi"
 #include "hamoa-pmics.dtsi"
=20
 / {
diff --git a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus13.dts =
b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus13.dts
index eb7580dd96..78ca7048de 100644
--- a/arch/arm64/boot/dts/qcom/x1e80100=
-microsoft-romulus13.dts
+++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-=
romulus13.dts
@@ -5,7 +5,8 @@
=20
 /dts-v1/;
=20
-#include =
"x1e80100-microsoft-romulus.dtsi"
+#include "hamoa.dtsi"
+#include "x1-microsoft-romulus.dtsi"
=20
 / {
 	model =3D "Microsoft =
Surface Laptop 7 (13.8 inch)";
diff --git a/arch/arm64/boot/dts/qcom/x1e801=
00-microsoft-romulus15.dts b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-ro=
mulus15.dts
index 4751ad9b51..48647c0645 100644
--- =
a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus15.dts
+++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus15.dts
@@ -5,7 +5,8 @@
=20
 /dts-v1/;
=20
-#include "x1e80100-microsoft-romulus.=
dtsi"
+#include "hamoa.dtsi"
+#include "x1-microsoft-romulus.dtsi"
=20
 / {
 	model =3D "Microsoft Surface Laptop 7 (15 inch)";
diff --git a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-romulus13.dts =
b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-romulus13.dts
new file mode 100644
index 0000000000..933f93d0b5
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-romulus13.dts
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026 Jizhou Tong
+ */
+
+/dts-v1/;
+
+#include "x1p64100.dtsi"
+#include "x1-microsoft-romulus.dtsi"
+
+/ {
+	model =3D "Microsoft Surface Laptop 7 (13.8 inch, Snapdragon X Plus)";
+	compatible =3D "microsoft,romulus13-x1p64100", "microsoft,romulus13",
+		     "qcom,x1p64100", "qcom,x1e80100";
+};
--=20
2.53.0

