Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043476;
	b=G5gAacuRZe9OQIN6ILfie1wBxeo76BIf195wtjH/N59JU2WnL3Rmkvl9FmLo2JFJD1fg
	 zOPVSHMswlgyLY67F7OK+WEpJbjWUsvJXpT044Rd0vOtqSF83iavnP+OhWxrhXjskOyIR
	 Ck0fmOpwxuzAKBC4aT3QPAMKbo0JtioHZWtToLgJCmmXNvJMXueGprNP09YQNKapaVKyH
	 bJsWnaWbBsDS8nVZrt1gB9FN0IColWm4Faf1Crne3ey6rejE14sEw6m8+mhU6YTu2Lqwf
	 pDPvA5JF6M5tmY8vFmpADaCsZYo9SslVNCk1yXFdZ9C15i5kE328z6GCH3aetHa5aHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jtXXluT8szB3YsgjWmoA8zSbEKdhfuGbSvcPx1lKcSk=;
	b=zHDgY+KkOxn0Lk9ZWvu2abyPAN+FHUSUTQm/GQeSk6MRie88kdOHvjvoBsNAS5kHhF44
	 MT3p/rzeC8/OpGNpcsttXFDKvtFzKwoXnWY/9LdaFoNk8OMejGax4z629tyGmgznybhqJ
	 wkwVc5P4ADea4pLpCq7o6ViiY/gJ2SntuX1pkC7GjOgyd6AVvF6oLn/F9g28YFZ+LwbsA
	 uawQyJ5Gd7+XHeG6D7mnL1GoJHjdd4mCF9yYivtaRbcGS3ICokdM0OTSedakTN+BbZa/+
	 YfUV85sUrpIrcaJgtohiya1HxyQ1e2nBJWhVsIKNPrNrFMI0rP2DyjTq3fSLQ8WQcow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XA1YukJ;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D69606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05D69606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XA1YukJ
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86611ce2fabso1259731a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043475; x=1798648275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jtXXluT8szB3YsgjWmoA8zSbEKdhfuGbSvcPx1lKcSk=;
        b=0XA1YukJ6TgnM0WV0cMAZqR+AnG/qBync/6LJV1+Nd+TvZO11UWOre7yFnamM9E+QF
         kqb1n9/iZqB5bmC8mZtAE7ORKbIUcpO1JCgl6xtAQMGi4qJvk6yg0a4vDinBDQ8ajbc3
         +tboBB6DO5OBK4eoMCihJgZMCN5qDFKCp9FJ+Zs83T4vGkRL1kPJdmCDnDG/sm2QTPqs
         ahGnyHhLAjcjCroesnmYVo+umYn3OXS85DYM2Quip9dahPCyFDpiD4g6fSlkoX0D7H5s
         3f5SR8HrxZfClBQmpD+Z5tP044XujgVHAoRv0UHUigKROOHupFMbfoZmS4AcciPotnrY
         lknA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043475; x=1798648275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jtXXluT8szB3YsgjWmoA8zSbEKdhfuGbSvcPx1lKcSk=;
        b=c++G6rGBbDpQSSuNHpVepT8sUv7V9Kp7KhJrcAlZ86ErpZTt9spu16H7GAVsshRI49
         knvOJFF+31BN+YTqPV0nHpSWKQcg85myx7bTJ9RWcYPIQ3gs6OOT3oP5xmMEsQK+xwS1
         XBwCrSW5hEh2c9itvjyIXSNJ3Sc0XbAJnZDX69fMjVCBZHD+YivfpmEs/FcKJxN8A0S6
         YECsxpx77zX5y3D5VaFQ4KeSAxump9DSPZAfPEYwQ5hX/z5Baxeijcl9FM06MRgOtYOY
         lyIMdhBqVHTZExL+QAfdjc80vy0VlRXvewb+udUniB0DeHyrZ7qrOiLE9uXEIK+Zd+Ef
         f17g==
X-Forwarded-Encrypted: i=1; AL+hErHjd7jlcvg6mJEruzxI+LMBK05gke8eWux7XyTdeH6s9t8N5hRqUjpyAwv7Yy/sdXktYfL3glkXhTvYB6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvU3b3zU56LEhpRH9Ki44vDFJ9bfTrHxdIrigJIwSr5HqxIzrb
	/bmtw3meVssxQd5SQlmtIV6fxJpOHvgCfIOXJamyDFEQf/jOpbXDra+6Sv0SlNLd
X-Gm-Gg: AZFdTZevoG0XD2gwW0NmfjrkD1NicGj0zlRTlNV9gbO9cWeUaqT4krNd3gFodOLazcU
	9+OKvXxuELk4anzxXQVo2FgO1+AF8+VarNQakNFLaT2/hNO8O/6q+lViWq1wFboLL+h9yMIkjIb
	qzWv0PV/vLxsiUG2oRBB1Zi+gipjaz9DqUKSCPu9IFyqdSJ5J5n6nkU1eVplUr3HruL/ObcjiW2
	XHqOkM7+oHa711TmjofC34lLyo4drkRoE0gcws9XjxTTjNWP+sEnwaiKqoNw5ednWerIgOQd/yz
	JdExJqOf076uRt9Twj8X/H+ooLZ/sovvpBOr0VHb6xC7Q0/rUCc0DQ45M+vQB/TX3Xbd9Pd5jay
	dmm5A24gVriusP29xaejjvv4XhdfURWDaANhgTq3AcHPkflmpN/+3B0OpPxsoqTtyvbsyrcodx0
	8aaeQ2qjQBDFo/Lt33Huu4q1sOuKLr+m21TYArMW5mKZJ+osdDSOUpKdMtcTcE9vZtOtUPEgz8p
	5wR8QpF9P2hEF2Z9M1KJMJ5gYDGkUJldunExTZNMe5HJAeEj3c9ne9ujxK5YOSVQk1mqJHB99VN
	CFYh0dNhPrkuBjVnpyr/omNaSu3gvF0hKwWdWcMFZ9TD+kDFt2GwzjIddOwzVCAnpzbJkTPPo9T
	3NrdAJOI2W8dZ66ZQQyekrNM7WDm5mjfAcrhSCCQo2ouaIrC+8nr5CN2VuPsm
X-Received: by 2002:a05:6830:44a5:b0:863:ad49:1f74 with SMTP id 46e09a7af769-8668402612cmr5008874a34.9.1798043475045;
        Wed, 23 Dec 2026 08:31:15 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm15051042a34.17.2026.12.23.08.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:31:14 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Sven Peter <sven@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Abdel Alkuor <abdelalkuor@geotab.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: tipd: Clear interrupts first for TPS25750
Date: Wed, 23 Dec 2026 16:31:11 +0000
Message-ID: <20261223163111.3461329-1-bailuyao1997@gmail.com>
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

tps25750_interrupt() reads INT_EVENT1, reads the status registers,
handles the plug event and only then writes the events back to
INT_CLEAR1. An event that occurs again between the read and the clear is
cleared without being handled: if the plug is removed right after the
handler has registered it, no plug event is left pending and the partner
stays registered with nothing plugged in.

Commit be5ae730ffa6 ("usb: typec: tipd: Clear interrupts first") fixed
this in cd321x_interrupt() and tps6598x_interrupt() but missed
tps25750_interrupt(). Clear the interrupts right after reading them
here too.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Reproduced in QEMU with a test module that emulates the TPS25750
registers on a software I2C adapter and removes the plug right after the
handler has read the STATUS register: the partner stayed registered in 5
of 5 rounds without this patch and was unregistered in 5 of 5 with it.

Fixes: 7e7a3c815d22 ("USB: typec: tps6598x: Add TPS25750 support")
Cc: stable@vger.kernel.org
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/usb/typec/tipd/core.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

diff --git a/drivers/usb/typec/tipd/core.c b/drivers/usb/typec/tipd/core.c
index 02539378ffed..b9975d885ece 100644
--- a/drivers/usb/typec/tipd/core.c
+++ b/drivers/usb/typec/tipd/core.c
@@ -987,16 +987,18 @@ static irqreturn_t tps25750_interrupt(int irq, void *data)
 	if (!(event[0] | event[1]))
 		goto err_unlock;
 
+	tps6598x_block_write(tps, TPS_REG_INT_CLEAR1, event, 11);
+
 	if (!tps6598x_read_status(tps, &status))
-		goto err_clear_ints;
+		goto err_unlock;
 
 	if (event[0] & TPS_REG_INT_POWER_STATUS_UPDATE)
 		if (!tps->data->read_power_status(tps))
-			goto err_clear_ints;
+			goto err_unlock;
 
 	if (event[0] & TPS_REG_INT_DATA_STATUS_UPDATE)
 		if (!tps->data->read_data_status(tps))
-			goto err_clear_ints;
+			goto err_unlock;
 
 	/*
 	 * data/port roles could be updated independently after
@@ -1009,9 +1011,6 @@ static irqreturn_t tps25750_interrupt(int irq, void *data)
 
 	tps->status = status;
 
-err_clear_ints:
-	tps6598x_block_write(tps, TPS_REG_INT_CLEAR1, event, 11);
-
 err_unlock:
 	mutex_unlock(&tps->lock);
 

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

