Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797104198;
	b=wl+vLHsHwlFn3u79yA1nJeJGz4WZh6uUGipdXIWiPyqtjk2jHUmirR4zI53doGeWChXz
	 XTmvRrhnTfKtxM8vX7WMFfBAJ9HjPaW+fv+BUp4ZOA//w0602/iAV1pavYoIDSVN6mXcu
	 gThQs548d8OgNaGfzTjJ2kidBnCJKlAPU+bq5dDht1VrFh/oW1bhy8egUxqelmEjsB8Aw
	 MWma6SE6612qbUdp3w7+iz0EStPOTwA47C3zCAymOQ0oTzoYLMn/t45rqSmUuydIYLFt9
	 ApP17qU+i0d3lMDWY8UuVrUuEKLbPLDqtYtV2XWX9cahSPCkZJp4YA5ornrH+lkyX3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104198;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KhAW/mC+mITO73ZOz76FPlwI5cKyGfvt06mv9pMHgcI=;
	b=t1me2G9/3pNNuJrwn5fUywIYcBl9DJoyDzLEyR9d53JoyStI7SjceX+QzxewW3J5wjPW
	 x9JwWqzPqwNrqxJEnpeCKOWD1VJpIsRStmNYZiKBJkqDX8HNeKPiJjIBNSNAMzZRB8l0u
	 s8cQd93MyAPTH9962EUfAOVC7XwOWBJigTXW/PRbiIC4+idLEmfcCcyoTPw0DqtkNnrnJ
	 9Fet7pBlLuD3Dv2kBKCeADiQRdAyfkufNDiTYtNRMgZr0t1rHLTCC8MbLJ/QRPHlQEht8
	 KgBfM89QQH52Qf9kZHznNpHp6qD3eViVwogr1shVcnpUAP+2yfTK40Atnz5XvFjb96Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j09Q94kO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E75606A31A;
	Sat, 12 Dec 2026 19:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j09Q94kO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797104197;
	b=b7bnMrFtsir8zrzN70Fm/HzulS197IT4qzv1u9PMKspf9VFWVGYTbgs8FCrXGYw+lVlk
	 A+xKN6N8rnb2A8TfaW67uFx5ew2p7tQ6Ui8hT7ypEkz2ckynFpYZaAbyFS65t4xVMtyjs
	 Ac9NMP22YhcfmQtvtimlqU480tiDUvf9YcMS4Yt3ZQ3OaBWnbxwVGSwAVo11LjzMvxQXQ
	 DD9lMQGwv1eTn/n/Ruv/OMiYxjuX8kX+d2t23RNOThNCe13OatIbsbJBBHqB3U1uITjRc
	 /YHtG7CC8L/m7EMmni2hngw+UjDPtUNBp+dTqXU3DBBitOL9XFw2aXl90fmQw+UEgGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797104197;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KhAW/mC+mITO73ZOz76FPlwI5cKyGfvt06mv9pMHgcI=;
	b=Z1jdBc7ZcpvobXedichJtuxGU44/Up+GPAJlyCYQA5+i/W2U+lvGSPrQXeftt4qlj99R
	 8hNI30wqf80cwHuyzDlhej/cAZVUdI8+w7FR6lqy2IfV4nH7zS230Kpg8A+kCV41mty0V
	 TWxg0KYMsRAuhYV0TAqK/WRWdzHMdQaiQcc18UJFGRSK0DSLkOWph0vTZXDpaPmgqkp+l
	 1Rf2FvUOBzdoAkSdTD1kJGckpdG45ZfHDrx5V4uRUz7jeGGUBqxb3GqFvkY7CdwEYHuWV
	 jHKtA/Atu34Redl0DJ8b4hCLrUA5Ioz7ZPiDqbCn+1s8quLJFaNejXALwrc1QNNNyVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 648811F00936;
	Sat, 12 Dec 2026 19:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797104197;
	bh=KhAW/mC+mITO73ZOz76FPlwI5cKyGfvt06mv9pMHgcI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=j09Q94kOdiBhmpADRaI3G7qbo/iun5/qiQxZDp/b9nWPEvtBCedQmHmkoqPV5+jGg
	 89UAdfwLFc48G4zP5nQKiOHCyIt5I56mnDG1VKn4uIUan3VWAr4ACxaZTlwO40OxC3
	 LHjetnD4U4WClmMRdvG2kRb4UGesRx6KmftZYLfV/Cszz6lOiPf7mCosWpYFnTrkgS
	 4tcnxpUpWh/Qpo3xWPioC8n26FdJ+R9O+K/L9JJ55P8YybMOpX973N4CinDOtnxm+d
	 qRxjp3n+9drfLE7slh8tWXEwccPUkR7ddh5zbhm9H/dI0UE7vyu5N6MzQfMMeM7UC9
	 acGSuog3Hy2Kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF96E53036;
	Sat, 12 Dec 2026 19:36:36 +0000 (UTC)
From: Etienne Tomiak via B4 Relay <devnull+etienne.tomiak.etk-conseil.fr@kernel.org>
Date: Sat, 12 Dec 2026 19:36:37 +0000
Subject: [PATCH v2] of: address: Use pr_debug() for bad cell counts in
 address translation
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
Message-Id: <20261212-of-address-size-cells-0-v2-1-2aea4f96976a@etk-conseil.fr>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4V07Zi28pKV/2FY0HYqo4SaDhKV8
 O8CunV5knvPmQRjJGRRJZOIOBJT6BfQu0TYtukvCOQWFlrqXGl5hOChcS4iMzC9ESx2HYMEowt
 VutShdwexvO8RPT0387n+Mj/MFe2w6tZFSzyE+NrSo1p3v4qSfyujAgW6zE2ms8KZVJ5wuIENP
 SN1ex9FPc/zB2HZYz7VAAAA
X-Change-ID: 20261209-of-address-size-cells-0-b2718d4defd3
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Etienne Tomiak <etienne.tomiak@etk-conseil.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797104196; l=4326;
 i=etienne.tomiak@etk-conseil.fr; s=20261209; h=from:subject:message-id;
 bh=ojCkfXHpFAnXJHKm5PirV7OeyqzMXlg7f2oWUnmz4m4=;
 b=s57LCpVlhj3ESj+kDmEI0vCHEvSVL1MRMjMXGPm1Vf/EGCAshw+L18EuHPuMWWT003QSKxmtO
 T8tLzdJYlefC2zt8M1wsYUDE0NoiV3dOGuhPK+vDij+I/qTDq3arNZ+
X-Developer-Key: i=etienne.tomiak@etk-conseil.fr; a=ed25519;
 pk=vYV2VVS7RQ0y0K/HmcwUJEhXKIHmz0OzsB1AAMifFmk=
X-Endpoint-Received: by B4 Relay for etienne.tomiak@etk-conseil.fr/20261209
 with auth_id=1812
X-Original-From: Etienne Tomiak <etienne.tomiak@etk-conseil.fr>
Reply-To: etienne.tomiak@etk-conseil.fr
Content-Transfer-Encoding: 7bit

From: Etienne Tomiak <etienne.tomiak@etk-conseil.fr>

Devices created by of_platform_populate() below a node that sits on a
bus with #size-cells = <0> have "reg" values local to that node: the
functions of an MFD on I2C, SPI or SPMI that describe register windows,
or MTD partitions below a NAND chip select. of_device_alloc() (through
of_address_count()) and of_device_make_bus_id() still try to translate
them to CPU addresses. The translation fails as expected, but the walk
up the tree reaches the #size-cells = <0> level and logs an error. For
example, on the ASUS GT-AC5300 (bcm4908-asus-gt-ac5300.dts):

  OF: Bad cell count for /bus@ff800000/nand-controller@1800/nand@0/partitions

This is printed twice for each device created from a
"brcm,bcm4908-firmware" partition, and once more when the NVMEM layout
device of partition@0 is named with of_device_make_bus_id(). Out of
tree, the Apple iPad mini 2 prints it nine times at boot for the
children of its Dialog D2089 PMIC, an I2C device.

The DT is valid. As the comment above __of_translate_address() says,
crossing a level with #size-cells = 0 means that the address cannot be
translated. When the node itself sits on such a bus, this is already
logged at debug level since commit d9c6866be8a1 ("of: kill off
of_can_translate_address"). Only the check in the upward walk still
uses pr_err().

Use pr_debug() there too. A bus with a non-zero #size-cells can also
be non-translatable, so do not single out #size-cells = <0>. The
translation still returns OF_BAD_ADDR, so device names and resources
do not change.

Link: https://lore.kernel.org/all/f4d9a3e1-bb7f-353f-44e1-501fd7985b37@gmail.com/
Suggested-by: Rob Herring <robh@kernel.org>
Signed-off-by: Etienne Tomiak <etienne.tomiak@etk-conseil.fr>
---
Testing, on top of robh/for-next:
- A local OF unittest case (not part of this patch) populates two
  children of a node on a #size-cells = <0> bus, on QEMU arm64 virt.
  Without this patch the boot log has 4 "OF: Bad cell count" errors,
  with v2 none. The device names and resource counts are the same, and
  the unittest results are the same (438 passed, 0 failed).
- drivers/of/ builds with W=1 for arm64 and x86_64 without new warnings.
- The BCM4908 numbers above come from the code and the compiled DTB.
  They are not tested on hardware.

v1 was also tested on an Apple iPad mini 2, with the OrchardLinux
kernel (7.3-rc1 based, out of tree), booted from RAM. v2 takes the same
path for these nodes; it was not run again on that device:
- The 9 "OF: Bad cell count for .../pmic@3c" errors are gone, and
  the boot log has no other message at error level or above.
- The same 11 platform devices are created below the PMIC, with the
  same names and drivers. Lockdep reports nothing.
- With dyndbg="file drivers/of/address.c +p", the 9 messages are
  back at debug level, while translating the 4 child nodes.

The analysis, this patch and its changelog were prepared with the help
of AI coding assistants: OpenAI Codex (gpt-6.2) for the first analysis,
and Claude Code (claude-opus-5-5) for this patch, the test case and the
changelog.
---
Changes in v2:
- Use pr_debug() for every bad cell count in the upward walk, not only
  for #size-cells = <0> (Rob Herring).
- Reword the commit message accordingly.
- Link to v1: https://patch.msgid.link/20261210-of-address-size-cells-0-v1-1-286b5257db40@etk-conseil.fr

To: Rob Herring <robh@kernel.org>
To: Saravana Kannan <saravanak@kernel.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 drivers/of/address.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/of/address.c b/drivers/of/address.c
index 499d37cea..f6aceaea4 100644
--- a/drivers/of/address.c
+++ b/drivers/of/address.c
@@ -560,7 +560,7 @@ static u64 __of_translate_address(struct device_node *node,
 			return OF_BAD_ADDR;
 		pbus->count_cells(dev, &pna, &pns);
 		if (!OF_CHECK_COUNTS(pna, pns)) {
-			pr_err("Bad cell count for %pOF\n", dev);
+			pr_debug("Bad cell count for %pOF\n", dev);
 			return OF_BAD_ADDR;
 		}
 

---
base-commit: 630003ff92cf170953cbdfa40408eb9b5f24363c
change-id: 20261209-of-address-size-cells-0-b2718d4defd3

Best regards,
--  
Etienne Tomiak <etienne.tomiak@etk-conseil.fr>


