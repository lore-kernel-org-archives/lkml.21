Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702437;
	b=t3NLlALVSeF8qckznQlJgH61H7/ZKL6yetMPHClzkggGLc1d0mG4D8l5loVxjmbD3B1/
	 2tyOzgURDYPBBUii7siGW+Md5QLLrRUyYFFGyA/qLW89RrMiZi37xDJBYf8y9OPRbBQJ8
	 rkXhTSEbnL50lsmrHWFC72N5cPjGSEEFupYwXbiBXvvqTQwuTNMpejTx6Ps3xvMbdise0
	 ENp9Nlx2v3cRkIEswKUNxviT7hAeD7Fr9k4yRGAi87yp7VAVyFkq00zqdCegpLpONZsU3
	 cG9tpqm/xsM3bHpHyA3ec5pSikjeTT4fQfnaHVTc6+BvTLEt6gNtzUY2j+4pM5cZPJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6mgEbFeHQ/5z1vvC9msTNooNqywBGnRdY+KgimuQdYk=;
	b=aP1S059fCYUFhhiRsRTQN8KUNjdE3h93Iyq7JvmJ9RhLLuDq673dhp8UvgQ8g3K9h6Vw
	 5Ou724kq78V9pq7jioySAgU0vyga63yzhi3myOuePvBPLOlZNB8Gmh/nbfyfLohmNIK1B
	 vFXa27UK8qV0+eDzm4cUPsPpq25Lc8sH+yTonXz23VrpxbTAa+RY9cuIQ+aFbigyo29qH
	 Jbr9OvygzdGRcOEqOz4qQfExso+R6h0gNTD6HUFCDAi/sKWAg5/FZVcc09mpqT+MbS0xn
	 Mx+nQsafK/87P5gMqgbwHfnHAqLsvsYtuuqFApkrTO/YSp0b2B/NKSZn73j4noj0erg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hkEqPVq/";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A39606A68F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A39606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkEqPVq/
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-389b2887035so119494eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796702436; x=1797307236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6mgEbFeHQ/5z1vvC9msTNooNqywBGnRdY+KgimuQdYk=;
        b=hkEqPVq/aR+XKbfVca/ZAF97O+EwC8w4/k0FppRH9ySe+92K3X1SCrgg+ZOD7U9IFr
         vzfDhi7DEaIrIy1CSUCHZBgkoG/8D95GtT/xiu0nlhfx0V7wCSGQSOhnVxI9cdG0310U
         Y/WJH7ttX195qVRKvFYZsF2lmM1aqwg1eA6xnSlZ2vgleW73epVM1EK6Dhz2oXnuNUQ3
         4dNhQ+k7Q6bpR2RpCunkRhc0OR8EX1UiTUS+ghRrgK3jSnfAGGmdDPeU6CMnsRxxEFbl
         xuR5j6K9VDsi9EN6VAKbRY6Smw//lj9BvuZMAg3LzflQ20yOSV8LD2I2Ff0a2mMu1XpX
         1mmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702436; x=1797307236;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6mgEbFeHQ/5z1vvC9msTNooNqywBGnRdY+KgimuQdYk=;
        b=pJej7oKBHwkGpgBGIDwoMUGjSmsIg3NFjKZPpcwx7nrroMViScytecPFBj6+P7nGZe
         1ejxWDkKt0dmlEs9TnRY054NVlIPwLe/eN4F2c8gXrlAxkmnY94Mm7y6ymHb+oskITfC
         WMF2PUkXmidnz8lJLOhXAigOEiJP0G13SEJOixNBe7c3Ak+KiWaerSdwpqZcXjQSHutV
         4DZD95+y7/beDk71td7CDdzUcD5E87PtjYze7Quulnl1rG5W6o2YVRBpS3htMgnSf6oT
         XMawEuQtcYXlN0VY/DyWz4h1dEuG8ru2xmirlA0jg8uly1OXiDFnAUc9UMYfyxSYrHwC
         +IQQ==
X-Forwarded-Encrypted: i=1; AL+hErEVYEAxYMYXeXzPd+SXfMTiHT44GX9v/8OAaRQs6FtQbbVPsn61bp0H4CnUrQ9gSFeVFJ0kQRsT6ACbG4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRo5ol871IKfrmmbwhkhf8SyuXQ5hE+DOs6X4WXchprwMzG+aC
	wKyMt0l0PYyv0S34CzHdodZVIHTL7AWt2+dx2LTcG0HN6OXa+o/xz7CL
X-Gm-Gg: AZFdTZcSg3WPkgR23w76M4sHAN4lzNghq02bIaEx9QOJ/qttfQV5MsE9TBK4mZFpttb
	+YG1k+EXVV+4XScqvkPkEhHMb4spRVuxX7dIq/XSXb4Whc/S6QxphJ+CXbJSfyF0PGx01C9s0ex
	Y+fzW8WCcFsuR4eFQbhm+iXFnxGB0uChSDXDJ6Y02Zh2xdaekI5dTtAwPLXS0wnIuVDB6pKvbqq
	LzjEIDL6ExsI6wTUMFFyw/2nr23MSVcH8Ta0BxjCu4qRUFEBjilWiQnAzbjV3oSvrkOVjr3TZTv
	yaO3FZIlgCtPjgIUGB0whqO+zmhuM0eDeRYKw2oCBZ8GMwhmpEI1SlN28UNY/iEWfEq3gvhzv6R
	6CB/BHKZ5bbsAzQQ3muuQKsWyBWLA3tsK9pPM8B/vIwhSeFXQLGgPjNjQN6sZZ9Zl3lckeLRg2w
	LyVUVBsBmqe72IFtz31yZ0jPUkkgVgKBM8E953lS5Ah4aFCuxKUir9HfcOarXuN6U/d24Ivomtu
	0nQF2xnYtkTlzTFzsFXIxKnSZS/AkqSrNzGOIPwz/a+UPOhxw1QkDABHZFAaFJCByq4Z4TDcqIY
	0+sZI/q50x3UIiunn45f7E8C2P6x0/IP8hOTnzXjNKIJVwwLzZFsRUhgB80Jb8eV7KXwdCL2FgI
	5iCtFDcLRcO4VWevSxVZnk/+2zS1jnA==
X-Received: by 2002:a05:7300:ce11:b0:386:a3fe:44de with SMTP id 5a478bee46e88-3875219f969mr11775707eec.28.1796702436148;
        Mon, 07 Dec 2026 20:00:36 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm45739461eec.15.2026.12.07.20.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:00:35 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 3/4] platform/x86: bitland-mifs-wmi: Allow skipping profile restoration on resume
Date: Mon,  7 Dec 2026 20:00:32 -0800
Message-ID: <179667650888.19611.669806648057608354.wujie-hpt-v6-3@gmail.com>
In-Reply-To: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
References: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

I found that HPT firmware handles the profile across s2idle: it keeps
performance on AC and selects balanced if I unplug the charger during
sleep. I observed both cases with the resume profile writes disabled.

Add a quirk to let such models keep the firmware-selected profile.
Existing models continue to restore the saved profile.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 50369251a8c3039b2f41fece34647b8b20d646a5..5300dd1245f6fb3649676bd8b6ab0136ab2284ac 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -118,6 +118,7 @@ struct bitland_mifs_quirks {
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
+	bool skip_profile_restore; /* Firmware handles the profile on resume */
 };
 
 static const struct bitland_profile_entry default_profile_entries[] = {
@@ -586,8 +587,9 @@ static int bitland_mifs_wmi_resume(struct device *dev)
 	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
 	int ret;
 
-	/* Skip event device, or nothing was saved on suspend */
-	if (!data->pp_dev || !data->profile_saved)
+	/* Skip event device, firmware-managed profiles, or missing saved state */
+	if (!data->pp_dev || data->quirks->skip_profile_restore ||
+	    !data->profile_saved)
 		return 0;
 
 	ret = laptop_profile_set(dev, data->saved_profile);
