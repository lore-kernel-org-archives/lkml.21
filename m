Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296026;
	b=gCi1DTo/OOrU/dPJrcRt5T8NirS/Oio4thOZ9keE8PXqhsIVITdZc5RdqIaxPzIaRiPG
	 AVuCnLHGWOxxioYWg8d4GR4oN4GEgJzQhibu4wStj2zLR8I06cvry2mKg6S6AO9o5MV4O
	 vKjJKW8/xdBPLc14k8uaQAB7bJ8zw31z5nMJX4p039Pj02d6Cw7aqbrFPR4eqYjrYdDgc
	 kSuqXmQEko729v/2OvvC98CMo8L7nyk/e/G7PCKBjUadHwusynOSzrvU31L2bri+7q5YH
	 StDqL7Bib1EvN1Oqie/8cNUTWI3TWv6taxwtn5dpZRsnC25YFVw35hqZ/7tb+r5viig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vNS7Zppsb8Dh/Z1VZy0NTC0gfwhu0kK4RoezdBIztNs=;
	b=n9WwSfLHOFRYL7HVo8FEBLJQ2hsvKi+O6PezqsOa8KevYZ+YW4Wbcg2S5hkWh18qyeqd
	 8jwBGJmELggdghjlFs9+8Px/BWupKX7N3pnmuCEgnvr6JPmyYfJi59sg+CClGpYbBW8dB
	 7tsaIou9pRn+frZMq2RPDYPfPY2KOcKr2YqenqgIxSlENM8g8753s9xu8EIzYOJFfZzN0
	 Z02pqMYm+pE19ZX0MXXaqlLK4Z2CdzlD99pB4gyns4dgh4/hi72PwcPqdppiUE4tQ6dwM
	 /biifGMvxbbHOds0+cPjzScmEHs+9QP30UpXf9zdtesrRyMYpoZJUb0ykSkmnUoUduw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XilGKStD;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DBC606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9DBC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XilGKStD
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e47347279so8746292f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296024; x=1796900824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vNS7Zppsb8Dh/Z1VZy0NTC0gfwhu0kK4RoezdBIztNs=;
        b=XilGKStDpIx9vgCaSqzuSGLgrC9coRTTu5IDHNuPqNLaUIu5eQMGS9RJmUUvSlee/2
         Yj4ipTPlAvecvlkjLl24e6TqRUckcS8dvBAJaC1HDOH4tVTcQdyVSJXPSzNqNOoIPFzI
         Oo81/pe0QVl+Hpe99xyiXlZ/UXxpLA5lIRuSpGLYE3/vAsbaVmK3oH722fQImNu7Dc0o
         A2YnJUIssUvp2mXS5FU2W5QjI1VlQGeNksCVFoqbPmrN1DYJdEJGtrj6R+b3TmgVAn25
         KILOvgn39kERktLTheQE77x42yf2WK9N42JBVfMOF3OEr4WaQGM2VQVN/IYtmFF0hwaW
         X3Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296024; x=1796900824;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vNS7Zppsb8Dh/Z1VZy0NTC0gfwhu0kK4RoezdBIztNs=;
        b=MjBQjY+P0AnrWK8lZ8h31Dsz2JTrEqfMuNCgMRoZ4xJT9jyTF+gXmxTENLyF1bumvz
         ZjnM2ejKi4LOtLbiIafR7LIBGmEz4wklYl10Ph5zIHhVbgFN8yZm88vkZFboo4Hbgt7a
         GgTjHn+Kr0hDWNAcLZtlfuL8mgS9oM5WAma7A1trRYHoMN43ZGe9LF7frPShHf0XT0S2
         66WBKReMfvdumTu8THIFAeX6we6Nn438s/M3XnS8tLbeu/EMD7P7nII/lj4flO4FXFH5
         VMRl4ghGw/a+FleuNc4cML1cOGkxKN1syX8nI/r30Kw7HbDXeMr6OqOJquJSsDC+dgKO
         IOMw==
X-Forwarded-Encrypted: i=1; AL+hErG7S24pclICS25D+68t+QXy8qQEq4aME34gJTNHdm4s9KubCEJ0To1i3EbkmYcAThs3K4ivRDpOvV/T9kM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rXDqNnKmQC9ZHme1GE/kTtWkK9PP3IE5tO6jPjTEsayaLcPas
	Ll4w3t1ZEupOk8YJJhmPhM9pTtcMZMgiSt1veBsuuJKRdc9KtLGlx3sx
X-Gm-Gg: AZFdTZdcpMgW2/xS4ZdecOe6SfyIQZjfzCL+m9gB9WTByyBmuoiexNmyL2xQTDYFyLA
	bvVuFHNnZ1acMQJOk6zuSCSLj/diTIwh5osY86xs8wEPfhzO+C8Gvl5ROxNA9tkgTnUIHAGYRiP
	Qi8vG1T2QNTLMbjLdU9k2wJr3Ydx9Up582IOMu/lk7viYSV6BSQwFQp+Cez9l8q4BJk/xzP+qjn
	HrYK8mPzz/l0ZwsrzDgh5iz91w3gZhOhVuq7X6HSkDZuVqYfaFiV7b/Jc+FDcdyNTI9lkDkuiF7
	D2/ilJ0X3sy/8o5LocDzkStmWhC2ZuJ3ArULoSFdTLnDO8InugrULyDxkJif/eIJYu+vNuM7wQG
	dRijxernkKg6uF1Qa/RzlLCVEmM3mB976J++/UHwWURmOU8tR2IjKsXAA6VcsfVMKPOZdlJlfMl
	uu6ma4EPaUIH//DtL/JiLpWkuX9YiPzk4J5DIxNKRZFZtzA7RloTbkX7zXdI6swe68A8jSzsd8Q
	UQw5JklS2V+++63a/VP6Lk7xIrooPxj2At5xIGGDmA/uCV758KNCVQD/jvTFRuufW6VqAKXjWCL
	vxyzz5d7imV1c65EQRdU+IAv8QNOPC2oCDYcv2nVHdbhRD3dLHDLfMwSkOmKOmnZKuJQ/w0Z5RI
	=
X-Received: by 2002:a05:6000:26c1:b0:4b3:b495:d5ad with SMTP id ffacd0b85a97d-4b3b495d6efmr67884777f8f.23.1796296024112;
        Thu, 03 Dec 2026 03:07:04 -0800 (PST)
Received: from Pulse-GL76-11UEK (62.57.99.147.dyn.user.ono.com. [62.57.99.147])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm85730801f8f.8.2026.12.03.03.07.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:07:03 -0800 (PST)
From: Javier <javier.devega.ruiz@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: Nikita Kravets <teackot@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	linux-kernel@vger.kernel.org,
	Javier de Vega Ruiz <javier.devega.ruiz@gmail.com>
Subject: [PATCH] platform/x86: msi-ec: Add MSI Pulse GL76 11UEK EC firmware
Date: Thu,  3 Dec 2026 12:06:58 +0100
Message-ID: <20261203110658.1673720-1-javier.devega.ruiz@gmail.com>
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

From: Javier de Vega Ruiz <javier.devega.ruiz@gmail.com>

Add the firmware string '17L1EMS1.103' to the ALLOWED_FW_13 array.

The MSI Pulse GL76 11UEK uses the same MS-17L1 board as the Katana
GF76 11UEK, whose 17L1EMS1.107 firmware is already handled by CONF13.
An EC dump of 17L1EMS1.103 matches the CONF13 layout: charge control
at 0xd7 (0x80 while unset), shift mode at 0xd2 (0xc1, comfort), fan
mode at 0xd4 (0x0d, auto), keyboard backlight state at 0xd3 (0x83) and
CPU temperature at 0x68. The out-of-tree msi-ec driver already handles
this firmware with the same layout.

This enables Embedded Controller support, including battery charge
thresholds, for this laptop.

Tested on an MSI Pulse GL76 11UEK with EC firmware 17L1EMS1.103 and
BIOS E17L1IMS.30A, with this driver built against 7.0: the module
loads, and with an end threshold of 80 charging stops at 80% and
resumes below 70%.

The EC dump comparison, this change and its commit message were
prepared with the help of an AI assistant (Claude Opus 5.5). The
testing above was done on the hardware by the submitter.

Signed-off-by: Javier de Vega Ruiz <javier.devega.ruiz@gmail.com>
---
 drivers/platform/x86/msi-ec.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/msi-ec.c b/drivers/platform/x86/msi-ec.c
index 5247c25fc..a6ff57851 100644
--- a/drivers/platform/x86/msi-ec.c
+++ b/drivers/platform/x86/msi-ec.c
@@ -1058,6 +1058,7 @@ static struct msi_ec_conf CONF12 __initdata = {
 static const char * const ALLOWED_FW_13[] __initconst = {
 	"1594EMS1.109", // MSI Prestige 16 Studio A13VE
 	"17L1EMS1.107", // MSI Katana GF76 11UEK
+	"17L1EMS1.103", // MSI Pulse GL76 11UEK
 	NULL
 };
 
-- 
2.53.0

