Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401731;
	b=cj8X7Mu3wNbGdS8BbVZkn7yDDIU2neZyvM/4rrgi0TvLZJFX6+535phvyajtSauvbKku
	 rII72aZJXwVqPLN2HQSOmxjwhcOpMWOOdDU1JDtWNVDVIxAVrOq1yEclYNSTUSautlkRX
	 Vq/608/8X59J6AknmN9KYJ8khLxyX+L9l8/5/Sdk/r6ide7bURxZ56/BNdlIIlLScVp3V
	 GRqYH+GkbiwaAmYgvhw2lldmmRHotG4heJ0iZNEgxa/sDP8Aa/YyU5S+MXLzDMUmOaV3P
	 ZQD/zeLMdtj86rAc0cxt0EakFn5bCG0fzNczRujkVjamLVJGWbeyeuftuihrHVJXB4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lqL1H4yZmPsRf9pBdSsl9yQOzkDNpyh6lra4V9sGsLo=;
	b=F5EQtask1IPsjJqeMDHOhdOnujD8MyB1BuslQWi+9JItkeW9Tan5FJj3kXQsAgEedD63
	 4xmkXhtHbWTVLGbcjwR+QwkRDZTuurjQJ3zN07YXAwnGVvQTnZpSaRgXBArjl8SRWDgx6
	 cf2w68IxNsEfBtvfnYWmdhRuNh8Adv/H36t49sBe+64WJOuHOm1UuYzJKtqwN/2CPh/bO
	 7X9xXoOQ9mnCWTmFSPu4JuoGxYI3XnaYXsJwGR3vyS0nPPzAONNrshStGowCi11Iwb4Ot
	 I6odofv67l2+s1P46sU0VJcmVr2oJFjbxpxCfjdyzqaqBbcG6BiK5FzZ0mUMr9pQZGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQ5kBds4;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB86606A334
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB86606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQ5kBds4
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so1584241eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401729; x=1797006529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lqL1H4yZmPsRf9pBdSsl9yQOzkDNpyh6lra4V9sGsLo=;
        b=fQ5kBds4BwHKeyDooVe9VNHGwp50rP4icyVjvZ9l3PUJgeXlDWWeY2nDeaemauJD1f
         4ssaNWnt6yXj3hMjkOYjX/gMEfgRzfKF1b9CFr5CLvJb8D1+PJfgRWwITUtfATlcnFTC
         V0undVdCCsDCJntkCWKvP+cELeBREo7v1m8X8ZkB2wKkNe5hNAlCxMpr9ANj9E3lq3lQ
         ZSiB7QnThKzNem6HzbUFlMOMDvRJkTZRNAcDIehYudETboPWBsUlySRAPkCPGL0xBUCs
         xSeVjcIpGnZDzELxUlTWLo2qKcXL3dgQvnthYJfmd/HRlq/SJrwPGxEQ0+EmyxYd/aAt
         xdLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401729; x=1797006529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lqL1H4yZmPsRf9pBdSsl9yQOzkDNpyh6lra4V9sGsLo=;
        b=j34uvKkxH4BOh3cBXsybOOq6RMFUCz0FkD7dOtJprSu7Eggk2ShH/TxMVJK+E/oqkW
         8kqstfFB/F7TFGSgdh/g2R5WJXitYkFdaBKtczpxSOilWbr9W3DPuPcpYjtnlm5f2cMR
         sy8whVPgOW6aZwazBaOJnH5nNvljBloHmXRHu+SPVrrqoVZTYtrz8ZLR3/wsTXTV6bR9
         qDESp9iKVxBuPECDZPpqMLVs12OXpXYUCIMpPuOTWXXfuvBmvebO2w3FSMqzz/FAovb2
         p0dKum304iYMVJd1wr3qDktrSb5gHhXACc2J/5g9b3MT/16GaK08ZnCqDS7D6i0r2FWP
         8nSA==
X-Forwarded-Encrypted: i=1; AL+hErHY4Cov3ZexYq8nZqp5FyFxocpsgGbf0p182yzd2Sr84towTYIb3onhP3L/XwSud/CP7Kctu9GwgQd1hGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYT8m7ZPMEZyFmBg4+BhYLLulzStdWDi7/owgAb5ZfITFhT/M2
	kfc6aisW2P+s/JT1QTo9TogHNaQNZ6cMLa+xtQ5PNICVCxQ3py6GoqKO
X-Gm-Gg: AZFdTZeqKPOXV9kODv9g7N59Wdxi1Vz8rI+G3CryjG35yPUd+4qLsIllmbfNYc+mM2/
	BtFg93GwnbkZv2OUQno9wD71VtDiuqo1PMsCAMKYx+FozEyUE/eWpbIBnM0DWw6MnMpnkMh6m5v
	RbcZBLjnMyyubgLj1rrgRCXoUnhaZirx9Aw7TgxL8RZriSSSKEYbgz+hUkBfgiRlkyTV766E3TW
	frv9Ws3WcRfLE4CNDNf/xvDYNhtjscosI9w9S231I1ofqTTK/ZvNQWjYtbFBMnrAuqvsJvMvyJ9
	jqgvhJhLx+Gy8DZxjnSPlwdi4DtZWIy3+wsbmIiEIlY1n0d2222dnuKhrp+aaPj/ArfnM1PNxyP
	aEsUZjElS2bDkY2BSmLrqxZbkytgwIGqOYhVZOrJdckyFO1lGLu5tvRnWliSg301O6/ElpUjyH4
	nzwC/odlq51YL02+9zocWG+AuF4O5i9lv9eaHex06PJnKdr6+Sa9HcbXFfwHyiHJLfd2UbNt2J2
	c3S+zLh9LXHZj04+Z3JS+kx016mvI1jJif/MIzrgtpBmoDYtCfDlB+3fLG47xH200bDGmDLkXF8
	ylFi8nwAILHIaeBfnB8xSdEJEdY1iG3cpnf/n9W0ptt6TIfgVazX5QaJvzJzMDGj9yV68RyWKl3
	VVxH38TCvJGRdc/yiDipVSOEZ1tmO0xOPJRDgvGoWjCeciW8FMQTNXp6UTnlYtRqOzsWBCshW/s
	8NJir9wXNO9eRkHK3YFHxBX/P5EecVC4lBo7tgmE43oA==
X-Received: by 2002:a05:693c:821c:b0:387:2ecc:c5bc with SMTP id 5a478bee46e88-3875223f0d8mr2979745eec.41.1796401729138;
        Fri, 04 Dec 2026 08:28:49 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9815193eec.8.2026.12.04.08.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:28:48 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Yasin Lee <yasin.lee.x@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v3 6/6] iio: proximity: hx9023s: use plain division in get_samp_freq
Date: Fri,  4 Dec 2026 21:58:03 +0530
Message-ID: <20261204162808.923774-7-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162808.923774-1-kapoorarnav43@gmail.com>
References: <20261204162808.923774-1-kapoorarnav43@gmail.com>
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

hx9023s_get_samp_freq() computes the fractional part of the sampling
frequency with div_u64(), but nothing here needs 64 bits: KILO % odr
is at most 1000, so the dividend is at most 10^9 and fits in an
unsigned long on 32-bit as well. Use a plain division, and drop the
linux/math64.h include, which has no other user left after the
previous patches.

No functional change.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/hx9023s.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index e10463359522..5eb9f07f125a 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -18,7 +18,6 @@
 #include <linux/i2c.h>
 #include <linux/interrupt.h>
 #include <linux/irqreturn.h>
-#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/pm.h>
@@ -705,7 +704,7 @@ static int hx9023s_get_samp_freq(struct hx9023s_data *data, int *val, int *val2)
 
 	odr = hx9023s_samp_freq_table[index];
 	*val = KILO / odr;
-	*val2 = div_u64((KILO % odr) * MICRO, odr);
+	*val2 = (KILO % odr) * MICRO / odr;
 
 	return IIO_VAL_INT_PLUS_MICRO;
 }
-- 
2.53.0

