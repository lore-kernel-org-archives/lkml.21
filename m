Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.250.237.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890016;
	b=ewOvjAR3MDKbluHqp/PuAokM0iE9BUm865J110luZHW5PpzxyFzuHk4DMnYRQPaTWxEX
	 EKkOhO8QcHR8gvIt/GmOkSOFOQlyYVredbryekKsZI1ITPyTiM7wN6tFyN8U7XbZqNIdd
	 pObQyIuHwbD2gYTVOE8Tnxx66uuW3jcqaYtPCuESpiJdrxnWV4UUSXUsY4t9RzoWs7UJ6
	 XQ3hA6fgNq9T+OCqx6prg4qg4FrehXKuE0izYOxbDT1+ul+1ewa4FDCHsr3MH7VNVoIei
	 VDUkrq4ResBIf81WYXQxKLAXpFR1+Cp1fbRl7MkpY0SdbKjNuN736L6CAiQUuXc4NKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890016;
	h=DMARC-Filter:DKIM-Signature:Message-Id:MIME-Version:From:To:Subject:
	 Date:List-Unsubscribe-Post:List-Unsubscribe:Cc:Feedback-Id:
	 X-CSA-Complaints:X-MJ-Mid:X-MJ-SMTPGUID:X-REPORT-ABUSE-TO:
	 Content-Transfer-Encoding;
	bh=FSmWKibLZGlmccokR+vF58mI1KxbN4IhkH9jrtTO+fQ=;
	b=Rf+bTXzhzTne+gFmd9i8TzRhOfSIYBYAnIIu4BBzaU7yxw4eRUcxY5fE76EFxzGzCVvy
	 7NtRFn5a4FB5U/cAlCBYU1Aocue0uJGWHkWn+n/wiAFpQqlNXj4HDRH+DGEwSnhbqOBGl
	 k2KmritH4v0j1L9M8wVbp8frpIajb1j/e6T0ewAF9gmgxHWwTGsUWyjLr3x0mrYmjeG6M
	 TF+q7JvUhNed6BVAMNOAuNP7xEDbGw72vpWcNeZafk72QPz3pv2urxJ/SURcF1euoya6d
	 mNv0G0ENyWaWig7O3knyGpmb7lCfE8tf0VoofF8cqvsCr1irU5YRBy00LNyHrPFDeQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=retroduction.org;
	spf=pass smtp.mailfrom=a3529079.bnc3.mailjet.com;
	dkim=pass header.d=retroduction.org header.i=alex@retroduction.org header.a=rsa-sha256 header.s=mailjet header.b=Ig5zDI4y;
	arc=none smtp.remote-ip=185.250.237.59
Received: from o59.p38.mailjet.com (o59.p38.mailjet.com [185.250.237.59])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7433B606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7433B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=retroduction.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a3529079.bnc3.mailjet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=retroduction.org header.i=alex@retroduction.org header.a=rsa-sha256 header.s=mailjet header.b=Ig5zDI4y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; q=dns/txt;
  d=retroduction.org; i=alex@retroduction.org; s=mailjet; t=1797890012; x=1797897212;
  h=Message-Id: MIME-Version: From: To: Subject: Date:
   List-Unsubscribe-Post: List-Unsubscribe: Cc: Feedback-Id:
   X-CSA-Complaints: X-MJ-Mid: X-MJ-SMTPGUID:
   X-REPORT-ABUSE-TO: Content-Transfer-Encoding: To: From:
   Sender: Subject: Date;
  bh=FSmWKibLZGlmccokR+vF58mI1KxbN4IhkH9jrtTO+fQ=;
  b=Ig5zDI4y+EK4uAVybGCbLq0x1H8pOKsYAloE/RYmM87r6fVj1MYC4Qwiy
 seckrEAo0hQr0MbQz0RDVwG7sh8vWp/LCJ4+J9qr+oPgBFBeae/DaTvhaB3S
 wnftgKTykRbxoMzNZ2GuaXaNm2yNjgcS7p8cEQlREWMK/IvC+YOuu6w9+zRX
 mtRV70T95mSpgfNqV6xx64D/VrE4k2/l48j6kjxZ7g2kxrGy/7ByMU6srOvf
 F725i4NyXm5CkZxzi706l3bco9GvcqUQhIERsc3QNB87szQJzgh0QEO2FOLA
 1NcbSM+d8QbptyOWAcXeK34yx2CtR2AQHXPJCVC48Nedg==
Message-Id: <ca26a08c.AUgAAKrpMAUAAAAAAAAABIv2H-EAAYKK2DYAAAAAADXZdwBrKZ_c@mailjet.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Alex Rau <alex@retroduction.org>
To: andrew@lunn.ch, gregory.clement@bootlin.com,
	sebastian.hesselbarth@gmail.com
Subject: [PATCH] ARM: dts: marvell: armada-385-linksys-shelby: add wifi
 radio reset GPIOs
Date: Mon, 21 Dec 2026 22:51:54 +0100
List-Unsubscribe-Post: List-Unsubscribe=One-Click
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Alex Rau <alex@retroduction.org>
Feedback-Id: 42:3529079.3193463:MJ
X-CSA-Complaints: csa-complaints@eco.de
X-MJ-Mid:
	AUgAAKrpMAUAAAAAAAAABIv2H-EAAYKK2DYAAAAAADXZdwBrKZ_cS9OR-5lUTUOLmmd3osHxPgAwunc
X-MJ-SMTPGUID: c1ea5b5c-9658-42ab-b627-22a8eee3802e
X-REPORT-ABUSE-TO: Message sent by Mailjet please report to
	abuse@mailjet.com with a copy of the message
Content-Transfer-Encoding: quoted-printable

On the WRT1900ACS, mpp45 (gpio1 13) and mpp46 (gpio1 14) are the PERST#
lines of the 2.4GHz and 5GHz 88W8864 radios, but the device tree does not
describe them. The kernel cannot reset the radios, so reloading their
firmware or recovering a hung radio takes a reboot of the whole board.

Describe the lines as the reset GPIOs of the PCIe ports they belong to
(pcie1: 5GHz radio, pcie2: 2.4GHz radio) and mux both pins to GPIO, since
the boot loader leaves mpp46 in the PCIe reset output function. The
WRT3200ACM uses the same two pins for the same purpose.

Tested on a WRT1900ACS with OpenWrt and kernel 6.18.68: after unbinding
and binding the PCIe controller, both radios load their firmware again
and clients reconnect. Without this patch, neither radio responds until
the board is rebooted. Both radios are also found after warm reboots; a
cold boot was tested on 6.12 only.

The test used a patched build of the out-of-tree mwlwifi driver, since the
unmodified driver hangs in tasklet_kill() when the controller is unbound.

An LLM (Claude) helped find the reset lines and draft this patch.

Link: https://lore.kernel.org/r/20261023175302.2102555-1-mikysal78@gmail.co=
m
Signed-off-by: Alex Rau <alex@retroduction.org>
---
 .../dts/marvell/armada-385-linksys-shelby.dts | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm/boot/dts/marvell/armada-385-linksys-shelby.dts b/arch=
/arm/boot/dts/marvell/armada-385-linksys-shelby.dts
index f1b1f2241..f4a636df3 100644
--- a/arch/arm/boot/dts/marvell/armada-385-linksys-shelby.dts
+++ b/arch/arm/boot/dts/marvell/armada-385-linksys-shelby.dts
@@ -142,3 +142,26 @@ partition@180000 {
 		};
 	};
 };
+
+&pciec {
+	pinctrl-names =3D "default";
+	pinctrl-0 =3D <&pcie_reset_pins>;
+};
+
+&pcie1 {
+	/* 5GHz radio */
+	reset-gpios =3D <&gpio1 14 GPIO_ACTIVE_LOW>;
+};
+
+&pcie2 {
+	/* 2.4GHz radio */
+	reset-gpios =3D <&gpio1 13 GPIO_ACTIVE_LOW>;
+};
+
+&pinctrl {
+	pcie_reset_pins: pcie-reset-pins {
+		/* mpp45: 2.4GHz radio reset, mpp46: 5GHz radio reset */
+		marvell,pins =3D "mpp45", "mpp46";
+		marvell,function =3D "gpio";
+	};
+};

base-commit: d0fd217d21c00c6c6214b785a7fed441839130ce
--=20
2.47.3

=
