Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309242;
	b=wm/SJbk6qN/5L8IrZrx1lNh7dwRelP02V1Th5onPgFYu4EcvpxUEt9oW8Cab86WMgfEN
	 K1+7bRvu4xSPklggbIUWAOMvsgZYu4IF11UabmHB3zm67Dp9Y+yV6YlTKd7xjL6T/uPai
	 3tPLp5kqtWe00/NKjCFNbBIlzfZLgVWUg+SQJfCo2NViooyVIYXlRbbhwSLqIFes6PFS5
	 50y1FTYmoFDNF344bu0WtY7IFMxJ7hKy7DowRvZ/lwWH1eLu9+tg0gDK/LMGSj4X9dJ/R
	 1M0NV9EI4vnp47KHIHWf30rpklntZ2O+0VahdIggwgOhn1fedqALWDXWy0mh1QLONBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tbrvvShPFWkUbOxLf2XrQWk/z/B4DNzkcxd0twer7mg=;
	b=EJmXt8UHLHOZ38buMBC7T7Tld/iDg1d3oCzhiEpMGWQLJTpcTXQTAKffh2khY+lbBIJw
	 dCGdSAUm8q7Xpccv0mCWdKA1lXwPLZSfkiwNVXO+o4R4SKI2w9ermaTUY9helZF2MwP4F
	 mieF0ycgVd8b7jUOMGhZYFnEVt/FHJe3W3ipRhNeRoixKSSA7a5Dd628uZ4h5cXHBSkMy
	 WHAQo2AFXUqc8I3cyA6VcWYGbbDD6nKnV4pHaI1afzZiRb70UEP4pJ3b6AZNwklX6Uj2e
	 vwz5bB95QFH3LEJe9izcoOYAtIaIib1830u+j++xVCHBQlgX4Rtssm+CdCHOYBKz9ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUYV5epp;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C090606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C090606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUYV5epp
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3afebb70b8dso14051881fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:47:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309240; x=1796914040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tbrvvShPFWkUbOxLf2XrQWk/z/B4DNzkcxd0twer7mg=;
        b=ZUYV5eppfxqcoDQLoVkUcAMpJdSwfJWMC+gAKucWmNcZcShltF7NE4diJeF8F4lDOO
         FPO5E3DblO2Broxgs/hG6/N3K6BrXIUu2qjKLpMSVqHELxt9WUY8nBcF7v/ffgW4OcG5
         x2waRSzWZMQd6BrF3uS4Jf0Ss98QU0brbJXvs1r7jaT72VkZ2JqcEB6L93iGi6gxtbDe
         QxXJIDFYNo1W2p6H+SIc+dFOvmpjRp7r//EQc55Zo72yh2wufVBlNmE93z+KdalgQZ9e
         B3cmWyGXlkMh4qFveDOEtB17GWEbzIonmeyhwSQk2G4xk4yNpkg9JZfL68EIzRVu0zG2
         vahQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309240; x=1796914040;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tbrvvShPFWkUbOxLf2XrQWk/z/B4DNzkcxd0twer7mg=;
        b=VlMeVrukkEzaFEcuw28JIZQWRh0dcV6s8w3RqnLdpHl7yM6ScPavaQWh/zVEi5yn/2
         /kREgvZGGS1D15+5AFo/fDjaekcnJNVn2QBDkZ5/aw46DqeaQpkcAQO+45Zgg4qR2gPB
         KYIdfcOuwt+ypqbTy4XV2cysAoRcNgIZR7how4zWGT5+Rok/Fuk+kPGZlkLBQAJi2YF4
         +rcahcJLqr3ZfkoAxEUs+TN9PBR8LSrzAx8NF3Q7Gb0Iibp/dV1JaqdrRHg05H3yncsE
         on+mmB2VDPp2H7MccMtBA560YhyQppJDqfeuVcNUeZBLWw+CIPb5ubELDb+OjvTllPnz
         sf+A==
X-Forwarded-Encrypted: i=1; AL+hErEowopMDTTVTs9iq6R3QJa3RcRLtOljjoaHeazaBrxJUHsKxT0hlbBJC73C1Hicf11DGoq7rxF+er4AdCo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+h+1TXF20pdUybcKZyVS4fiuFY4/7LTZoD9np4AGB8PWNqy10h
	H9u84IOQKeJ8sqYaVOgHEMZBBE9LxM1VIGqYcQnofH6o1Sv8/zXuyK5d
X-Gm-Gg: AZFdTZfW0VeeN4ziLYJSf2Hdk85AGHI30Injc9Yi2U095unLklYPG93FDsZI+cF4iM7
	5sa4CW8EN2tp8ma2D207wkXD3Ml3c5qxwbla7tZv2i3kvkkqjnQUGKoYJgzHBglOlH9WAhZASs8
	HRBopqsdQabNwyccLNCUxBCjo+n2LYmGmVfgo6kI+u8eJpvz4ucYAvwUqOxYO57go/sfhsfjgVF
	/S6KkKkctrcdgNcC62IGMSaLRu2uW+lFABzACXL3or7tuwQGnhoucdQxvgz9dRnJArQaoMVyGpJ
	7XH0aqa2JC69cK62BRgc0E55XJoWlGYletyAdX7lKmbh2AvxeidgCeAMUiTE7jGYnqpbmQb4i+8
	L2yggBgLJUQKD2aon4g1uZbDCYW8MNx8pHiSwYHnMNvS+5S2lvcGjdezJa9B0elZdx4EJjJd5OU
	3EjsJiqiyg4PlkfovyVJGcXoCrCTt19b16/LKqGWqAcswiY/EfM495QNT72IMA9FTtPlF8QL/qK
	BKMeIrHmnKPV3gZ0xG20Mr9Co8Pom1493WrxlYVr1Xd/6V56RKiP20O7E4dtc8I+L0XYXWkGnaS
	WC771QPSoYKwBD7y5JXMUJS3FTOgDfUOYg==
X-Received: by 2002:a05:6512:6681:10b0:5c1:57c1:3a49 with SMTP id 2adb3069b0e04-5c1bc7c4509mr9007121e87.20.1796309239687;
        Thu, 03 Dec 2026 06:47:19 -0800 (PST)
Received: from archlinux ([188.190.72.66])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae805575aasm109106891fa.33.2026.12.03.06.47.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:47:19 -0800 (PST)
From: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
To: gregkh@linuxfoundation.org,
	johan@kernel.org,
	elder@kernel.org,
	dtwlin@gmail.com
Cc: greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrii Hatsuk <andrii2014hatsuk@gmail.com>
Subject: [PATCH] staging: greybus: uart: convert tty_minors IDR to XArray
Date: Thu,  3 Dec 2026 16:46:53 +0200
Message-ID: <20261203144653.27577-1-andrii2014hatsuk@gmail.com>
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

IDR is deprecated in favor of XArray.
Convert the tty_minors IDR in greybus uart driver to use
DEFINE_XARRAY_ALLOC() and the corresponding xa_* helpers,
as reported by checkpatch.pl.

Signed-off-by: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
---
 drivers/staging/greybus/uart.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/staging/greybus/uart.c b/drivers/staging/greybus/uart.c
index e1b73db6a..b50b826b4 100644
--- a/drivers/staging/greybus/uart.c
+++ b/drivers/staging/greybus/uart.c
@@ -22,7 +22,7 @@
 #include <linux/serial.h>
 #include <linux/tty_driver.h>
 #include <linux/tty_flip.h>
-#include <linux/idr.h>
+#include <linux/xarray.h>
 #include <linux/fs.h>
 #include <linux/kdev_t.h>
 #include <linux/kfifo.h>
@@ -66,7 +66,7 @@ struct gb_tty {
 };
 
 static struct tty_driver *gb_tty_driver;
-static DEFINE_IDR(tty_minors);
+static DEFINE_XARRAY_ALLOC(tty_minors);
 static DEFINE_MUTEX(table_lock);
 
 static int gb_uart_receive_data_handler(struct gb_operation *op)
@@ -341,7 +341,7 @@ static struct gb_tty *get_gb_by_minor(unsigned int minor)
 	struct gb_tty *gb_tty;
 
 	mutex_lock(&table_lock);
-	gb_tty = idr_find(&tty_minors, minor);
+	gb_tty = xa_load(&tty_minors, minor);
 	if (gb_tty) {
 		mutex_lock(&gb_tty->mutex);
 		if (gb_tty->disconnected) {
@@ -358,13 +358,17 @@ static struct gb_tty *get_gb_by_minor(unsigned int minor)
 
 static int alloc_minor(struct gb_tty *gb_tty)
 {
-	int minor;
+	u32 minor;
+	int ret;
 
 	mutex_lock(&table_lock);
-	minor = idr_alloc(&tty_minors, gb_tty, 0, GB_NUM_MINORS, GFP_KERNEL);
+	ret = xa_alloc(&tty_minors, &minor, gb_tty,
+		       XA_LIMIT(0, GB_NUM_MINORS - 1), GFP_KERNEL);
 	mutex_unlock(&table_lock);
-	if (minor >= 0)
-		gb_tty->minor = minor;
+	if (ret)
+		return ret;
+
+	gb_tty->minor = minor;
 	return minor;
 }
 
@@ -374,7 +378,7 @@ static void release_minor(struct gb_tty *gb_tty)
 
 	gb_tty->minor = 0;	/* Maybe should use an invalid value instead */
 	mutex_lock(&table_lock);
-	idr_remove(&tty_minors, minor);
+	xa_erase(&tty_minors, minor);
 	mutex_unlock(&table_lock);
 }
 
@@ -991,7 +995,7 @@ static void gb_tty_exit(void)
 {
 	tty_unregister_driver(gb_tty_driver);
 	tty_driver_kref_put(gb_tty_driver);
-	idr_destroy(&tty_minors);
+	xa_destroy(&tty_minors);
 }
 
 static const struct gbphy_device_id gb_uart_id_table[] = {
-- 
2.56.1

