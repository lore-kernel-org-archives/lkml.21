Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.82.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255151;
	b=qtzgzlS7WiwV8UE8hhsQJdRgEBblWlQDQQYuPVpthsmgs4saREcy5XQovUoeZLHnoHZx
	 hbe4bmGWXtkcgi8to3RuXZze4/RjGVuB1XZe7iOkS7y7VcUr6K1GsBxA5HwCBYnZTQHTJ
	 J79sC660ErUlJTMPHQtsbOL29pAQd/k7IJnBM8WOGIpUVO6hcPcgsegvCJGOX2jPBT5lY
	 0ngGlol1cHQAe69sDuRVHAVYrvtxtKuLGWbPwVrEQM9IZahqK3znBb9pJPCYkQYMnsaqC
	 NLUc+5zj+m2Omi0qFj3WNZV8v8JYv1eihOjZlhHBLCQu9ZqQPBTc+ZUDFzNCezYmF7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255151;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 References;
	bh=dKymDhqHlARBMMBIi6UUBXMc/deynWNfYg4wDhm2yiY=;
	b=WBDJXMJW4CP7GKRv1o4Wy+IkFTxri9ympUbXAdt0hngzdHiXd9VxaqqR73u05Tbr19Kq
	 r574X1U92G9DmcyL5wzUlSu2cSh9Kcr1NZLe95QQThnxUzgnd0onCzx+VB+gVg4XYQALi
	 lrfM0wNCHbTp9JdGt3Xq6Ho7Y9rLMJTg+QT5haPm5oYjc+s1/UKwA85T548eWO83ga067
	 wzNox6MzfQBNlXBpCyDRPFk4Mqa+ZEtebeoIoElGk79xYgJUGuugV/xmRythmoejknAuM
	 U97C3jquoHgztOee092UMjHF+gspfaRyGK/h1lbotOWsk3/AEL54lBJz8galXUQzvhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.pl;
	spf=pass smtp.mailfrom=yahoo.pl;
	dkim=pass header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=eXQbh1R7;
	arc=none smtp.remote-ip=34.2.82.16
Received: from sonic.asd.mail.yahoo.com (sonic-euwe1-0017.asd.mail.yahoo.com [34.2.82.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D2A606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D2A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=eXQbh1R7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.pl; s=s2048; t=1796255148; bh=dKymDhqHlARBMMBIi6UUBXMc/deynWNfYg4wDhm2yiY=; h=From:Date:Subject:Content-Type:To:Cc:References:From:Subject:Reply-To:Content-Type; b=eXQbh1R7W8EBdLPs6h+UrDAJc6KMbQ2sg2fzjpntJjEUDxdNWikCdWTXzJjRK+PIw7HBjA+GNUWCHSOhkk+4ZxAB2JnZYJUdmUdgrL+CP1KmodXzdI900jsEgqS26Aceq1vDBD2292xUq9kPGRiC8ALvnV8lnc49XbyB/mYJfs7FoynDojrK8wt373VfoL+A1MnohteFHFJXkTWS2sWtOgV17s9ypWNoGGAMivgRLUhw9vjLkMJqRf7NVtb2f668eTnkZT/C98fZupIdnCx9NDlFanhY+8aYki8E05O26U/F+nBQCduGYbc+Q+L5XvZmv+DJUyYFMGx94HmlYYu7RQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796255148; bh=10malXibv7QtKXfI2NJd1tYzdzKLyZp1sQ0fVioU6XX=; h=X-Sonic-MF:From:Date:Subject:To:From:Subject; b=K+Rxc/iDbnfxRDnTVDdnDikeag7AzF4wEuCu/sG5lkXF8pFwcJz5qMpWTKH3dPZp8fyzHkx+FaXq+nKu2+iLtQ6YG+OgkYcxWOw+ysHqdBp02IlBp41i12F2Q4KO0sQ7xDGf4EPhi/b4VoYw5KfFr4aPNDxASQPRHbdYAGT0OOq2wbUbOLh+26pr2youfZPisFqhtUPWHq+i6lCDAl+DWgFykD4vNkk0Eyv/HAnMxipwizq8ExEvrukQY82WWi0JVX9XDdG/cK1SVLm+1cTT3bbDeEdsra1ZRl0MYQhFcAiO1U5VgjhIm9ZNMikPx+iYKO1g8rrVkMuLy4F7jLbS6g==
X-YMail-OSG: ywxwFaQVM1lsHLngQ8CW6mu70zZJBLh3FTZbDBVGC7uKHlDVQYFfj1HqoECV1T_
 bnYtyI9yYX7RjyELrkExacgwh1IiA5uFAxPTOc.sGczps1pATSi0TC5y3BjfG68TXP_GRKS8fNpJ
 TfYbk3T3VmcCVayTb58SO3_T267S91Z3_kDNzPm7DGrNC_H1qJRbU52e8jO2LcFgb3P.cUGfV8xK
 L56nTzxRKAFOTDWTQoLrUhVilmBgQcNe5MVoBTJUWCXMbZasWxgoDXwWo1tRm16GUbOFR3e8S8pP
 bSABnnBKbBXM6yXwShvkGDIsNnsmjhEY2GUEy1FPHTRKM6hCV6bYqDipY16ebp1FooqY3Rw6s9Vn
 .aNGKE_F7z.8eJPggyS7sD800zzKOEmJwMxkszEpyEjFJVycDeIlUi5d9Iz_dmnRvpTxH3Q.GIuT
 K6tSgnrdZQHiGH1qJvUrxYhH9.L_nGbGmgACtcRlYgoGPoJTBUcSbdCuMJMz4C9f76FF2cXwXJwR
 FnPs2H2nkUr8jYJuIH3ej7Ez9EBTdGzx5rzt7466hH0SnB65zQ9TuKriufjU1nQZvCJ_ST7quyTg
 ybSoEx.GaVPjkwpx0DKWR6HCU9QpVkoRLiqpoKqV_J3V_cQCnSqb17YsElRsc5yBOR2._hEDUbO4
 UeaYsONvSr67zed2EVF0_c6PAiBEL7scBO6QCffFTjUzeDjlzOYSopAsl7Moej5LSvpvL8rQTa2g
 VGD6AfAP.PH0ruHKoWPJz6r0rkSS503cM2uYmHanSxloQTWBioB.XdYc4cGOv0veApq.cYYTvAZT
 1Wb9HGzWMJt2w7QJVY9i3R8jJ0LAXKnFwthztpVolqQlE1sTNJaz15hgHC_ifT.X8ckVbdG73rEc
 OM2z0Z1zlcQbbsrlFg7vufaScuarN9fHuv8bhR6IBWD3iRNjURQrR7lwtZDHX1RRGYyb6bsV9qsG
 TfACUBXIeHVy_YuqYNV0Rl1ZJPesdKASjhZqROgKF3Nij79tGWd7p3UaZJ.LFf1AVOw4Gh3Z50DX
 XcIRWSQF0.DpZVARO_n1DDKgsC2yb369Ad9qd9_qgTO8PC3p587TMUeyCg4oVpA1UJ8SSXa.MC3x
 jBQdI4JKxPYejq8TYkS2jeJDWw1R6HC.uonwo6Av5ouVwFA.q7IWkj3kA3cgZlHldDCpcwSTBzOo
 hJWzWV9UFfsfBhRg.SnThToNfLelP_G6ouyvfzdruhTszh1OmBLwoWTtnAgSGCz4xsGk6C87oi1l
 h_wK983wPVmmXwm0EXhf6qGUAU8l968Pqtj2Dbmu42wsFKjLlaVZgXlWCRfEOiEWRIxpL.AofOSz
 nBwyA5sHKkRHtNDIpw90SkWoq7.DBaEhJyYcehdw_8IZ3OXYFiK3I78SZ8je0dfuQgUC9uer6MCF
 Ybxz6oRxIZPP_Vnl4NUzHd2DVHjcP_aEhbR8sTKzuJzn0wZZTkrfQVGwG_M_HMgbH3KBYeuoGw9q
 GGZtLSMi4q5xma4mieMVfflmjuv1I.pbgZhRDXk8U3U.O7BzOdWMEndhcGjWWCJ9h.cgYl6bM_9V
 X0XxoD3dBexqhP0osR_3ue_tnV8luID2y5RK_c_J8_wi9vrxMpF5Iq_lBEqAFwPpS3qEZ1gKazWA
 vYyU02wZYUJrrd2X9wt9GKqZBUFnw0D7tCe6K4BBVEB9XAzCWW4kjkQqGB5XHDTljf3k5WnFscPq
 YkSEeCn_Orrv3uZu137EQBVa.Fr2r_zML8q1FMkiqOv.8RyUF6OuuLMDv31jjy0Y.QxaTynqgzDo
 Q2EwcxaRx9ZdXi505MgR0WBfTUBqMSJnsj3z_WWJ_oELFKB9LkEFBviH1L7MegPzatIxb6b2tWzz
 Bl98ZGQsK0GQ5Tqe5Xo3yUKANfoZ0Rw7GtFe0_sgIeW5TtnepECA.GOHpDoV_hbb_.jJIEpIGSQ_
 VXjEtLxdwNRjBKPGjD8R2zJ0XCLgNXtBazmeK89LEoEtT6M_AYhCXbqizaMdPvAAiQzhfSSTuAkV
 R2Hg4.JVBDmIpDbjGieRpfrBFB_Z.zVoI2cmw618YmIZrF.zuTWA-
X-Sonic-MF: <tomasz.unger@yahoo.pl>
X-Sonic-ID: 2494e759-9d5e-4c4c-a761-a50d604c34e1
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe1-prod-sonicconsumer-svc-105 with HTTP; Wed, 2 Dec 2026 23:45:48 +0000
Received: from dip120.lsn.ir2.yahoo.com ([87.248.99.129])
          by hello (SMTP) with SMTP ID ba76baf623c04c95c009527b9a38cd61;
          Wed, 02 Dec 2026 23:45:44 +0000 (UTC)
From: Tomasz Unger <tomasz.unger@yahoo.pl>
Date: Thu, 03 Dec 2026 00:45:42 +0100
Subject: [PATCH] greybus: gb-beagleplay: Pass jiffies to
 serdev_device_wait_until_sent()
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
Message-Id: <20261203-gb-beagleplay-wait-until-sent-jiffies-v1-1-e821aba69c25@yahoo.pl>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQ7CIBBA0as0s3aSFo1Wr2K6gGHAaQg2QG1N0
 7uLuvyb9zfInIQz3JoNEr8kyzPW6A4N0ENHzyi2NqhWnTvVHtEbNKx94CnoNy5aCs6xSMDMseA
 ozlUO6eSot9Rf9cVCtabETtbf5z78O89mZCpfHPb9A/0g6X2JAAAA
X-Change-ID: 20261203-gb-beagleplay-wait-until-sent-jiffies-c4fc8dc89a7d
To: Ayush Singh <ayushdevel1325@gmail.com>, Johan Hovold <johan@kernel.org>, 
 Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ayush Singh <ayush@beagleboard.org>, greybus-dev@lists.linaro.org, 
 linux-kernel@vger.kernel.org, Tomasz Unger <tomasz.unger@yahoo.pl>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796255143; l=1753;
 i=tomasz.unger@yahoo.pl; s=20260311; h=from:subject:message-id;
 bh=yt2N8PoeYNCv7FsBlkbZHMNU7jY8GL5+asDNPVcu7Os=;
 b=bDqml7W6XLChTWouwMqHSdx4lNIKSdtLilGZae4v4Fu2NHy/8eR6XBJL1iNwLHvix48o5m4n3
 ZlpWbtJQUesDeplm5TCTv+YycREd/HGBNwsH33Ov+HRBjduthWv0m0J
X-Developer-Key: i=tomasz.unger@yahoo.pl; a=ed25519;
 pk=EPPsO91uz/0J2cTQ6ol+dgxYaieEc9dKSXWUb51n46c=
References: <20261203-gb-beagleplay-wait-until-sent-jiffies-v1-1-e821aba69c25.ref@yahoo.pl>

cc1352_prepare() passes CC1352_BOOTLOADER_TIMEOUT (2000, meant as
milliseconds) directly to serdev_device_wait_until_sent(), which takes
the timeout in jiffies. With HZ=250, as on the BeaglePlay, it waits up
to 8 seconds instead of 2.

Convert it with msecs_to_jiffies(), as the other users of this constant
in the driver already do.

Fixes: 0cf7befa3ea2 ("greybus: gb-beagleplay: Add firmware upload API")
Signed-off-by: Tomasz Unger <tomasz.unger@yahoo.pl>
---
Verified on a BeaglePlay (HZ=250) with a kprobe on tty_wait_until_sent()
while re-uploading the image already in the CC1352 (the driver skips
reflashing): the timeout passed from cc1352_prepare() is 2000 without
this patch and 500 with it. The arm64 object code differs only in that
constant (#0x7d0 -> #0x1f4).

An AI coding assistant (Claude) helped find the bug and draft the fix;
the change was tested as described above.
---
 drivers/greybus/gb-beagleplay.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/greybus/gb-beagleplay.c b/drivers/greybus/gb-beagleplay.c
index 13cbd8c5e9d4..22bdfc8e5f4b 100644
--- a/drivers/greybus/gb-beagleplay.c
+++ b/drivers/greybus/gb-beagleplay.c
@@ -978,7 +978,8 @@ static enum fw_upload_err cc1352_prepare(struct fw_upload *fw_upload,
 	msleep(200);
 	flush_work(&bg->tx_work);
 
-	serdev_device_wait_until_sent(bg->sd, CC1352_BOOTLOADER_TIMEOUT);
+	serdev_device_wait_until_sent(bg->sd,
+				      msecs_to_jiffies(CC1352_BOOTLOADER_TIMEOUT));
 
 	WRITE_ONCE(bg->flashing_mode, true);
 

---
base-commit: 4f6f0ad4a3322d445ac6cc8bba32cc35b4372a4a
change-id: 20261203-gb-beagleplay-wait-until-sent-jiffies-c4fc8dc89a7d

Best regards,
--  
Tomasz Unger <tomasz.unger@yahoo.pl>

