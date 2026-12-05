Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431888;
	b=evCcB7V5haKds0a8Pk0QPEp++tbwGC7Em/uixiNG3liJyIKuUFh6uOLSahsOz1ResWaC
	 T/v2wG6+ExbCk7zcz/6B+eR70Gw9xBs0eM7ypYOBdfVk655TYllBCrp9PeJS6+Zyriv0v
	 D+1Rc1alNu61/8wCU8WgbrJgrGUu9iRCVBOcS3MnYKWJPqnhcVnVN5zLbGUIHJnBLwylC
	 coHvyTk84RQh8kHAQE3UqfuVgYYkp6ey9ioM1zX7etwuFyr+GDpGk11yhEYkxlwtuUAoZ
	 PB3j2aEQvfPMR4fThr+A3oGqT+HUD98vOLvrxD89S2IV/dASgLN2sPfm5hGD2w5caIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rZVBUu02xCI2A5MRbkDCsA9sdab8qJGqW34+A5YOA7o=;
	b=gG3fst25knS3gskcbJzj7bXr13qFuW1Zc0c68z2N+d1JaFOz6Y38UAiQJe8Mz6e9zmXF
	 +XTyWNwO5rlfXNN0I4ZIB04e5J1qlOIHHP1DuQkPq9prCmN5IK6CgMho7IO0J9QJOnSAN
	 5BNKvDTNRqtilNusB80m7v9f7jCHN+Tb/icFni9rDlSfnRUmWZGEeY7H7obktP2e+sF8/
	 fn34XE/ogKN2TzcC0pyWK0XdSnfQOZH0+4ChBh7pIdH2gvzitdmqVSYQEVNHBWpYG+4UA
	 aX7Xwt43AJw0eFgXbzxIPoKsuuCDvVqMf3ZVoXRJZDiMRP9chh/KdzKE4YsENAV4kaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7XqH0iv;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18522606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18522606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7XqH0iv
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490d59c3edaso986460f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 16:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431886; x=1797036686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rZVBUu02xCI2A5MRbkDCsA9sdab8qJGqW34+A5YOA7o=;
        b=W7XqH0ivE0BWFJ8cFBcEFD9ttJVyY6eI/Vq7nLOXCtVqr8i15OM3ojrWxzidD99AXG
         QeZl4nbQAhx8auIspangzPhvfMwaQd4auTD9yqseVU9lzIko5jqU+TUtxPUI61kabaIi
         22Qor1ZxMoxhoFgz+CL0Lb+cRcJT5hlUo6e+ghpql7bWVs77QdyP+HcCu0K+4a3naHka
         T47iPNMdWqWit4fUAZTv/qMwhOqmqwoqL9ckuSD8Y5sTd/ACRD+O2fwJQQkiZ9tCFETE
         fOxG2WHaKZd95hy9NoWxAJlVJ6UXS1DfMaVXHi2hA6HlnoeAZ8QMyNjroZrIgc8W7zaL
         w2FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431886; x=1797036686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZVBUu02xCI2A5MRbkDCsA9sdab8qJGqW34+A5YOA7o=;
        b=p1sSDeVWXPSGGko+6ZqradfkUmFYPIftFGQ1OaWFpnKE9APzUrH53aSlSc/zSDUga6
         EYBEAz8wPnjWVR9s4CvNi11q0Xsnsna5rLz+Kvd6qJai8S0Sw1Lu0rbOu8zB1ywvhCyq
         0NgoFYFIoTHMZziwJYNo/5Mkx0/IhYk2WSyJyO9Tgq08R5DxhBH8a4XZ0jj3/GUbccaM
         VJpS8vrlhec44nyWLxtL0FMl85COP+7jFiU8GJni4VuGuXcmdHMb4/3buw31YpBHkVA2
         iHM1fhB64m8KZAXjpDhEpdap/cDIa8oA9ktBm95+LNq0s9vY3doTFktFKT0/pEKEhCrN
         vZsQ==
X-Forwarded-Encrypted: i=1; AL+hErEjsMYqBqVeOmfuEyz8NOzK8KZeS41lrL2cksHV+A4uFiEcWOPIBh/LRsyY8kUo1NsU+bNxHeFlFh3VNwM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6rZMMa355iocnB4Ho0BnJ+XDoa+pcUn1x5THDr7iOViM8d5s8
	izDoa2idlD952KnKRKkIyTOjOHTRWJr1QgSHShzVoCuuhvFWYzgS5MDV
X-Gm-Gg: AZFdTZfNqE/i+RZkNZQ1V2SNGdNlA96WhRnHMiuMK8Q9kcGPvqINVy4IKD9PnSiLOsr
	cNDHEU8om1K0xdwQgN/uJV153WL1JSZ7b+9r3MBlpz1dePZvjmHmQLCU16ae24sqhiNyaJ47+Cx
	K5OFCEshackC978LBrsR1U5ppp5G9hWL3SZ6zwl1jNlwG8Ja4CK6EyQf3dd7YZTOQtnIxMGSFcJ
	uT4f0WhEmVyIFxwMIa7KNWVf5w/1rFBBXRlUnv/3IZpS1TouVyDTHZv+/veBYscm7KQZ3y5yyMf
	h4kq5QEbm62g+d8RHryVHVvHKH68E1D2YOmOGxzMyH3ugkzwUR6FWzZPPDvqz3rqB5aGN4ut1Es
	qEerUQfrCMCU/372Pi9OM0X7lqit/mJBVFkjTo7jbJEGebNSPxIdCowkwuXGGHXuhSzY+oxPpx4
	EA52WjS8EmxFpIisagQkhienDA+WN1R2PRAcc8Y55MfbeX69dUtqTd/EANrfNoQ8Sgv75bfeN2z
	hPY+QHPckNDZPuszwcvoYLP4GE/ZVbCEah0nU2EvzJOMMARl1sAg5beGSPZ7evU4tWPb9/x2KSs
	gKNNZfdZuM7I2jFFrOfIEgx5HuTPJqXgEYm1xtyn1s18CB2yQRpO3L9sJ3st8qkWVy4vAEhXlCE
	ZEkA8VqKaTlOo4M7aQIH1f20sk6bHfDA2vEMLTvTJDXVTqkR/BVISBmJrw4KTacjM3WyHCm/kKS
	YFINr2BFVChn+a5pkKggxkz5S/
X-Received: by 2002:a05:6000:1886:b0:4bb:5041:67f5 with SMTP id ffacd0b85a97d-4d1dd3af7cbmr8518558f8f.0.1796431886256;
        Fri, 04 Dec 2026 16:51:26 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:25 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Date: Sat,  5 Dec 2026 01:51:12 +0100
Message-ID: <20261205005118.884885-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The Awinic AW99703 is a 3-channel WLED driver with an integrated boost
converter and 11-bit brightness control over I2C, used for the panel
backlight of the Nexphone (QCM6490).

As suggested on v1, this version adds the AW99703 to the existing aw99706
driver instead of adding a new one. The two chips share the programming
model but have different register maps, so the driver is first converted
to per-chip data. Following the binding review, the AW99703 binding uses
the standard led-sources and led-max-microamp properties, and the
AW99706 binding gains led-max-microamp as well, with the vendor
awinic,iled-max-microamp property deprecated but still read.

Patch 3 is a fix for the existing driver: the chip ID was read before
HWEN was asserted.

Andreas, your Kobo Clara 2e series [1] adds a separate aw99703 driver
and binding for the same chip. Hopefully we can settle  on 1 driver,
please test this driver and let me know if it works for you, or you
have any other ideas.

[1] https://lore.kernel.org/all/20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info/

Changes in v2:
- Add AW99703 support to the aw99706 driver instead of a new driver
- Drop the ramp, transition and mapping properties; use led-sources and
  led-max-microamp
- Add led-max-microamp to the AW99706 binding, deprecate
  awinic,iled-max-microamp and keep reading it as a fallback
- Read the brightness properties into u32 variables
- Assert HWEN before reading the chip ID and drop it again on probe failure
- Add optional vin-supply and label

Luka Panio (6):
  dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp
  dt-bindings: leds: backlight: Add Awinic AW99703 backlight
  backlight: aw99706: Enable the chip before reading its ID
  backlight: aw99706: Introduce per-chip data
  backlight: aw99706: Support the led-max-microamp property
  backlight: aw99706: Add AW99703 support

 .../leds/backlight/awinic,aw99703.yaml        | 118 +++++
 .../leds/backlight/awinic,aw99706.yaml        |  10 +-
 MAINTAINERS                                   |   2 +
 drivers/video/backlight/Kconfig               |   6 +-
 drivers/video/backlight/aw99706.c             | 434 ++++++++++++++----
 5 files changed, 488 insertions(+), 82 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.55.0

