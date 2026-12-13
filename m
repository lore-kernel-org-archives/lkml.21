Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138241;
	b=NOoT3lpZBKtVQSHQyH5X4XW97VxlUC2xC0pBIpVmt5hTk4kKllDqvavp2HiEDSrPA6IT
	 XKb3Wz2uuRY9rGD+rlEYvCf+4rc+jz0eMR1V0nPHpbWhxQJc63PzOdTwDV6+pXuatmuZK
	 NSQi6vo6rKGMa6+xvKbaeEBQOwt2Dbakxjj/TJcYhQ1BDvHnd93nhDeVVMqUviXfTs43j
	 bPG7bxDHRMoqP9WtkbKRFeX3MTNQw8KM9jQN0vZbaPSgPFMDeGMyE1KgDtPEY/3JAUTz+
	 wK736oUrYIF0rvldfSKHQwWemuhoZNf4HzDVXXT1oG8FqMdjKrPtgJyqUJ2M8oEJNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QciaWUGp+ZHLcnor1BS4O52wcqURIdu9ZwygCfegurw=;
	b=qSjPMyC6Qfsf7dhpiu/dMnpE5ielqjNbYqi/ipctW/qNdeTPIlKL8wQhwYwPzAjalv2n
	 cvamB4HZv5CnSctldthqwcfACUafVxIUKXG8w7z8HvnDkXLB+vQupM3EfDEplxAMq0Q4u
	 9dYI246OikM4wEes1IQlS/A2IfJiHamV6+J7fmbZVCan4G1VOOaF16glJnHMKJoi34yc2
	 gnhJUlDGyWu5V7cJh/5RlEAB8vOYzCwfRQXV5Tj2BkT4UXINCYeA7YuhprkSvprrCwstk
	 14HT3lYxmrgBzKh9WBsOGLj/olmGQhfnozKIviDYR+24dPOq14ExslTLob33XG1Jbag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdXIqhbq;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECED9606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECED9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdXIqhbq
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86428dfb8a9so1337679a34.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138240; x=1797743040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QciaWUGp+ZHLcnor1BS4O52wcqURIdu9ZwygCfegurw=;
        b=AdXIqhbqWSraBFJ4yrJLXJNNFgqVCBgnZXBJ1Nt01VbCBqybHfcfJxKiSTaFaGp8o8
         JMNtkRsqaRwDOOlMSmPi7y2nRALchmEoRlGjY1DNuv/e1VCR7b77hx6aszaMo7cHieRR
         vjhGLR7B6N52PVHPXSdXJRaIsabqXsuyI1yFDIzs3LZjPOsfVAZsRy06MGHQrejOBpSt
         /WY8bKXSn1t2srhQGLLEYFsPawYFBcCp10QplMPJJDz8tVlzc1KAzVCLecMazF8HmLAm
         G/sxWO+4btFXrhlxlMmED8oEP8d98h3pfurfyngNd8eLzzN1+Xz2+QfOumLGzvH0cf0U
         PaFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138240; x=1797743040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QciaWUGp+ZHLcnor1BS4O52wcqURIdu9ZwygCfegurw=;
        b=aNAM111meNvvpI3YaLDN22xuNh1TgdVDpRiugR2+K8/TQC7rN91pzjhqkB5m1U6Tvu
         v3cftJwdtT7gtnqsl8+G54MAUfImSM3DW9ZkHAX6ZqG26VaWs55rIPhiLabCk6j6TmdF
         teQv92Vudw/IHCaqZye3gD8mRlQv9i4ierxqYOxj6tnvU5e9ISxbwI+L273FPYywTrMT
         5xL1k0p9N6HDZ4R0iRqQIJhZ0rIO2xB3SxQG0gOBLF1nOgeC5t+4g917jPObes8slGGR
         UTfbKNXtxM5KStkVK6/jET3byTsUzotQNSpx+pFXK78Yr2yPfcsATbhYCrILN7C3iFyu
         R9ug==
X-Forwarded-Encrypted: i=1; AL+hErET713DOmDApdbE93nx1LscLT7JPBe+C0gXaDUcOwomLlyOTIZ9pd57gKIiqZK9CfN5U03YQUlSKBfCSYE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/086COi31P5ACMwPxMZ0RTHjfWOY5kctpBwZsrwKhk1ewmJVYT
	3h8ePphX7v6qIAr3GC6+x2ZI5MvoIs+65/5+QfMGFAiTJc9YwptT8628
X-Gm-Gg: AZFdTZdNOiGhhZ1zt4aHCpLZMG/VH3nZir4ZS2/9qINlnoASsuAobmRJRl4pjMlDJi3
	iGRWSBaulgv9t1zhabJB0xtR97ZlMXTWtHLsESuX6lJxuS0J6DMWAFeyw8mBOouCa+OeAm7Mebq
	A+Ik987Wg4mNIakod4ROgmvoNChdM/3E6BmrD90USyx4o1JP9N2/6SVUWs7OTDP9fhlddTA5edO
	kZZ9NF3zzl0oMyt00JI5sX6HqHzO9zpYNUxc6ZQ+ouIMgQNau3lbeNBnnO4d2lmJJc9+yCuof/k
	Fxri6p8SQLFZVB5GGp3wO+hLXrJyzTHfEp1PmyDEyp/OsHfjVugP8+Zd0tgbhB6Kzb18HTsa6n9
	NzcwXC9AKPLDCeiEG61s/vPqLnft2VS/C+osWjs42kUFS+jtXzWGzTXlBWaFUB+SuoLnynTzpJW
	5FhCrURpcoIOaOzKHPLA/5iMR22S8wjMrn87LGEL2ScaplWNwccETn/vVEECIg0SIx+rio28Jic
	pgE6WuLGDjoYhnif8hOdhoRzb6l/sJD8GGiAXzOqT9b9b70CesizvXnHIb5h3CpXeXuVApvaOJr
	xiyjwzCXD4nXHxKy/7O1gwAr/cAICypd82V8xpFLNFCipw==
X-Received: by 2002:a05:6820:8c5:b0:71b:cf57:2041 with SMTP id 006d021491bc7-71c62631efcmr2597414eaf.88.1797138239846;
        Sat, 12 Dec 2026 21:03:59 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:03:58 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 02/22] ALSA: mixer_evo: Fix endianness of boolean inversion
Date: Sat, 12 Dec 2026 23:03:14 -0600
Message-ID: <20261213050334.4145299-3-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213050334.4145299-1-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

Bugfix: The optional inversion in snd_ctl_evo_boolean_set was in the
wrong endianness domain (CPU).
Move it to LE domain to make it work on all machines.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
[will: name the changed function, snd_ctl_evo_boolean_set; add Fixes]
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index 26846108a3e1a..dc1bec71779ca 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -318,7 +318,7 @@ static int snd_ctl_evo_boolean_set(struct snd_kcontrol *kctl,
 		int ret;
 
 		if (ctype->invert)
-			buf ^= 0x1;
+			buf ^= cpu_to_le32(0x1);
 
 		ret = snd_evo_get_cur(mixer, value + i, index,
 				      &rbuf, sizeof(rbuf));
-- 
2.47.3

