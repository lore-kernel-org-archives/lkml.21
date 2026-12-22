Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958309;
	b=2wEpsUS0bsBuOtfyX05iZpOfFlYPAUvORlCMH2IWTlvioNqHPARAHj9v3+p03BIAZHSK
	 2jWd/l4bFS8+RO0e9J2SPwnP90HwNM3pZbqADD20zHVQJSDLG1ITR6q7yHy6usNOfewxE
	 d1UmVXLGS+tt6mgyVBKuNrHfznzf7sGFzTSAFsR7U91LGRu1rQGMkpoIauE3xcMRtmAPb
	 GEpoy1xgLH9NI1pW60MJ8iEAiVhcAw01sCX1gmi8YgBVbso7JA9np9HKA2f1wAO+cuBwS
	 wAD5pX/ZkN+U6sdOHjveBb5BkBzbE2mr5/Cnuums/IaTt9x8Us0Qtpwbs6fVo7eZodg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958309;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=H0rbbjP/HmzYfFBkmcgHy61hqfMJ5swLYJBhfhtB7p0=;
	b=aLAIJ8D30AFiCFCC5hp8mMGihqWynvVSH62UMCuHz6knSOUlHN7lcnYWwviPpC/6GD3n
	 01TxnoPS53boY73uIYQXlZsocdk7okBLXV12kFfva6FFsEnjfnarC0FXbUMEATN30rJxs
	 hvDt8hX3PbTiwyVmImnfMpjb7raHoM05IQ5Al+3dPtg4xr7t62Zr39vt/PF81AZypZyoD
	 zlUScxL85ISBRP8FI4qx7h2IWxloPK0jIvEonR2n2Pvs2IvlXjSTBpPT6sYiuDao/530v
	 MT0wqabCGaLAXtxu5EFVoxalQYRWqeHtBklIrR29omrXQsy7IuWbRmiXQrLdSoLHyAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=jyQ5ivrZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=q9MyQmDP;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3AA606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B3AA606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=jyQ5ivrZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=q9MyQmDP
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id CBA6F1D000E1
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:51:47 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 11:51:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm3; t=1797958305; x=1798044705; bh=H0
	rbbjP/HmzYfFBkmcgHy61hqfMJ5swLYJBhfhtB7p0=; b=jyQ5ivrZMAKzb0iJOC
	p9SlGlAulb1f9RSMYHMCrG1r2TuMlzp5lnWNqHVPAXj5oTsT9wA8zJFMUk4btlNp
	DhhM9NigjD8c1jrCI3uzmF+YTzzkGEe1AI65gUlXMuCEvKz1CuytEWaugxURKRvM
	NrKIF8kOVEQJLXZy2Y22HaYOMX3vlIBkwD146UdZ8TZJyNPzzVtwkfkCBHdcPhsE
	XzOwwNAkMNJierLFeXOd0X6XUIp6jI+tDgIgbiPaR9FSAuo9u7i8KHC0AY66vFFd
	njNFLhOITkfX2AUA7E39tTn7J6KYipWhZ0r9Sjr1BBb6lhIacsReRTo8nPs6UOWg
	JTlw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797958305; x=1798044705; bh=H0rbbjP/HmzYfFBkmcgHy61hqfMJ
	5swLYJBhfhtB7p0=; b=q9MyQmDP6Og/TEb/O1X1eSQNXTarzL6y1iJBpIj74iIe
	wW6WZLlLvrNggb25sE2UwIVz/396M4ZUzaTXT8rJLWF6hW0VbPbtM0FLD0RfSGfd
	T7FTJpKqmRqWbc0T/K8F9ceL2EApdob4l/l7/X2Vt10autElE7frZ7+ErFQtxEoY
	NfxjFfUTK2R7HgigBptX58pAn7pw3uTstLwa2cPN8UDviEWcRc3l5Au/VE4CxNgb
	HjxDa4bLkOdGvyccqyczsxoxM+R6IZ1cgA7Hb+VEunXT4jjtAgqvS+93GcAGdNn6
	iKCdkNTXjVvQPx3S+ZLQRoFvrSoftMg+Zm3M+z3v7A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797958305; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:XQ//oNS/eHHuTzTjmIbbfpi02+8iaU/mMZXgr1qVQwXtnQK
	CgkuX5UFSV7ztYl4/KoE6S5DP4hUfnjGQSGtePSf+IDhTYOFti3h1lgXdXAIMGWR
	jkUV1B64v2BxpdJzJd4z9/64pHp3KIl010Bj48r7Y/0UIpNdybqyiRl+p/xgsEgy
	49Ba88hNqMkj3U8HmKpx3eYkkAFAAqTM/nnn1bQd7gtke4AcwyXageClNHRBMiOX
	KxqFh67sXyLyzRYk8GrBShEy4ossalEaPwN/SmVd46QQY04u8nsFHoDIouNwGxwR
	8DyxxcfCO1LVqJ/rOQPsIHoR1bsceRFC03yIwXw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:VGpP+GFdEEEISzrtbyvrYUXhDfMN/S/d83fDw7Eal4Y=:ZJt8Q4T62gH+wdL939HLVoNVJtjMJfTs4Pyl+ZR7fx8=;
X-ME-Sender: <xms:nqoqa5n5yxd5hG2XvDWDEB2Lbh3URlrCyElW1ba-cJilEd3TFJpJVw>
    <xme:nqoqa_qPswZNe_swFZspkqauoBykQT3tlcVy6Kza8ZPiiXjNRj0qGC2Ej7c-2U7pZ
    kTqoS3_fFCzgiUv7Lg7cnWXOTrHQK65ydkuLXbE_4JbIU2HI1RkhDI>
X-ME-Proxy-Cause: dmFkZTF2MgDLEnD69sRAzfSENPc7/DqQT/1zwF6cUOMkiztMUKHaq55G1wYmU8J9uDxBQQ
    iwGdcaHdDTcoJ4gRVoNy38jTow1nj0S88KTfty0H5Zo8PJ1M2cuOuMfQb3m0az+y2Sh3vN
    mOvXXiWETHOuKwBSTwXj9vINurhsNL3wxQXQ0vAVQxEFtfDV2CMer3JX1pumBpd0c4jfWF
    tPGYE1k0Naa33k5fXY358ASSav07smiMRRRUUSaH+9taxYaGQlWaQBrS08XFcmix/KGZ3q
    KJeVBWGSjIzapO9+F96LFJwqkmDp9R70L8iBjdEMG7nExZznActl3Kmmo3bzchTdT1QJHy
    QMQVYaJWUVv2i6C034oErduUeC496fDe8PWDGYRtEE2Bc+n09PkZ+8EGlJXiP15GsyeQDN
    pIQL6Hp5XOFT5GHYhLMMPB//rQSnZ0r4Tgoj6vbBAxFc3rXdCOKZKuE9AeqDWL3nNfi6x/
    Zpq29D9ck+mXjOiyOEs5MtxmUt6Cal4JZ/+XNaXqCjVz3f5Wo/mY6tiD+LY/UGd3fJOwcA
    pms1irDyjI6sc26ZeOLUD0JOIQMwdpMVq2pxiA8/h86AfqiSBpi4yIaSyrRvTgasLcsgKa
    u1P6gRHxPzYFva9fJp2KLterzHz/RGefm7tYCG4adBQ7dpAt1ECGktAIuUgw
X-ME-Proxy: <xmx:n6oqa7TUNbmeflCcIF78cqvpPujaMRVJsSU7_jpUS1_bIToEVYkT8g>
    <xmx:n6oqazovIoLE5PJI_dsZVA1qP1ZDEN32WzDFmmpDD4JV0zGKqxwf8Q>
    <xmx:n6oqa5LKhpdMgJz-VBOm1gHclV41IYe5S2T1OFjyzTsoEbJoudnSCA>
    <xmx:n6oqa2qWnH7p5fXJxZxBKk4tKHd7muZrWdt7tlNFOcZpaL03Wd4ApA>
    <xmx:oaoqa94F-_ylkw6FkjvMCTDLaO-E9q3po2kpP3EQLkAvmNM-LJ9CLXtt>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4FB5832A00A1; Tue, 22 Dec 2026 11:51:42 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A61n2xjKcil-
Date: Tue, 22 Dec 2026 17:48:43 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 soc@lists.linux.dev
Message-Id: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
Subject: [GIT PULL 0/5] soc updates for 7.5
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Linus,

This is a large update from the SoC tree, about 50% larger than the
7.4 cycle that was already the largest of the year to that point.
In total, we have 1811 non-merge changesets, and 111971 lines added
but also 72595 lines removed.

As usual, the majority of the changes is for arm64 devicetree updates,
but the RISC-V and 32-bit Arm changes are also larger than usual. We
have added two new 32-bit Arm SoCs, ten 64-bit Arm SoCs and four 64-bit
RISC-V SoCs. All of the added RISC-V SoCs are in completely new product
families using new CPU cores, which is an unusual coincidence but does
highlight how different those two ecosystems are.

The largest single change is the removal of most of the remaining
arm32 board files as well as the platform support for the NOMMU and
ARM1136r0 based SoCs, which have all been deprecated in the summer
for being unused.

We previously did this in linux-6.3, which took the number of machine
definitions from from 191 to 28 and dropped 93000 line of architecture
code. linux-7.5 now reduces it further to just 7 board files and drops
another 54000 lines, with further driver and architecture code cleanup
already scheduled as followups.

There are unfortunately a few more conflicts between the soc tree
branches than I would have liked, as some contributions have been
less careful about splitting their contents along the lines of the
usual branches. There are also a few conflicts between the code
removal and patches going into other branches. As far as I can tell,
all of the conflicts have trivial resolutions.

The most active developers by number of patches this time are:
     50 Rosen Penev
     47 Francesco Dolcini
     45 Linus Walleij
     39 Krzysztof Kozlowski
     32 Waqar Hameed
     31 Yureka Lilian
     28 Konrad Dybcio
     24 Frank Li
     23 David Heidelberg
     21 Stefano Radaelli
     21 Rob Herring (Arm)
     21 Igor Velkov
     21 Chen-Yu Tsai
     20 Leonardo Costa
     19 Shawn Guo
     17 Henrik Grimler
     16 Sebastian Reichel
     16 Peng Fan
     16 Kathiravan Thirumoorthy
     16 Ernest Van Hoecke
     16 Biju Das
     14 Shengjiu Wang
     14 Neil Armstrong
     14 Lad Prabhakar
     14 Arnd Bergmann
     13 Vaishnav Achath
     13 Joachim Eastwood
     13 Bartosz Golaszewski
     12 Cristian Marussi
     12 Abel Vesa

The overall dirstat is
   0.4% Documentation/arch/arm/
   1.0% Documentation/devicetree/bindings/
   0.5% arch/arm/boot/dts/arm/
   3.1% arch/arm/boot/dts/aspeed/
   0.3% arch/arm/boot/dts/broadcom/
   4.9% arch/arm/boot/dts/nxp/imx/
   1.1% arch/arm/boot/dts/nxp/lpc/
   0.3% arch/arm/boot/dts/qcom/
   0.8% arch/arm/boot/dts/rockchip/
   4.5% arch/arm/boot/dts/st/
   1.7% arch/arm/boot/dts/ti/omap/
   0.6% arch/arm/boot/dts/
   1.4% arch/arm/common/
   0.9% arch/arm/configs/
   0.5% arch/arm/include/asm/hardware/
   1.0% arch/arm/mach-dove/
   1.3% arch/arm/mach-footbridge/
   1.0% arch/arm/mach-mv78xx0/
   4.7% arch/arm/mach-omap2/
   2.7% arch/arm/mach-orion5x/
   2.7% arch/arm/mach-pxa/
   2.6% arch/arm/mach-sa1100/include/mach/
   2.1% arch/arm/mach-sa1100/
   1.3% arch/arm/plat-orion/
   0.9% arch/arm/
   1.3% arch/arm64/boot/dts/allwinner/
   0.4% arch/arm64/boot/dts/altera/
   0.3% arch/arm64/boot/dts/amlogic/
   3.9% arch/arm64/boot/dts/apple/
   5.7% arch/arm64/boot/dts/freescale/
  27.4% arch/arm64/boot/dts/qcom/
   0.8% arch/arm64/boot/dts/renesas/
   3.8% arch/arm64/boot/dts/rockchip/
   0.3% arch/arm64/boot/dts/st/
   1.6% arch/arm64/boot/dts/ti/
   0.3% arch/arm64/boot/dts/xilinx/
   0.7% arch/arm64/boot/dts/
   0.3% arch/riscv/boot/dts/spacemit/
   0.3% arch/riscv/boot/dts/tenstorrent/
   0.7% arch/riscv/boot/dts/ultrarisc/
   0.3% arch/riscv/boot/dts/
   0.3% drivers/firmware/arm/
   1.1% drivers/firmware/xilinx/
   0.4% drivers/firmware/
   1.0% drivers/platform/raspberrypi/vc-sm-cma/
   0.4% drivers/reset/realtek/
   0.7% drivers/reset/
   0.5% drivers/soc/qcom/
   1.3% drivers/
   0.7% include/dt-bindings/clock/
   0.3% include/dt-bindings/
   0.4% include/linux/
 1840 files changed, 111971 insertions(+), 72595 deletions(-)

      Arnd
