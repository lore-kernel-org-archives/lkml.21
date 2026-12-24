Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139659;
	b=IqmSIAdLz44lsW3Ubfg94GzzNDsW09Bpiw77PC6cvdOg1IUM2oe7b6S3NE/IBMThHyZ4
	 9F5xhHKJo+KfHITN2vCyU8G6jpXS+eARGBKeacaAVFJ1m52oxd9Dj0y6ur7DZUbZO5tE8
	 IBLzy4CAHVsbWmEB9/0EBYVIT2pQ/KKM2CTWg5Qv7PgB06sfEwpho5H8Sg3AiUMxiOexa
	 OvF62yTE6rkVEHcnUA+m9P2+oT+tfZmc2YVnqzYa0bC170vKpsChVPodVfs0zsuQ5eoOY
	 wd+DRz9M27XG74dOvP/yFHo9N2XVVHKxCBxXIwLlhnwTvsBfjj2sorKpPegWUNb3AAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LKCZKJHv0WLbiGL9gftDp1aBcRaooStCbkxpG5RXBFY=;
	b=YDyPCEdc45Zdb5IUL6ughGbF8IWcZH/Hg8oalZ+6aP80BeZkpGLrW3SWMrfizIUMrkrw
	 t8QxQWt2KdeMaJp09JgX6nzWLZq19by1/y8rQTa4zK0NLaYRo+j6G6L212X37j8aX/Gp5
	 n/xxDfQycIsHq9QffhUz28ylCEPkU7jQgMPYGtOejoDOGZgaYBiAfsw+kYHGYcViJ4PRt
	 8zljFtW9naJSL9G3+h6fdne39wLJlt5RpoPf9PjLTwXrQqIgJZ8ETRSzS1Kn/oXQx1Fwp
	 R31IPeymxr97Ozj14fp5ajjprALDZf0VZwwbvI8r95K59zmIU4RT7o3vGCcW18i1NaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/cHpPOn";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31184606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31184606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/cHpPOn
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38abd922fc3so4743395eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139658; x=1798744458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LKCZKJHv0WLbiGL9gftDp1aBcRaooStCbkxpG5RXBFY=;
        b=e/cHpPOnPjyaF9bdZmVdUcni2FzYJwkZsDoPCJG1DAvwFWTxVCETY2RWH4MiwgUZ5U
         3VW7jd/xFriN/m1X5e4GtDtvi87/AE+SMANemocWsXE2P1o3CrtA9GDnT8Vu7DY7ZoBa
         uoR3u36vjHwkCShADEiXeE2/xmq8BKtJM/vh1igcTtDio6yj/tWEEnBZHbKkB27H4V4p
         BtAEKqYA/zzHRzXTOrWgCgw0gDip6WdsK7CWnCjxQWyspbPBXhJiWzVNXtNnbJvf5l08
         GeYMdfaPsZ91RfzsO285rPEOhVnhZ6wXz9c/yxruzwk170jGONaO6tUlCTV1gEpA9wKB
         lkRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139658; x=1798744458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LKCZKJHv0WLbiGL9gftDp1aBcRaooStCbkxpG5RXBFY=;
        b=0JBqvY7WWeis2f5oeYdiO7Rc4agdNxlDhW/6CliSIl23/cQQLXth3LWSeyBGly16n9
         a++Wb4wat7fy1KeKnrHnPcuoZPx82DX6X9TBzBBN3DOzLhwfJpEBBydWOai2vjyg8jiK
         ovvDIZPSHqWHWwAc6SD7tooo+YADXuU1jdZuTNlNmXIdMafJdAl8kKJ1d1q7iIxOZraD
         Uh9EjMqY/5wgPbADCWILHxcSQqlPObtRt0CdWrc483Id9pYhGsBYGhObwEaNV+FGLfh0
         LgF0aTFW1ZGIu1PD/+hlzxHiqfPbCcF5rlesp9M66yAUao2P1IVkPAg5wPj+O3xSAuDF
         lDUw==
X-Forwarded-Encrypted: i=1; AL+hErFjQLwFY0IrvK6U5umRRQgetruzYl6IGEGBU6Z1iRyRJ3soZc6hilxrozB87rIXgOH3SUnusEaTa+T/9Mc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlAbSdW3L7+3uzp1TEb0xLo4zftz3zqf40Z3FLRLJ6ukp4rx12
	Ql+0AfZpFRjYo9gzDtxluS506LjEEHXqU95god5KHPp4+prWPc1FaOsslz8ARLws55w=
X-Gm-Gg: AZFdTZeEhVi3bLfqDWNNIEP4JAkHKlViWGIkf1rvIphmSohzApz3bf8c7IbXVRiL9TO
	aTTPFa2adCNyPqHphD0UmUF2D1RUH2wiXx7Z0j9lx09dXJe1sLVeG9SgsDcstQsyrGGxV/Tj4Ne
	6ARjcVOpNOstk//pqtdKDjcFOYf0QjQoai7kTfa4JOcZGQ6E6ZZTYtDLpzssC9Vk4MUaDcKnV2j
	JITkL94FHgvqOhvWPWpndXGYOJEuZJ2ssukI3Y8wRQjTuSaLkeonOerBJRZa7unDAYt2uFc5RZY
	my5V6CFGQ//OSOf66RgRfgIFuIAIagpBtanoYQB5tb8UzssmbZiZHRvvrPVBf4d4w1qDR/0Xx+N
	hWOkxYi7LIW0HS80UFsurePzQNAa5z8h2b67jXVoGYrID/pTEQps7QzorpSSe9QvWOym465+sFE
	QBSWQk8gXoXzRwvl9RTaO1WTpWmsII1/PqFQwWPbf9ivGaJU3OJU3rAaR6/cnxc0MQsiIOQYftz
	oGRsZREdGQJcL9frJdkiRaQ5s0gPDao78XrHCbZ+ZXn0PNhpE93E5waZkFtzh4b8bbOrfb8WCVS
	Lcs30AYAFoGMz66obPfJ71bgxGMAFbmmV5h063gI38252CWfHNuogASuWBnJ0wFv8/XDCeLfVBn
	Fc0Et7gBpUMQSfddVOVU+dlL9/yeXUeVSYnL8qry0kTz4Y7lJqjkqPAKJUQKxQ1waluRX0t0HQK
	+g+9NWLrNBx18sTykrCtxRqFSYQAs+xrAoHhKZdnYUo/nWywLUfOnCp4hceZH8pCxHqvu/Zp1Ga
	zVXf24DbPG9yWNOmMN10vVoyL12MIwsE7OT1oSO45nR
X-Received: by 2002:a05:7300:4349:b0:38a:c775:11b8 with SMTP id 5a478bee46e88-38b278484cbmr13192218eec.7.1798139658231;
        Thu, 24 Dec 2026 11:14:18 -0800 (PST)
Received: from desktop-murilo ([177.34.164.82])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm12953178eec.5.2026.12.24.11.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:14:17 -0800 (PST)
From: Murilo Scolari <murilo.v.scolari@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] USB: quirks: add GameSir Tegenaria Lite reset-resume quirk
Date: Thu, 24 Dec 2026 16:14:07 -0300
Message-ID: <20261224191407.166240-1-murilo.v.scolari@gmail.com>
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

The GameSir Tegenaria Lite wired controller (0x3537:0x1093) is a composite
USB device (Xbox 360 vendor interface + HID interface) whose firmware stops
delivering interrupt IN reports on both interfaces after system S3
suspend/resume unless a USB port reset is performed on resume.

Add USB_QUIRK_RESET_RESUME for 0x3537:0x1093 so the controller recovers
cleanly across suspend/resume cycles.

Signed-off-by: Murilo Scolari <murilo.v.scolari@gmail.com>
---
 drivers/usb/core/quirks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 90a7912..ad04a66 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -649,6 +649,9 @@ static const struct usb_device_id usb_quirk_list[] = {
 	/* Keychron Ultra-Link 8K receiver - disconnects after resume */
 	{ USB_DEVICE(0x3434, 0xd028), .driver_info = USB_QUIRK_RESET_RESUME },
 
+	/* GameSir Tegenaria Lite */
+	{ USB_DEVICE(0x3537, 0x1093), .driver_info = USB_QUIRK_RESET_RESUME },
+
 	/* GameSir G7 SE */
 	{ USB_DEVICE(0x3537, 0x10a0), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 
-- 
2.56.1

