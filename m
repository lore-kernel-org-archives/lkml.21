Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524022;
	b=j0I5Ky4lrzlPZlo8rMQ/QzMwXQalKeORtMqL/K11eRszGJSFPI7mrp3m8+0oyHSOX+1P
	 cHxUa9Amv+7skEIGPfDvvbX1ZWgzFoA4Y8CKMPGPe4jkizq6gP1TWDDL7KoIJEXgRb/hq
	 eKjwFWjvSnALISfgTfLeTERX9BzY6tnjyWHyD4o5PH5FscpVQJKsltUF08q6mzLnJp+zA
	 wt42o7RmCdwNsen0Tt+LQ/h3AFN2fU/TJNGUDb2WbgzFWtxTt1C5yP0amxSjGIvZ3hzvo
	 c6t8JDbO/21uo3vqGwjFD+9q3gs408gqC+bTghsI74jGIALBHpmaSCjV/BSUgH/4dwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RPooRXC2w9gaOO5FlVLgfktPUQvtdJ+zCD3Oe6DRVRU=;
	b=VnUFOu0eARMIRHz1jzdF1iQra1ESzbsjvyepYaM59Fwbrewgty18FeuNX9J3XnxGdd0e
	 GTi1x4A+2ouQAm6soe3Fr+Y+ovFa5VRCaXvPmxuiosrnmoNksnSGoMp8VNe53EPvb1MMQ
	 N3c8u1SERbbQkA/XhWdXxtS+hZxJonZ1pFPxEJavnXy8+42P/TPtAE9EO3Kv7lxE2+Www
	 UTvIluDkSTHAcI1m2jXoyMppTpYxoLNx4/ZmzeL9YyunRds+7E8wen8o0opMFhwCGvunD
	 0uKXwd0Cgtc8mHaaOdIZWPDHTZuMk/C+dJn/TJS71Fs4ScJW/+SvjBZ3ykzB4p54+Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MURxe+td;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D9B606A685
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D9B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MURxe+td
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-73d0b393271so3360531eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524021; x=1799128821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RPooRXC2w9gaOO5FlVLgfktPUQvtdJ+zCD3Oe6DRVRU=;
        b=MURxe+tdcEcPynY2BFzLQZx+/3i4dvt/C4zhu2KTch3OXpRa4f9BxNO77cpgDQ+sgL
         Z2EPZD5IwhgL66rcz6jvH8yQ6N8wI8N+1YdUgNvfFaNB7zJJJVWEaQOzPAezMoGlQ379
         emH360EAEP+6CLDzs1KblAK90quzvM9UXBkWMlv7h4PeYTE+RsdxfTxMbeu3zD909Bt1
         vgH3jFUfcw5XdoSlk9fTEx++GSaTSNhSLto2Yn9Os94DqwWJEvyfw+cmZ/hb708Ibmkg
         d66pmFjq+nMpSf90QdrOfmFtIaLYCScehPZx4G0VUvwgJ1jwo1Ovd5QoHbzahjrdphqj
         sRBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524021; x=1799128821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RPooRXC2w9gaOO5FlVLgfktPUQvtdJ+zCD3Oe6DRVRU=;
        b=cg6BJ9j4XZuPuAv5Wv0WybHuydTQgJ9YXMR3L9Il+pazkdN92P4S+cHsiJirJ0dIGT
         SdEmIgumslSp7RQTlink/xNXuOnxKLBTihaQd5K744y2LXWS6X6Pu5PgmrQmrh1/+3sG
         IzLQfpfAkOnHXhDcRWngq3zoa+0CWN+AzH6IZqtuVIpDDVjmabIptCls1SoRLGJubM4h
         EAEIiDkxIK0NCE6i+kT1uXem/1tI3+S5cXblplRkvoY0bTcYoOzmLLhF5PbTyFBO3SCi
         S0NYvwlclJUMklNMgRGuPtgXJnie7Rw2t6Q/C+yohtzsUIdQ3400/qxyvkeEi6uKmUd6
         7Uzw==
X-Forwarded-Encrypted: i=1; AL+hErHYmsT9jLAotaguN91/9T8Np2b7N610tKCF/+oszRTcmfSeMG9fwBGoresV2QOYhqdtcmFSwuGXYhBz8u4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbBUE1C+am7iQ1CPqmLauHY0Ci2pgvDDMEUzBuKrzEi3uNpTAR
	/iuutmPbdaIyvTvJ3+7pYh0nsO3DMGw6ySLyDE08AqVmxrNMzSEgu3xT
X-Gm-Gg: AZFdTZdGzRPX0TLm4/Njwh6Xt3QZTGFtTSSO0Oso7zLgr3LE07oi+qA0CMc+jmiVuow
	UabUH6kOwMqzqZizbb2t8o9yfX2n+hfjIR8o/HIznqdRhz9TJQTdBdvrTt/+oLNgKe88JEWj009
	12/d4k3a8oYD0asOW5sMv1xj9ttAEFBRPu8o+5qPPUi1kmkhlbFd+KyLuTC/eJ2t/J2W/wpCCIM
	UqKBkAeRHUQeyOtL9h1I1XGluqqlPo+l6IEG2Jxzct6/NqK2iH1F7Dt8MndL0yDS9QXa3Kw6OFB
	0RrllQuS+XJXlIeXTbkjPRg/bhDzSm2x9F007+JrV4JKvRNY8Ys17g3iVRWtaaY54cqcwX3vCmA
	j+DHodsdr8orZI7fSoKZKNTnHDg3v6b0/+6tF+6fw7MYtbXQZoigRyax5bYRvdhscWDCW7KbrM5
	WiHew14rHu0b1meLtetzoIeKsPfgwMdLVqpvpPUZRsoXwGUiOZZWWZswxfA7MAS1qiKElvyVBGI
	XuJqX0lPBlq1cOUu8djax/n/aumPHHhwhx8UVUphWbmhSVZMwAYBcmXSPCtnnUNsAz1comWKFtg
	GhmYkVUPY5awqY8fsQ/gqPEt31csNJoP2RRTLacSe4En7eFoQpxiEaPOOpezHbdZJ8pq+g1PAd3
	NMR5mPVrkeDhjFWTyR3pmvd5GTjS6kM+P4tsCNRy/oUL9es/ZbrB+vO+0UwPXw4FOgTYrsSdVBG
	F2JTQ3qb9wWFVc
X-Received: by 2002:a05:6820:a289:20b0:71a:f794:49ab with SMTP id 006d021491bc7-73ac7115187mr12537399eaf.61.1798524021623;
        Mon, 28 Dec 2026 22:00:21 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:21 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/4] mfd: tc3589x: Free the interrupt on probe failure and remove
Date: Tue, 29 Dec 2026 05:56:21 +0000
Message-ID: <20261229060013.3907266-7-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229060013.3907266-6-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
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

The conversion to devm_*() dropped the free_irq() calls but kept the
unmanaged request_threaded_irq(). When adding the child devices fails,
and on every unbind, the handler therefore stays installed while its
struct tc3589x is freed.

Request the interrupt with devm_request_threaded_irq(). It prints an
error itself, so drop the message.

Fixes: 1383e00f79a7 ("mfd: tc3589x: Use devm_*() functions")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested: after an unbind, /proc/interrupts still lists the interrupt
before, and no longer does with the patch.

 drivers/mfd/tc3589x.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/mfd/tc3589x.c b/drivers/mfd/tc3589x.c
index ca506c157bde..ae9e72f4f455 100644
--- a/drivers/mfd/tc3589x.c
+++ b/drivers/mfd/tc3589x.c
@@ -409,13 +409,12 @@ static int tc3589x_probe(struct i2c_client *i2c)
 	if (ret)
 		return ret;
 
-	ret = request_threaded_irq(tc3589x->i2c->irq, NULL, tc3589x_irq,
-				   IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
-				   "tc3589x", tc3589x);
-	if (ret) {
-		dev_err(tc3589x->dev, "failed to request IRQ: %d\n", ret);
+	ret = devm_request_threaded_irq(&i2c->dev, tc3589x->i2c->irq, NULL,
+					tc3589x_irq,
+					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
+					"tc3589x", tc3589x);
+	if (ret)
 		return ret;
-	}
 
 	ret = tc3589x_device_init(tc3589x);
 	if (ret) {
-- 
2.56.1

