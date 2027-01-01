Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789929;
	b=zp+ZqIOfMsJoxt0aR6dMJSrnH5r2y6/d9jFsHbJ/bbok/BkuVKP3sWhRE9YnCD6eHq4E
	 P65FQWySIYHQtjk4INxovFrmjip/rTXwkc8LhHuSUJ5Me882PQwylwU5oGyeTGj+MkYJa
	 9dbOllN8o8VyUvitarr8qfIcy2cLNE9KprFKMb+As4iM4kiMJKyxKmeckOpWrYyBut+kA
	 Ih55oy7pASRIhQQrR466EnxQ/oo8YZCIjUWtCP8Rcby7fjBnNWVJxoN5xw6cH+YqbfjiA
	 hk1SEW6Ufi2kB6VrkQotrbzBNyISQgP7QjIdJqPkohOCwAKmF16/0G4IymJo2xlenZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PQrZ17+45w7XJitrR8nWqP7O5lxTuE9YWsK6Np8IIdI=;
	b=lOCkCL4U/V+cgpUtL6iZ7gptdcC81nqsvsb9I6V01Uj5vM6MgUI8Hdg6XGvqic0IzHJC
	 856xL7q0fpRVKfFcPRbuz96p7a+h8dTzz/wjFNEjibYGfg2w8ouecIjbKG2xrttppfqjw
	 5lJ2iibXurwBp93sEsth5jeQAZ6wyh0Azs8W7Wu8Qm+owGFwzqg5dsIv+D6cdeWRgvgd0
	 6CUCT6z1hYQ9rTb0kDuiJ6DpyJ58aGzF4kP9mfgH5XPC7rh3CXasBQJT7LxyjF6AC8gU+
	 LpnjYwRk6fTOeQ2+ifVjTiz5k/umKjxFwyJtGlhEUJ1bxCcJ/jEeOGi4O8jIPjnT9ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XAzPNEyu;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A39606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 07:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XAzPNEyu
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f23caebb97so5744920b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789929; x=1799394729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PQrZ17+45w7XJitrR8nWqP7O5lxTuE9YWsK6Np8IIdI=;
        b=XAzPNEyucG5G7NQxb7CJKcqDWewV2TnQcnwhXDpmGKWkX/SRfnsWv8H8/E5r3lQOmO
         g0Q2kK5cVTgCXyYiMhzMngU5Oz1saCZa44id/bLXiWm7iBpEPbwKpuTQ2n3urBjkmdkr
         zPKls6hsupOvm/oDXugqI3a8gsxHr0EBsRrQkk1rwE0UkgW7YovK6T0UH8o+ZUIUFyez
         gQ80H6w2mLcC5/XIU9cuES6VMb27lnoA4a4j10prhf1G+ARWv39DpDr8/QPjpR72MGZ3
         zy2IPnr55L9CwHV7tNeRF9O0GVn4wBpgwufpSW0z/S3ONpclI2eCtGnqfB9+liX30lr1
         jIBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789929; x=1799394729;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PQrZ17+45w7XJitrR8nWqP7O5lxTuE9YWsK6Np8IIdI=;
        b=Gw7bHEMUBxCLfU0WVWa1oRqC7MMOmw+w+NN1dNBwHVfmtVTA16o4Cdq9x/tKOW0AHS
         5moARmxrG4N5Vm3ndNFDkg5qX/JclvXFa25UMHyOYoJbHRPwzv/N2x2xredThbkqga+V
         lVbkEkrfdy1RR1b7/JFD19IeM9n0KIK2wXvakWnZ50lE0E1oe/ucgmUxJ+sQI++wDQSB
         xQcLABjbidD16Wf5Ogqr9tAwfOC1wIr3IK6MVzFz/r3M8RKuXEWudsyrKwcVi/RZ6rM+
         VCKrDLvyFA3/GqESQaBFdJhQvmbpZiH/6hPKN6pYK80NmuK/6rpiNhKQhLEeD+vIcbk7
         x9Rw==
X-Forwarded-Encrypted: i=1; AL+hErGzHCN62hIZciv1TGQFcuRG0Nz5se1ux7Jjev/Lo4lMv+rT4xtAQPP2T4ynIuCStykB4CnyW2QZgNOUgEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP3TgEzfTOduR0eXJ4GvdDKf9SnfCYRGA63F6iUHtZuVYzdB0Z
	d9EXf0bzNIiaTP6EiGvFLaU3+IgQOtcndyK0Ss5EEdt0rgT0vZcT4OAt
X-Gm-Gg: AZFdTZf6oQILKwuVY2ktfLC0k2H+maivBfQw3j/9rcveVjQi7kbMGsfGEAzln1y8t7z
	AgTtDCyacYIhqcC2i78E1wM1p/9XUwhat6anbvleHW6m2xtjTNQgv5coDKrD8Vd4n9U21HYygfB
	6aAWCkOwalWEpSqGN+TNaInqoGod/csFintZbsPP/n4EaVXpvhjpGfUVaN32i2aFXZpLW2p/eDO
	XG6blgXvde8ka0KwqBoa2OvYJdlVVne4GXgZeH5vyvhi4fiVKqiQmNQHSuYGC2XXnnryquotMHe
	mA1RXb5eEL2HlIkk0k11rTMq+KvxXZkkQkXhUbiRNWOd3CqcvteO7AQxdklB6eoygPTcr/qgFeV
	feCn42seZJVOywpizWhRYrVeuYFkXySHPIBouP2L7S9CleSnhPnMZJyKfOwg36iI0iQTb0qdndg
	1aCP0KUy3wBgItD52TG5/Rx5pN3Tt997bUvuB/nOSJVlvVZKAujjoLQJSep5uoLImBP8z/4pjmv
	0L6lVxBwmzC7r/ucHh3p4BZj55FCNpTsWx2GMd8Xtuaa3hyWo8IqhDj5ZYLbwQTuxTf6Bqq/bKz
	Sy6rVbjSWOHM8sPWtqiyOKoJ1kE9lW3oChhC1G5DUiQZNqwxRVOrGTk54D8tQFgY6BgQKNB7s+8
	cEDo8xpatH18dyeoKeQ==
X-Received: by 2002:a05:6a00:a244:b0:890:a995:1f56 with SMTP id d2e1a72fcca58-8f274dd3322mr25961689b3a.17.1798789928798;
        Thu, 31 Dec 2026 23:52:08 -0800 (PST)
Received: from unbroken-owlet ([104.28.242.147])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm28642517b3a.44.2026.12.31.23.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:52:08 -0800 (PST)
From: Rajanwita Bandyopadhyay <theunseriouspupu@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Antti Laakso <antti.laakso@linux.intel.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rajanwita Bandyopadhyay <theunseriouspupu@gmail.com>
Subject: [PATCH] usb: misc: usbio: fix kernel-doc for struct usbio_device
Date: Fri,  1 Jan 2027 07:48:21 +0000
Message-ID: <20270101074821.1518-1-theunseriouspupu@gmail.com>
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

The kernel-doc comment for struct usbio_device duplicates the
@nr_gpio_banks and @gpios member names instead of documenting
@nr_i2c_buses and @i2cs. This causes W=1 build warnings:

  usbio.c:117 struct member 'nr_i2c_buses' not described in 'usbio_device'
  usbio.c:117 struct member 'i2cs' not described in 'usbio_device'

Fix the member names to @nr_i2c_buses and @i2cs, and correct the
descriptions from "busses"/"bank" to "buses"/"bus".

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Signed-off-by: Rajanwita Bandyopadhyay <theunseriouspupu@gmail.com>
---
 drivers/usb/misc/usbio.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index 0d08d75139de..be836c90d4e6 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -81,8 +81,8 @@ struct usbio_fwver {
  * @cli_list: device's client list
  * @nr_gpio_banks: Number of GPIO banks
  * @gpios: GPIO bank descriptors
- * @nr_gpio_banks: Number of I2C busses
- * @gpios: I2C bank descriptors
+ * @nr_i2c_buses: Number of I2C buses
+ * @i2cs: I2C bus descriptors
  */
 struct usbio_device {
 	struct device *dev;
-- 
2.30.2

