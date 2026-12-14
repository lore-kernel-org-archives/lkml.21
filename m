Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261077;
	b=CWWKrDrwqaX4vb5F/b7th88vs3nS9QcfUZm+snkugn97sUiFOuxU0f/yxgAKQMVWzDCE
	 t7YT/w50Bp0M+Kp5ZIu83GyeQNxIuG6OTX5m6ithf1DSxSqnQO2qA0Fjca9B7dcma96Xf
	 pfFXuBM1v1ef2rZnW7xuo20j00WYLLxgFyhgriXDbS+oNBzgCSt320fNOqgcUfOtsE0rw
	 cP2Jef8V6epBDScTa8dPDwOdrxXpQJ4QjV6DOWinxsDj/crMjhQSYxupdoA3sXu/WZF4J
	 0IhVbBdc9/9sfgD6JQGzXfwteIWplrVrhSdJZALqqT5mwJkBXXdRbhmYc7TiTxGdkEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261077;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=jiKyPJ9ZUncZI/OUygxLWAW7iSd5rxle/nN4Xn9J2SY=;
	b=ohYIhe1vgBuaBSVVl6xu8mFsxlF1HrzVQj82cPeRgyu5NPmUyULeuI5mJ77y/PxPmmvk
	 p8p2F1edw+taCHn8xti1O4zIYkvpcivOlh0utE+mIOpf3uvxbDDZpZMhP4oCD7MBOhL1a
	 N4eidS1zn0ZgBfymoYPJs+QxienHEPYOVtomVduuR48dxosE/3Y3dwUtSL3xG6qt7Qw85
	 jCc684BRziBEYiGNh12jNFduCCFTmMzTfxff+3cCMugq2V3Nh7glB8aAemudhBvEns6T/
	 pO9gUwaDyXXJGuUT4r2+OAWeR9892FwTaLD1wzQj694Q/3yIUE0KQdW37+EGWCbWG+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsOcHojS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64ED4606A31D;
	Mon, 14 Dec 2026 15:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsOcHojS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D23581F00936;
	Mon, 14 Dec 2026 15:11:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261077;
	bh=jiKyPJ9ZUncZI/OUygxLWAW7iSd5rxle/nN4Xn9J2SY=;
	h=Date:From:To:Cc:Subject;
	b=HsOcHojSWPeKORusNJgqUya4nxSoQakg17cZQTQRWP5nekslltZRdHXF4plBixyh+
	 LOyakZ72tmAJmkHEydWWLVCiVCMEl7FCo6FCm+ym7usx5fpzPYZ8QsWChksehEdWFE
	 3kHQkPo7HgE/iHnRlWf3zpEyluGg1/wYQSK7gJ2PvXUbIsrovmaj58Ndf3SyyR5AKS
	 1Go3QUxKMlXRhs4whoAIo7GdcOAN6Bm+QzYQfwkhOUZ6kUwXZVPbYjHXJ6HyEYvPZ0
	 5gQtPILjk3b3Jnwr4JQXAKcGkBFn3h2PnQc6cCdLsBQuNw67H6zLxOQZPPK/QMA1Io
	 VYEFb1HUqmGsQ==
Date: Mon, 14 Dec 2026 15:11:13 +0000
From: Mark Brown <broonie@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Sander Speetjens <sander.speetjens@gmail.com>,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: linux-next: manual merge of the hwmon-staging tree with the broadcom
 tree
Message-ID: <ayAHETiVRc49wejC@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="8dKSrvMq3xXG+MFr"
Content-Disposition: inline


--8dKSrvMq3xXG+MFr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the hwmon-staging tree got conflicts in:

  drivers/hwmon/Makefile
  drivers/hwmon/Kconfig

between commit:

  a2227d693bb80 ("hwmon: add Raspberry Pi PMIC driver")

=66rom the broadcom tree and commit:

  912abfdbb5a94 ("hwmon: Add Razer PWM PC Fan Controller driver")

=66rom the hwmon-staging tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/hwmon/Kconfig
index 73d38ebcc78c7,9dbe74acb1dab..0000000000000
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@@ -2032,17 -2063,16 +2075,27 @@@ config SENSORS_RASPBERRYPI_HWMO
  	  This driver can also be built as a module. If so, the module
  	  will be called raspberrypi-hwmon.
 =20
 +config SENSORS_RASPBERRYPI_PMIC
 +	tristate "Raspberry Pi PMIC monitor"
 +	depends on RASPBERRYPI_FIRMWARE || (COMPILE_TEST && !RASPBERRYPI_FIRMWAR=
E)
 +	help
 +	  If you say yes here you get support for the PMIC
 +	  voltage, current and temperature sensors on the Raspberry Pi 5,
 +	  accessed via the firmware mailbox interface.
 +
 +	  This driver can also be built as a module. If so, the module
 +	  will be called raspberrypi-pmic-hwmon.
 +
+ config SENSORS_RAZER_PWM_PC_FAN_CONTROLLER
+ 	tristate "Razer PWM PC Fan Controller"
+ 	depends on USB_HID
+ 	help
+ 	  This driver provides support for the 8-channel Razer PWM PC Fan
+ 	  Controller.
+=20
+ 	  This driver can also be built as a module. If so, the module
+ 	  will be called razer_pwm_pc_fan_controller.
+=20
  config SENSORS_SL28CPLD
  	tristate "Kontron sl28cpld hardware monitoring driver"
  	depends on MFD_SL28CPLD || COMPILE_TEST
diff --cc drivers/hwmon/Makefile
index 33bcd57eac335,903b93f47fba3..0000000000000
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@@ -212,7 -214,7 +215,8 @@@ obj-$(CONFIG_SENSORS_PT5161L)	+=3D pt5161
  obj-$(CONFIG_SENSORS_PWM_FAN)	+=3D pwm-fan.o
  obj-$(CONFIG_SENSORS_QNAP_MCU_HWMON)	+=3D qnap-mcu-hwmon.o
  obj-$(CONFIG_SENSORS_RASPBERRYPI_HWMON)	+=3D raspberrypi-hwmon.o
 +obj-$(CONFIG_SENSORS_RASPBERRYPI_PMIC) +=3D raspberrypi-pmic-hwmon.o
+ obj-$(CONFIG_SENSORS_RAZER_PWM_PC_FAN_CONTROLLER) +=3D razer_pwm_pc_fan_c=
ontroller.o
  obj-$(CONFIG_SENSORS_SBTSI)	+=3D sbtsi_temp.o
  obj-$(CONFIG_SENSORS_SCH56XX_COMMON)+=3D sch56xx-common.o
  obj-$(CONFIG_SENSORS_SCH5627)	+=3D sch5627.o

--8dKSrvMq3xXG+MFr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgBxAACgkQJNaLcl1U
h9CvdAf9Fs/1AZSsD0jGsYGul3i1wrE5vbCqvnQRo/zfwYDi6PvT0kHbRYFqlfZ8
GF/idGvt0zkQTYZ1vqSYGRGUgBlqJNvUOExHRjS3PfHWjcjI6pwfs65Ssak9uHoz
2DEc332AHGRmoNSjH39dTbt7VClkUZKUsdM5WM3sXhcVe4BYWu52GFPXGp1ZhKAs
RDjaBbgDo2ASrqmRpKxWLuwLxmdyx4MCTiWE84hiNWXnRkEbezSk5gJchpS/0xqE
LooQuI7onMncUm8Zl6qOTeBZUvLgWjpOOMbteSYh0FtTamKoNk1/rD7dVCHdYRGR
E7s3JJAFRJaVxrD+60WuK8XY4UoRJQ==
=HSvj
-----END PGP SIGNATURE-----

--8dKSrvMq3xXG+MFr--
