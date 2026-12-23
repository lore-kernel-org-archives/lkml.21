Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046664;
	b=P2noZoQD35s+koXddwlY+maEFZIljgSVPGhWgG9bDdswNNqrktZ1vGEyy20DH1ASpOHD
	 ER6xrQ3DwGga72KT+aYSSJw8r//TknQKKlk2QUbu0mgxb1Zy9r0mI1w69FoWHNhMZ6oz6
	 Z2Q5QG7rPsRWVJUXFy2UmYR1FF3FiI1NNc29VHUFhzNnzz4jzrkqS/cSIOViou5kYET7g
	 S9IxhRa8/XyJygZAiMlld37z+XaxVXO5kCpRiVt2UeSZha1kqXBMAvSymujbMGyJTJyPS
	 jbN3cab7ORnEE3+B5u74huOjxHaUNwuAChqgG6ivVv6XkEFr//JOUto08DS7ERkh5bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jLiIwVCxjoYt8DUa1pb3G9dODo7giIu3trhgKxiB5bc=;
	b=bOXVioPoiXkI4GJfLXm0V9GUASDer4feKCLGwPBq+mfBkm8m4nHYc1Z8XMR4MJi7oGnu
	 i83mANHSBR8IuBq6/tr0cgjM5YVMAYoFMuTRtvzP2bKv1qxDsItzyvT7ieelzegzs6Jsg
	 xMHKTpOFazsLC2PGhZdUZsuYx98SPVBG1wdbO2rzMtq2/Gh0sYCsAh+yXs2reziL6JncE
	 QykSxX3lMwY+qTxMlNMvnRr0zPB6f9GpALa252fPm/lbLTBMbfgsWw0YPwvIkmjJYV4dk
	 8JNVrAedphV1/0dZidYhTDKewoP9Dl/1nY+IV/MX63MZchymlKn57gg3wMDqXomsNlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=dlKczj20;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E8F606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E8F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=dlKczj20
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so1134494f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798046663; x=1798651463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLiIwVCxjoYt8DUa1pb3G9dODo7giIu3trhgKxiB5bc=;
        b=dlKczj205RQKd73aIM1cP5wlOJU34ygus56o3r3EJQUKQSce//S8OEKYfBoHcmL//l
         vquxP4iMCZkLwOcz+R7F+bWA5RUTfGAvc6s4xkEpJ1oJLWiOxeajoF9zJuqaL2CAXtEG
         Vhv6Z6fhCB8cE67h+c5mXIkrg83rK2nEOQKdk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046663; x=1798651463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jLiIwVCxjoYt8DUa1pb3G9dODo7giIu3trhgKxiB5bc=;
        b=xSzXkaqAsaZJdq2YAjYtodtb0h7+uG9lLdxMpGv3Ch+vrFK5oPfw/ymc84o4nJ10+l
         jhNzdW7MkjHkashA9xMeKW0Yil8+OwYM/FFQxUeAZ8FALkuOcYEW8VA8JnDgEyCsqh9o
         UyuNlEEdSRGSq3xog7qgH6X8t2JnmH8+2c/h9cg+YqUJSX6YnP4Tzghxg4DFL6op6gR7
         vro3GfhTFr8cJ1M6i/LNPQY53ijzTbkylKL0Ry2w+qT98whjg8EnmUyfNeTaHSlvKRTE
         TLLBAKMhUDRE5yMMyEIX72cGdW/aByHFDCj+AwaxYhX0DDFP8xfPYOE/KF+AdPG0/Xie
         er9w==
X-Forwarded-Encrypted: i=1; AL+hErEIoqh34AV8FCu99W5aypFaabcrYQ2VwOCkTUjhGaRxhR/m9Qj8fBmtr1T6EjWbk3MSTIvu2N+fbwEf658=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0fiafkNbfivamYx7cu4I+LonyMfUQWW5WURCMg4NgGj7potBN
	WNiA3N3o6IPD1srokj+BSPd/G2f0aGGdEDqAaJO1h8G9BzaGdDgjnuVrXxhXxXXProA=
X-Gm-Gg: AZFdTZd4yR/AxhK646heZgoYDBm5tmhKUrx7UiRPqY7a6dXs0BiMtwWdQyBoa12Eg/4
	7wouY8+lYEpX6H+BF4ZWng4zujyQQijqGkneOsTGwdKR8MUAEkXEHdmYulNgvcbv9Wf7jFVnuXo
	TPhhn+48iqilVzDDGKPLl8/8FysE5gduJZ4dQGbD+XzY8E7fPRsrBxhwZV5oUVx2m3Jz8W2rlaT
	GqQ+D94wwWWN24zPjEebcIxrjkYiVqR3dDITxs2N+X36SEtaP3rJ8FUAnfeLCNk6CTHwoRnYJ4C
	fL9EAC9zZC36mfGRXk2JlRPn26Uk0rJGj2z+msltITgMr/c9DoD+4RmFe0hsISTRzu36PNMd+0j
	xDS+0Oir/genayTUyQ3ciJDWOWUj8SqEiWT6XWq9LoV2TslapUslkqdVGHjidruGtUHF/AAUNMS
	Sib/bEKLn9erqUrr8Ks6K/sLXxRQLiyOULWu0tsoDd8teHuyjhETlavuP8f8L9Fxi4tY1vxmXLr
	J91nNluPS+xAX6ELeQqaLX8v9YxcRnxTvSgbZp+YQLlTls//dW3F1v8hMzUISkxqCyzn5cA1nxE
	W9VFlAUhbskv1RVwG9XJE/aOKZU9GzC4HScSUK6UETBzIoRFjcRY2hCY1InDW8dOiaEM1/xyeap
	gPnW32qlk6NT+ovz1wA2DhbfpBOzPOpwQbFh1D34dO8clRaZbNHzTu+9y80P3PAjQ7RyDu5rFaZ
	dC1ki0nOYDbeSttHGnOqparRPAL2L+BJ/MHL47U/BllHrhGQVjnao=
X-Received: by 2002:a05:6000:184b:b0:4ef:f9ac:8c1b with SMTP id ffacd0b85a97d-4f005ffb9a0mr12873712f8f.27.1798046662831;
        Wed, 23 Dec 2026 09:24:22 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm10476614f8f.55.2026.12.23.09.24.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:24:21 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Alexandre Hamamdjian <azkali.limited@gmail.com>,
	=?UTF-8?q?Kamil=20Go=C5=82da?= <kamil.golda@protonmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Simon Budig <simon.budig@kernelconcepts.de>,
	Yedaya Katsman <yedaya.ka@gmail.com>,
	linux-input@vger.kernel.org
Subject: [PATCH 2/3] Input: edt-ft5x06 - restore report_rate range checks
Date: Wed, 23 Dec 2026 18:23:59 +0100
Message-ID: <20261223172403.8502-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
References: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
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

On M06 the report rate register accepts values from 3 to 14, in units
of 10 Hz, as documented. Since the attribute limits were widened to
0-255 for the M12, any value in that range is written to the M06
register as well, and 0 is accepted on M12, where the range starts
from 1 Hz.

Reject out-of-range values on M06 again and raise the lower limit of
the attribute to 1.

Fixes: aed5d0ee77c0 ("Input: edt-ft5x06 - implement support for the EDT-M12 series")
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/input/touchscreen/edt-ft5x06.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/edt-ft5x06.c b/drivers/input/touchscreen/edt-ft5x06.c
index ec4aeccf8944..5bde2b4bbf0a 100644
--- a/drivers/input/touchscreen/edt-ft5x06.c
+++ b/drivers/input/touchscreen/edt-ft5x06.c
@@ -475,6 +475,10 @@ static ssize_t edt_ft5x06_setting_store(struct device *dev,
 		return -ENODEV;
 	}
 
+	if (tsdata->version == EDT_M06 && addr == WORK_REGISTER_REPORT_RATE &&
+	    (val < 3 || val > 14))
+		return -ERANGE;
+
 	if (addr != NO_REGISTER) {
 		error = regmap_write(tsdata->regmap, addr, val);
 		if (error) {
@@ -506,7 +510,7 @@ static EDT_ATTR(threshold, S_IWUSR | S_IRUGO, WORK_REGISTER_THRESHOLD,
 		M09_REGISTER_THRESHOLD, EV_REGISTER_THRESHOLD, 0, 255);
 /* m06: range 3 to 14, m12: range 1 to 255 */
 static EDT_ATTR(report_rate, S_IWUSR | S_IRUGO, WORK_REGISTER_REPORT_RATE,
-		M12_REGISTER_REPORT_RATE, NO_REGISTER, 0, 255);
+		M12_REGISTER_REPORT_RATE, NO_REGISTER, 1, 255);
 
 static ssize_t model_show(struct device *dev, struct device_attribute *attr,
 			  char *buf)
-- 
2.43.0

