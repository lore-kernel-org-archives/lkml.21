Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047929;
	b=zIJNyzHycVKVDUmOjFaJUHu1GtfAGiOz2+MRyuQbyxDQpB/yS96u6SB1pRgc9nmK3PjL
	 6RBwN7hZ+8XER1OMQ5bAOXhThOgfQKD7+d/rhOZWKCzFsGRZ/GdtWZK1sl8a0MWxH4dcy
	 yCTMNSBbwJAfNH8/hoEmRs+7KX1K6UKx1LUKj65FttQhoGUld/7ptPAf5KxZtTk8eVe4z
	 1Wzb96shDKh8w47aw0o3UAqWj2N3g5+bxv/idYY15QmczhtUgde1WvvICaWWxkuzCh1VA
	 SM1xX4zmQtR9VL0txkwWjdSYBHtzoGqbpOVVXQNpgxYZYQjqfNcuWfA/jP/I2oHLYbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047929;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=v0zyMPRBRpiDgNawwbV0asAnnHPGYQw1FN5Nw1ylizA=;
	b=HUtDlsWQH6qVSvxY95MuTRWmiFEsZZW8TjWCMGwj41TzFizryB1Mz4prLwAsU5HGeY0j
	 e4fH2ND0wu50Cor6E9GpGMbEjB9TTmmPnDdz3VfaGy7LhqHd7queRzj2DKQRdInELAyDF
	 xrtr6srPOaxHRjw6zIa+jdCfANb1qnqZ3LAy1g0ZjDGcU5wCaYdGL8xzWL5BG4rDNaAbx
	 9IJQxDFLnNmUWceo9fydPaDVR/ThQgknbasjxt2q9IP7VkNKy/wLq7BOoBNFZr8ph9V3r
	 GdvZ+AXRT0ydLKhwvQYQy3ajOu90Yd0o1EAobUU4QV53z0sSLZj8B7/9q5rYW2rndrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lvkasz.us;
	spf=pass smtp.mailfrom=lvkasz.us;
	dkim=pass header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=Ee4VOWim;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RbCdLWep;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658D3606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=Ee4VOWim;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RbCdLWep
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailflow.stl.internal (Postfix) with ESMTP id 93A48130111B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:58:47 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Fri, 11 Dec 2026 22:58:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797047926; x=1797051526; bh=v0
	zyMPRBRpiDgNawwbV0asAnnHPGYQw1FN5Nw1ylizA=; b=Ee4VOWimO+ef7fHuk3
	zZDdmkbe50AmzOt28uSitiy+FrJAVHXfZ1JKEGZvhUYbeg3g/mYKD+OI9xs82XGq
	XgTdY+5YFTB+mNiUG4HOF5ufwjh93owZDWHTk/RgQTzejPFrJX1+h8xbW9E4ivCH
	2ofMciEmQDD/T3vtG1jJN7N76L2FIBV0+W5EAQwi/XPk2MO29zKyr7ATcznyt6hF
	rtG+HOK4CmrU56adP7EIqmaXudyQVlverpEgkciwLLx0JzI+liDZbTK6erIwPkbt
	/BjnhZ/q3yGoDB0OUUwxf/ceZeigFJcueNGGbymRqIKIyLF3K4clL9Vz5tskfMZG
	VOrQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797047926; x=1797051526; bh=v0zyMPRBRpiDgNawwbV0asAnnHPG
	YQw1FN5Nw1ylizA=; b=RbCdLWepYIVSUdRL7Nf7H+FFO+VBf7G5Bv6YluS0F3P1
	mFPg7pqyKdrvRQvhP8OTM4JZR8QRyA9aCDkeunCcVvrPPcJJrMtQLJCb93iN2VLn
	DL/KTVzZooa6zs602yaSQ7LK+Ffz5N364hHIA6KOwTn4QKHarCshbg3EIYp4wQaw
	SlbhZ7+XpkBTXUfzuA/Y85vdJaxunphkrRnRmUlMY1rx1ceD5T09msN7QUr1D8vZ
	PaiZYgTjQGA0XuJQan/Ag9O6ddFltKuMRlQyYzH0WeSSlYXSVLTX+zkGEyAkTFVP
	ibf4WZJ7e6cMUP7Cp52HPHjssJZhi+x6cHl4yo8djA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797047926; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:IFyItQoviDF1lGIpn+Sf/1n1nXHLcxkbaf9OAnX119buEbU
	zI8CaYypnUkhq2rkKFu5xuwMZoNf5KJyoBO51FlvTHbF2e0/tl4EL5D9sJDXZnD9
	kcSwfvtNIj1pd7GJyLVCf9u84hdNO/ZrjYopcRpFjVtzlOh9JN7wxWejtgViqaa4
	yQnHdke+iIFXREaVzyXXjTCzPdtZIQELNBF6Ag2FNzzRIA15Y0Y3fU45nzoR4Ahl
	VUkuEM+AQLn1kEU145yUdWAOMamiczewAIeWQHIEWIA0OTuUAMx6Qs8u25x1Q5Es
	PBAK9+5jCvORq1HLVgLCIgMWgx4R8d/uhAKZj0g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:EgCJfg+OZJNA4x8Z/45NFR8WQrWblXdfQR2IBR8Yyfw=:QW4hrAxoopyoH7QctDai4PDcX5HNiU6m8KWP+EIBzrc=;
X-ME-Sender: <xms:dsYcaxBh8kA2LYP8-VOcPSfZjg_UQPGOXLhR_IrdkP8JpZF-ljICAA>
    <xme:dsYcaxDeyEpmAAmh8uaVuIwpk9xLoq3LxeMfWFO-dJUSs2QKDbFsQ18hWxrBguY5e
    izOc6f5TGTw2C2Adb2ahM96jx8ftIS925e3ZAD-Kzac3uwefEbTCWM>
X-ME-Received: <xmr:dsYca8qp3hpHYT9OR-o-FCa1XOHVK2UV7KGKIpMoanxcArQFT3sTx-V8MfkZKEGoJBUhnic4UmqMRliRGOXu8uuwWS57cwdDbA>
X-ME-Proxy-Cause: dmFkZTGe24lLCiP0NjQBNyw/umVYvXAqoaboKqtgwfZWXAhH2YSQcHJUXwV2dcugAWbPn/
    1nB1WK9PvMDWVp3Ipzh1ze3mRBIslN/BQe41k9zV2a6OWJLaKEtltt/cbII050sdVewPc0
    sdaChxUvxl68qgvKXgCZXhTTFvzBinCcqJTTzbbqkxZrazDYbkv8qR7QX8UooYLQA3OdsG
    Ij/1/7omjHn7tAYdbFAUlgC5+N3EcHFNFSFfAJf5SEgC/dk9ODlhBTk4jGcomKBf75kqrP
    dMNVviUY8Pd5wRfjincQkFcRwLNsBF9c9lOwNuH+MNQbL1TEfRcNwQPYnMzd9Mh7vVb+B5
    U10A+zoOjWVM6xesrmngS48sZHo1mQWesfx++31VrAZz7Kfapqib/ppo1ThOcSoYRoG5eE
    U8xRA/IRutgTaXpi0fBgk8SP7USa49KVzjiSvRg6wf3OvL7dtG9YEfVSdGmpMw6TO94T2k
    ME2abIIaM88f0Q5Yeyl8gJirnrjKd0ogzHxLT5xkctNotSLD8CmWNBYUKvqwGEJ4C4RI3e
    +4JnXBYo3n54ONUDjnjQP7ZORttsuqs/dJF0fj3QVDQ19I4LI0KhPnGHwUQDl2aClpZlF3
    BiTlrRNtVuOhdLbk+VS1xipjDNzjUaS8vXVzWwZiOrjHVbEb+KW958vwjcbA
X-ME-Proxy: <xmx:dsYca7kgjjMlF0Q6pH9d1dbJsnaNg-8FYledR8C7evXc9mXI6vFCaw>
    <xmx:dsYca8xsr5OY3RP56uVlTCrgxXhVBiFLqhuArqd-vA4IJjaBcfZKXw>
    <xmx:dsYcaz_c8ah9luWrmxZd5P3iRKXp2a1l0nj36E2zN1YwYHLNVY_LjQ>
    <xmx:dsYca4K7si925ass3DrrunuTjcHk0UBcaAqcl7q9yscRqkbuXxdhfg>
    <xmx:dsYca-VlFUF8oPn60qdLPlSq0JnPYQmFaXzCT-XydWSucMO7ABdEmxlM>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 22:58:45 -0500 (EST)
From: =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
Date: Sat, 12 Dec 2026 04:58:29 +0100
Subject: [PATCH] Bluetooth: hci_sync: skip LE Set Default PHY if only 1M is
 supported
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261212-bt-phy-fix-v1-1-f876603b5d19@lvkasz.us>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw5AUAyF4a1Ix5poxXMrYuBR1AC5FyFi7y6G3
 0nOf4EVo2Ih9y4wsqvVeXIg34NmqKZeUFtn4IBjYmKsV1yGEzs9MKnSkALKmKIE3GEx4uYvVpS
 /7VaP0qxvAe77AVCQccduAAAA
X-Change-ID: 20261212-bt-phy-fix-7a8310192157
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797047925; l=2324;
 i=kernel@lvkasz.us; s=20260902; h=from:subject:message-id;
 bh=QW4hrAxoopyoH7QctDai4PDcX5HNiU6m8KWP+EIBzrc=;
 b=zotaXndReiO/HjjyG0fNUqXuIuaiJnihQcJZIcz/cE8KcpNF2+2sr42qHAIDvrUjXc+JweSbe
 CkrRHjXxn32BFjS+UH0UowFDS5jz3gukE+KFR0xc4s/esgDdVNJCp9t
X-Developer-Key: i=kernel@lvkasz.us; a=ed25519;
 pk=QC8jK7n/1I5DKDJZLvjBgYuzA6b9N27+TADQB8+iFFA=

hci_le_set_default_phy_sync() sends LE Set Default PHY whenever the
controller lists the command as supported, even if the controller has
neither the LE 2M nor the LE Coded PHY. All it could set then is 1M,
which already is the default.

The BCM4345C5 on the Samsung Galaxy A6 lists the command as supported
but rejects it with Invalid HCI Command Parameters (0x12), even for a
plain 1M request (all_phys 0x00, tx_phys 0x01, rx_phys 0x01). Its LE
features are ff 00 00 08 00 00 00 00, so there is no 2M and no Coded
PHY. The init fails with -EINVAL as soon as the controller is
configured, and the controller is closed.

If the controller has neither the 2M nor the Coded PHY, skip the command
the same way it is already skipped when the controller does not list it
as supported.

Verified on a Samsung Galaxy A6 (BCM4345C5) running v7.4-rc6: hci0 stays
powered with a configured address, and scanning finds both BR/EDR and LE
devices.

Signed-off-by: Łukasz Lebiedziński <kernel@lvkasz.us>
---
This came up while bringing up the Samsung Galaxy A6 (Exynos7870) on
mainline. Without it the BCM4345C5 controller fails to initialize, so
hci0 is closed and scanning does not work.

HDT is configured by a separate init step and is not touched by this
change.
---
 net/bluetooth/hci_sync.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..cc0abfc6a3d8 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -5739,9 +5739,11 @@ static int hci_le_set_default_phy_sync(struct hci_dev *hdev)
 {
 	struct hci_cp_le_set_default_phy cp;
 
-	if (!(hdev->commands[35] & 0x20)) {
-		/* If the command is not supported it means only 1M PHY is
-		 * supported.
+	if (!(hdev->commands[35] & 0x20) ||
+	    !(le_2m_capable(hdev) || le_coded_capable(hdev))) {
+		/* If the command is not supported, or neither 2M nor Coded PHY
+		 * is, it means only 1M PHY is supported and there is nothing
+		 * to set.
 		 */
 		hdev->le_tx_def_phys = HCI_LE_SET_PHY_1M;
 		hdev->le_rx_def_phys = HCI_LE_SET_PHY_1M;

---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261212-bt-phy-fix-7a8310192157

Best regards,
--  
Łukasz Lebiedziński <kernel@lvkasz.us>

