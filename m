Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797012896;
	b=DsVgsh1GKz5hkgNM2GLrmnFDWWoOV5hSkKXirPW3QRMVYOdq4Wf7RtFex7QXgWzUotpd
	 pvCsaPrlotAuRIoC+xjtfIQ6hWo5kkudd9IwfKsr7fYtAN7eXbqZ3RqnBF8w6riD6xwh0
	 qY+OSJpA0AhzA1b7noQs4VXPQ5CfbuUCgGe/SDjMUIHBWdscceRtwC8yDRP6VHumK6jzy
	 mdkWbR85ZKNrt2Er9gtCVbSOVGQQk6UMq/1B5RDoLEspPTCFkfPIHe7dtYB498Dp+KLdK
	 a7WD65mXdbk/4hLoDwMv8cYhFxHvnd9NpXcEd/ljG3DxTR82T+zHTVM8LgKp0lcq04w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012896;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p5f5I5KXAR1nYvrh/P7USyj6K5xPss/kKgVgk3CWRRA=;
	b=uqwwzjqcZSfvxnOGtUpoECsfDPSqUfoTfavVEmU1mseR/2xecCXCZhzkwwmPfnteyJ21
	 C/o245HduJjrjWxMNofuYyU4yTX2/lm2m8aGjAaygGsxJ7nfccufGybDqVCcmSjWkTW+q
	 /tnxlaAG7EGXsToypehGYgK6egve+gFZbG0QYiYaPaud8RTi8fSmFw5QcPA5wD+eoLCTw
	 jBXownK4dv+4mYy4DCesTS9Guz2kOCXdRSA2bcH+SIfN9FdTi4jyq3ZhMkXqyT39srmDc
	 /FPu1mB1QmzpNnV5LSRMERqXUzWk41/zWuxy1Dax3CgV7/7p7GoQZ3i7StVsGNybhAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T7/wI2rJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD74F606A32F;
	Fri, 11 Dec 2026 18:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7/wI2rJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797012896;
	b=DdB42y6mmDXfe3gBtQ3JOLmjK1qRsJwiOQkNAsPe5F1srYENz1CDM6/qcFfEq4j0inXw
	 ATNUndWjOMSY7jaI79TfYGE/gkCgDTAJETXxogTmKe2cgXkzu1XwgHfAw5qxHqZv3Tugv
	 +8UDkK7PwKUyUirFny2pskNNJklxHjyuDj8ETHelDDjqeS9yT7219DvmYKYoDjNwOKYxH
	 EGlgzdN0hluIXhEP9qBAGuYWfiFb0vaMTwhQT39ayaG/TU4n8Gmw2WI9f6M3JgyaYzomC
	 ECbVVFEhsrIiPP2tzotfkgWkjn92QVqt6vv1LMd3J1JB3vvafeBPuUyU+f3dxk8hw/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797012896;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p5f5I5KXAR1nYvrh/P7USyj6K5xPss/kKgVgk3CWRRA=;
	b=KZxIW6RAy+cs4Kdfz01ATnVIVnoKcrS8M27pji38Je9DDPKBhz7bb71PWkTxw/5/fYFy
	 GMZtBTSoRJWRlrAZv0t4r1N7faf97jYyqg4vULwyOYr0jy5D/1A8EoV+8NlTQ0MzHCUpu
	 kmsRYvSs2Vqn7SpgvyLTypF3taXpiw3HRESpsCYWRJupAwBtUqgZ5GeNAy/x9JDL0pZ77
	 0BVzCOfNL3Y+tblG0ChVil4YnGXfarNqV1MfAkU4cIeJoX9kfnj5t5I9hTcNEl5q1Cz1D
	 nWXGVtmB9iEJytZHIvHX5m5rCL+5EbKpSNtsjCCYZ6KlhtQxw9X8Ww0kALV+UsBabig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2F5301F01565;
	Fri, 11 Dec 2026 18:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012896;
	bh=p5f5I5KXAR1nYvrh/P7USyj6K5xPss/kKgVgk3CWRRA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T7/wI2rJRWmg/cGXWrlJr2uZu28JuND5wBwm7BuBQiiCWfPF0xNDReRWloJAyZi1P
	 iqyriWLNtlUTBE9BH7Sdv18WC3ZiDqxmPuj5B8Z9FnxqKu7kB00NFqDpK7ilW4NHlu
	 4j+Cu9kD7h9Gfa63ZaymSeVcjSjpiGR4JeK55qlrRJWWNo1d29CGdeb1ON0JQKyUub
	 xQneEGFOLYnAdKisMIYDkKXUlekwaFQ3tj/DDPBuHpUN0QUr5h6Gx+CgRDV9CNH/Kk
	 vafsAQPjzj6/gTt4tOtMfgfN1u+5ryUR4E2aQo9EKGUqXAvvRqmOrjF4uRX2oZWCga
	 gYbqlMXJvCFRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A698152999;
	Fri, 11 Dec 2026 18:14:55 +0000 (UTC)
From: Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 10:14:50 -0800
Subject: [PATCH 2/2] arm64: dts: broadcom: bcm2712: rpi-5: Add bluetooth
 alias and local-bd-address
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
Message-Id: <20261211-rpi5-wifi-bt-address-v1-2-63c92e781bb8@gmail.com>
References: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com>
In-Reply-To: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, Stefan Wahren <wahrenst@gmx.net>, 
 "Ivan T. Ivanov" <iivanov@suse.de>, 
 Andrea della Porta <andrea.porta@suse.com>, 
 Stanimir Varbanov <svarbanov@suse.de>, 
 Peter Robinson <pbrobinson@gmail.com>, Phil Elwell <phil@raspberrypi.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-kernel@vger.kernel.org, Will Martindale <wmartindale@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797012894; l=2214;
 i=wmartindale@gmail.com; s=20261211; h=from:subject:message-id;
 bh=KuCXTxmApCMunYCL6xbz+p81UEU45Pix+kdvFtnCEzs=;
 b=vFv4Odpdjuen7cgmY0464fvwMSW8T03cYoNac9nqvpaG2oPoTffzwGtt5yyG3ClsCJW0jfEVE
 gIn7UAktf80CkQX2h6rhfe/W1slvnOly1Y2Vgi/PA+YO23KMbShgzVr
X-Developer-Key: i=wmartindale@gmail.com; a=ed25519;
 pk=9AYVTFwIAYubaIQFzHClG/JF10FmJwR8KY7CJ9qkaFs=
X-Endpoint-Received: by B4 Relay for wmartindale@gmail.com/20261211 with
 auth_id=1846
X-Original-From: Will Martindale <wmartindale@gmail.com>
Reply-To: wmartindale@gmail.com
Content-Transfer-Encoding: 7bit

From: Will Martindale <wmartindale@gmail.com>

The Raspberry Pi bootloader passes the board's Bluetooth address to the
kernel in the local-bd-address property of the node that the bluetooth
alias points to. It fills in a property that is already there and does
not create one. The Raspberry Pi 5 device tree has neither the alias
nor the property, so the controller keeps the BCM4345C0 default
address, 43:45:C0:00:1F:AC, which is the same on every board.

Add the alias, and an all-zero local-bd-address for the bootloader to
fill in. An all-zero address is ignored, so nothing changes when the
property is left as it is.

The property is allowed in this node since "dt-bindings: bluetooth:
brcm: Allow a platform BD address". The address is used once btbcm
treats the BCM4345C0 default address as invalid ("Bluetooth: btbcm: Add
default address for BCM4345C0"). Without a local-bd-address that change
would leave the controller unconfigured on this board. Both changes are
in linux-next.

The all-zero property was part of the first posting of this node [1].
It was dropped when a review comment asked to, and because the binding
did not allow it then. It turns out to be needed: with the alias alone,
the bootloader (2025-05-08) adds no address. The Raspberry Pi kernel
tree (rpi-6.12.y) has both the alias and the property.

Link: https://lore.kernel.org/all/20240731062814.215833-8-iivanov@suse.de/ [1]
Signed-off-by: Will Martindale <wmartindale@gmail.com>
---
 arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
index 14cbdaa89..462dc0b12 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
@@ -11,6 +11,7 @@ / {
 	model = "Raspberry Pi 5";
 
 	aliases {
+		bluetooth = &bluetooth;
 		serial10 = &uart10;
 		wifi0 = &wifi;
 	};
@@ -239,6 +240,7 @@ &uarta {
 
 	bluetooth: bluetooth {
 		compatible = "brcm,bcm43438-bt";
+		local-bd-address = [00 00 00 00 00 00];
 		max-speed = <3000000>;
 		shutdown-gpios = <&gio 29 GPIO_ACTIVE_HIGH>;
 	};

-- 
2.56.1


