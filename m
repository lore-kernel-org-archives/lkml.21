Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199925;
	b=Gy3dJwTq4leLD/jLeVXT+KPhyRoPdIlJcU7ZoqNsGNIz9NoymJO2LxEwp6fQ1dYCc94p
	 EdkWvuMkwwl7kWKlhJ84WEAKp7c2w5MVLOdt6K/tG0nd2S3RiSaNrEKlm8uk68C3Y1jFV
	 BxKOT62O4R4+0/NJsUthlV5OJhe+y1PXtxdlPit0GTu+LYLADJs18xLSagMteIZb0OW0r
	 WRDNA8SInTBNE5G1oHwCsEgE6BDNoXRBOWsL4rUonINZqgZ78Ln/QpJP37k2Ue8Kj4N2L
	 gOg8iBZSvkNp2a99w6t/pbaXS8JSbXEd0hfvGzGqNngXR1SYbnLFQq/axG7AMES10rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2x2EgkazAq8IMm3SRSopaEbZS6V6eYUmrbWzkHhi2Oo=;
	b=SF4/u3C3+x0JlTNCDEZUbYj3McP44DdvoO9XQL2k4N4u0nd99oi4MR0+90LfIbc9qQqE
	 aq5AVLy4Xmq1TJqPnOa6Oyqc8BT5nVHEObbA00YOQ78BlnmRexhyAWuMccCkgw3TC//ze
	 6/sD3d1QPw6S7/WLKPcRka3Q+VRDNtS/GE1tjgcfZucgJuyG762e5rTarJXU19rWcfraD
	 q52Yi2uRqoYGXA7j58GC20L9NvqwXhbny2ZLpsoESznBQxv+tpIXRVJS+gJCik+r+9zKb
	 EPLZ00D61xkuPFjiPdK87DQ8/cbD4y7EZoG5FMEn1XLWLiPNNbD2D7f01Wd+lRYH5dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=riLlxsq1;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C959B606A692
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C959B606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=riLlxsq1
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387609bc451so2439730eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199924; x=1797804724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2x2EgkazAq8IMm3SRSopaEbZS6V6eYUmrbWzkHhi2Oo=;
        b=riLlxsq1AHexJfgx7if4nQThhpGnmCx7bhnZMvZJIz18KDZlks0fpoePBYHhvNBl5l
         ZQrFJRHaJTFs650IqyAlQV2B8/Le4qoFmcj4B/Mz27MlQRepsACYv8lawZmX2p+zFDGL
         hF/lDuX9oR0GhX/xfpx5lh2XpMgxubEGMuwC6LgIw4+EpAM6+dZMxbcNzCqcBci3QYcw
         PTod282raAQqAZJXAOcNCpa54851E/ihxHGiNxI0Ih+Myn8WqEdcX88B6C/aJUxwhaKm
         n9lvSszGfwr0vi30agwazloc4ArDe0UYWPQcglv3OfIgoFWLoS44oR6mRuOd7HQIk2RF
         hieQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199924; x=1797804724;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2x2EgkazAq8IMm3SRSopaEbZS6V6eYUmrbWzkHhi2Oo=;
        b=e7hDR3W+am2zZx5+wzjUGJNB5RU2cFKrBKyJenIVzTqV/zJ7IwbQhnZdA6S/9/yi36
         nLj5YgXd0HcPqIibCWQhO+KX714s635AM8OYRrGdQUg6i8yL57sw7d6TayOnbKtAidem
         49xLSqR0tuGSNEW/MIw+c0I5+PMnWyVW2gMXMSxZRqAafbl7cceVK3uGAlWe9e07hMSc
         xVsHGiok7xm6cjkb4Rl8NnxsB0ceurfZMEkZbHQcDMqX9e8RB43sP3Q/bCtdhG77XUe0
         xafRVF3wh8iAery1r2CEAIAwCrP4pQFMyu8qJzd5cpc9oY9+G8o9UG5TLz3u5d31/8ai
         SQRg==
X-Forwarded-Encrypted: i=1; AL+hErG70kEl51BP0RTIUt6oyVk4rrQv/wcdXLKqPHjjnVcbToylTLaAJHhldvHXFY4o5T+rP03HAvlRTkW+t+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqmK5M4aT16bXdkO2riZIEKGTQcvxYa0kddg1Y6PW7YB1LrFt2
	bHgMpeyyYbCIT0+3RNsbglohU8Lp5DJl7fizILw/NvOg0ifapTRZxbhA
X-Gm-Gg: AZFdTZfmWMKqdAOVtZyrT0F/L6YA3OfX5SiXVA/73tiupGbyumISRhVnoHTJG3hd67A
	gOEfN63r7wmkGx7/nEu+iAKVCdbFL9yALyNg9uJrPXjEv+0c10Gy7i6sQoZ6uZT4jg1Q6UAebJ5
	ILYbNzPjuslV82LVpHmh+VirojhMzqGn42tqnQB7PAjbc9MEFwUjBjqWFiFwS6/1792sk25h0Da
	OG5sJ3hmErYVbHcuWrizCgQrx48+6VM9H/Fwl5gJM1dEDPcgHHVLkoRVi58CZoZVEhpO3OtOUhr
	5eteK7kZmbbJZ+EMu9XDGc6ADRLDmidmdsGz/i4sSsmK+y+XoKxipx+yUJyHBa22gg966WgQh2q
	uja70kuRaQ1E5dBqphObNKFvOc4sOF09UAINnzRWlZPKb/quzulLToBRHA725ZAlC9FbbUoYoVy
	dAP1aoEL+z9PPv5+z0R1MpbV1+BRTLeHuXcC2t/xJoTan45TJmZ9L/MT/s77uIy8IFgOaoBjUnl
	3hsXLD/Yu5M9swu2ksmq9oDQ/6f4zw2/GkT8SenJ+F1gg7dztPC0nTDYBnVrqMlrWCr0/PgiWuY
	RYerktWaibGf/1YNiKhtZDs8RNBm5N60kZ1MJw6ktGPmdO+WYCv/bej5mrvu6dqHCsLIE5kqrnC
	/6EHOGAUbEafDuXOaHw0nsRjO4vRwaQ==
X-Received: by 2002:a05:7300:cd93:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-389f4bf1d10mr7704405eec.4.1797199923952;
        Sun, 13 Dec 2026 14:12:03 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm22955762eec.0.2026.12.13.14.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:12:03 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 3/4] platform/x86: bitland-mifs-wmi: Allow skipping profile restoration on resume
Date: Sun, 13 Dec 2026 14:12:00 -0800
Message-ID: <179719980524.5549.1074052349847247604.wujie-hpt-v7-3@gmail.com>
In-Reply-To: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
References: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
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

I tested s2idle on my WUJIE15 PRO with profile restoration disabled.
The firmware kept the laptop in performance mode when I left the
charger plugged in. When I unplugged it during sleep, the firmware
switched to balanced.

Restoring the old profile could undo that switch. Add a quirk to
leave the choice to the firmware and notify userspace on resume
even if there's no WMI event.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 3b62b8d4d949ec4d30ff3a9d79dcae8d9116a397..a524bdbb95ad6f96f2f815e0fef7cc492956ccfe 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -116,6 +116,7 @@ struct bitland_mifs_quirks {
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
+	bool skip_profile_restore; /* Firmware handles the profile on resume */
 };
 
 static const struct bitland_profile_entry default_profile_entries[] = {
@@ -563,8 +564,7 @@ static int bitland_mifs_wmi_suspend(struct device *dev)
 	enum platform_profile_option profile;
 	int ret;
 
-	/* Skip event device */
-	if (!data->pp_dev)
+	if (!data->pp_dev || data->quirks->skip_profile_restore)
 		return 0;
 
 	ret = laptop_profile_get(data->pp_dev, &profile);
@@ -584,8 +584,16 @@ static int bitland_mifs_wmi_resume(struct device *dev)
 	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
 	int ret;
 
-	/* Skip event device, or nothing was saved on suspend */
-	if (!data->pp_dev || !data->profile_saved)
+	if (!data->pp_dev)
+		return 0;
+
+	if (data->quirks->skip_profile_restore) {
+		/* The firmware may have changed the profile during sleep. */
+		platform_profile_notify(data->pp_dev);
+		return 0;
+	}
+
+	if (!data->profile_saved)
 		return 0;
 
 	ret = laptop_profile_set(dev, data->saved_profile);
