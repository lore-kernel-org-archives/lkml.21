Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134925;
	b=EHmiLk6hUdex/EjOCUTfbRyfTJxve0mn1iiqcAXfFRO5BRfNR3mz65TY5NngVk7DiQtW
	 tjZ6XsK6WFs6IKTDlBRW3YK5nFSUySzc5zIr7W/GWyUJW0FsOFzJDpcGFWcXmM0VHxpWr
	 qQgv1fmT7/lr2ZtOHKWn51emW7XIGaN6Pzy2Axs0m3vaKq+1ugRdA1E+LpFqp9Ah5bYLK
	 tAIpAZPoHFvH/kyB+jOItzPxPFHirTY+uRSVZjnqcSmWg7ds1pB6XJsRtWou9IN1wngMy
	 RFJK+BMH8r8efdrSu2sl+/6tnSmna0QONZCUswW7fck8X4oy420WzDhU3AkO+sdUi4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134925;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=UPJATVxIxmRBQjhJ4wOfOv6nTKp0EX60zg9BlL9pkfE=;
	b=nH7ENEYdvCiyXnZMEzbactSnzf7EWM0y6Oajv6mMQxap0xs/J4rnraRAm9rJ3qwhdlft
	 lOUma5NREb0e7I8eYtSdHcjWjtF6xGFHY7YXY42nCF8eAexSvO6x6nf8RDWTpzfXb8uD1
	 GL38jeOTdWum1XUEvL0ECsO5tHzvZbn+gkyhLmbqjzem0Cr90FBSH89kVqglm3bJNXYaL
	 QGLVZTqcQ4xlKdhtDj+9pr5nhit4bOb+5jpQr6uONEJPFStA8gm5oUrntlv2hrMcUGXP4
	 dYuxSzCJ41VAXL/sRNTbhCgwioc5ozajpaxF4uCMXeqFYgtda//MxEgli/a+oJpeDGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=msh.ge;
	spf=pass smtp.mailfrom=msh.ge;
	dkim=pass header.d=msh.ge header.i=@msh.ge header.a=rsa-sha256 header.s=protonmail3 header.b="nN2t/Lbs";
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42907606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42907606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=msh.ge
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=msh.ge
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=msh.ge header.i=@msh.ge header.a=rsa-sha256 header.s=protonmail3 header.b=nN2t/Lbs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=msh.ge;
	s=protonmail3; t=1797134923; x=1797394123;
	bh=UPJATVxIxmRBQjhJ4wOfOv6nTKp0EX60zg9BlL9pkfE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nN2t/LbsdiUXS7TI0hFzJY7VG8/2Z+irLm6D/PNSwdh/cxtP0zXOMtL0FPwKIVHZO
	 q6jnLNxfYVfdFV0zuEWNSYguBBrlYJ3K9j6yOj4c9Gs0qWMKz63QxLA15a7I3IX/mo
	 JS5d7q3YqcfIOzMYUCZnMbWgrAdSsbuccTISSO23AteZIpCa4uwmy5bah+RtSx18xo
	 d/KjwyKflXOQqlBOPOAM7exPrJQcXeZ1AuBkrlukGvucvB0wv1+qTcyJqu5LdlTkJ5
	 7vnpfBvKyXkWIZI9Nuj53ZIzjPny9WUMFV4Ugz0b2IzoevcxNoPU1M57wr1os2Gm5R
	 iz3oCuEk8d2ow==
Date: Sun, 13 Dec 2026 04:08:36 +0000
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
From: Mirian Shilakadze <mirian@msh.ge>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, Denis Benato <denis.benato@linux.dev>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, "Derek J. Clark" <derekjohn.clark@gmail.com>, Adolfo Rodrigues <adolfotregosa@gmail.com>, Wankey Cheng <chengwq@flydigi.com>, Mirian Shilakadze <mirian@msh.ge>
Subject: [PATCH 2/2] HID: flydigi: add Apex 6
Message-ID: <20261213040946.80995-3-mirian@msh.ge>
In-Reply-To: <20261213040946.80995-1-mirian@msh.ge>
References: <20261213040946.80995-1-mirian@msh.ge>
Feedback-ID: 170041685:user:proton
X-Pm-Message-ID: e2574d29eef5a0d910163f3395fe262cffe013c1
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
Content-Transfer-Encoding: quoted-printable

The Flydigi Apex 6 (37d7:2502) uses the same vendor protocol as the
Apex 5, on a HID interface with usage page 0xffa0. Add it to the
device table.

Unlike the Apex 5, its reports are unnumbered and 32 bytes long,
and its replies end with a checksum, which the driver ignores.
It is of the new protocol generation, so its battery level is 0-10.
The driver already handles both report forms, detects the generation
with 0x07 and finds the vendor interface by usage page, so nothing
has to change.

Tested on an Apex 6 Pro (firmware 9.0.7.6) over the dongle and the
cable.

Tested-by: Adolfo Rodrigues <adolfotregosa@gmail.com>
Signed-off-by: Mirian Shilakadze <mirian@msh.ge>
---
 drivers/hid/Kconfig       | 6 +++---
 drivers/hid/hid-flydigi.c | 1 +
 drivers/hid/hid-ids.h     | 1 +
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 7a70624a3..d6e1ae712 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -390,9 +390,9 @@ config HID_FLYDIGI
 =09depends on USB_HID
 =09select POWER_SUPPLY
 =09help
-=09  Provides battery support for Flydigi Apex 5 controllers over their
-=09  USB dongle or a USB cable. The battery is exposed as a power supply.
-=09  Gamepad input itself is handled by the xpad driver.
+=09  Provides battery support for Flydigi Apex 5 and Apex 6 controllers
+=09  over their USB dongle or a USB cable. The battery is exposed as a
+=09  power supply. Gamepad input itself is handled by the xpad driver.
=20
 =09  To compile this driver as a module, choose M here: the module
 =09  will be called hid-flydigi.
diff --git a/drivers/hid/hid-flydigi.c b/drivers/hid/hid-flydigi.c
index 687170ff4..5e812cd7d 100644
--- a/drivers/hid/hid-flydigi.c
+++ b/drivers/hid/hid-flydigi.c
@@ -535,6 +535,7 @@ static void flydigi_remove(struct hid_device *hdev)
=20
 static const struct hid_device_id flydigi_devices[] =3D {
 =09{ HID_USB_DEVICE(USB_VENDOR_ID_FLYDIGI, USB_DEVICE_ID_FLYDIGI_APEX5) },
+=09{ HID_USB_DEVICE(USB_VENDOR_ID_FLYDIGI, USB_DEVICE_ID_FLYDIGI_APEX6) },
 =09{ }
 };
 MODULE_DEVICE_TABLE(hid, flydigi_devices);
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 761a6bb6b..4976aae63 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -539,6 +539,7 @@
=20
 #define USB_VENDOR_ID_FLYDIGI=09=090x37d7
 #define USB_DEVICE_ID_FLYDIGI_APEX5=090x2501
+#define USB_DEVICE_ID_FLYDIGI_APEX6=090x2502
=20
 #define USB_VENDOR_ID_FUTABA            0x0547
 #define USB_DEVICE_ID_LED_DISPLAY       0x7000
--=20
2.56.1


