Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106050;
	b=sFzicYdWsmyyWkGzKs3uAQUP8yFhSZv5Fa9b9BDcJwLMRuAc6JTmOqYrbacjgmuMNqO9
	 dIFLKU7K/qOQaGArXSoKT23qCw6K4FPiIYujUh21+60VKIR0G4cOAVTublVcV6cAKwl1o
	 oZAIqFPmUVfmEznoB+18r9iJxgIKhonGy5nu/4QF//a0eZDPsl+GzTSApw1FoF6PxRfsR
	 P7GyR7pRraPp5aRDx872/lC3ld0O5HSRa9YE9qJvDBftZpPf4JNK4htPfeV9+ZVT3V1ZJ
	 edwdodNLAZIeeiKEsWzuEZEkDAiq0CMy5iZzHUhXeDlJyx/MPF9llR+1ZIM4dqymz1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TxNRG+Euknlmw52vIvHOcIy+6K3hQ6FK44W0j9TGTrA=;
	b=Ih7y7j/+RZ4tIrt+/46ZXHndgumcSax+ngqUSD249pNwp/jKQSqu0OQ1Pkw5gCritQqu
	 5tshIlhAwGPQ8+i9W5LIKDKIcDLOMtiUUBQX+/qv8+GAxfTDcBszW0EjIhujFKS9Ek9Sk
	 sYVXWfLFVOc/QTKpPm6yliFNuqlxxejpWgPe7+IYt9Jfy8yZmoAxTc7cYA0YzrAt7eOoH
	 g8jdScs8s0NmnkJorO9wURzxPflS0R/YOGkI+XQA4pHQjkq8Z63gxt16Wrhy4gP5YFvYM
	 40XEiEv0RMwgDovigKnsMYcsrQLnnBgbNiYTySXhN1HtXio9qfetil9JfR6/6Yqayjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XL2raxCU;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2981606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2981606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XL2raxCU
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3683680edso10518e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796106048; x=1796710848; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TxNRG+Euknlmw52vIvHOcIy+6K3hQ6FK44W0j9TGTrA=;
        b=XL2raxCU0pCLi7N85W6t8LJ51tbZuKEnBUhxLos2VZeX8/RjfVEPYJACI4dZZTrHph
         rQru8ItwVtVKkdbP87kddK6ckyR3dLRU45MhOr9ZzDWYRe1ffYSfhnFZIcOqlpbpq0r0
         5DjSyed2ApEYHMYA/mIcQWqRR49TKOYybwRyI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106048; x=1796710848;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TxNRG+Euknlmw52vIvHOcIy+6K3hQ6FK44W0j9TGTrA=;
        b=L1WI3Csr0pOR3a7wu0jo0HyQugEbTBN35UUABRLntxF6ZIlAz+sJEkTQ/Dgeldr94n
         4S0xXyt027KDKK4YuDCbAkNSNV+W4mP9UmuxdcQSGIHQkhBS4aooeL1ou+b+vgwk7+d0
         Gp3jfBv4/kV4D/0Mx635YoCl7QiCJo8IWFCRdM+HmYTsOyq8csGl6ufWxKg7PAT7Ksli
         TH0jyUrjcSl/v5dfX26Q/JtMhytBrH1wP2IMc+FETAg2S/Bn/+DQSB3teu5KGb3RjtmH
         GgB6emPex1ZOR3GWLFNF638cXHkmW+FAH8txIt4TWaPnK0oDo2FNQCQ1leHz7/GUNjuU
         KXgw==
X-Forwarded-Encrypted: i=1; AL+hErFVp7/YRgoLkrCPr7+K49ZsMmnH/7p55EMqh5ubXy5bGdGhIT4f2OMZAUkvr+mQyiQ99PNiWQTZEqrTFg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D5e/m7heIazQaCatfJx9uFMTEYucu3fYhNa7lLjSVtbjkkLq4
	H3LMgRVbl6XHD643phu68eOIK26zwx+ava/1W1PWlJLljiw030HsdOdOOsSWK1jJ8w==
X-Gm-Gg: AZFdTZeNWYuqFBs5QKQW4t2oMrgVyf4gctMOPWaF9PG3OP3yYtwieJUoYKAmP9c3U6L
	yoUYfK/rvncC73gS0Ee6OnZeSBRsM+E1S1N3begs6WVbuIMr6N3+OxA0GNYvXtnEHpa/WT8Pohu
	Bj2dG4uzMvaDxAZodZiqrLJAHqYjsWptFPnr/HS2q/voxD+LUYkk/XmTlVXb0lY/Dlif02OTk2l
	8XYZZZqGnzmpwjD/JOn0pzyIATaKR9R9m04A5yVW30PwsxjQSCP+6XzpWd7KMdXookMimqx2Mw4
	Y/0mn3qXm1LMhXC7XaHUWnX9pq8pT5sFEiKO7aRMPcWJ4fN0ink8SfGY5waSQK++Drtwy29lddO
	InLvACF/Wrsk9+SCoiZehg2vqE3bnb4hmGaMASkUKV8ZAo3TQdYi7M7E82a/dNQVttE9fvvStRx
	VW6/xEypWujD4MN6BbktWWp6k3yB1Wt7s1cAo69hcYIVXEpwzHzfi2w7t/qt9iCBYE3PGjFENsV
	bfTJvHTt4JyiNQXbSpMfD6LjlizyPpPCaHWHu/z+2MbSNvWTydZ2Ave0emkmynMHOMVWzuAgyKV
	FyKad74873J3hkaqQYrB2kk2uuJcDSLTUxH0yFIFKYx1vVEfYgbFTXOHqNlPkQzewC9fArTAgO8
	t4Escgl9zLrztYsoV3Ukb/Yx3PClgRBo=
X-Received: by 2002:a05:6512:6811:b0:5bf:a209:f81f with SMTP id 2adb3069b0e04-5c1bc8227e0mr8193293e87.37.1796106048289;
        Mon, 30 Nov 2026 22:20:48 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0176fcsm8663364e87.34.2026.11.30.22.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:20:47 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Tue, 01 Dec 2026 06:20:45 +0000
Subject: [PATCH v3 3/3] media: uvcvideo: Enclose UVC_INFO_* macros in
 parentheses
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
Message-Id: <20261201-uvc-sorted-v3-3-a68b2f3afb08@chromium.org>
References: <20261201-uvc-sorted-v3-0-a68b2f3afb08@chromium.org>
In-Reply-To: <20261201-uvc-sorted-v3-0-a68b2f3afb08@chromium.org>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ricardo Ribalda <ribalda@chromium.org>
X-Mailer: b4 0.14.3

Wrap the values around UVC_INFO_QUIRK() and UVC_INFO_META() in
parentheses to fix checkpatch.pl errors:

  ERROR: Macros with complex values should be enclosed in parentheses

No functional change intended.

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
 drivers/media/usb/uvc/uvc_driver.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
index 81373cafad2c..4ca3502df2a2 100644
--- a/drivers/media/usb/uvc/uvc_driver.c
+++ b/drivers/media/usb/uvc/uvc_driver.c
@@ -2536,9 +2536,10 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
 	.quirks = UVC_QUIRK_FORCE_Y8,
 };
 
-#define UVC_INFO_QUIRK(q) (kernel_ulong_t)&(struct uvc_device_info){.quirks = q}
-#define UVC_INFO_META(m) (kernel_ulong_t)&(struct uvc_device_info) \
-	{.meta_format = m}
+#define UVC_INFO_QUIRK(q) \
+	((kernel_ulong_t)&(struct uvc_device_info){ .quirks = (q) })
+#define UVC_INFO_META(m) \
+	((kernel_ulong_t)&(struct uvc_device_info){ .meta_format = (m) })
 #define UVC_INFO_VERSION(v) \
 	((kernel_ulong_t)&(const struct uvc_device_info){ .uvc_version = (v) })
 

-- 
2.56.1.839.g22a8290db9-goog

