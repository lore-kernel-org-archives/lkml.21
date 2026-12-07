Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655100;
	b=W7muICezq0feFzNWWhzsZ15qKKX+KpU+iwX44BIyCc7P4LVNJB6c5UeLVsGPEqxkc79F
	 vugGoh7a9Vkp/u3dwcOrewKmtCwRtSXiHCINw0Ag7g2Ft7Gz4W/pP+3JLehCQ3RL3pZPe
	 5PAwDl5b5Ec13pWjiFM88cZW0/odbO2PlYXx8J1yyYRhW0xaqCQKt19KdUvIwjrRvJ2J6
	 noe2bjs8vwsm087fxqonNwklMDm2SF6Yg6AA94DOIR4ogp8HbIIc3DzlPO2GDEyB1rqd5
	 9Wd+GqnCtcj4AdT4UumeRyHDD+wiSIfuyRwsDqTo97TdZDZVfEGtgah1CfbjTx8CSHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655100;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=KBm05rWs8fk8qH7sCkNPlJs5sWkRyP6gRHs0wqtz7Cg=;
	b=KwS/u6YjjtxGjzYuGyV0QBbGoKq6s9ItS3n6qz9oEGAlyk9jsfXJP8X8EWaCNbVtNj8Z
	 95RTWj2lYl5jearQd+OjQNvyg0gSofEsUZah4wfHAikyd3eRERuTPPyX7CLE6wwcmgYZN
	 i3Yi6zcSJkFzjynjAfApMpEwZjiL1zL8Ruqqj6O0MYZf9yPflOMuHZO170+472+5C844I
	 q9iyRTe4MeDbfExK8+7LDHEBA1jIRO7Zj/WZJtffP0z/gORCZuW+I07k/X+4w8IOvwZq4
	 3H+ZuAVw0eUMYxtzVWzIRZvRZOIsH3Gj0OBd6voLgjMMG546TTdzmTqqWOWvJk8YUxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtLhd4vu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906C1606A31D;
	Mon,  7 Dec 2026 14:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtLhd4vu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7A241F00A11;
	Mon,  7 Dec 2026 14:51:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655100;
	bh=KBm05rWs8fk8qH7sCkNPlJs5sWkRyP6gRHs0wqtz7Cg=;
	h=Date:From:To:Cc:Subject;
	b=DtLhd4vufWFYJ+6NmWgXh7/Lzr6+3uYJCMcQ52JnJvWjpmAX1EdrUquoRVMQpDpiP
	 7hskq2PJ02Jb58S0yITCoHMRemCJQdrNu6O6WdG8t2itYhLiriz7fITsDocidSjmnQ
	 LiVUzdjEKk+z8JKLCsBLppjAPphuja9qIvdTUju49B/fb10WNAUOgcL8Xzb4HmKkcg
	 aWSnfhQkN9Sye4a8+MvTt0aIXx7w1EY3tJ1Fyw26GG1Twc0mEze8wJ24c073vyL3Jd
	 nY/A6nSKGbEWABoRPpRQbMmG42cxpmj2GZlWE8dipRNWHnmy3EPO0DhSgkbUq/r1of
	 /FjUqYtqkYaMg==
Date: Mon, 7 Dec 2026 14:51:36 +0000
From: Mark Brown <broonie@kernel.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Johan Hedberg <johan.hedberg@gmail.com>
Cc: Drew Fustini <fustini@kernel.org>,
	Kanak Shilledar <kanak.shilledar@axis.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Thomas Gerner <thomas.gerner@muenchen-mail.de>
Subject: linux-next: manual merge of the bluetooth tree with the thead-dt tree
Message-ID: <axbH-EbikAWVQaf5@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ZMKpDlsha5u1fCHb"
Content-Disposition: inline


--ZMKpDlsha5u1fCHb
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the bluetooth tree got a conflict in:

  arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts

between commit:

  27da5ff6ffb2f ("riscv: dts: thead: beaglev-ahead: Cleanup with dt-check-s=
tyle")

=66rom the thead-dt tree and commit:

  c682d192a77e4 ("riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahead")

=66rom the bluetooth tree.  It is very suprising to see the bluetooth
tree picking up updates to DTSs.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts
index 426890f812745,0c2581897a0b5..0000000000000
--- a/arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts
+++ b/arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts
@@@ -82,11 -76,33 +82,38 @@@
  		};
  	};
 =20
 +	memory@0 {
 +		device_type =3D "memory";
 +		reg =3D <0x0  0x00000000  0x1 0x00000000>;
 +	};
 +
+ 	reg_dvdd18_ap: regulator-dvdd18-ap {
+ 		compatible =3D "regulator-fixed";
+ 		regulator-always-on;
+ 		regulator-min-microvolt =3D <1800000>;
+ 		regulator-max-microvolt =3D <1800000>;
+ 		regulator-name =3D "dvdd18_ap";
+ 	};
+=20
+ 	reg_vdd_3v3: regulator-vdd-3v3 {
+ 		compatible =3D "regulator-fixed";
+ 		regulator-always-on;
+ 		regulator-min-microvolt =3D <3300000>;
+ 		regulator-max-microvolt =3D <3300000>;
+ 		regulator-name =3D "vdd_3v3";
+ 	};
+=20
+ 	hdmi-connector {
+ 		compatible =3D "hdmi-connector";
+ 		type =3D "d";
+=20
+ 		port {
+ 			hdmi_con_in: endpoint {
+ 				remote-endpoint =3D <&hdmi_out_con>;
+ 			};
+ 		};
+ 	};
+=20
  	wifi_pwrseq: wifi-pwrseq {
  		compatible =3D "mmc-pwrseq-simple";
  		reset-gpios =3D <&gpio2 31 GPIO_ACTIVE_LOW>;	/* WL-REG-ON */
@@@ -154,7 -168,59 +181,29 @@@
  };
 =20
  &padctrl0_apsys {
+ 	bluetooth_pins: bluetooth-0 {
+ 		in-pins {
+ 			bias-disable;
+ 			drive-strength =3D <1>;
+ 			function =3D "gpio";
+ 			input-enable;
+ 			input-schmitt-enable;
+ 			pins =3D "GPIO2_30";
+ 			slew-rate =3D <0>;
+ 		};
+=20
+ 		out-pins {
+ 			bias-disable;
+ 			drive-strength =3D <3>;
+ 			input-disable;
+ 			input-schmitt-disable;
+ 			pins =3D "SDIO1_DETN",	/* GPIO2_29 */
+ 			       "SDIO1_WPRTN";	/* GPIO2_28 */
+ 			slew-rate =3D <0>;
+ 		};
+ 	};
+=20
  	gmac0_pins: gmac0-0 {
 -		tx-pins {
 -			pins =3D "GMAC0_TX_CLK",
 -			       "GMAC0_TXEN",
 -			       "GMAC0_TXD0",
 -			       "GMAC0_TXD1",
 -			       "GMAC0_TXD2",
 -			       "GMAC0_TXD3";
 -			function =3D "gmac0";
 -			bias-disable;
 -			drive-strength =3D <25>;
 -			input-disable;
 -			input-schmitt-disable;
 -			slew-rate =3D <0>;
 -		};
 -
 -		rx-pins {
 -			pins =3D "GMAC0_RX_CLK",
 -			       "GMAC0_RXDV",
 -			       "GMAC0_RXD0",
 -			       "GMAC0_RXD1",
 -			       "GMAC0_RXD2",
 -			       "GMAC0_RXD3";
 -			function =3D "gmac0";
 -			bias-disable;
 -			drive-strength =3D <1>;
 -			input-enable;
 -			input-schmitt-disable;
 -			slew-rate =3D <0>;
 -		};
 -
  		mdc-pins {
  			pins =3D "GMAC0_MDC";
  			function =3D "gmac0";
@@@ -314,8 -372,29 +387,30 @@@
  };
 =20
  &uart0 {
 -	pinctrl-names =3D "default";
  	pinctrl-0 =3D <&uart0_pins>;
 +	pinctrl-names =3D "default";
 +
  	status =3D "okay";
  };
+=20
+ &uart4 {
+ 	pinctrl-0 =3D <&uart4_pins>;
+ 	pinctrl-names =3D "default";
+ 	uart-has-rtscts;
+=20
+ 	status =3D "okay";
+=20
+ 	bluetooth {
+ 		compatible =3D "brcm,bcm4329-bt";
+ 		device-wakeup-gpios =3D <&gpio2 29 GPIO_ACTIVE_HIGH>;
+ 		interrupt-parent =3D <&gpio2>;
+ 		interrupts =3D <30 IRQ_TYPE_EDGE_RISING>;
+ 		interrupt-names =3D "host-wakeup";
+ 		max-speed =3D <921600>;
+ 		pinctrl-0 =3D <&bluetooth_pins>;
+ 		pinctrl-names =3D "default";
+ 		shutdown-gpios =3D <&gpio2 28 GPIO_ACTIVE_HIGH>;	/* BT-REG-ON */
+ 		vbat-supply =3D <&reg_vdd_3v3>;
+ 		vddio-supply =3D <&reg_dvdd18_ap>;
+ 	};
+ };

--ZMKpDlsha5u1fCHb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWx/cACgkQJNaLcl1U
h9C6zwf+IyIJFSnmwSPlAzIQ1e5p7CAbfMfkDuqcl+gfINkpiX3VbwkrZPBgbRY4
y2SYxYCUt/sH9XCjByqKgFGIBb5BjIkiBttva1Im7quU0CZeHyQEg/5H/6hMHoH1
gb1HRCMVT6A08o5nK00qgGFyPwrmQ9LAv7+2hj5y0AH0xk685+38wxpiZNOSXFV/
R6pnPnfDqCPK6ExE1GVX4nJEP0RWaLcFQbpxgHmDNB6OjyegCiIIe2f4tuvvw13S
t6J2WzewfV35oAVabKD2fbI7/R0W7J5b4qzCSpBchrMVRy1YXCOv9QG9W0M6haDw
bpLDsZKBmYwl7C/QB8ghZZSwLiUnuA==
=VfN6
-----END PGP SIGNATURE-----

--ZMKpDlsha5u1fCHb--
