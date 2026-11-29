Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.82.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994944;
	b=AQsRRVuGvj2bqH/If4W12OW1tS+e6EjSbsieNGwvIcLMEFEylvMs2/NAaicdy9gYoJKq
	 32jDImyo/2nFf+3qIMnx2UAabkKWxpc0RXzWK7Dd62JQT7CiZgo8FkVKbwoy+H2dW581w
	 K0OE1RwRv8JjBOC1mBjJgBqFX8e3rlLp5O6QZNNOLHo6CQOpy+6eSrfclgqmE6rdfiPvs
	 kAn+QBO0ZNWa5tYs+iES7tOAyoN5B6Wfdl6D9eb2O5HS4SL7Cy4mhHYC9H6WPc6nw41ET
	 muGbSQOFRoLajkda2yhTl3N9/Ndli689dXn2KTSzDp/UhnfmvEsKUUtOLylC1p6xFEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994944;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 References;
	bh=MMYCwAYYVI1HepjSOX9ITxJAUwoXiwbT8VuJbgfttPU=;
	b=eM8xsuDz/aOOvCeHoXictzXHUF+rW+wQbXyAUc1Tr7LDH7/b7RJx0rsUHUJJTCj0HZQ1
	 ldhZqsDv2wsi7VKmrDcSeFfBnSCmdQlhOn7elvDGTv/wTdwlb7J3mTuWsoi3ZkwZl50Up
	 RFjsjWUDVanXDym8KR+xFo/8Inr/iVDIVu7GLxqOj/w0Sm+G6g3DQ8THaYzAHyMCTNaLI
	 qgpuAWczWxb3qEYoZmfiQ0bNbUL1I+XBQ5mm5uHtnZ1cWKdUx+8jqW17IUR9+NzttKIGW
	 WYIM3sE1UGB3PevBoguqGbQ9b5TbAZr1VCK8CdD+Mg9cIGUDJago1sWMRaJTzb+CiBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.pl;
	spf=pass smtp.mailfrom=yahoo.pl;
	dkim=pass header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=XJNbzkSv;
	arc=none smtp.remote-ip=34.2.82.16
Received: from sonic.asd.mail.yahoo.com (sonic-euwe1-0017.asd.mail.yahoo.com [34.2.82.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F295D606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F295D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=XJNbzkSv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.pl; s=s2048; t=1795994942; bh=MMYCwAYYVI1HepjSOX9ITxJAUwoXiwbT8VuJbgfttPU=; h=From:Date:Subject:Content-Type:To:Cc:References:From:Subject:Reply-To:Content-Type; b=XJNbzkSvXw73sV5MA4huREdKYguq4lfo+INTtHmqrSTMIlx3RF3jF36Rhf2PJvEYxAZjd0SMJfLrH2a5+AKJz1sHFTyzD4gDVP/FhPXmQyg27csBkDcJmOgQ6F6qJ9FfhkgpngMYQossr8bouZaKAkXnw7bSqVSMnuy7HubibGPy9TWFADkB29Y4veve5vo3Bz8MMW8MOYTUAZS2pQ8wIdTBUgsCTx+simrnH2ylYaII84s5aOdDReLjKp4xQhivubfXfKJ+d2Wa2sQ7392yGbXG22M9IGYmV6dC2ZxmVph2AWGsknYMe/F7m950UTxmmMMHo3Jvtdf1tS7mKnvECg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795994942; bh=8xdBuztQzINHYIGYnrCf3Nh1kO3La79AoNtnZ/ZXcCO=; h=X-Sonic-MF:From:Date:Subject:To:From:Subject; b=sJPkBNaEO6zte1imeooqEmtzJSB1iivAzROJm/oJgbeEzpHdQ2dpxzEkOmvtH6xz4xzEqPunyZXyq1hcGfe7lXyn9+RefgV+BbfbXs8LKX769W/RR38AkNf8CKCLrQB7ulTK2nC0YsTv+yK3vrtt7s/RtbkOb+BO8LUMoi5W6kBkfRVjDR8Gd7RKYVuUz57IabcY4f7w3oOPc/T6jjk/ff6yvwdO9+70Gpdab5x1XDQepnvoW0pzqRnMXkbLW/aJSp4kDCr4NF6/lqMbdFxBlxlRu4MKdNM6bULSpHBWE3+dTxt17QRUyHb9BXlc76FFkXiCnbDU/TObOXRvqusfcA==
X-YMail-OSG: IgSxbmUVM1neHVvG3cPDUiczi_cFRWIk2RoRiaf2wOaAIpnCcPUHfCmYbeLc_TO
 F4.QAA2OyllVzYYr6FClxVxl3YEY20SESZM58lx7rxEWqyN6oPccU6bh3sge.NI3ZQmb7C.FoE7q
 mJEZrFx390icUS3IbEZykpdU7au8kf_p3tJqOhaHkkSi20T3o6CA9wuShA84r_SruqWV.Lr3HmEF
 v.N6CAECa_A.LfkM58gSIdoSwwUMcKIPdOXPvTxM_fNOfORMh7mezlUJCACgqd.5sxMmDuRLKXq8
 a.zfTtLnBjslpTIjtpr6FUkSI93ywaXmNcIXCaie3gq1Y5bOhJmjvXVC1Wqr_G6ePvqfBdmlh0pa
 YjYOpXk1BmzesBV21xzhexJXMUK2jiGW4IfNzHRP_oJAHsiuUAkhm0KkAO2Vw2l1PvXDzIuEraYQ
 OPT.tg1wJrIOXqmLLhtBMpw62XiOfGsIbjO1jelowdK5zZ0VEJ4dSSGZZicq7s28X0XJMU8vzFZ5
 BLqZUro0XXuaUn5w1OCR1vnagBESmF._auzzhvKiNUBQPDUjPG3qRUmSpCC3QaCZ0WooJ7Z917lQ
 Hm65HkodJpP.hK81_IQOGyZ1e6SDBnwXfscF.HSj.Z5KC.x0NWY7UNtPeWnHIQg9EkFworjpHHYf
 ihOGYUjfdTw_YBTJAUeKh1a0zj8VJ1aD.OyGo35fkAwc.tlGJZSaz_ei5r1XbtNkS3BO0csJJAjH
 S.TIoVERu_5IOtLvirZxSKGj2HYQIDidY2iIJq0w7pLouKqPR.EqcwxOixZX0vO_SwRVPSKOUTqm
 dUmSjkSHZdcecXuGEgurfFvtL4dYkVY7jLpwofO3KZCrA30opQbVfAWqde3bNaxPbx.a4gUzU8dN
 nQV5x_29OW9R3XsDUJpPbd8iJSajqr6LvcCFry.oe6zFX0ejUV4QL8UnxUnSvqxJaFqKcAYwUddS
 MFk2nu7vCNVgtVycfpv86qismcZ135TDYYFz7IFsMLs0KTXxbgp5hJyG87V6nqe64wWkF7OBzUH_
 1HKKjVzGAWlkgUsl7et7WZa5Z8KfqtNNGgGkielEbVi_xWeJgd4ffpGtMnmfvzBJggQGELl1Oers
 iyJT4WwG_8sPFkytrEINxBaEYvmXf.nIlAI_giaHqGieCGqUVfR36sgS2SOKYqmjCxxMcnu1lFhc
 ilSjiXFOjt2ZA7J35HjB8Zl6kfzQPHg1Igr4IOpWfi2WAma8eYmjqNiehNqEwI0pgOJXPp7mG3wG
 m4hgO6UTgIWokQc0sjzajWvILFrH4VYpVYXyD108Ltwx_NxSUZm6TUEnkQDTqzLD.4Ez5WdCuT4w
 fwFRUSBpasIIsHaQGL2QZj0cOQ5w5bM6Q6HacDiXGrvLXLLRrGQRCxZI_QFRswDOKPspJ5WN0Trz
 g9YKtehPYAYzNHqLvExigZ5EU7KmeRu6v_Ysusgs92CWPqZ1E.th8Ujce5M.Tlb_dRJ1C.00liR_
 MKcwSUxo5Q.3oH8c4aiqTEYzom9NheN3W_Go9XVbpYXwV4mNYa8UbQZIWifyv5NbHCZdoXCmPC3S
 QUqVmD8YP.5zXqn.hZwnYN3BiLZGeIwk3XjW_gyXWqNLTYAAxQsPLstViAeTFvEvMXW24aDOM4FU
 FwyhMdAVIyaYgRebAnJcJ2SjzUlWUXUxLK8tQN.U2PPoNFC5vVSUmube6j.877FQM65ndJ2EtiZP
 R1EeLo0Ap2F7n7pO.a942Sr3vzR8HQpnx09sCgCm6QmefXOwbHOyYqYUQXzgchHLn0dGJ8Hpzwuu
 Se9kiOIe8TQ1ZfufrSLu4Oor06eCbKEWDXrTR9BBC9IxNB5NUI34yMPgtM4FY3WB1usaz4DS2lOX
 G3whqThO_r4OR7yxICSSs92u2_m.svUHi_oPcdeeN9vByTTw.6QyfumhUOyo7aKftZ9SkoPs2Z7u
 FNXDTbjXnWv4ZKk99mLKqNsJ8rzt___CKypkqGH2Q_RPBuGwXTANnYieFEeqALYvl5lVEhxk0uJH
 lnnrpvx45fFtnHk5tOhWOHb3Be3ij2L0CPJVOpy5BfdYenRsa05iX
X-Sonic-MF: <tomasz.unger@yahoo.pl>
X-Sonic-ID: 538c6c20-4a6f-4925-a388-b773554212a9
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe1-prod-sonicconsumer-svc-106 with HTTP; Sun, 29 Nov 2026 23:29:02 +0000
Received: from dip229.lsn.ir2.yahoo.com ([87.248.99.238])
          by hello (SMTP) with SMTP ID 4a98b4b68073c3eddedde95e7e8fe940;
          Sun, 29 Nov 2026 23:29:00 +0000 (UTC)
From: Tomasz Unger <tomasz.unger@yahoo.pl>
Date: Mon, 30 Nov 2026 00:28:58 +0100
Subject: [PATCH] greybus: gb-beagleplay: Select CRC32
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
Message-Id: <20261130-gb-beagleplay-select-crc32-v1-1-20c378cab331@yahoo.pl>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBCF4auUWTvQJBKqVxEXSZykU0ItGRWl9
 O6OdvnDe98KQo1J4Nyt0OjFwvdZwxw6SGOYCyHftMH21hvjeiwRI4VSaanhg0KV0gNTS85i9n5
 wJx0dswcFlkaZ33/8ct1bnnHSw0+EbfsClGZrB34AAAA=
X-Change-ID: 20261130-gb-beagleplay-select-crc32-f668391304f6
To: Ayush Singh <ayushdevel1325@gmail.com>, Johan Hovold <johan@kernel.org>, 
 Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ayush Singh <ayush@beagleboard.org>, greybus-dev@lists.linaro.org, 
 linux-kernel@vger.kernel.org, Tomasz Unger <tomasz.unger@yahoo.pl>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795994939; l=1455;
 i=tomasz.unger@yahoo.pl; s=20260311; h=from:subject:message-id;
 bh=FdJmN5Onf22yGck12Sudbl7ihgqeimyL2gWuscM5Vo4=;
 b=kg2+OHt8xZSiSCM8gTXHq7BxOv6PlHAdz3FmlV2Sw0TNIWgAmpeeiPyw9v1W0mQbSPgOGSQ7a
 PJ2MBCc3FClDoD+gugvEJ6j/G4/Voezgp0TUG8hqpCdwOwI1RZw8Ral
X-Developer-Key: i=tomasz.unger@yahoo.pl; a=ed25519;
 pk=EPPsO91uz/0J2cTQ6ol+dgxYaieEc9dKSXWUb51n46c=
References: <20261130-gb-beagleplay-select-crc32-v1-1-20c378cab331.ref@yahoo.pl>

The firmware upload support calls crc32() in cc1352_prepare(), but
GREYBUS_BEAGLEPLAY does not select CRC32. When nothing else selects it,
the kernel fails to link:

  ld: drivers/greybus/gb-beagleplay.o: in function `cc1352_prepare':
  gb-beagleplay.c:(.text.unlikely+0x34b): undefined reference to `crc32_le'

This was reproduced with an x86 allnoconfig with BLOCK disabled and
GPIOLIB, SERIAL_DEV_BUS and the driver enabled. In most configurations
CRC32 is selected elsewhere (OF_FLATTREE on arm64, EFI_PARTITION with
BLOCK), which hides the problem.

Select CRC32, as the driver already does for CRC_CCITT.

Fixes: 0cf7befa3ea2 ("greybus: gb-beagleplay: Add firmware upload API")
Signed-off-by: Tomasz Unger <tomasz.unger@yahoo.pl>
---
An AI coding assistant (Claude) helped find the bug and draft the fix.
---
 drivers/greybus/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/greybus/Kconfig b/drivers/greybus/Kconfig
index c3f056d28b01..9c08964dd8be 100644
--- a/drivers/greybus/Kconfig
+++ b/drivers/greybus/Kconfig
@@ -20,6 +20,7 @@ if GREYBUS
 config GREYBUS_BEAGLEPLAY
 	tristate "Greybus BeaglePlay driver"
 	depends on SERIAL_DEV_BUS
+	select CRC32
 	select CRC_CCITT
 	select FW_LOADER
 	select FW_UPLOAD

---
base-commit: 4f618bb81ea5403c0922bda75411c4669b8a4641
change-id: 20261130-gb-beagleplay-select-crc32-f668391304f6

Best regards,
--  
Tomasz Unger <tomasz.unger@yahoo.pl>

