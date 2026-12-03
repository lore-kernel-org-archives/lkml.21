Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279278;
	b=Z6gw9eKTHe1/2fsX+1aoSWzqniFQlVJOUiHbmGEGLPVBfYYYJ0IFDRVnXdMO0pi9Iby9
	 H5p/UvTH1L5QsASlTz+FVuqs5CYrDCBI02ZrqXFamDl2PuIGmZbmFx3Ly/yFojy5ufrNy
	 aDKi4Q+NlFdv46NU3gCL61Wxw0tnARKB34oQLlTErYgHkUtqeTcOsxP0fowswsJlABaHz
	 KKTGnRbfOy3zDPu3AbiH+S9V/zJueROpmWsRY3O2cPvn4C05G333NkMsMHC5JpActwvDI
	 g3vn+BXZxDpCfKN4Wc/vCBbleQ8dDjrug5kvBXhSd8X3UYVf3lo9/kA+mhgtgXEuRKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wgFTp+FihYG/BN4W3eEauQi7E5PqGHoPou4fRfDMiUE=;
	b=27bBtDJVmqYxgexR6XqDFn2MjinGgEgHKG37vxan7vOhxNadWBIod0aewY3fYZQRLLao
	 8RzYcYVa1XeuA2p7w8vc8XTvokY/pYW8/V5PH/HSRpCtdl6BE8FQOO3wBNnSDe1ymXFhZ
	 OBrRbIraub4EzVlt6t4XqjfHUOySy9fAyD7D0ipIPnoTAPQpKpEailInH74nSzQ21LMqJ
	 ucRuvL1wbd491zLS8vBbyU9JaifLMpHsCJ3RltFC6CPxY34h3cWdXDp+jFiUxdBmDBh8F
	 qAmv6bt0gQ2ZNpQjucFmSyYRcKo6FmPjXrta1n77CounMEBRyfgZ2+ZFS5UQK3OphuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHz3z9gB;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC83F606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC83F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHz3z9gB
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso6373692a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279277; x=1796884077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgFTp+FihYG/BN4W3eEauQi7E5PqGHoPou4fRfDMiUE=;
        b=sHz3z9gBS2DWihtp6XgVmMYGOlH0LIHarUxWsWPrXDGHTot+GQIs53ptWVhWvnvoel
         h5gmaTsphdW6SG2nOMx39IAvdjtidqFLed3Xa6hk+9O9oZpP57J5cjK0GMpAAathnyKo
         CJXLmZpp0Q/1VTOEOjxcQFdQTScmQvBIwMnqkzzFPrD7OVcA023hN3WxZHtLyv5lfMXH
         afHEfSwwFqcfndD/1DnBBq8rOolH/TYWEL2sgNKJpB2/zQxvz4P1lSwxhCc+dtayiEJu
         IC6w2tZMQhrWD1K86gDpmfQMYAczgrpZz/U7uvf0fxscn7vvsBxqKuGsPC4X4S0lDtv0
         q0KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279277; x=1796884077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgFTp+FihYG/BN4W3eEauQi7E5PqGHoPou4fRfDMiUE=;
        b=g/TQegdIZHEUMQfswyqeJ7ZfYIqmHI0VW+OT8HC3aA410xgcEI74YAhLO3SiGgnyUE
         SwyFytKB0dDp7bghIQahkckD0sfmme17M0R+C0Cgn7lsA7qbmJpyy9tnrEHg6/PbTMw3
         uD+xAm5dwuF88USUIMrAuJiyWN/0ahlKdobqut6MpizavEZBzdz9mDS8O/dcUV3SUdx2
         EP9GOD11mh9SQdOfBzCRNps3dws4QVsguvSTpsDLymdO4mBhGum6OM/o4rSenUhJT/Gd
         361Cs6GkTUYk+pGbVz0DXN0xWF13rqpWbKvEl8t+d8sPIHmZrbEMmvFiryXJ+2AZZaH6
         +NFA==
X-Forwarded-Encrypted: i=1; AL+hErE/rd8eqwVAXfLYLCZmPeq1AvZhm2p3CpBFzW28UOm2R6TnsSMbGxjU/0ClSwSQUiA3DU7Q5Dqvwa3+vVY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+qtq+LIdW+stEXhOCV1ygZxf6JS+Cb8przKrx3xs+zglbrfal
	8Yu302xfuD8sS1BXCrSo+8DRjefXG4vWISAsLiQZMfEIzhXGwbht8mk=
X-Gm-Gg: AZFdTZfWXxdnX/Cb4T5Yj3+KkCsuDSZeBL1YBzeTSHgMr0jNdf9wpJug13AgaSZyCOb
	APedRTF5MUIMblMG3cU80hMCjbtjBwokeB/myTndqrXSC5WH4pd9SL5XEtgcWzbzuhSaBanZU1I
	3W8Nazs6V6OiAUxngibKwdsHio4AqeebURwdlo/myOkAQZb3f0EGZO8aCw5V5EmVHdPEbePwQxQ
	TXaTXWI3yiln2lhnFim7q7ZSH0dJS44EqVRp2StFQjaON7L7aTOQ62Q6IhxNen6nlsOMVQG3Gfj
	SN+3DSxs2WTOhx5LZf4FNVNenlfVkt4uxd0CLKs6GOXAzJIw3TdTPTKmn4KETXVxCvtppH1kVwI
	Ykit3O9K0Dwi2klm7gaMGewFLs+K+CGZkFZWoMcN3iE/lTOS4aTajEvfNCfgBeUVMIPOmC/h3Jx
	LSdK8SIbJjQtVoyShO1hkyKuu3UUp2P1rZIZQ3nP/FK3DC9INq1E1cgRBe16S8rbKltAKAEaEt5
	+9Hglc8OF1MOLgLKv10kWdhZm93UrlSW0ojOSRuavrtLR5GDqH2U1TX4tzIxW9pBNerRlS6mA21
	6yoj/RLLoznV/Z5/R2wOApJS0v389Wyh6ZEc12MdippVBiGyjSyy/m/gXk15UEaEUxjVasY0eXf
	2Llv36kiJ4Y0RtQ==
X-Received: by 2002:a17:90b:5109:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b41c95afa2mr44149109a91.38.1796279277119;
        Wed, 02 Dec 2026 22:27:57 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d05782asm22450002a12.24.2026.12.02.22.27.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 22:27:56 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] s390/zcrypt: Put the opened zcdn device in zcrypt_release()
Date: Thu,  3 Dec 2026 14:27:50 +0800
Message-ID: <20261203032056.db46df7057fc.zcrypt-zcdn@gmail.com>
X-Mailer: git-send-email 2.50.1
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

zcrypt_open() keeps the device reference returned by
find_zcdndev_by_devt() and stores a pointer to that device's permissions
in filp->private_data. zcrypt_release() instead looks the device up
again by its devt and drops two references on the result.

If the original zcdn device is destroyed while the file is open, the
lookup can find no device or a new device using the same minor. The
original reference then leaks. In the latter case the replacement
device also loses a reference it never handed out, which can cause
use-after-free when it is subsequently destroyed.

Recover the originally opened device from filp->private_data and put
only that device. The global ap_perms pointer identifies files for
which zcrypt_open() took no zcdn reference.

Fixes: 00fab2350e6b ("s390/zcrypt: multiple zcrypt device nodes support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on s390 fixes as merged in next-20261201.
Compile-tested on next-20261104: s390x, GCC 14.2.0, W=1,
CONFIG_AP=y and CONFIG_ZCRYPT=m.
Baseline and patched objects built without warnings.
The code changes are the same as in that build.
No hardware or runtime test was performed.

 drivers/s390/crypto/zcrypt_api.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/drivers/s390/crypto/zcrypt_api.c b/drivers/s390/crypto/zcrypt_api.c
index 80435fd8e6ad6107a4d47a811b223b35eed5a160..ae3b4b4babec8eaf8e996ccdc3c1babae3074d9f 100644
--- a/drivers/s390/crypto/zcrypt_api.c
+++ b/drivers/s390/crypto/zcrypt_api.c
@@ -528,17 +528,14 @@ static int zcrypt_open(struct inode *inode, struct file *filp)
  */
 static int zcrypt_release(struct inode *inode, struct file *filp)
 {
-	if (filp->f_inode->i_cdev == &zcrypt_cdev) {
-		struct zcdn_device *zcdndev;
+	struct ap_perms *perms = filp->private_data;
 
-		mutex_lock(&ap_attr_mutex);
-		zcdndev = find_zcdndev_by_devt(filp->f_inode->i_rdev);
-		mutex_unlock(&ap_attr_mutex);
-		if (zcdndev) {
-			/* 2 puts here: one for find, one for open */
-			put_device(&zcdndev->device);
-			put_device(&zcdndev->device);
-		}
+	/* put the reference zcrypt_open() took on this zcdn device */
+	if (perms != &ap_perms) {
+		struct zcdn_device *zcdndev =
+			container_of(perms, struct zcdn_device, perms);
+
+		put_device(&zcdndev->device);
 	}
 
 	atomic_dec(&zcrypt_open_count);

base-commit: a07bc01bec2337151166442b15047b8861c4b23e
