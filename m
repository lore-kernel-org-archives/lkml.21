Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395024;
	b=QPzSsQH1LBiFJcjckusFhdeZ7uW8ZMl68Y5ZZ3hGzv6EdwQEhRlGJfHfpcM+nrna0N8H
	 bNvNKZz+7zRQj73pTDl5CcTYGVDh/BxafTqDq0L9FVfvGTzo6kOhpH582iQ6heTVs5PJ9
	 DzFy7t6nfxzEjuMFVxqqOLHL9+NmXv9N+NnJprm3MrjK0V2X3EMx0X7yAkwLTLrzXCfC6
	 Jrkn7NEgHWtXs/zXDoumQQsU6+bckzlO8KscXIfRTDDELDrjl5m1+F59JqxkuZwmnsd8C
	 kt1D/SybOKISKxpB2JMB6ZQ4Ti21TDtVZx4DasujCwCbx6sdCoVJQPhe4I7MnVZgGgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/KqN3AT57OOcdON3QfmeQtqrPpx9TDkKh+kzUajiHIw=;
	b=1ZkrCkPOHY40DwowHWLvvlRQ8acqTyJl64t454/FKy0E1DV6cq69VYW/BxpBWv1qMVEu
	 O+O3StyAARgnahvMKha58O/1/GBMJ75OF5P9Qv5gdkdcm12IpUC8YDipnIKWZSpJCJ3VQ
	 CbpVolh2vbBSyVeNmuJ+n9v/XSGZRPQ5l7zhXS/gHgh/962v7O9wKSjj0wYkPA/fQ7s0n
	 1GxkjC3+IZpMwV2wBVLOZU/jI5lD8poizAmyvdW4XA2F0uLyZRA3BBJFqnvayYaNE0m5E
	 ctYn3AafGDZH55WgkkjnUJOfgzGhJkfRSojHLT1ARytAN9CXq1xPOMlepImE6DNgtsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvxaQueC;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C13606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C13606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvxaQueC
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c526cd606f0so72643066b.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395022; x=1796999822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/KqN3AT57OOcdON3QfmeQtqrPpx9TDkKh+kzUajiHIw=;
        b=KvxaQueCIQ/Eh7M9DKXDScW+9F2eoRoXE+kG95Nxq1UhnSb3aG033EIg9WNYZt8u3n
         1sucPjyWa+lTlHpleXSFcE8JMEswoZ0Vhn4fJor4WOO7KtpsJ4QTysKYuNULM/wo8SAF
         8qPsuu1qICkpWeaoalwPtzp7qzSzvAvbt3gO+XjBo3b4MPUL2QogvTJGt8Q2vuuUJPy2
         lMjnhS8pQyX0UrDFvYgGrn7mjBmy+oAbx1jUEJM9iSy7PlM8uVRcwWXmpgeES0TtS/ag
         5rWv3XdKd7rTRssI+7hegLppcT01IUEDxLBEs+LZt3DSZ7uA7yKwzxQj3VXXvfgALrhj
         7ZGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395022; x=1796999822;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/KqN3AT57OOcdON3QfmeQtqrPpx9TDkKh+kzUajiHIw=;
        b=h5nERc5IZWnnktB/MfyJM4IinTN+4pI61WJY11TZZpGMO3KEJzqJsEVy1WyXJOILu7
         jtiJRVNx4Sypx6L01gPTryBYBjvfDGGAxyYrEuU2id/k4srmqobuD2qaZ9Z/4JlU/vGG
         gWwbg3KfJaaGAQNi/3KCmbWorn7BEXyWM45apIIW5GKdOaz/TdmtP+XIZ7IgBrgc26QK
         ZxTryZUTgu6BFVYcb7O4j3OkkR6TchEwapGGQH5HOcmFDw1JUm7n/Hp5Uq4ME8to4ZY6
         awfX5Xf/SgzZX93rFbqUDFS0q0NtuC98CxSxiViICpCt1vXUX6EFOGIzQIWD9P+PsDqS
         Ky/A==
X-Forwarded-Encrypted: i=1; AL+hErE5hZdyTFHnYoYVFaPPVexcdHIMv14Z45H2+lUBqEJCu9gFWycVS9k92YIWzb52A8lWsj2XzoZ5oJJyPHA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/InUl/FHylCJOQ0DIwQdVWw7NNoD1exW0TZQoe2Vm0GFpx5Fir
	XjPpvuWUq2fcmSTqkIl91yWW9urCyyBy/cwbxKom1Sh4Rw4ThZxEJVT8
X-Gm-Gg: AZFdTZe4KWAtW3WhTvmztkeTaxlMiDZfhY/LJeo/m6THwDxMMVIkJtRkcd4O5i1NQAI
	4wJqRYx1Bi8dKbPfG83dFLRhgSz6n3I8QvaUr1aW1gxP06HOFzjHD+PA5eHcZmHLicaHTYuRIu8
	2u7bD/xdiYImei/ZrUwnN/GIqzXEUfNr3SB9u3Uan9bxyVBpzKgPZ5wt37PZLhNhFzByyxau3ib
	6irNJfmXW/8UFkWHo3Gw0BPJ9wTtxX0rf/jB9eJbw/nMrXw/4uBhS1RAHIHPgJpusH2dub0Bhim
	X3/tRPuAVEYTOdNOCun+SYulE0ptkiSNXPRzjc5LEUdXgE8yv5yq1GRoSU7175gpzoDyJx+3EB8
	xn4veeiMrgJvTo6SxLv2rUny2bvGNE/W1rsR/RmbwOisJbfSEhV8GSVkOIHjiPwjXWCZfcKJReO
	jADrcPsb3H74Mero3BVxKp3dJ867YQqwFpLxGQfPCRcl6rRe2D/CwdU78RmD7w/zzf2yU2SoBHE
	gk5NWiPTRqWZ66j2uADCrpD0V9ZaoaSYULp/F/JX6ylYnynaRRoi1J3Zki4EkxW50Os+rD56I7s
	tx8VjlMGT/kn/sDGaI0WX4hblw7o
X-Received: by 2002:a17:907:86a8:b0:c52:5ee0:dace with SMTP id a640c23a62f3a-c52624b8a60mr175447366b.35.1796395022000;
        Fri, 04 Dec 2026 06:37:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ff9b2sm123451966b.48.2026.12.04.06.37.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:37:00 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Fri,  4 Dec 2026 15:36:50 +0100
Message-ID: <20261204143652.386911-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
family SoCs (BCM6755 on ASUS RT-AX56U).

UniMAC is the same as in bcmsysport, but the DMA engine is different
(DDR descriptor rings, 32 byte RX status block, TX completion written to
memory, other register layout). I made a new driver and share only
unimac.h, like genet and bcm4908_enet do.

Questions:
- Is a separate driver ok, or do you want this in bcmsysport?
- The controller is reset by the PMC in the vendor code. I use the
  TOPCTRL flush instead. Is that acceptable for now?

Only one RX queue and one TX ring, no Broadcom tag yet. Tested on the
WAN port of RT-AX56U.

The board DTS using this is in a separate series:
"ARM: bcmbca: Add BCM47622 SMP and ASUS RT-AX56U".

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |  57 ++
 MAINTAINERS                                   |   7 +
 drivers/net/ethernet/broadcom/Kconfig         |  13 +
 drivers/net/ethernet/broadcom/Makefile        |   1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 891 ++++++++++++++++++
 5 files changed, 969 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1

