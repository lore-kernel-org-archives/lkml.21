Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429929;
	b=Ti8eYFH8fDQcO7TdN/Xdq4UIm1q6Ck4n1rkGtQAcNsaTyEqX+RSDQIx5GApui8ps75cg
	 vaxfTGVaVEKFxJIh/WtuyDgKW6bACQAOTTspbLXQx5VUed1+wFtujv0aLubXUTQb+qfT1
	 NbF0dJFEeLIGl4A7rYVGUh4eGvURFscOTG8G37/1qqk2LQbd79+zhVX2cAiMc+UFMX5HD
	 pP31L+2uEykxihGSPaVwevUang+KoFBVbPMg+7PI8iORXk0dvGdK53+8zq8bDAC17D2En
	 csHI1eTx3Nr2iFRvfs43QjCmRBbZLgQuACrFhvo0bgcjF8PtfsDPFqYGjIC2JnbFCPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P/zw9fzRpEVI1nffwy35yqoLfBIwTaS4+03Fhq9w1QE=;
	b=oEc1/wZq5PHje0u4DmQY/J8rxy59Pz/D5LkM1iEn9d271L4UeSA0CzrIus5ImZqw0Zf3
	 QB4YIO10o/R0NOh6dXr1FZN07x7ln73LmVQxhnaOp1N2OesQXaiqyPuwzY1utjLSncyCF
	 zp6CbQj193U7JG5eYpMqGya4EwvOtN/dCI+bGgox1aXpHsr2aFLVfXno5QxE2gqivkzzr
	 xsFiD8H9kZ/pFupBE2E2g6v+DyXtGoIAWP1lMhLJcE30tEGQCcBSuRYy/lh5vWjTvPSYX
	 wtlvPyFXcuTBPd0Dm2keWhHNG/lwsfH49F2X/DZoDLVwsKcdkw0ME+xRgZvkxAhms3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VR6C4tI8;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40351606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40351606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VR6C4tI8
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-717080a2d50so1245367eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429928; x=1798034728; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/zw9fzRpEVI1nffwy35yqoLfBIwTaS4+03Fhq9w1QE=;
        b=VR6C4tI8taehfks3dYkAu6Z3Ow/0G20lZtWXEpek3F2Z9WwIDa6Z6SYclnVLhY+u25
         ExWfE1xr+EFbFnTV04MZNvjWyQSzHjAXHwdstmJaPpgPLHV37y/R8lIFWUWBAmGG2x4s
         epDkxQVbkwMmx2zgeER26eojgrE395OybQxU1JIU/jE1vMFtF+KUHanv7V64co9h/G6J
         YKb7E25wpWUhvLAKk/WZT2CxSZ5pTi6p/vPLdBEKU9An745WbyszRwRrYAO1oBH4zero
         JD/ZWrIHbO1pEVnEvCdHOMyG00SeN2d2SLpMeJ5kxKn3bLnVVj1VspWGeLmVKL7r+cpI
         EWrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429928; x=1798034728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/zw9fzRpEVI1nffwy35yqoLfBIwTaS4+03Fhq9w1QE=;
        b=gXgo9RKXsiK24kLUwmhyZJXzryEGMCsG5c6QFLd0jjzMfWmJKCq9zfDQ0VsMMosmy7
         lLBzHhFnro9CXlwYeNDJ9yfU6SSmnyum6nEJfFOIfisBIbyOz9s7bUqmUDDyY1RCUwAq
         /BA13xqmO/jfO6VdhV31qcdA2k+NGYuEp+18m5cUIJt9s9URVxX6IQF/anXq3thduGQz
         YB1OH/UlzvYv8OabQUrMCGms9NV9rQrC3Lmqc1qbvLyTTOFe1iXp4w2RVkjP16ZaTSzQ
         EMbtbmaU133d9WG57ZJEcOvwryKcIFn4vVsQURnrhcOYYZa675qL12FifdDnO3/MHVxp
         YrRg==
X-Forwarded-Encrypted: i=1; AL+hErEEzrwe/1E5+7nce4Gesk5p6+0PPby30bsLIq4LL9VAdZkokrhMxAOLOY1VEQZA30gVniko31YmyHwp+4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+rLZ6tczqgLZuwnO8X/G7iuZB7I8amewYTLusJIzkmW6+ABBr
	DLzYB9BDVHZoyw03JPAQmA3NAOzrClH6w4x8qmhVwW26eZPRcMhddhRU618xeAQm9ig=
X-Gm-Gg: AZFdTZcMU3YUYzbguEnuzt/rKFifNtb+rXDoLw3dqYn29WGQOXHWrAhH7AbJAJoi5Fn
	jHFEKjsibvI04kHbt5Cx7tFRSIq5S0hI0eMTtrpWI0qPTM/X76NeUH/nKghWXmW2If6P5xgM8fM
	l7sVsIe0D5li4TZh/EAAuyuO6tKdGjSLtTIbNBrlqQPv9Yax9g1GAlOqUX0j6vUG6pVtJIRSJMh
	qVboY4j+E6S929IpJX4FErva7ZgK/s1T0GjkkhGJI076OdDZJLs66HosgKv+9cnnDNR8SY7amzE
	YQ7Pvs287CBcTIdqrza3F+yzcIq4V4zL4jktIpleCDgzdnHmP7jAK6jcsRQocDpueDiP5ZMOjvU
	iaf+IBEzBxl9MD69ruOsFLj5NCouEBbX0bmQ5Lfe/sUmawYXdEWH0NbnE7SeX9beXO1wxf35Cwj
	VR11vgcac0glPhEjaYm3SXxKTFml6DzHj3u49Jz/+rC9kR6XoooMVGxKiSnKS9443zRF1l5e4k6
	4YOQ+bOTjN2oq6HHCBpDPyEYaRyJX/JLnoIT00uAmo67IJ/l/wkdbth10V3s0hxo7Jf+PQqzUmL
	KifWZoLhzblFgi//JEn9kd6EKPsJcuu019klcj6WV+v8JLTSecX5MSQMbXEj8qcC/V4=
X-Received: by 2002:a05:6820:f08e:b0:71a:e95a:34dd with SMTP id 006d021491bc7-71ff6f462e5mr1195350eaf.78.1797429927537;
        Wed, 16 Dec 2026 06:05:27 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:26 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 01/22] ALSA: mixer_evo: Remove double end marker device list
Date: Wed, 16 Dec 2026 08:04:48 -0600
Message-ID: <20261216140510.908450-2-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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

The evo_devinfo array accidentally contained two end-of-array markers.
This isn't harmful but not very clean. Remove one of them.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index c327b82c8d2d6..26846108a3e1a 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -196,10 +196,6 @@ static const struct evo_devinfo {
 		.usb_id = USB_ID(USB_AUDIENT_VID, USB_EVO4_PID),
 		.controls = evo4_controls,
 	},
-	{
-		.usb_id = USB_ID(USB_AUDIENT_VID, USB_EVO4_PID),
-		.controls = NULL,
-	},
 	{ 0 } /* sentinel */
 };
 
-- 
2.47.3

