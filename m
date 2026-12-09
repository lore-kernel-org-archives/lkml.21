Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801354;
	b=Y7yWatUteQcEV95M9dm3Exhxgpf5ixa6iRvF4oGoJQQvdZKNQ5RPLdcgXrTKaRh8qs+X
	 qYTp3Fv4mVRd1fkaHKz12YnUM8fLB6TWeLF6tbEcuLl3rktcgsvRWi0FadJeGVGXpzUPf
	 UzfGWCv89LpBOFBawobpeoBxIfQB0gY9et3H28TN0txhV+/uYlai7ke17V71kZAnz4J7x
	 j4K7Vh479Si9RluB1aWk/76lXuZ5u/lnZ4l9qDE5LuoFXmcWn0O6XYXtwHcGjOIeFMn6v
	 HZUXZixy2mhHcqQxO3nSk0bQ+kEK8Au0jlExeDGOdj0pOJbTCHQ6or21MGumC10pHMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tvcj9eP12I8vctkLcwzhe/QTbDEKU2UfEjqhuPknk7E=;
	b=4z4Xg3e8oXJOyclVdWkJU/W0lkOT9jwCzixWhFarUlBnc6ITRCSbBIS6c2miKFx3v0Pg
	 BerFqswet95kkW0mPjaTcxbFvDKEBeA2MiBfcQCGNyp7ZM/AWEklkZRiT8NRID0wHFJGc
	 Y2JiQtSerdLp91v8F3fgHcpznC04zZmknUujxoJep9/50Kk4lRgiqsZurSm81hHXd0haq
	 AtUF2aTJaMrpdjcKv+4Nce5OC0awJjKBg1tV/fhDFcee7FRwbu2HyYE0j0grny2OlMEkJ
	 Vo6MceTGg5HoH3tT0lfKgXUEEwpDN05ikeG1xQdkleYRPyrVdus+H++kxyW0DfAraSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xE+5uLW2;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C27606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xE+5uLW2
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so386238f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801353; x=1797406153; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tvcj9eP12I8vctkLcwzhe/QTbDEKU2UfEjqhuPknk7E=;
        b=xE+5uLW2EvTKu/SegS8IFy/Eouh6ddenC7kAAkEP1cJLYy4lsCMBxRkMhMN6M5xdUa
         xKQiukVbTD/+qowxTRQtD0Tf/NBZYOXdlcNXoHfP+UTofYY76lobycOSu4yY5AWuAU/2
         fofU4MXcTLxzOO6HYBCSBUVqHrIBaGu0qgkCOw9vi3ClnTY1fPn4+o93Cy89UcLu7O7H
         YHg10cxNFpu3DQ/qDmUcBHQusumm5x3GXBzXhGPku6ohPS51/S2aAq5X9lBgvPnAGYsv
         OA09i29RNVl9xlCY83qg0xs1uuSbYry+9KrZvE1yWxbbiULlp1k1LqOh3loImC6JbXZ6
         cEgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801353; x=1797406153;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tvcj9eP12I8vctkLcwzhe/QTbDEKU2UfEjqhuPknk7E=;
        b=zESCYF+4XDuixHmGOkW0x0/D/UN3ecK2JL380tZZ/0Y2XlSkFXzrSzuXvzZc7S1OeG
         llRKTRzDBVZ2STQD+lXE/y/3j0t1+urnIJMpJGRcQLJPntzHH0X7+nk4md8IhKUbrl6P
         qg76BuMRhOT7V2mx3BKU+iaFjo/m63V7Mm0AMhF7EFnEzX5Mgj9d41qoavmxPG+kcEmQ
         K6wCqoavn4ySctMxKKK6+qD0NOESjmZWY/ysDNf/MHb+1BaWNIXQnbA4ObPWVIH5COzz
         stNxylPtv/+ZxvEtdSAnZ/zfQZZ7CuFUDydFX3JZFD4OTT1wmL5goKNgA0l4ydVtlT8q
         Aicg==
X-Forwarded-Encrypted: i=1; AL+hErECoM3cqyeCAXKh/9VfanNSYlyvorGHY4+ResRUJy4EkHXNSJL2s/xpqOVUCTiX+lE73aNL+XCf+C6NSAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQDvOubEZptHVfxeDv5EhiNx8OlkOOd56NcMxVTPPyqx4B4q4d
	J2tYtgsaP+JoW6D5+Z4ZSVWf7cs7E/ZYjiC6TzBapOSFb2wCDd6Ag84e
X-Gm-Gg: AZFdTZdA/vNJJJp8NvnafvhFK1nNsxchaYQnrAvUOeNIR6zNFPyUEmktuG3UporW40i
	DDEhKfXLP/ZAWGj9Jh4Uuv10XwrbPdIOK9BMrrLV8TcXcBbCog4jlouxquoEGUOY8LsVGSlKSkA
	BzZJ4+x8O9CqWHga5dhR+NV1RQgieZanFkLx9Dq/aisLPq7M9WXrROFWndxwL4SkWcaKPKX8c8o
	yoa3L6aG8Nmxb0xzW8Ku0Wo4+8z0JTdcKZGbqBUfQwRhXld747IoYJQQSx6e6Jx6H0n3gSnJ6dW
	IXhlu2NKSr/U7IkwJvma+XISBRvLhdNelNMq03J/Xg+aiFXfytgxkXNocZs+2vzvSm2LQZFEZlq
	sDnnWb4rcQ7YnacXIUYHAh7lmwkH84n9D+CpWjcASbaRMx2H97Wgg/yXP11LIw1c86ivaDdYz+S
	QxIq3+lo6qsrKs5c46hAuVyzwZkEYYTXRn40TtJ/GyVLSnWeJx1nP4K1MUsdkreDYXtz3bGR8Hu
	TQ3E7xbeKdc9j51RBoA4dALziojF74/yaQX0YvGj8Dx2eBzWZKK4OWe2XcMJ/nDCphsb6BKv9hC
	Q6qUkDJ66pRVNctEhMpNKnMnylDBx6kIFuvE7Q==
X-Received: by 2002:a5d:588d:0:b0:4a3:d77e:4659 with SMTP id ffacd0b85a97d-4e040443ca1mr3739853f8f.6.1796801352610;
        Tue, 08 Dec 2026 23:29:12 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006239sm4104600f8f.33.2026.12.08.23.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:29:12 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 08:28:37 +0100
Subject: [PATCH RESEND v2 4/4] drm/ci: drop the kms_plane pixel-format
 xfails for vkms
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
Message-Id: <20261209-lut-v2-4-38e1ed2ce47c@gmail.com>
References: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
In-Reply-To: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mairacanal@riseup.net>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Arthur Grillo <arthurgrillo@riseup.net>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

kms_plane@pixel-format and pixel-format-source-clamping are listed as
Timeout in vkms-none-fails.txt. With the per-pixel interpolation they take
160.1-167.8 s and 78.9-83.8 s locally; with the precomputed LUT tables
they take 9.70-9.84 s and 4.87-4.90 s, so the entries no longer describe
the driver.

This patch depends on patch 2: removing the entries only helps once the
subtests stop timing out, so a job that takes this patch without patch 2
fails.

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
index 029bd4956e85..6ebcc7d89fbd 100644
--- a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
+++ b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
@@ -16,8 +16,6 @@ kms_flip@flip-vs-panning-vs-hang,Fail
 kms_flip@flip-vs-suspend,Fail
 kms_flip@flip-vs-suspend-interruptible,Fail
 kms_lease@lease-uevent,Fail
-kms_plane@pixel-format-source-clamping,Timeout
-kms_plane@pixel-format,Timeout
 kms_writeback@writeback-check-output,Fail
 kms_writeback@writeback-check-output-XRGB2101010,Fail
 kms_writeback@writeback-fb-id,Fail

-- 
2.56.1

