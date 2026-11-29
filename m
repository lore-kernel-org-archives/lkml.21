Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916482;
	b=sLl33nZYVLUAw+fwIcdwFh8S2/q/YpJhBwClke2HG6Fh8wqmOxvZpZb5xcfAQIWBfpHr
	 KMp2tIO5oqTywalm6F01CE0USjjX3VJiQ9awa44X/F0rzx8l3BYO32K+mz9eVIGdhBlxU
	 E5qFBGTUKVrLOoTB31bQOkfPZhgI5y1qK1qu7QNMNY4WcZ2bMSDE53YCMomzlzw8xPe5h
	 SiyTM+dhcuaS4W7prZ7ZaKcTughenMKmG9OinY76gnyRgPvlSCOsYNQzJS3zb4zeVik5m
	 SaHTJe77Ke38H4Uxyi6Fx/e3tppHT0IOkRKcWNXthcbWBuXu3SyN4+un/vvKgrkpKPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OFoavDw1AHC8yEUrsaOp9SqI5ho+bC7qjr8aMEhXnNg=;
	b=LsKdM3J32Ktc6WgXwr1ZT5kX8y22pOuXJew8WtN7axDfgOEgnw5T0K/tPI9aFmiQBebv
	 fpritUnmXZcnnRKNH7REVbxlb98QkqQmyz5Igbko0Ehqtojbz4TGeHEIFwTr/CB7PMV4/
	 0Qanor8IlTOcVMTV3j+ip1cZLkriZwYcynvkbsj7uy580budf1ZkvygSaD7zmppgdzVWP
	 7LmFsIVLsSgWxdI+ziT4TYEAradbhKBUQctsjoLBokIlI4J08pecuUviqzSYlurZd5aUb
	 FyS8sNK14b+/tSbAeUl73O3+giTRZLScf7iFg7lalAzVaiArmoco3B2/mLk2cXx2NlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXuwQGS4;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C7B606A681
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C7B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXuwQGS4
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9496317b730so1075763885a.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916480; x=1796521280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OFoavDw1AHC8yEUrsaOp9SqI5ho+bC7qjr8aMEhXnNg=;
        b=oXuwQGS4IZHqw0IGP8zWnlp6uGXW7VE1324Cdy1L6QQxfSFqeA7qz6sNnO+Jt6ebKo
         i1nTacy2w+zWGsRV39NRglwTZPHiX+cjT2seIfL9i7wSBlmAkxhGeKJ3oVoF/Nh2KsJV
         Uo5DG54xLa6R4bpR2wUH7z0umyN0y0NSMxKaQdc0mJ2gL3a6QrqO/v4KYOltm6b/KgxB
         3hd0G07ngdXvUrpjQxcUVn9uw2nKUXvrolWxo9cTt+U3L34reed31TCr7s2BffB82eGh
         4UqOQalOe6bmAE7OHjqpTimXMrXgDos0HoXGbL1ex/U2mowHV2ydwp2NAek+DCWvy77T
         Ei5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916480; x=1796521280;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OFoavDw1AHC8yEUrsaOp9SqI5ho+bC7qjr8aMEhXnNg=;
        b=PyM4Dzmu1ZOuvx9hxqa0zGj7655loHzPRrT1OrEqL/+Oon0yIzHNANa9/eNFrOLS2b
         iAQRKyN8CpiDsk8tDmXT5LLvzJ4Jw5FYSSJUhdBwP0F+eogDuT/FqOcnwvll7CHBVaGs
         ue0nEiV02bfqGelwyzjxG4tU8nGiB8YdsUoqSB+UP1iwp+EOP2fTlnC6kpZ5f2JUo5Be
         2qXNrsFGG0wemIuc+r57rRvsjAu3DW7UNpqxWMBAB9f233EuZqMxa/iljHHANtBRGW/2
         yBPnyntZYR2xYuENQiQtR3w2JT9JOdm2CxasjWUT0/llG1ssCQ2JmxW1g3MduFjn0p69
         tCNA==
X-Forwarded-Encrypted: i=1; AL+hErFqV1wMky5Sk4zlf5p8W0dN2iX2nBYxUVMN0eFXQya/4nbpImg+Ue8oqsT6g0qNXA0G4SEmCKAINFGnT50=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SuYX6At5VVmMQ4q1y6Ygrpv7OJccDQZZHJh67k2vGAN+A67lH
	CEIYU/BionVgIDH4ZQ1w0P6WrKLfCZIOKOv94LGo/T5WCEutuSyF2VIarBCPqB4nSo+pDg==
X-Gm-Gg: AZFdTZd8tZRTHI/hQapbUcTTH0KNZcYczPTwjvAqKgkc6wALw8PNMqUF3KmzkjN2zEQ
	Toyxww/evs7CiegY4hsCrHRWd+xq+Vwr0WqvmbK31Y2+lPMKsOr9aosFI4CoCY9mg4FNVtApxyB
	eA5aOdvG9fqCx/qxAHQLGhTSBfuNAg6nudnma+54802cAjOKovay5vv7iQE5Yyj5voTQeVJ7Ur3
	bmJ36+EkWtm/EYlc266DAikJItpSx4h3ECAoPihZlUoW1Pmw5DB2sFrVuqAn0AtE2oORrsF7oJc
	4zHHhiMUsSXptvxg73o0oWBxlogNKBS+I//QvmhHuOoNei0TTNmVtCiTEEdO7HWDQhXsQeFPwqz
	UUQiTwAZ2dHS7Y307D76JEau3MhVLNH/5ru2NmDsJIjSVFmH6+7eQqCXIqEWHnR4Ex2VfhSSdN9
	kV84ALpOlX57Grz4mRvvVbQ6wl7dI28Nm4cby84f4x9rysUvBVYb0UcCrqm1eOGwrC8g4Er37rg
	vna7XChVOM4dNJgFKKlnHHSjXoXGptCwqMdEdW2QO0nB4K0J8C8s2mEMSK8t7HRpGfCX2Xc2Vfs
	Kfqfcbn16W1sLIjkyGgZ9m06I3EHHfA5sU+IyONM4QSciuVoOvHsBZNyn14mTy5XI19JrmMDhez
	0n2wV
X-Received: by 2002:a05:620a:199b:b0:93e:bcbf:4ad with SMTP id af79cd13be357-949ba9cafe0mr5421254085a.33.1795916480693;
        Sat, 28 Nov 2026 17:41:20 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38319asm2196242785a.16.2026.11.28.17.41.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:20 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] platform/x86: isst: drop members from isst_perf_level_info's kernel-doc
Date: Sun, 29 Nov 2026 04:41:18 +0300
Message-ID: <20261129014118.57344-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The kernel-doc lists @logical_cpu and @clos, but the structure has
neither: it only carries the per-level fields.  The two lines do not
belong to it.

Fixes: ea009e4769fa ("platform/x86: ISST: Add SST-PP support via TPMI")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/isst_if.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/uapi/linux/isst_if.h b/include/uapi/linux/isst_if.h
index 40aa545101a3..7092771bdf4c 100644
--- a/include/uapi/linux/isst_if.h
+++ b/include/uapi/linux/isst_if.h
@@ -260,8 +260,6 @@ struct isst_tpmi_instance_count {
  * struct isst_perf_level_info - Structure to get information on SST-PP levels
  * @socket_id:	Socket/package id
  * @power_domain_id:	Power Domain id
- * @logical_cpu: CPU number
- * @clos:	Clos ID to assign to the logical CPU
  * @max_level: Maximum performance level supported by the platform
  * @feature_rev: The feature revision for SST-PP supported by the platform
  * @level_mask: Mask of supported performance levels
-- 
2.43.0

