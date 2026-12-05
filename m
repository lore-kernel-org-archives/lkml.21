Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796436281;
	b=5i+P+xJYmUmN+wZQjN4ciBodrP3OuZ6qsBuvYHVuLMf4eJzYdYdSdhxJTXlvp6CH/ATo
	 uQwN/wBdHmi3uNHjkVRLZ1tH1jp2F6S4Zguqs579ga4dQiSbnu4nq3Hn+nLTfXCsvu4jx
	 G4YhBBg1NB78p5akCsT0+9niS5IT3ATycEOXOLbqa8AhQJBJpgpmQ3mf9XE+sQedj4oJz
	 IPSNuHrMCEDV3zf69tNohXd2NfY68jqSYWoll7VmL0x5+/E5SUvIEg36KAHIjgXPtTEGE
	 i+s7eS3HtarW80ZKwtqeEdLyHsi5umNpVYg/4/GMOr9zLIODkUKb1YFYOWUy3qy4hfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796436281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:In-Reply-To:References:To:Cc:X-Mailer;
	bh=UIZEvC6E24zm7zcailS0YjL15SkstqwszYSl73H39DM=;
	b=MbEYDEULy/yZpf5prcjM7nopSzLrOD970wZ1ORH1sTpca+8AkAlfiHxgkRDTzFmh4EJp
	 te+LI11CgnWtUPiU6OLMutr4XAly3n+t8PO4QMyRuCsswiKPwJBeVjZoW6iAd6F5ct4x5
	 KOntq1Oa3La7lMeQ6cLWUXAVti2OuMM2zlkulssNoyXcXPf+yQl0pKy8siow5AXzqimaQ
	 HKs2tD3FFO7f2Apqgvut0N/UDVwCXeXhxNZxzdh0KlwDdmvYH9Ouhcsx9TB1tccSWlRaE
	 FSryXTwpMSwAxGmDnULipfVETQ7kD+vz8vnNGkHLzc/0ZVfC7Nu8ToTJYCPr1T744lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Byde+TFO;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16456606A32C
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 02:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16456606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Byde+TFO
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-170135e43c7so3552694c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 18:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796436279; x=1797041079; darn=vger.kernel.org;
        h=cc:to:references:in-reply-to:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UIZEvC6E24zm7zcailS0YjL15SkstqwszYSl73H39DM=;
        b=Byde+TFOHY4PN4t/ZsgwzWD10zu/xNNuSzgMkoNAFy4jpAMki63OegtUK1guT37D43
         JkY6cDD5+76Fb+mmcnq9/FDD6wnkbglo4ChP0Mt9dyVpz55+YBVkj1q/DmT5YYGp9gdY
         siHMyAY34sXHPiCM7CvgaISJpYOlLIU+EHw+nPSGXR94LpoDyAOkchR0TFUKoWBG6KnD
         rLVHHgPFjk7e4af+Zm+YeKq+j7J1qGrmvpEJsXbNI/WBcV/50OBRgHSKkwWk0nSHWh5R
         m8LY72oPjHPgW+zYspZguXa6PWo4yoZtMnERJW3u+ek8q0vGCjKnkNCIc51F/gVA06aC
         H9aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796436279; x=1797041079;
        h=cc:to:references:in-reply-to:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UIZEvC6E24zm7zcailS0YjL15SkstqwszYSl73H39DM=;
        b=pvCt2D8Ua6RewEWo3QReZ06bidwF/6CEazYQApUFRKyzyqv3v6fsdn91VboBup7uLi
         BXTbwzqBXySxYkdDUPydVQHzskWf25Od/0vVUaucnuSmABW31ro+nBx83gjL7SkM+0vP
         DO6eOD5nrQl48CpPg9Om3nkysaCX6c2wwvJS88/VdUDb5nF7iz7CPmThyfr+PLqn8eif
         vjnIGIMulrqo6CIi40bSDGC84unlfME5pIT1tYNUJyxVDXbLnBwgn7E8w/JmN3E0ZIbL
         yI4SI+t98xbg/ZVg42HJUnN3iUnXqZfgI0/aBpNEwkaZ3RdppZfhtktaY9kUUHjy/eWy
         gcaw==
X-Forwarded-Encrypted: i=1; AL+hErE4PKyBlpBSYMc8nUZSwIEq1dene4rOj/96+5pR0WYv8lY7J7flQV0WiwevwjYAGJ7phqQWuFzX02hK+4Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Mo3/68y1gcL5ER02Js/80CzvQJWaP2FtleAh/i1d0s5s8S80v
	2NNkhkM6vcYraJ8EejA4V9PiwNEygOzwc8JcEfborp601XU+ZRVbYtvzgxsZsURR
X-Gm-Gg: AZFdTZc4MvuyYtsOCkUDSVst4TWK6jULC7xsuW9yHDzXy4qaZ/Yrs10aSEfyw6luoGG
	KICkB3v1AlduTpg5jStBJEIp2igFazkKgz3KAg+vqqaxzraDGviHOEC1ASmhYX9TcGiIIa/QuUP
	zdy3mFcnwYgTun/mPY476PchGVLXJC1g8vLOqcZP0zYFY3etisT1borAWcxfcauewbgPFKzN0Kt
	PFiF/7BXRiaQZZAIZ5Yivk1td43OAvOf0yfzT6qonk8efBibiiPMZ7qYMUsotePOO7ht3Nd9OcD
	gQMK3TSg60Mw7dHlVVZIqGMEDBQD5YD/jNXYIVHG3niH/nHW5JdLdJ/VtSQNEl8eIUViH9zNnJS
	eskElCW/Jumc14OiVQ3wgGRxhGsT9WWdxTUZFEP3pO0oCAEC9RrKg7fk7x0sg0detzLW96gnh30
	vKFKm7lGXfSKoN9fE4C+4eFEXKti6LKmsaEiKiW8UTLM9lDb0xv3viXsUtY05OMaVDyKEPMLJFi
	j8VDBEdzi+r4zSzisVHBgOJR776VS60SDzFteEezQH+Ump7smCqtHsmEZcmEaM/H+EWd+KDHabD
	leJHIwPlmrmyycCMoIxoRZP3NgAqMMm4KBD3o9TNHg==
X-Received: by 2002:a05:7022:282:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1b5d70f1982mr3293018c88.19.1796436279097;
        Fri, 04 Dec 2026 18:04:39 -0800 (PST)
Received: from [127.0.1.1] ([2603:8002:ad40:56f0:1752:467f:bbe0:66f9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm10493155c88.3.2026.12.04.18.04.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:04:38 -0800 (PST)
From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Date: Fri, 04 Dec 2026 18:03:33 -0800
Subject: [PATCH v2] media: radio: Replace strlcat() with scnprintf() in TEA
 drivers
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
Message-Id: <20261204-strlcat-removal-tea-radio-v2-1-107a2e4c9d61@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPRwE2sC/yWNyw6CMBBFf4V07ZA+oKgr/8OwmECBiZSaaYMaw
 r9bcXlOcs/dRHRMLoprsQl2K0UKSwZ9KkQ34TI6oD6z0FJbpaWBmHjuMAE7H1acITkExp4CnLE
 2ykk5NNKKvH+yG+h9tO9t5oliCvw5rlb1s/+qklY2lTWXsqq1NRIULPSghHEqPTIRvm6jR5rLL
 njR7vv+BUp968q2AAAA
In-Reply-To: <20261106074639.452630-1-nikitash.mariiaw@gmail.com>
References: <20261106074639.452630-1-nikitash.mariiaw@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hardening@vger.kernel.org, Kees Cook <kees@kernel.org>, 
 Justin Stitt <justinstitt@google.com>, Bill Wendling <morbo@google.com>, 
 Alejandro Colomar <alx+linux-hardening@kernel.org>, 
 David Laight <david.laight.linux@gmail.com>, 
 Mariia Nikitash <nikitash.mariiaw@gmail.com>
X-Mailer: b4 0.13.0

In preparation for removing the deprecated strlcat() API[1],
replace the strscpy() and strlcat() calls used to construct
V4L2 card names in the TEA5777 and TEA575x radio drivers.

Construct each card name with a single scnprintf() call, preserving
the original output and truncation behavior.

Link: https://github.com/KSPP/linux/issues/370 [1]
Signed-off-by: Mariia Nikitash <nikitash.mariiaw@gmail.com>
---
Changes in v2:
- Use scnprintf() instead of seq_buf based on reviewer feedback.
---
 drivers/media/radio/radio-tea5777.c | 3 +--
 drivers/media/radio/tea575x.c       | 4 ++--
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/media/radio/radio-tea5777.c b/drivers/media/radio/radio-tea5777.c
index fb9de7bbcd19..63e7369bedad 100644
--- a/drivers/media/radio/radio-tea5777.c
+++ b/drivers/media/radio/radio-tea5777.c
@@ -257,8 +257,7 @@ static int vidioc_querycap(struct file *file, void  *priv,
 	struct radio_tea5777 *tea = video_drvdata(file);
 
 	strscpy(v->driver, tea->v4l2_dev->name, sizeof(v->driver));
-	strscpy(v->card, tea->card, sizeof(v->card));
-	strlcat(v->card, " TEA5777", sizeof(v->card));
+	scnprintf(v->card, sizeof(v->card), "%s TEA5777", tea->card);
 	strscpy(v->bus_info, tea->bus_info, sizeof(v->bus_info));
 	return 0;
 }
diff --git a/drivers/media/radio/tea575x.c b/drivers/media/radio/tea575x.c
index c37315226c42..9a91ccedcf30 100644
--- a/drivers/media/radio/tea575x.c
+++ b/drivers/media/radio/tea575x.c
@@ -223,8 +223,8 @@ static int vidioc_querycap(struct file *file, void  *priv,
 	struct snd_tea575x *tea = video_drvdata(file);
 
 	strscpy(v->driver, tea->v4l2_dev->name, sizeof(v->driver));
-	strscpy(v->card, tea->card, sizeof(v->card));
-	strlcat(v->card, tea->tea5759 ? " TEA5759" : " TEA5757", sizeof(v->card));
+	scnprintf(v->card, sizeof(v->card), "%s%s", tea->card,
+		  tea->tea5759 ? " TEA5759" : " TEA5757");
 	strscpy(v->bus_info, tea->bus_info, sizeof(v->bus_info));
 	return 0;
 }

---
base-commit: 05441d697f7f9a927264f4058cbbc6a03dfcac9d
change-id: 20261203-strlcat-removal-tea-radio-8a531e00f706

