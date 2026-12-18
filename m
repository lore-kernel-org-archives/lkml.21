Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566089;
	b=jCPWDmXaYBDNXW6MymXL3z6uD4K79opUhAxMHAeDx26pd8iuPcrDFF2R7DTgynxF2SVV
	 3vsWiKZDN4p7G81mai5oTYVTVnVxP8XnESm199dmAddFw9kQqIXgG+KSANiHg0kT/LBKj
	 7YvB2lqT55GWBHZEPnxYb/yokg2tal+A/Dia8I6R7LAVHvdge5bztn5eUe+/uaN/UYvrh
	 /QZCHPwe6/2h5aXCCRp/sQEvQ7IXaynqJ+29WzIN8CO5L5Hg2VJF8NJ9Rv2LA5j2KfrMc
	 jyO79ajsN8Bs8edbD0Imk/mKTuQCE6YYn9V7c83GIioQrf6rWZa3mj3Dh1EU8jxXanw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6YaNEHu06d6MUk95hUCQAYr3xvC+MMEoHEQtahyY1ww=;
	b=ujpou5tckP3bTfIDg+yqyFPP9JX7eAa0BlhVSxPsmEgVl9uCe5M/iCjhLqgNT3KY3vTe
	 gCIUEtFUSbG4R3B8sWKrWh4ac8YakTQH7hZMFu8s7O5xdRQCk72/Pe3hWJ73jQu/3SC80
	 K79zZJBJo4si/RQBmHDk92dVAwLQki7Fdc0qTFc9rp50MgLfVvEbfkadLPRtLalHg0t+H
	 5uHhyj5jBx+Krmbbs7aal++powOAQ1Q9SAaN61LxFbjVe59EH2xPtKA+RLEQ8qSXt7emz
	 QASW+RsWFm7VKtU6qXA/oohnX2pBLWMfSNnn1z+z/T/mA0c+PY87NAhAZj0z7IUO0Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ytXvv/Ls";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B02606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B02606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ytXvv/Ls
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55abbe80d3so245527266b.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566087; x=1798170887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6YaNEHu06d6MUk95hUCQAYr3xvC+MMEoHEQtahyY1ww=;
        b=ytXvv/Lsj7ZQXgnEdkx1erjGGe8UiarHPvVECYEKK8zLDz5JAtXTP3zFG3vjGtoZqu
         2kLE4KjSHOr9VaCQmtLdPY0oB7dfXSigGdkCS9GP82U8l+3q3990gJi70X7GHLZnagfH
         fJjyk4rRfkq6DysVBpqE9sTSal1pTiYjtMtCjddGuwyz70gjtkPyVfV48DhXT+jSh47C
         QZRscxmUriqno/fKZvmSvKti3IJ3uye7jvHbaCjM11Rzk8glyrnrbGppXF6Er6nQabtk
         HxL3BoaIP8qFjxEFIhR5afx8wTC+Fy8yMAxCa8Y9kZBqy54Tlf5VKomoTPPksaSobujr
         1P7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566087; x=1798170887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6YaNEHu06d6MUk95hUCQAYr3xvC+MMEoHEQtahyY1ww=;
        b=QDmW1HMaTOH4TIwC3fbleTe0sJVphvdzs5rth5Tnw0ZWMVn6hWvOXn4tsEDK07dtPe
         9Ddgr8ucoVbf18J57M1ahcCOuJJe25k4Kv2CzTXz5Kv+DnTX2L49hNUreX1wSsjbNYN3
         VIrTeE3tcb3uoVwYy8Pxe4CWj0vO2sngNfi4HZoxVQT7Ks29sj+fM5LuPDj/rQD4n6wK
         pAdpt50q3/12/ANdfMt/uzz8DdxJaJDD5fMh16J8ZT2Am3Vv/GBkhG1+m23cJrE9nOsX
         32o+qE96XhUyFQlpGBA543b0qKKJ2m3f/MqB9zb2z53OQzYZ/Gr0Cg7y0xfF8kLnRhMV
         hbSQ==
X-Forwarded-Encrypted: i=1; AL+hErEzUgwJBFExOVC0RSsFv8o/pLWtVJTV9hzbCGk+GDV9cbRtp9cAMaRNM7ez/X6dNgs8pro7lepOIuhkeBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe3eZLTAXf84gkO+VfLv45jkocVBWmxD1eHaFnlAqI3bBjyhWi
	mFkCIsW/pp6M8SrJY17aP3Z6K9o+OtVxBBIXur+ykPeY+tWr12lGSYx8
X-Gm-Gg: AZFdTZdWB0rsa4EewXrdWzAWeQXKCQao/CAvbB3SODMQcQm4dEi1ujzZP7ojbWXTqpP
	1Nw8x37rDm9Iob1aHdAjq5pDUteVBPYRiE/T5fRF3AfUYKLoe7bIloPsRHSRoHiq0qQHRweXl0j
	uboHR/3SP+hoVL6f8sCMA6pARDU+f81QbrUWqthkVXW9i1AojzjNDadhPduWougzcVTikcRqi+w
	jAZ7bIOyQpuKBq27550JKuoaCj/NEb9ewo9EQMIEXeJfXsf2f3ZxT9IC9d9c/0g7h3fMJwbpXQM
	2GRCliYF+19K47vFAbiN3Q3ToMBIImMeFOQsXY+wYxAzW7bE5TVdjYJ0AVW28Vw8Oa743g/zLcc
	o/KzaCFljCLXsttKuXcBUenzfXRUqvZHfmxiVwOC2fqu7RkGI6ePSldxx4hPtE7ZPFvbsIYa+G4
	mT4SRZPs6ouWR3ITbofSvAKtusDa9zXKGpLopwlVug9DZFqVIsFg4VI4HnL7w4lusXh+gGyyOL+
	clDmpdOtNU0yfBrDQ1CcIM5TS4EWSrnd7vdkFpbmtM4y6BprvInyh2noMf3hSaANaU9YWxnN2No
	GN6r0O9RI8PCbf/IGjHtwUEQs/onCclDwVy+hbM6ieP7zI2nwMrQbRtt4fJ01DoG0NhoCxPwaUJ
	4gm5jkMuH5/zVUxuYqizVn5fdAFKRqK6t7kkd2E3IVBFDRzPbemp3Jc/Moe35Hw==
X-Received: by 2002:a17:907:2d2a:b0:c24:4128:c19f with SMTP id a640c23a62f3a-c56a359ff77mr266260666b.11.1797566087163;
        Thu, 17 Dec 2026 19:54:47 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56ff1c7e6dsm5888666b.76.2026.12.17.19.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:54:46 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 0/1] usb: misc: add openxprinter driver for Xprinter thermal printers
Date: Fri, 18 Dec 2026 06:55:17 +0300
Message-ID: <20261218035518.10129-1-GermanAizek@yandex.ru>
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

This series adds a native USB driver (`openxprinter`) for Xprinter
thermal label and receipt printers (XP-58, XP-76, XP-80, XP-235B,
XP-350B, XP-365B, XP-370B, XP-420B, XP-460B, XP-470B, XP-490B,
XP-T451B, etc.) covering USB IDs 1fc9:2016, 0483:5743, 0483:070b,
0483:5720, 0fe6:811e, 0416:5011, 2d84:0010, and 1a86:7584.

Unlike generic `usblp`, `openxprinter` exposes `/dev/xprinter%d` directly
over Bulk IN/OUT endpoints without `libusb` configuration-switching
conflicts, provides `ioctl` controls (`XP_IOC_RESET`, `XP_IOC_GET_STATUS`),
and exports `bytes_written` and `serial` via sysfs.

Tested on Linux 6.16.7 and compatible with Linux 6.x and 7.x kernels.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

Herman Semenoff (1):
  usb: misc: add openxprinter driver for Xprinter thermal printers

 drivers/usb/misc/Kconfig        |  13 ++
 drivers/usb/misc/Makefile       |   1 +
 drivers/usb/misc/openxprinter.c | 347 ++++++++++++++++++++++++++++++++
 3 files changed, 361 insertions(+)
 create mode 100644 drivers/usb/misc/openxprinter.c
