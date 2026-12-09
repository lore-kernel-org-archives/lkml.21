Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803594;
	b=WBeCntph2bFIOBtXzkz+21XcvOazLuMAIt/CHXpl83TOxBjACCw3Xxi4dJxYzeRjsK/y
	 /I8ATrTG1Q5S3oE6ETWCDvf7TapcK4Sm2JOOS9T+7xujeZeWY8KvSnWjqkxRwrI6AMZ2n
	 GUUvI5JkLsPtTeK6+30dpGfGT2+lPBYcJFwHQFL78yrVGoUMwXZBsL5dVaAiIOwgUO15A
	 QruzLW3TWx5o20DNHveZmxK9rEmY1fvRq5mBaw71vWIdnfncUGNjrmCJceEqVTYYkFy7j
	 IZjL0PkHfhpmIs9kWkYHqB/ikr7QovVQxD/KJJKs/MfllX/RVT9FGs1r6bwtVsXJASA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OGpOsgfn51gozYgcFTZhO+QGvT95YaVE9eC+jyDcdUM=;
	b=3CqgMIKAtz3cknrHJmhRbCDnX7TaAxyqhjsa8QH9/qt2WMM36AE2CkbEk2S6L6Z+MSii
	 4oBLcq8ADg23A9yc9nKixW6Jm29/gdlnxK0Nfku3/gb9cZy+cHJzhWOMP4zy1vc6Zt3qV
	 dxd3bU6UYZAKNuMZndbt5SjNOQnHyO2fWQ0dU202ytsDnfCO33QhscGoIANf3HZgtTWcb
	 Q3tf7Vu/k7r3e3L1GC/3UiXF5GVt2pZv6FVm9jdT/Ow8noeoXJqUeDaQLu1nnEk95YbuV
	 2aQm5cu9mL+DeGmRbNyCNNHRoCHAjnCkUMcogvhipCndLZqLQNSu5gUFJnfEfqLcIHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hnqbyFL/";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D938606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D938606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnqbyFL/
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c525b413cceso87866166b.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:06:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803592; x=1797408392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OGpOsgfn51gozYgcFTZhO+QGvT95YaVE9eC+jyDcdUM=;
        b=hnqbyFL/k1lNUJDIpxJMNfscf2THChyfjm5Oaqr9Q33Oi0eacYZ9vKz6Y+HWT+NEdc
         xbY7KQ01I2Qo++IKchOhy+92S0QLc9I0j4hhAIfh0BfWrtpWnhTTWjy8iwhwut5Fn4TO
         JFk0JQ04+DqotsILHwy0DkAFBiDhpnUDLN3dCOUdSuGTpnVuT0ikPxgZSBNa1MGG1gwq
         RX9XAV/KuEdJeL3Exe8o5s8mpkN4ctSq+ToE5sjG7AS35gonX+Se8JFyQGqP5aaSsXJA
         E51UJMhh2KmrpETao6CmTx1jRPmv6wHA7JwJiIY0xbUZeqIjNcACZ7YEEwX6qA1pL4KJ
         LXuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803592; x=1797408392;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OGpOsgfn51gozYgcFTZhO+QGvT95YaVE9eC+jyDcdUM=;
        b=ycVv30WyR5f+ikkpYeIyOJ0G29r4XqRVTfNe+pat/fTYAa/yvGHpbTt/t2HZBR8q67
         QK2aUc211TV5s2jbyjm6vrgTcgCkQY4whSfCGBBFWVAhkTH6LwYoFX77S3r5ry0gvnSn
         mGW64vE45iBMDo3OQ0BFT7fME2zQnnpN85jwhrJXrap1zZugy+uN957NFRJnhZgom70m
         UYRHsMmN8jZyo+NW14lkiqNOmRz/u7KQawaIf/A+b7yNRYqmSD3WWaYxlNFKPxO9p37F
         rX6zgnmAGH3THCn3A7lLF4igGsb99vOlUvu4Q79j2zfrqH+u5S7i2I8fSgqCW/2P6uzo
         eZYQ==
X-Forwarded-Encrypted: i=1; AL+hErGMjTNp1PRM/yoGJJvEFbgi3cq6ZJB08P9itTP5pTAScFAxhK80V2Q7nIWiYrDdRjPReLLLb9U5Z0glCMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwvFSvQEcVlHLX0jrGotL0fQ0rmICHzfXtfInkS3NgVZj0XBCY
	WfOC6eBDuxFucDq0WKWFDHGFa0Q0D5S+Z7/RMBasIIjrL0IhOU5h0jLG
X-Gm-Gg: AZFdTZc2uDr3crUDrTqKTU3UdHe7WpKuT5UzCCBJQivf4e1I8dRykN+wOGMe7o41rrM
	BOu7VdNVOjALdwjvx+4pBftraEu4HVRDTozwZ3n4zzNv1OlYF9pzaf3P0QKmYQluMpTIysPIlle
	ZJImweKSraAN+bOTjnouMUfsRLxO7AmYSJcP8iqeqHvXAD50QgNG+udfV8Ad5YN/30Fd+R4PvDf
	cbmtNgL2kgUhTykuXB714rklZ7pAucf7iHCMfY55A/IOf6tGP3JJ+vtTfZAWWTgEh2rO5vC5qsp
	gvYkiBHpgrt5Y8EruuGp3krAU7vgH2T1W9LsjCHMISVLhUEA+1cDchmULAqHFBtiIPDT2d18+0C
	qwHTwYL2H+8mC6jhENKd34r3AocFPgm9dKD6A/BKjs4lC3vktQM15EhsZy541htOJ9XNrvOcS5H
	8IWHbSfAqE5F1Vh89Sydrz5TA6fJS8d81Gz263FCceEAMXxolWUElFyxnKyVxDFDzwAigKS0dlC
	TrIoFIUler22rOs99Xcn+eHe2sl8rtvJn2bkNmcXMnd6N8l/xLWUTSEHsE94Out2TqAJz8NV3Ai
	LZyPtCVfhrgwC6wTU7XEM7WMRx5GEYqoQ2YME5uAh2qtc9qEPA==
X-Received: by 2002:a17:906:1982:b0:c55:8df1:402d with SMTP id a640c23a62f3a-c55965eb806mr101579866b.35.1796803592046;
        Wed, 09 Dec 2026 00:06:32 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7d484sm57291866b.68.2026.12.09.00.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:31 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v3 0/4] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Date: Wed,  9 Dec 2026 09:06:25 +0100
Message-ID: <20261209080629.24676-1-wafgo01@gmail.com>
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

This adds support for the ASUS RT-AX56U router (BCM6755, BCM47622
family). The SMP patches from Linus and Jie are in soc/next now, so
this is based on soc/next.

Working: serial, 4 CPUs, watchdog, NAND (read-only). Reboot needs
Linus' watchdog restart patch [1], I tested with it. The WAN port works
with my netdev series, its node comes later.

Changes since v2:
- drop the reboot node, use the watchdog restart instead (Linus)
- rebase on soc/next, the SMP patches are merged

[1] https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/
v2: https://lore.kernel.org/all/20261206193528.136838-1-wafgo01@gmail.com/

Wadim Mueller (4):
  dt-bindings: mfd: brcm,twd: Add BCM47622
  ARM: dts: broadcom: bcm47622: Add TWD and MDIO
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   8 +
 .../devicetree/bindings/mfd/brcm,twd.yaml     |   1 +
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  21 +++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 143 ++++++++++++++++++
 5 files changed, 174 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts


base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
-- 
2.56.1

