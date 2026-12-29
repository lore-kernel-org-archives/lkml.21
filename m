Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544384;
	b=h9CakpOPXWe8VXJyx+nyPm8RGBVHPxGtht0p6cUOtdrQP0YDGwtBp32NJmVuBmLR04VF
	 57nA77q4AMdK8KxwCPGTbDtHCxgjg+phgJsWgdKHZiABOBYGjABnBjQo+pvp6s51+RCsz
	 BKmM58DwuNzm7rXDAxQzsxaJYO05MYtz6CNAlMAJ5JIkIMYewNy9KcAlrjOTF4DrkFeBg
	 2IZkzciOn9E7Byd0xt9ovvku8bMAAOD2jyAMvoAZEzHSZ0m/TKXrge+zI9aogaweU8nzn
	 1hD3Lg/S5GW/dRas2wU5qEnDR2oW72btqN5tM8uv0FbSqFL0THW4Ye9ul1DAWKiiYIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+pIy/8yiORHvvQl3xJF246oyeJzDMEujHFoz2h4qRgA=;
	b=xsoRZsFlqhAxR9kiXhInJjcND8tpps+TEMeEbtqb+pDY2hG0gNktRzne9+CRYnaO0u7y
	 mLfPRl6g/kOF6bJEYWje8+cg5peca6DARBPv7QPYJq3rJxmJo1R02SZ7erefbeRW/TUw3
	 SDfPP4C9tAz+OjIe7zc/FMOpgAYoPTwKLiAxqyosBozSQr+JrDrQjSo/XsDm3nSu8wEta
	 6n4+b9qTbkkxKVZoZQCmvRKI6QKJWYMMXDr6JnXwHiQrCiQVLk3P7/N7cQ7PRucLx/64S
	 bvbJsice3iir46v757Qxe7knYLqMx/7Zrh1LzeKajKpOdvXthDL2aNpwC4bdsqmD19g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xH7GuUpy;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A13606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A13606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xH7GuUpy
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efdb556955so3333529f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544382; x=1799149182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pIy/8yiORHvvQl3xJF246oyeJzDMEujHFoz2h4qRgA=;
        b=xH7GuUpy+NZwnQ2UOg8W9uqWbjFgNpg6Cy/JSyiYM+78GPUg0KQCcFwI6u4tgvTodc
         9OfM+znv7lENB4VE21nEWYpcQisNV3mbG83H/EFiYtZuVzvavV1SnUsUOHgsyivzUF6v
         d/pUSNpVhcxu04L1kv+4vET2eFDEtpk1nuTsJRuX5acLloGB8bNjeLOWF+5tgNzL2hcP
         9f5bTb3rUZLJdiiiY6UJUD03Mb2m4yrLdsnTPxcqYrJBFDnD8iZtqi+wF+4tN7iazAgq
         WX7QYOlqrZNA9gsoG4b5JYEw1bJG1FJrvDafhOsejEBW3YgMthJeLijGuhs8gvVPGUj4
         uUYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544382; x=1799149182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+pIy/8yiORHvvQl3xJF246oyeJzDMEujHFoz2h4qRgA=;
        b=rid20tLjv4JFbdrMgMnPBsfdWhL10c44Zb4S1IzDHqj0v+EdLWdM95I3+pDMDsczm8
         93lMl73/T2mLVTc2LkF6d2zq5TRoviazKDJqJRsH9b7gJgKQpGslN16hwtW2SKAjuwxv
         irJzQjt3lDKys9B5Esiw2QTaT+bQZ6AVrBNrM8F+OEGP/89H8ZX1dnC+wGeX7GP5HHoQ
         Kf20JgCT2CSMxYHFrXrheveeGDRP+lz0E08hNMLij7Mv6zA5LKk5GpEMvwmE2OgSGxiG
         8gaj/Eo0y9oSf01gJ207Zsf4QJsYaDOu3flUIEW3Ebp0IPc2GHOIRuf5Xqj9ZuGgz+wr
         eWvA==
X-Forwarded-Encrypted: i=1; AL+hErE83r9zMcfAZEzj16elmrA7/TDOcDLXqYsOzQX6paY/0fYG0fRKC5VV6nGBA7p1GgZbN7BC1ApGHoYAD9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf+98V69By4KdMdCYntsZoxvTpCnZpRy1GJRrjc1Ci0dkgwz8h
	O5U0rh9pTE+GQWADQnXfZUxxI7GzvsoCLgkrVey2+AWCH2ew1n9noSLimhnkqqnw
X-Gm-Gg: AZFdTZfp+/bYXL1Qfw1JtS1T2p54pCXlQaJ2JHLo6SH+kQiRuxcbmsPcoJuRAQKsPks
	n+qWIkCZnFcnqyjbWWl6IdEliBQAyb2ilvvUz2QxNR5iIB7lEyoHv5D/t8IppwhqPwY2gkWWBV5
	Nd2WYPK43lncwRr0SbB3jSrhKwWWNJ0faakGKejOB/WUAHzYlKujo+jJ2eF/BMqaMDabicuAuw1
	j6F4BkKkUMctNP+GNu7R9LPYYuq0j2Z5JKoBMyIbXanDLRDy/k/+eQ5jtm1j7gp1e51CW3BDwNR
	t0AS+egZUUNBK520mZx2xVnrhB2DWknSXFkbyQNI7wmgZ4GX0wg0NGOAJcwYXjhVUe4y0r46qyH
	TV/4itOsHj1+VMcrFFBeDm+F7DWXmF/NfX4a8HT1Q5uBqGHqYE6cJ1CQ5rIwh/B9zCq3C9NytWY
	HgCjKIihOJR+8K1E+F73LDbOwNHceEGAWp+soexAEmSmrvteblARvHY4fc6VuvIxspALQQP57AF
	uiKkHvFEmJ2X0Eeo0saK8Q37q8/B3GAOGL930CvwjxsFEFkwsFnU/Wqte8/UpgBjEtl3kcZHBrz
	ueD94gCeFXHp+RvJQJ4M2HzUjuAwijyYh+1vug+mLIH0igolb322RNrerxMMByt0KQGpoBHd0uc
	vappWjFGP1erhVZrSkkLDCLb5dleZyQ==
X-Received: by 2002:a5d:618c:0:b0:4ed:b752:f36e with SMTP id ffacd0b85a97d-4f00def1e92mr31750354f8f.40.1798544381701;
        Tue, 29 Dec 2026 03:39:41 -0800 (PST)
Received: from msi ([90.156.193.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm63797581f8f.58.2026.12.29.03.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:39:41 -0800 (PST)
From: Jahongir Qurbonov <qurbonovjahongir17@gmail.com>
To: Nikita Kravets <teackot@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: msi-ec: Add MSI GP66 Leopard 11UG EC firmware
Date: Tue, 29 Dec 2026 16:39:35 +0500
Message-ID: <20261229113935.664553-1-qurbonovjahongir17@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Add EC firmware version 1543EMS1.115 (MSI GP66 Leopard 11UG, board
MS-1543) to the list of firmwares handled by CONF14. The driver
currently refuses to load on this laptop:

  msi_ec: Firmware version is not supported: '1543EMS1.115'

The out-of-tree msi-ec driver supports the 1543EMS1.1xx firmware family
in CONF_G2_2. The charge control, webcam, cooler boost, shift mode, fan
mode and super battery addresses there match CONF14. The fan speed and
LED addresses and the fn_win_swap polarity differ, but this driver only
uses the charge control settings.

Tested on a GP66 Leopard 11UG with EC firmware 1543EMS1.115 and BIOS
E1543IMS.323, with this driver built against 7.0: the module loads, and
with an end threshold of 60 the battery does not charge at 85% with AC
connected. Charging starts after the threshold is set back to 100.

Assisted-by: LLM
Signed-off-by: Jahongir Qurbonov <qurbonovjahongir17@gmail.com>
---
An LLM (Claude Code) found the unsupported firmware message in the
kernel log, wrote the one-line change, the changelog and the test script.
I ran the script on my laptop; the LLM read the battery state from sysfs.

For the 7.0 build, the test copy used the older battery hook function
names and <linux/mod_devicetable.h>.

 drivers/platform/x86/msi-ec.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/msi-ec.c b/drivers/platform/x86/msi-ec.c
index aad2fbd..9fb520c 100644
--- a/drivers/platform/x86/msi-ec.c
+++ b/drivers/platform/x86/msi-ec.c
@@ -1140,6 +1140,7 @@ static const char * const ALLOWED_FW_14[] __initconst = {
 	"182LIMS1.108", // Vector A18 HX A9WHG
 	"182LIMS1.111", // MSI Raider A18 HX A9WJG / Vector A18 HX A9WHG
 	"182KIMS1.113", // Raider A18 HX A7VIG
+	"1543EMS1.115", // MSI GP66 Leopard 11UG
 	NULL
 };
 
-- 
2.53.0

