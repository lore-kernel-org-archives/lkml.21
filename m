Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551164;
	b=uCmNF/nuu3VOTpew/BUdJDno8cZyyk8ukGjSus+qFvFbB6JD+2uNoksbTpRrAs4j4ClP
	 92qS6wAHuN4OUYF4d/Eg8cQ6f4jAFhADMJ9vD/KZFFqkLN0BOj9dyLqAwEExEYppBA7lc
	 AFxthTWthQ3x+Y1IE5gKvmVmSZ6iHPLGBgPuojMXlhzDQPpB4h3QgksXcIq6vDQFRBcOL
	 TNXBCv0MbS93hmyo7IE2SL8jzQu53FB+xAhPzLD6a5yfiPpXiyu1inms1ogs3AOfk3gtC
	 hqj5hhrbAUMkpJc8ZYjm9/Jw5khZX98KLNAtDrLkw9fMNCe6fYxzlGNSJ0k9FSldHig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fXYHOmI7mHkPbv3QgfJkdwBepOfw1UVkqfT/TnHaEiY=;
	b=mwrK+2BzG4GfWIR0YtbhOFDwR8RElA3iNQcS35IsaZc9i+V4SQrWVqCYHlTbRg2NU4Y1
	 ynv5dR6SDdn7oSzrv0xVK47dwaVkG7XIe72WmNPqMUxOrK7ZnCrDlsD0nP0a5VIsRVyY4
	 riwkM8MaQEOXstazJNHEbj1CvSQJf2clzUQdRLh1kSXI67t32AkiaEiweO/QUIP1Hg59/
	 QoErGT7XnbFipgxJTIL7FsGnd2HNsc2eSuTU3Qxxjr8aCWPCIA5HdSkqB2ZsJkFlA/m8l
	 sPhhrfCA1EsVu+z3hYHssFJoRjzApvwjsq4CkmTfZblYSE7J4xyschR6yOlYpfB7A8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFQNZt+w;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46AC60A2634
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 09:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C46AC60A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFQNZt+w
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8253bc5a613so1671573a34.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551163; x=1797155963; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fXYHOmI7mHkPbv3QgfJkdwBepOfw1UVkqfT/TnHaEiY=;
        b=MFQNZt+wet4gEDg0rkelUWOr+CvawmRYm50WBMJKAPR2AQzDVX7QSM6bkHm8I34Pi5
         Hpfe6BhrLgIzMIZEPUs6w9Bs0+IXmHhzNCJpS5BmzBQhEoMeopzNE+AdHkoJTvnoVUec
         /mTQLFbhq94ZdERfXryzH7TUdXhyaztjrNXSjkQc+AmfJ9Tg1G18SO8QzgLhWuWv1IvY
         oaSYHb+E3qMLic05RMt9BtCTYbBo6iaap5g9C8YtbUT/7KWRSoySbkIQ2e7O7faG1v8g
         kDAD9voNLd1dmM+ELdyNUiX1Jk8LkpGH4LIdVm63CmaynBV828ogiccm6MYCknPd4WoH
         jZuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551163; x=1797155963;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fXYHOmI7mHkPbv3QgfJkdwBepOfw1UVkqfT/TnHaEiY=;
        b=eHISFRGs4acIKvB6UBQSv2emtXMvBw+4ZVwnaoLmHxq9kGfX4ysB4iViYa75tZoc+j
         tG84/ASRApw8n750CgTQ/Xy0FVrhCJ9NggQbuvNYQDvN7EsKD4x1oYpaszXgtmpDO3nb
         1I9KW7Yj6xqrQgm/ZmAWK1+6wbAUuG7lD9rgKBxiTUOzvXN7qjsHVnn+CKTo11a73zul
         KgjyAOWOypOzI9mev1E1BNRo5jhRgdRKUnCb+cw46iB8zLcGqqiA166azFXIhSF3bME3
         ycZ71L2M6ZrMDIN6VRoB/WHwLBdk83R+grwKVKZweaiUkUwbnBGmz9JjW7uZuHWokvpY
         dS1g==
X-Forwarded-Encrypted: i=1; AL+hErHYpD8vZWoTdBmMiN9Ou/5gfzLF5rPXmb+cLJRFV7gU2ihIV/N2dkpDXvKhot+ESayVeCEt3TbHjx2m8k8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TxXpdPtbOCy/YUyjw0WM0Y4BfgBV6V7VphXrpnY86gt2XAYdJ
	ckyBBiprpBY3LauPnFfW6u3HzEk2Sep8A36uMNAuKXJSbs4rlvLm1uU3
X-Gm-Gg: AZFdTZf46dkt1NXrOwYfjf++M2Hq5+tcTUGcN7ul7gCnYTuEA2OpyTxt3rxUCJRNQD1
	N+I0Mc6pf9bubcVGK/8MajK+2FrrkjPvS4eHrV3uG5dE3lEPqWDXzLKCydKZQ9hc1VZ/cLXT5/f
	96S8Wd2P9l8KqFwWtQkftIQ4yU3R3wtKaUJmcbC0PBZyjJXnCjtgw9ZmNHcFEdF/RyvZVYk/C1Y
	NsFjtGje7N+ehCi8zPNizJ2bZwRPotKAFEXpKKXwjyUXnPb2V9HRU6VV4OXB9sFRT+YeXY7L4DW
	kf9IJdwQqw0cz9BFio9iFKUN0UkzZPM/CeiwuaIg8ery3vVSN7192RHvgt1Gdxhkn3P6fnviZPu
	+gY2YcEbzWFUbb3QnFbR8qo0/R2+nWbSUcTQg67HODB/ZqGSy/7Hybmvmn047zBRVb2Y+TSF1xz
	F/OFMfZAnVJmyroRji/wpP6GYWr+IIIGf5pN7/KNnWEMZLtLPK2S1dDWZ7kUn6rPfK4MphZH4oo
	aIUfAjX+RvT+9zK9xoHYQCjvUWptd6sJMNyefX1+WNWU405IGOeAd/gMlKgm4MuCVCXsgZkTjI0
	QkKufBoJTva9Fqbgoz7IFsnL0TFL6iyZmZqTNk64tlBNePs6nfJUETNVCUIPsUfxxjfBWaHdGw9
	bEWwV0aXfYObXuC5G03YwvdSP4NmzcNTxn5f4odKeZgis3YVWoPlyR9PSOSeeAYNAcKc3m/jUQ6
	KIkZZmHMb5sql2KgKJpDVHofy1HsnAnxMBYP3AX0OAGVCNBo5JHzpCLVhM3F7SNlRgM8mLSvq3O
	sUp
X-Received: by 2002:a05:6830:349a:b0:863:afce:26b6 with SMTP id 46e09a7af769-863f891432bmr7025501a34.2.1796551162784;
        Sun, 06 Dec 2026 01:59:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:54 -0700
Subject: [PATCH v4 9/9] mtdchar: retain ECC errors across MEMREAD chunks
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-9-5b23c7487d38@gmail.com>
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A clean read at the end of a MEMREAD request can hide an earlier
uncorrectable error. The ioctl reconstructs the final status from
per-request counters, which need not describe every ECC error returned
by the backing device.

Remember the worst ECC status across backend calls, including errors
reported only through their return value. Keep the actual counters and
let a later I/O or user-copy failure take precedence.

Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 5ff2702d3ac1..c453b199e2c6 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -792,7 +792,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	uint8_t *datbuf = NULL, *oobbuf = NULL;
 	size_t datbuf_len, oobbuf_len;
 	size_t orig_len, orig_ooblen;
-	int ret = 0;
+	int ret = 0, ecc_ret = 0;
 	u64 from;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
@@ -864,6 +864,11 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 
 		ret = mtd_read_oob(mtd, from, &ops);
 
+		if (mtd_is_eccerr(ret) || stats.uncorrectable_errors)
+			ecc_ret = -EBADMSG;
+		else if (!ecc_ret && (mtd_is_bitflip(ret) || stats.corrected_bitflips))
+			ecc_ret = -EUCLEAN;
+
 		req.ecc_stats.uncorrectable_errors +=
 			stats.uncorrectable_errors;
 		req.ecc_stats.corrected_bitflips += stats.corrected_bitflips;
@@ -908,12 +913,8 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	 * adjust the final return code to ensure it accounts for all detected
 	 * ECC errors.
 	 */
-	if (!ret || mtd_is_bitflip(ret)) {
-		if (req.ecc_stats.uncorrectable_errors > 0)
-			ret = -EBADMSG;
-		else if (req.ecc_stats.corrected_bitflips > 0)
-			ret = -EUCLEAN;
-	}
+	if (!ret || mtd_is_bitflip(ret))
+		ret = ecc_ret;
 
 out:
 	req.len = orig_len - req.len;

-- 
2.53.0

