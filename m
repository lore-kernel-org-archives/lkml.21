Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575593;
	b=ZkHoadzmFxCB5azKgmB05t1fcGujtriW6pa53Is0SaqGnerTPfkLuG0iaruQXdO1hHFe
	 pMFYzdHtcIh2DEfnJDP+M9C3338eSc+yQSjD9GGFvHFF7lDIDFFFe6yGlnDxmZJ37LXLW
	 YclCAms92PaupVOmWGtaTaJPtLNESlfEYzPqfALjjXCpt1cKsXAmWGR3pbDkvAmvIKNni
	 GaIT5EyWJPVTrSVFFg83vJMht/QPgNknbybnNSk6m3MvjYyNyEhSBUvqUm3p/vy3/QS57
	 wkhXmOul1t+QgqzW/25kqqVCBt+c/DmXc8zX3MJDprI2N/7z9MrpSjodZsMC8rLnw1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RBUiFPe2S5CsCWjfedPOIldLPGS3GlQlLoU256rfOw0=;
	b=J6bDNFkG3tEYn06oCud4GBw9r2VBEQ0+CHUW91SrMgFND0euBubA2Rz5Pb9N5DdNIrSM
	 5vkz/UgzE3kazPl/Noja/eEh9rQR58W2HIUBuqFsS5lME9AmUZwr6Hg9j1HfqGr+JOdAB
	 d0glEn/9V8SZwr7MAs6wMsJiY/nxprwKvy8+OuwIFOAekYoo93BQ+rBYb4y2tWKIK6Mc4
	 C2RyS7cLEl03jkTXiOFi/dVt5V3eZqIVuoaBvScz1GlrjaK7gVbI3GTXD2EMNsZEwZAlM
	 ssjw65/0MJEX5Hkm/OarPaWe2L5A4LStOGkaS2TAPiNUvPgMRzb9NJgbN+ByaVTsPSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5v07Vyi;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04311606A683
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04311606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5v07Vyi
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-847ac7ccd85so1377496a34.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575592; x=1797180392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBUiFPe2S5CsCWjfedPOIldLPGS3GlQlLoU256rfOw0=;
        b=K5v07Vyib4qFLQpw74wu1GFFgCmuo3jIf9V6urFS77n1u29xTxB4YoVnkII4N83Fx5
         0W+RR26JyYR2L73rBrK/67HrlhQQnYeD56tZ2CZ7S6Tq6jiHk5/ljcNf6Xw7ErjD8yFC
         fhVRjwTgwjfbeorvvbFTKemM7t/iEQaeoWAl607i4f9KanzRzS51KegB0Qbu0symFKK1
         yfyCDvygRDzcX4/KtFLPECKj0r6w0P7SsrI3Ob6KEcVpnogXisx99OVZakGFzFl8fEe0
         GkqmTJFJVouABtZh+cxoPkIa0Sdx72sk6aQ3+xbNwk4b9RRyaJ9AJwCUYifcXhhfS7L8
         biWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575592; x=1797180392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RBUiFPe2S5CsCWjfedPOIldLPGS3GlQlLoU256rfOw0=;
        b=pFytqOpXjYBEwEsRVKoGlsIT4syusZKW8cF99ZA4xkXxvXanhFMUf/KMeIdlWOChrP
         72nPKnUOZsBYOlxvR4MbHkzyD9SVjnzPO0CbAidMR3fPsFoYVUlj02cCg5tcVs7W6AB0
         7E1jozV/1aDEnDUGKoCn6kCNKldrXKhDiSrG2f4gnMNYjD7AO24CpL2M8MX//fEX2dpV
         4dKm5/RWs8+2iK9C8ivsxnGSl5KdHRI6tyJzXAIvrMxy+ZYoFIzE0ss/gQismx1hm3OA
         gXrkunDuFjjaU8fZRVCSwQuOBo6CuPGs9IoBuDryQmFhrO0eTYAz3Tq1axlbE0TTi5Zh
         /rTQ==
X-Forwarded-Encrypted: i=1; AL+hErHZw7diNVgQGijCvPiWwpoM/jjL4roUlt3nHYd4uP8CVFmPyj923Ke0MmEa4Buucz/Lp4dW8B3RnTcbqWY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iHEUFyR3l56YeCuTO+0tBMAR4cF6lWGU9kSPAhDqoWKbVvaPS
	xbO+Y73NtLh98csMSKZ3NQS+IPzMSXxatLJCaEWUCMFm5jG78gkwOMkr
X-Gm-Gg: AZFdTZdWxsNdukxcQDc8Evj6nHEmq43jmmToWZje+8XKNw83LNG1+UJQGHRgm6Tlsok
	4fhpipdF4eE9ezffMe4iPG7NKc+7k2ti9nUgU7x3T2AOhFljHHb1FFWRBh23G61gNigVKonfpqY
	IW8MEGuKPSCpwxk6VnQqOWGi4iUGPGizROEDQiQaGRGdnejF5hj1k8OxsdoCJ50bkE5SfaLYQiG
	tEmoILDR45M8X3HHEqZQrAbO6eA3Mt+57SI7nbEcAjYcaNUUau/mKMT2dxUNpiwqwMVceeTgyh4
	EgbyqdyNdUCHvWUczQ2woHSb000wzMAUoguxuepV2g0GyDTZKYrqp+LaYSBfA07iuhixpSWdnuC
	qe4ptGya7JevTEkS7Kk6MPaxa5glyzWr85BDEhkw+ChoQQIWkb3apqRj540A2VOUSUBQjM4WZWI
	SI0HkO9iM0ZFH7b4HtfSj2pLJCJb/0dv/7050YOHZ8IXEdw+33GPmthcUcjfSWFgLCz2cEbi2dn
	2zud78gosFc2ZfUQ601dv26/uyuiLDcMuNzP6GgmOOm+tsDA3p4JNrdhepZPQTOsVMoT45N8NyO
	iAwfWAgIUplzrKjC9qEpAXqOUQK9xEDTW57tFT1Bs04BJw==
X-Received: by 2002:a05:6830:43a8:b0:862:ba3a:f064 with SMTP id 46e09a7af769-863f8850175mr7289234a34.0.1796575591867;
        Sun, 06 Dec 2026 08:46:31 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:30 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 04/21] ALSA: mixer_evo: Add missing snd_usb_lock calls
Date: Sun,  6 Dec 2026 10:45:48 -0600
Message-ID: <20261206164605.3509988-5-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

Bugfix: Add missing snd_usb_lock_shutdown calls to mixer_evo.c.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
[will: add Fixes]
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index 29b41c9ce1c4f..c1e0332232f2d 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -282,6 +282,10 @@ static int snd_ctl_evo_boolean_get(struct snd_kcontrol *kctl,
 
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u32 buf;
 		int ret;
@@ -319,6 +323,10 @@ static int snd_ctl_evo_boolean_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u32 rbuf;
 		u32 buf = cpu_to_le32(ctl_val->value.integer.value[i] ? 1 : 0);
@@ -359,6 +367,10 @@ static int snd_ctl_evo_integer_get(struct snd_kcontrol *kctl,
 
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u16 buf;
 		s16 val;
@@ -393,6 +405,10 @@ static int snd_ctl_evo_integer_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		s16 rbuf;
 		s16 buf = cpu_to_le16(ctl_val->value.integer.value[i]);
-- 
2.47.3

