Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569105;
	b=ieirOaBN/DFtuUIzVDNIFXHbK3c1He+48LXN65qxmOPD80HlLQ4ZutRnyJhT8x4UzAa7
	 +8q+UFBflm4Hx8xWqQ/xzxW8T4EDAy1r2E95nrRgFs1NukoHbhd/XpNv2VmykAXlXE8Cj
	 NkfVR4xcQHaHqV9WAjQxnE/G2KH8MV8ekdS/EJmv/4813MCwlT2/kOYfA0xvPZNh8Wjog
	 ctjuszg9DiOoBC6hXPzoSzUOB8kjVfvjmANtLLxhWuQ0cLW2DJwYywknpHLIHPwFhTcs2
	 wJyKYI7EwhiUu4MGRxJYxP9E9K50g4MapvGyg753fhcXCQ9S6IIJxEBMu9UVaj85eMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ypT71IJl5GQOFMdC63cwWBk6O23T0vBg9gO3GwdNttM=;
	b=C6krD9lAoLOq+UC6tpSL2lK7sY+b8VkfUtMeRQJJ27N/uBSr3mFPhJIGHOfFA8JFRlej
	 Smg+xbZw0wKCsJa1V6g5XQE9RysCLkCNamR8jQDaxKtjJPOQJfeoqU50sFNhc1zWlGDSt
	 6t+cegnk2sop0qVf+Y7SyZqaxJ5QphhqTrmmlkctZFUUO3qouUOybD3sY2QOHXZH5V+mQ
	 2vNZ0qgds3y1QFaknsjP63smNYifVa2mCsAuD0mfMR9rVNzK0ygQMJRQjO2MmmnzBtT/J
	 VId5eSY3i76vvf439jI5+pG8WeBcaZL5JE+RKhYhCROP+zxhsGtZxik1UmzOTbBKSCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zFbwPI/+";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75BE606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75BE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zFbwPI/+
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso16188665e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569103; x=1797173903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ypT71IJl5GQOFMdC63cwWBk6O23T0vBg9gO3GwdNttM=;
        b=zFbwPI/+TVPiKyCr+Hx+bU34KeatF54r1HT8heNd8HXQxq7Q65UneTW19VSwGsHCLl
         OFrcrezUaabg6cu52QfAPO5KWkdbSNwYGOHhdP/AVsy5kySBcKJ4ewlQfnDuywj3+UHN
         8lm4eYflbdtIFeD9QRTBJr1YWXKPRCBvaZbC0nXEHhgm4lJKxX7yKQPAzWG2ZLxCuDr7
         KVW/5v1hMU0EySeRBQ+/I19Fm7+PCA8U8rJB+mMDOMKT5siy+YXAcZAYP4P1SnrsBLMy
         PaY2/HOR6iLJEdBPwwSms0tOtbMGtZq21C6Y2QQbJlmXg6bslsXkdvpeVp4mbjMMeuZo
         Neew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569103; x=1797173903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ypT71IJl5GQOFMdC63cwWBk6O23T0vBg9gO3GwdNttM=;
        b=1fo5BwjpLtXeC2nITRK/JpHXiqXHl8UYBzIek7BSqZ6CCeaRmQkc1RF75doUHfSrKE
         DlFrA2kY/azJ8zmDMUw2f1+EJlpBo7rF6mJmasMxqa3kkGJTNcHyLoBKp8FDI/uGmCi9
         AI0L+RQCzHAYEB+G8ZNxKg4eFdAIGmENlNiorN7h8Y4ZeomN4vLVkXuO2URa4JDiaqeP
         bs2B6OLO+tAUTdyI4yA1BlQWyaSGyqy/KEVSIz2pUvDs71v1WoU4F3uTg6wQhx4K6x5e
         o36jMQmMyNZREwF+Yw1objWwj3j/xhH5HElFsNDLuKHPN8KkUeXBsK+PROpA824D7is1
         090A==
X-Forwarded-Encrypted: i=1; AL+hErHi06MZQkyD9MWaFw4PCVOtBtIHCIUN9cBUZKwNM0cIywPeyyk1BsSrJkkpO6BGDRx7BYd880AvP0Qg+nY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PPDzkAN1DBvDSRINIHuv+xGPIs+Eie0pNEtHuN62ck2QLE1G/
	ouuQB0xKTje+iJNYjjux81QQwobose5dkn2MYZjW1wCP1xmyEQSA8SUg
X-Gm-Gg: AZFdTZeIItEZP/uX92KKLhp7wfpQItIpi0ZJr/5gmzGGQPqppwbeo9wMYR5xTQr2d87
	nMfqa2OBzqabwLEwOSXxjCDXiImc09y9mi4FzMmqPWygXqqM4VWtvSLFB7UBKgphU7xWf865/w8
	zHkF7dwYGUoty1DWsnMbn1bWEq1nROfR2Ae3aoutx8+Pc6PiGzu5JtMZFqMU0BAlum5rDz4cREo
	/5h3aZwx4pZymB58kIR2Uy3OgJYrrcbiEd45QJGprHbi1qoL5LaS5NJ+CJLo7AZ8RPF989VW954
	ZIqvXMGQSsvikQMC7mWIMs75L0xhx99Ck0yf4jiEUaP9qV+W5HEyGhfdLQDKNO0ieGHZysfGD/z
	utpaWPKutvinnadvQKot62kQxFGlrphxYOyLequBZoynh8lwJihnZTEYxEDZwS+DfyuV+G715zy
	i6jf/I147227v31nlacc5fjO1dilx0S0Z4MdaRwGFk9yRclxhAROLwyYJxSdgVuVVKwvjpJMDad
	fNsJCErrvLwOU6YJRu28RSHEZ4UpAskwuupHrJNIbPOrDSSkKRZmyvKahhumcE7as6zsTbpKILI
	DKQVDoHLGMlBfDLueLz0RfktK+TtCV1dDjIh9Zyzg0E=
X-Received: by 2002:a05:600c:37ce:b0:4a8:9a2f:d27 with SMTP id 5b1f17b1804b1-4bbeb8e95f1mr161113985e9.25.1796569103326;
        Sun, 06 Dec 2026 06:58:23 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:23 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	sparclinux@vger.kernel.org
Subject: [PATCH 5/8] serial: sunhv: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:42 +0300
Message-ID: <20261206145751.25751-6-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206145751.25751-1-bramwelbarack89@gmail.com>
References: <20261206145751.25751-1-bramwelbarack89@gmail.com>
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

Commit 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
converted the driver from struct circ_buf to kfifo, leaving the
<linux/circ_buf.h> inclusion unused. Remove it.

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/sunhv.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/sunhv.c b/drivers/tty/serial/sunhv.c
index 35301d6d5bc6..ce5ecdcfbe52 100644
--- a/drivers/tty/serial/sunhv.c
+++ b/drivers/tty/serial/sunhv.c
@@ -9,7 +9,6 @@
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
 #include <linux/major.h>
-#include <linux/circ_buf.h>
 #include <linux/serial.h>
 #include <linux/sysrq.h>
 #include <linux/console.h>
-- 
2.56.1

