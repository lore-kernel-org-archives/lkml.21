Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907335;
	b=OIUD9ucVs2L17iI/mYNDGXb/GJmgRmVogp6wXBSQkPp7P2QEg14FfisvNtCzHqwGKIlt
	 FRhMBjQMDujygoO+Q+JvHoyuDTvDHErMS/PnRuitSMAvVqLYw786RaczJVp3fGo7/Ue8Q
	 n5KzmldBofAMtpfmn6g8pQDTZ5ZWV3Ts5p7UJzoTFoXuR9cuy1MsIJLkTfwpkPGcrT7mJ
	 ZttzeCryfgM3PotiCaZx3Mx8KArFQnOmArbHsBib/9A3jjU+eDmqqKSImgQrPe2rLKMU4
	 dFUbRHJQ0VacFPhPXgFtph/ZGQt6ocgzHQpgVWga5lWXXsh475EqP2N1qsLfY/LCkbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8gQQ2gghzOlxrDUv0b4wopeQy4vBrvP17GC1g+sy0Y8=;
	b=ZH2CJiAFDu9uq0uYltJ71lie5z2ZdmVrXxraN5vFegAmTOa8t/qSyGu3xDbg1MChMcnX
	 84NTgJwTwS0Iyi+dZBdNn1wb8yPnQSuMGVWO8armAqPNKXV1cGz80VPIYFT7b0LhyejYp
	 VOcbQ8Raugv2+gFwMzJp+tk0B6dO8B4siOD/eo6hbX4r0Mp4DsK9frXCjG577fjc/+Kg6
	 fnuK/oSqSLPq1Ow+l56Imws1zIETuQdkwSBBu3wXaJ14eS1hoRoP72IZijh2DjaYQ2xK1
	 8lmzZql8IcaNAqh7w0I0TXBvveJorZhNFH3sDP6bP1QFEBiQEKedUTRzKfgXwIUTbBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAxsELTN;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2909E606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2909E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAxsELTN
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1cb35093so4274525e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907333; x=1797512133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8gQQ2gghzOlxrDUv0b4wopeQy4vBrvP17GC1g+sy0Y8=;
        b=OAxsELTNWZ9j4037CMcNsUwFZWMo3v7yDuXFMLcVwiJpTOUTOf7gwY0zQDwXcBYojv
         ggaNYJ0OQ8gSd6mHofDQ86NYeHOo78lHI+Y25ZUnbwl6aY1v6hIgoYpIefKnt7NsINwt
         0fGVvBYmULiCByqKNIpzf5nYi0WVsk50H0P1JiqvuACsigPk27E4oA0QmGezbVB6tFWo
         eWRMoA/WnEG4IfOW+hfRc7x6rzisVIcHfzrr0Cy7McOyS1i899+Eh5QM0fer8Y8Ev6wm
         Hp2ExhRo6aFzwm7xd7n0w2EW6vdlgfUx2ASYAPZxT28AZVr8NIicDWkd0cPklKAWzEpG
         toqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907333; x=1797512133;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8gQQ2gghzOlxrDUv0b4wopeQy4vBrvP17GC1g+sy0Y8=;
        b=EiwLar4ugMK/L1QolNT50h/866pbATIPfAKP6JPhnvdY0qeXvhkOy+pWgJbLo0eJRW
         V0D42CNCT4ppMviHQ1RJX4gYph7bOExvaxPWWYxkmnq1yofBzkxkYmdqosCKPxIh2Fyz
         uT9c23u7gzrAlVNRonjcPBXubrqlms9HThx0TqmwQIfkQI2pJUxh0+G3P2qFnMSrCxhR
         w6uJj8WajwuzK/qHgLiAkbU+x82mja3OwkNsKUtE2BZ5DnEfg8cM5vBGoI9hqMIF+wQ6
         KyWtduwDb4nBlDTZhSkflje1KxphqbS/25F+vKhHqRaS5JBbFds2Pw89qGGAqmdMLm6Q
         7pnw==
X-Forwarded-Encrypted: i=1; AL+hErFkMfbRM4VqcSWEkZTsG4TUDq404v/d8KmZsQvlJH8eTOMpMpIpskw5FRF2mUy5tC8Zslr4uysL8gjRoFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/J7EVjNHPNRZhn03nzFcYRXECsYw1plv1Kf16efSsRmSiCS9m2
	fim2OC+pe3U8AlAaOCXM5jOzCqNSisCBA1sR/6IEpq3jiGl4Kwerb3HW
X-Gm-Gg: AZFdTZdNnH076J/369lVuhim5PnXzi3NoF5rvLZI+vs9NAMfpmamo4LO9UkH0mwO+Bo
	jCxpBElDhUDJa2AhUhI6G9bsYu8H9j3zGG1Ut70ElUL3joF+qurMSNW2EU08B4XasJzia9aUzXO
	m834Q8SFSsw5NcPKVAEuk2qQ/3UjG9Zon7AQ5ffVqj5pyWxaBNVQmbUBGXm5e71K/b39zKpLu3S
	qHovlP4b1VFSK/LgrEI3Ds25T+aiQU8Vpm5iIk9QW1oyQC7aAqJoDs+t1BJyjzGENOY6VJCVsAD
	7X5L4PSyUuYtDiqTDocLUInPflBnH+XT9SVz793Yflg8YkYYAXpmrksppNyIc6Cd8wilQMPke5A
	3g00kYFFbHxrob/E/N78nfqfCMwI+aa6gSVWqjne8EqnG3aiAkpNsPiAHKHhWtk7MQxWzkqQcgj
	9Eq6VbTkSKo+PQToOaK+uEdMDanABnmWTxJfyaZelZ2lTzB+cIIENduxf65UzuaWnNOjjDiMrAv
	FIE1rlPZpl14f13ALH9YFicl7GReb4A+XC6ra8ER6EGrn6aOQ6LTl7uNkA7updOR0GaP6aMgeeA
	K8SM3DES3B4k9/aIn+PSElLEDznQAwY=
X-Received: by 2002:a05:600c:354c:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bc0ed1dec9mr121984315e9.12.1796907333400;
        Thu, 10 Dec 2026 04:55:33 -0800 (PST)
Received: from rpi5.lan ([37.228.200.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aaf2cbasm43384785e9.4.2026.12.10.04.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:55:32 -0800 (PST)
From: Fabio Baltieri <fabio.baltieri@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Mario Limonciello <superm1@kernel.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Frank Li <Frank.Li@nxp.com>,
	Pengfei Lv <lvpengfei20@huawei.com>,
	Shunbo Shi <shishunbo@cmss.chinamobile.com>,
	Lovekesh Solanki <lovekeshsolanki00@gmail.com>,
	Nikhil Solanke <nikhilsolanke5@gmail.com>,
	Fabio Baltieri <fabio.baltieri@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: hub: disable autosuspend for Cypress CY7C65642
Date: Thu, 10 Dec 2026 12:55:30 +0000
Message-ID: <20261210125530.3376-1-fabio.baltieri@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the Cypress CY7C65642 (04b4:6572) hub to hub_id_table with
HUB_QUIRK_DISABLE_AUTOSUSPEND, matching its sibling CY7C65632
(04b4:6570). Without this quirk, the hub can enter runtime autosuspend
before downstream devices finish powering up and enumerating, causing
them not to be detected.

Signed-off-by: Fabio Baltieri <fabio.baltieri@gmail.com>
---

Hi,

bumped into this issue on a custom board, no eeprom default device
config, looking at the commit history it seems like the same issue as
the previous gen device. No idea if there are off the shelf hubs using
this but I'd imagine they may be affected as well.

Cheers,
Fabio

 drivers/usb/core/hub.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/core/hub.c b/drivers/usb/core/hub.c
index ade7cf039af8..a435912c2c60 100644
--- a/drivers/usb/core/hub.c
+++ b/drivers/usb/core/hub.c
@@ -48,6 +48,7 @@
 #define USB_PRODUCT_USB5534B			0x5534
 #define USB_VENDOR_CYPRESS			0x04b4
 #define USB_PRODUCT_CY7C65632			0x6570
+#define USB_PRODUCT_CY7C65642			0x6572
 #define USB_VENDOR_TEXAS_INSTRUMENTS		0x0451
 #define USB_PRODUCT_TUSB8041_USB3		0x8140
 #define USB_PRODUCT_TUSB8041_USB2		0x8142
@@ -6039,6 +6040,11 @@ static const struct usb_device_id hub_id_table[] = {
       .idVendor = USB_VENDOR_CYPRESS,
       .idProduct = USB_PRODUCT_CY7C65632,
       .driver_info = HUB_QUIRK_DISABLE_AUTOSUSPEND},
+    { .match_flags = USB_DEVICE_ID_MATCH_VENDOR
+                   | USB_DEVICE_ID_MATCH_PRODUCT,
+      .idVendor = USB_VENDOR_CYPRESS,
+      .idProduct = USB_PRODUCT_CY7C65642,
+      .driver_info = HUB_QUIRK_DISABLE_AUTOSUSPEND},
     { .match_flags = USB_DEVICE_ID_MATCH_VENDOR
 			| USB_DEVICE_ID_MATCH_INT_CLASS,
       .idVendor = USB_VENDOR_GENESYS_LOGIC,
-- 
2.47.3

