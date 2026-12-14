Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284148;
	b=M4JKcg3TpF73LzQLUIbQcU1eIFu1tChg63+X6/AZzXwzl/4bkOQ2FXme/X6uFxhA1Txu
	 x08VLPvnCBqgIPybsBfF4/bxj0VX+qVO9o2avdaVcdjdm7+qcdnqDkfiGFJcbO+HFnij4
	 5nFdkH9PevThXDZmnRMAZHHDXA5UMAniV/TbP6tx/iUPUxktCS7uBeAcQtDgNAAC/I5YE
	 R/wesyRCLPvNFqUeFjDBj3Ga9P82BpuzOTOtPgHxHr/frp3ESgCEBSgD5rx5lS2r89YbA
	 3vwcdI1AAyOwecqoHe4fHSx07pLUWgOHdb7UEZ8DpoUCw9M1PXkI2zBeDVDyHgwlL8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284148;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HjmMUuUcqtwLpD8XFE82IbhXJj9jlE47me/ZbG91zGk=;
	b=zd2KxwrSALyVkBMhtYlTrbkTr1Jv75heQUpgfZmy6UzlYeps0C9tTD8HughooKF8Ox1z
	 d4sgNfs8XTuA+K+bSiBUEjrd1dEhAr4XpT5rJLOC32NWAOUlxipachHvAi96G5WMr5gl0
	 iUFtTuTFOy/xbBZk33+9HjNUkA4pbDL7ZJnH+kh8SnKpKhBY1WLcLwUS65IbVABMFbsXL
	 LuRiWI0XgdUzj8dGnQAVDNMYPXVw719W6NZZZ+lNCp2QIMkrqauq3oRf4/dEnv7B3V9n9
	 hMO4tOhnq4bs5R3bWk00zD+UMLMYNBKaF5s9eTsrSCb932KsZQGQC/1kP1H0qRbDYyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RA/rwbUG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB3C606A692;
	Mon, 14 Dec 2026 21:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RA/rwbUG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797284147;
	b=DrPMAASB+8pm1M4p+QxwGgwLlNmXKgGJaOyV6fzPskyxOsue9Ua1GNQ7lsP9H8s7hLYh
	 lCVMwPofsyRSdwO7RaU7UAgFWGbp0hoTPIggX+d7HxxwfQBoIfUpnnMxBkfGwN4BvkUfq
	 J2RPQDrIro8jpYBFqRtMeajrUc+6Rst1ohKcOV6e00P1qDp2lIFAXY+9XPyzQAu34OQm3
	 gggFTwm6eFx3cNqfdSjMpsu2wnd9Q5S8s7cCKZ0k3ATCyKKxK7QPRjeLoT2RxCfA1GOBz
	 a9gE+4mXXQ9SgSwWb4PIbmiv0zHE3mx+53cp3sNuSxwa9fbJE2j+zAeTKBBSnwcwW0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797284147;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HjmMUuUcqtwLpD8XFE82IbhXJj9jlE47me/ZbG91zGk=;
	b=wBg0K2CVC5BUCt1xej8YD9Ufmo6qx3vaz+MZ1OCcDIsq0zVURKIUTOYGoyZ7ZqzB5NeQ
	 h7s/UwMQAjUSONcomR5Sr+LQMxgSYM/BY5edZtPUL+cy8zdka65NV6rYG9gditdyrNxtN
	 nR7JsLyAv1h0C4MmoseWW7CdoRaIygnkyFNEPZzuvobUxsKadvWicD8qLswSjTVkSjRO8
	 FfBdYelwTYwW0GWAl3XTauJTItFpLICAtpGSn8LuNk5pk9DwnVJIaOEpXUwY+4Gg+QHeM
	 MAuksk/R1MrLs+HUoZZguHFp/Bq2Yfp2PirSz1Is07EPK4MdmIb2rcim1okoL+TuRww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 67CF61F00936;
	Mon, 14 Dec 2026 21:35:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284147;
	bh=HjmMUuUcqtwLpD8XFE82IbhXJj9jlE47me/ZbG91zGk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=RA/rwbUGWPACOv/s9JZdDQycUibghGBq982zylW/SJsW2t8AGfx00XaaoyCaqljps
	 T4d/GBMyiZ/whJlQfJlL3pSRIyFggUhDTci5EMJE356lg4onHAgrS7+j1A1zbHQMjX
	 aZIOSyqCkFKe6nqoMDdOjxTwwo0y4MrUBPBW7D+NGRhxBl3fMiZrLBtfFFwo78oJsu
	 jYiXXU48UhTQi7YtItEH4FpFqiONKf3tFV75d5xhD6F58dn53zTJB/SK0oTkFxDMMv
	 uazGo2t81a/uJslDeJgpXZwz2nAdCkAcOBfC/31o7iW350fke3l1LIgpBkNsS3RH3j
	 DxKL4BrwdC25g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D93F053D47;
	Mon, 14 Dec 2026 21:35:46 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH net-next v2 0/5] net: ipa: QSB_MAX_READS fix and IPA v4.1
 post-review cleanups
Date: Mon, 14 Dec 2026 22:35:43 +0100
Message-Id: <20261214-qcom-ipa-sc8180x-qsb-v2-0-7d2f24402a73@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32OzQ6CMBCEX4Xs2TVtRX48+R6GQ6kLrNECbSUYw
 rtb8O5xMvPNzAKeHJOHS7KAo4k99zYKdUjAdNq2hHyPGpRQmVQiw9H0L+RBozeFLMSMo68xN6W
 kVKu6kAIiOjhqeN5rb2ApoKU5QPVz/Lt+kAlb65bt2IfeffYHk9yJ/2OTRIEiN0V6bhp9yspr+
 9L8PMYsVOu6fgGzkTwg1AAAAA==
X-Change-ID: 20261206-qcom-ipa-sc8180x-qsb-7c91e4a2b810
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, netdev@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797284145; l=2698;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=v/i5BXX81OwyQTy6trvuBExkpuECMfklKiwjUHMzW6s=;
 b=TfO0XI8ynGNXvES4LFeOG9PdV44z35cWrcpitdGr9wIHFHCBDzYC2mikFwZhxZ4xrxxqfih19
 +GDU9iLA6R5CdNwwZTudR9gp9TIwOQtTtMw7JLbWGD5UuFXJXzbu+IT
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com

Fix a register-encoding bug in ipa_hardware_config_qsb() uncovered during
review of v1, and address the remaining post-review comments from Alex
Elder on the SC8180X (IPA v4.1) series (commits 46cc04db0cb0 ..
294cb48bac47):

1. Preserve the DDR master's GEN_QMB_0_MAX_READS and
   GEN_QMB_0_MAX_READS_BEATS fields in QSB_MAX_READS by OR-ing ('|=')
   rather than assigning ('=') GEN_QMB_1_MAX_READS when data->qsb_count > 1.
2. Set .max_reads_beats = 120 on IPA_QSB_MASTER_DDR in ipa_data-v4.1.c.
3. Drop the unused group 2 (IPA_RSRC_GROUP_SRC_UNUSED_2) HPS_DMARS limit
   in ipa_data-v4.1.c in its own commit.
4. Expand ipa_mem_local_data[] to the multi-line struct initializer style
   used across drivers/net/ipa/data/ and drop the AP_HEADER comment.
5. Align copyright, field indentation, reserved-bit comments, and
   register-offset ordering in ipa_reg-v4.1.c with drivers/net/ipa/reg/.

Note: FLAVOR_0 at 0x00000210 is confirmed present on SC8180X hardware;
ipa_endpoint_config() decodes MAX_CONS_PIPES, MAX_PROD_PIPES, and
PROD_LOWEST from it at probe.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
Changes in v2:
- Add patch 1/5 fixing ipa_hardware_config_qsb() to use '|=' instead of
  '=' when encoding GEN_QMB_1_MAX_READS into QSB_MAX_READS, so DDR
  max_reads and max_reads_beats are actually written to hardware on
  multi-QSB-master SoCs (Sashiko AI review).
- Split the intentional removal of IPA_RSRC_GROUP_SRC_UNUSED_2 from
  IPA_RESOURCE_TYPE_SRC_HPS_DMARS into patch 3/5 with an explicit commit
  message documenting the SRC_RSRC_GRP_23_RSRC_TYPE change, keeping
  patch 4/5 a pure style cleanup (Sashiko AI review).
- Update Alex Elder's Suggested-by address to match MAINTAINERS and drop
  the Fixes tag from the max_reads_beats configuration refinement.
- Link to v1: https://patch.msgid.link/20261206-qcom-ipa-sc8180x-qsb-v1-0-07c845ffa369@gmail.com

---
Robert Ijtsma (5):
      net: ipa: preserve DDR QSB_MAX_READS fields when configuring PCIe
      net: ipa: set DDR max_reads_beats to 120 for IPA v4.1
      net: ipa: drop unused group 2 HPS_DMARS limit for IPA v4.1
      net: ipa: clean up IPA v4.1 configuration data style
      net: ipa: clean up IPA v4.1 register definition formatting

 drivers/net/ipa/data/ipa_data-v4.1.c | 175 ++++++++++++++++++++++++++++-------
 drivers/net/ipa/ipa_main.c           |   2 +-
 drivers/net/ipa/reg/ipa_reg-v4.1.c   |  77 ++++++++-------
 3 files changed, 186 insertions(+), 68 deletions(-)
---
base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
change-id: 20261206-qcom-ipa-sc8180x-qsb-7c91e4a2b810

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


