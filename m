Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468699;
	b=u8WY4m9s+NBA2qj+MZTEvkiEwE70UHwlkRqWFb7tfKcDZOZsiKB3MZEnir8RuNaBg8Hw
	 F9/CKCPIJYpSuxxyHW2scOhFvcAui8/xmki2BVD59XikMNA1JFcqJI/be+ypf5RS+/qvZ
	 N1zLULJnwwR0Uj3leauL2wTa4mp7ASWccUN7a4m6bX8QSZRsYkvClS3Z3d8FgYaOuZiMu
	 t/1+meExq2W3XObit13IV9eSk6r4Uu5gh8nxf2R+Ih8HqnWV6AW3JKKRlILDvuUUeIHMV
	 5gJhg3zGBWOXhuxdSDmUffk0wNRk5KwKGEyHUsCnZPbqLpQcbQ4DENCm6qNFEFWQo3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F3ZBH8zqsOugPCSjZtTFDyNcjoRbt0/luOB+j4APYA0=;
	b=1Ku8TviuByW3533dcTFLLK3sMIKqf2P8yAr83Ux+7bWq8CCaJlkVsCmQCzv7Ova2SWuG
	 XaQoqHVeLv9VbSXKaUi5pe/K2vP5xRw2Q+gaqLLQTyk5P6keLgx0k9JTD/QtRxpKPehP7
	 DZo8ZFrIqXOpCh82P1jPwwZtCs2b20I2uifjKAL/FRq8HKqUKzCVzyWYSpAzOiY/YnwgP
	 q6SZ5NuPVUlLyJw76NshBk7S0Ex7Y0EnSdCrzCq7kZrqkqyqLHc5hX8TS5eP1xniFOcvl
	 SIZw6wrop6C2YM9Jzwls2JX2ZKWkkmWfBRyO11WHy8XSsC14Rd7equ5kJ89RYWF/4GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r528HrcN;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE597606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE597606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r528HrcN
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so50135075e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798468697; x=1799073497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3ZBH8zqsOugPCSjZtTFDyNcjoRbt0/luOB+j4APYA0=;
        b=r528HrcN419Y6DbK7N+TA/jGFfZeY9SC5rVir2E8gs+CO+WGQHkTvl36/Ras7Ss1s1
         440KMc3j8m6tijOrvfoxl72XFJsB5FDlIOLLZoEApERg1+RVtYHfd7QMqEW3bvYnY8/K
         ehz6ggc4dLon4Knk6ITbJvZMWHZdUhQmhHKgayFhUoKsRqKwY13iyLPOIbPbf8dDG5Nf
         oGYTVm61bt8XxhH/j7s9BFCVTvaBDa4RQt1SJYCPYg1wImjKNWJVsgmdvbnrzIIq4oyt
         8CAr1ISPwR8ohHN0gchiUhE+GYyVhYB2eM3Qqyq/ELGrijO8qADJYGdFmdTpHxYLFKuK
         CA5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468697; x=1799073497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3ZBH8zqsOugPCSjZtTFDyNcjoRbt0/luOB+j4APYA0=;
        b=OhjtAAJQJ8hB78Z6Fhk5wyhIP2P/jkQX2VAgoXxz2S5MEEc6qa5qrlmI02pWk+wLey
         w8Bioaqt0kUpOKovhYDpOEm/WWf/FuhOOnX1pFxvnR48LzgyAWuCCX8BkOMOS80XIlTC
         zYeWGk1Yo2t77EJh7+TIDnkgC1Yx1EFqhLqFQPou8G1KDIA8priQQEpcbPKAzGOFRXz3
         Uyqg6Dj22fXmg5paZ61KABVblYmItXLGkkJpFBsm62IAhIdMWzKN4b1A1dYZYwLGBOvk
         lxCQTecgkUZWxGpnZGI1IZb1ojlvcOqGRGFU/emyEpH1gA5UdWfRHU5N2GLvEQvNTbsD
         qZPg==
X-Forwarded-Encrypted: i=1; AL+hErErbAxYpGYJRNVvGaqHGzd9sNd/j4R/31o3io4reFZQIDzrPqvBI5ctzGj+z/0Coz8DGeBYeITKBdV5hWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVTR+SvutWsWxYL0a066UcAiWBMOfqIT5GJT+3NDEiXMcQQWCz
	e9zhMtL9m6S7lVmOqQTnbR07Jtk28hLmIpu4s3WVs67e4zObwIvXT3Pa
X-Gm-Gg: AZFdTZf9UgMQ0nsywMcJ+ZBn9S/EvtiStnS9D/G2sYKzL9lA4ie2ekBNVcAi1n0pyxm
	xFW+WVGsBNGKthocC9B/VYlnTWF1lTidrYB1S3w7I6dA1iTj41mDbmcgsDen+COVqGG1Hu9FrBC
	F09y/lip+esfp9Gl4m5RNs06KhRq24kx96qAsofmc/Dz4mpY+wTMVUqaWblDbIpkFYEbBAaYk8J
	4HthQJahMZ0gM5N94uazJv1zVidL+QmEizRxadw1tfDYRQDfhyfqs/IKgqiFl4CrtKbZXL4KDgl
	38ererh0S+mCmh2yVw1p9bUjgWXk4EOasKTCQdsL+VUggDC00O+qgXYYg0igcLOIxL/c9qQitLX
	jJ9Hrl6KwrUqYb+CG/DMyEST+s0DvOX0o0K4Prti5My4prRlINA4wS1BqIHs1P0ZQxEyOChIFWQ
	YPbMMCtGrcDU5r+cZhTedD2wnnUiIlKsleSw1euXe1KzTlruIWaTCbR+GsPxUT0OPfqh44BXsDe
	gggj3XkxbpskILT8Bngf15g3BRPhxnr6bE8b4xqLZDi1eMitPUk+GWaLr8hQzkKLQvdRRu8tcm8
	jotieU+VMmNj6MfenlzEFUPI7zn4dZVFKZVIQSC4xVHvlR0E8ZzqbI38zCaXF7Q4V3xytC03i7p
	k3KFkrs1EDiAJG5w6LiZO/IdGTvdFcV290SvgtdogMRfH1HHg0djlUwvUG1Nyd4BBToU/FwT6Qq
	cNfzrkpaFgsGQhRGUntA6aIP8ldWbzWGPDSRPQ7WeoLgmkLes7b3TC9g==
X-Received: by 2002:a05:600c:a47:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdcf8a1f4cmr327786305e9.17.1798468697044;
        Mon, 28 Dec 2026 06:38:17 -0800 (PST)
Received: from sergio-82n7 ([134.255.160.181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm578244685e9.7.2026.12.28.06.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:38:16 -0800 (PST)
From: Sergio Melas <sergiomelas@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sergio Melas <sergiomelas@gmail.com>
Subject: [PATCH 1/2] hwmon: (yogafan) Drop nonexistent second fan on Yoga 7 16ARP8
Date: Mon, 28 Dec 2026 15:38:13 +0100
Message-ID: <20261228143813.1546091-1-sergiomelas@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <MSG_ID_0>
References: <MSG_ID_0>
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

The Lenovo Yoga 7 16ARP8 (83BS) currently uses xiaoxin_8bit_dual_cfg,
which exposes both FANS and FA2S. According to Lenovo's Hardware
Maintenance Manual, this chassis only has a single cooling fan, so FA2S
is just an unused EC template field that always reports 0.

Switch Yoga 7 16ARP8 to yoga_8bit_fans_cfg to expose only FANS, and
update the reference table in Documentation/hwmon/yogafan.rst.

Fixes: 9c110a467686 ("hwmon: (yogafan) Add support for new Lenovo models")
Signed-off-by: Sergio Melas <sergiomelas@gmail.com>
---
 Documentation/hwmon/yogafan.rst | 2 +-
 drivers/hwmon/yogafan.c         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/hwmon/yogafan.rst b/Documentation/hwmon/yogafan.rst
index b49dbb3ad..73856a2ef 100644
--- a/Documentation/hwmon/yogafan.rst
+++ b/Documentation/hwmon/yogafan.rst
@@ -108,7 +108,7 @@ immediately to ensure the user knows the fan has stopped.
  83RU           | Legion Pro 7 16     | 0x03/0x06 | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
  83KF           | Yoga Pro 7 14IAH    | 0x104     | \_SB.PC00.LPCB.EC0.FA1S (Fan1) |  8-bit | 100
  83KF           | Yoga Pro 7 14IAH    | 0x137     | \_SB.PC00.LPCB.EC0.FA2S (Fan2) |  8-bit | 100
- 83BS           | Yoga 7 16ARP8       | 0x03/0x06 | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
+ 83BS           | Yoga 7 16ARP8       | 0x06      | \_SB.PCI0.LPC0.EC0.FANS        |  8-bit | 100
  83RU           | Legion Pro 7 16     | 0x04      | \_SB.PCI0.LPC0.EC0.FASF (Fan3) |  8-bit | 100
  82KR           | IdeaPad 3 15ADA6    | 0x06      | \_SB.PCI0.LPC0.EC0.FANS        |  8-bit | 100
  81YQ           | IdeaPad 5 15ARE05   | 0x06      | \_SB.PCI0.LPC0.EC0.FANS        |  8-bit | 100
diff --git a/drivers/hwmon/yogafan.c b/drivers/hwmon/yogafan.c
index 6fb7960dd..0dcd8d07b 100644
--- a/drivers/hwmon/yogafan.c
+++ b/drivers/hwmon/yogafan.c
@@ -377,7 +377,7 @@ static const struct dmi_system_id yogafan_quirks[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
 			DMI_MATCH(DMI_PRODUCT_FAMILY, "Yoga 7 16ARP8"),
 		},
-		.driver_data = (void *)&xiaoxin_8bit_dual_cfg,
+		.driver_data = (void *)&yoga_8bit_fans_cfg,
 	},
 	{
 		.ident = "Lenovo Yoga Pro 9 16IMH9 (83DN)",
-- 
2.55.0

