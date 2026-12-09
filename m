Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839646;
	b=oNwoOUPewMSJf0RPzHzPtSdtgNvcjSqSSL6X69z7tqjbp2mY2oWlKPYystciJ2He+0l7
	 G5/Yekg8nvL5hLP/IEQc92uG19ooGvq/1jsTAeIauqG2YBj/DHC2qbvjPYuYk2YPYBcDl
	 PCXtaJiN9Otzv/fim32PVqLHl3iogGBnyT131PiJtyHCrYpKvcZTSt1m+hEYcIkK8ItLZ
	 ADhp7/+vQHE8Dd+zLZUz+dx/OfX83UXitj2JHh8KwtDxxeiUIFUzoGteQp14+z+0hgKXP
	 ByoNbCyU4+Up4W3wTZ68TT1FfZ1k/WToDOqQ1dJiY2ALOwSjIv250C2OdQF62lz6bVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hEWue2H9an5GAxZ0Vt4yFf6Gfx81Du7iQ5IBvCvK9UA=;
	b=3ek8E0K7CMltLup4RR9gtfVK8akUsaGkrfcNouguk5+lYlPIbh/mSh8WDHoKrF02cq3v
	 ijHcMB+NW1aK3+8nuMlAUrAQe2ZFxFX0msVPlMN2DoYU8ma1hH6mpwJutlbTfJ5hFZjXE
	 M3f0FeB7oGA+OGDgecF8ykXaCniktaqFp6XMu1e0xi5EACSHj78ON/Tfw++qq8nawe9+B
	 MY2k6o6iHGgig6zd876/vPBjXUDHl/a7Mw7aOSdh9+2ai1A4hqgafbTEGZ/a7PQwc6bPs
	 eYUZneGMW+dl4jPtq8oK9A9jFpnqGHImLq9kquqsYawlg5mW5wrExcmG1h+Z4o6naEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwGlMncv;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC70606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC70606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwGlMncv
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so1259128a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839644; x=1797444444; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hEWue2H9an5GAxZ0Vt4yFf6Gfx81Du7iQ5IBvCvK9UA=;
        b=nwGlMncvNGmlsnLi5ViJheBcFhgJBNpIlxHNRH9R9prIyMXTNCwAqxX6YovT7hNhKX
         qiqaYnmWg3sDwfIYsUs7EoQPxCh0eQvQ1pDhDQVEWFdzrewItOQtCuTfZBdQQp+QO3st
         YV4kvwqFz+Ds7VYHXd94QJLWXzQX4LtctnlcDUqCUdpo81aLywHnWGrrqJEgyGV9ayOA
         oVIKbkK6mcY4RHcmSxiRRCoWs068TZKf+JKUB+Qb7IY0oWf5CDsNT5UuPOikWIYrhiJD
         qtd64SAH4vz/E+onYi0nYddrT+ENzqVo52yzpaY7vLu//ORzlnMa73Z72vj7PN7Yj1On
         EAxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839644; x=1797444444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hEWue2H9an5GAxZ0Vt4yFf6Gfx81Du7iQ5IBvCvK9UA=;
        b=TyqGh2WzVOvRaCiktgRiBQJNEDqU8lvdss5ylS52bEW2b99fTP9qeiqqmPHqDaX637
         sVpB9cPqVpw0ev+7oUPXhiV7BdEJILrp2GC1YVd9M7bIFd8M1nv2I5F39aOdbETF/EEx
         WKjcJ/JuKuS7rso7x/CkQ+4jzAiLXRM/BTRBW8cfkmFOVM18sWoJWVpGosX4AIqpVcBA
         a4g6vCToZCeSfHNW8vR7jPub5pH8xDQ/FBXSeaTTKDI9ot5gkIz6q3lcbXOTkfN2Yc9A
         FZyjAhdl6Hgu52JTt+QNdmVwblI+iO+MpZTa66A+viDQOPOartKhJMnN++yedlS0LXRj
         tBaQ==
X-Gm-Message-State: AB4q+uETlV4myHCrIcFqKUFvvZ+OcOUwnJk79xAVIVPFxgdtOw/oTmZA
	ELoeMbWRgGjXHZlgOusaZYGtV9RVzV+jDJ61k73xTtjVAuZVsCRKJDBWW39EZA==
X-Gm-Gg: AZFdTZfZfVq6BbemgQlPgx7DXFApFvSNyy+xSi7HDc09uc4Dp0onlhM9P1IlJl0ujQZ
	7d9B1FP5c/HAOxV4HbjrbsT7ljqBGeSNJXOmWhEDtozzBmvTUenOrazKk5YP+A5vw7c1wMVegNk
	Qt+RE8zCwHZITJtLhaFLcDsJjc3ug1IQKQUb6IuGW461czyL/fHMVwOq8EAUOgrTZxk7hITqDlT
	1P5KArREVrYTe9PEscXAfkFvZp1vayjJN7yewm7sCOoHfagPUUz0hdLGlBkkjn7jYNSS3zTBpGW
	EThr1UpzOE4GOjizg2AzsF+prbY8TF4AKM/+3pSvNypgfKAUZeNZv+qDDXPVnbCbE0i7o4GokvA
	p7BgZsajrTktYxtYHvmKdk9FieZrNj6inFDSd3mT1vLUa8RZaTl+Kal2VFukRpFDb75BNY2+13c
	/KXYv2kxlOmTNyLFcs4N16sysXriS9SxaUg/7Ea2LNKrws0za1t7RQiHW9A/oHDfAUwy5RtFCjy
	wxxdrmVk4nZTpPmghZTkHAVMK+2lJCLP14QrUswS51dEs5eqMm5rQcXQGnVoMS8X+pVkfSRXfKa
	wFZqc4F4jbQSjaewNwcRuKrIZ2oovIxQT//zn8TDkNc1Cy9YLgQFw7V8qY7Twi3fAgUH9K/uJTd
	ElBZgrPtYmA==
X-Received: by 2002:a05:6402:2807:b0:6bc:6dae:9b6d with SMTP id 4fb4d7f45d1cf-6be65fd41a5mr1754723a12.30.1796839643925;
        Wed, 09 Dec 2026 10:07:23 -0800 (PST)
Received: from xeon ([188.163.112.66])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm885245a12.24.2026.12.09.10.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:07:22 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v2 6/6] mfd: max8907: Add ADC cell
Date: Wed,  9 Dec 2026 20:06:45 +0200
Message-ID: <20261209180645.22996-7-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209180645.22996-1-clamor95@gmail.com>
References: <20261209180645.22996-1-clamor95@gmail.com>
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

Add the ADC cell name to the list of MAX8907 cells.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/max8907.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
index 5ad59fe705200..0995bba334871 100644
--- a/drivers/mfd/max8907.c
+++ b/drivers/mfd/max8907.c
@@ -20,6 +20,7 @@
 #include <linux/slab.h>
 
 static const struct mfd_cell max8907_cells[] = {
+	{ .name = "max8907-adc", },
 	{ .name = "max8907-leds", },
 	{ .name = "max8907-regulator", },
 	{ .name = "max8907-rtc", },
-- 
2.53.0

