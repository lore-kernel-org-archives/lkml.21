Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057117;
	b=jR1ANxhCd9NjYrFc7xXwfUIEZszw0pUZKDfyHpT23q0HwywGc0xefS7N3yAkDxSv0+pZ
	 +4z8oClOJqnA8dkSG3GmOZm+/u2RkQakDfZ//9HwJ/dQScTBvxhWFD1sgTBDcj7BW9Uf7
	 3/YEfPZTXJf54sASaIBp5V6PdiCC+uQppsmiuU2e9oQj7eMQoEEh+mq7MUhX2PBbqK1u6
	 U0VVIJTS5ymHlTlX2eS+w5AuP8OBW6W5NPvYUuIBWYjsZ88Z/8zUMlrsHsCS2jrhr139l
	 zGSQZGeJDOfPXunFUAxg0IcwQl/IimoU05lOalU16pyyI/m6lzL+u9RcYdVJa9v7szg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1fc7pTvY0WaAjvo9J/lt7U+WlYK8rrO4Hbs1CsHD304=;
	b=rwO9eYaZMo/UhQYrW4fT+KrIHARGUPD+rsq11QX0TPGD90WNSTH7SEPYMIwRNINoZBFu
	 +2EYewNKIyC1sNgFRhES75sGxE3PF0gRvbJ70tn41opLQc/WefQ9fnRNpmEVIfkPi0uE5
	 Ft8B5F1X1QBcaEnppK9PFP5ZuZyrsNjgd0WS+YuKzm5T0VbWVNIEO/Uzq/7fklg5Hd1GP
	 gHXw5kt4QPVYQNN9i07syQ2dctU5ogY4Ep0YsM0J/lbp1MNo8AZc08uLukiSyRW/2W5qB
	 hqs5HwWRuMM6f1CyDYncnfCo7vxBlvegwDs/jpa2OP0lB6o8hDQgovuFDCMEzIctdNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=th78KfHv;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A6E606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A6E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=th78KfHv
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso3945074fac.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057116; x=1796661916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1fc7pTvY0WaAjvo9J/lt7U+WlYK8rrO4Hbs1CsHD304=;
        b=th78KfHv2w0RoQF9Hxw51hI4fIk8DJms3n6FJvPOskZCm1VisGmG7Lyz+BK3QXP/f/
         UTq5xj9xUXs9kqmEnCjiQr38jUkf0XIOW7hqFwwybJOO7qk76MmqKj78wbc/oqRzFvtq
         MJcxy8bD007Q6ySQMSbFxTv22fTVDbzftbptDtc797JJFCryZ3ONw5pvd7CAYFQEUd0v
         l+pjSUBD6RGX2YS60PqgmjcHsEnTWVXbMpXvTa6yOuYBXDU2BaWUsISgcimahfLefMQH
         9GwkmN0l2mO0tM7drzpMdHDmeboeGaNzgRLLCPdfoq8+g8WN0FtnLdMU9aGsZnN9MhIg
         PXjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057116; x=1796661916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1fc7pTvY0WaAjvo9J/lt7U+WlYK8rrO4Hbs1CsHD304=;
        b=Nl5pk3woIOmICTmS+TT5UMGKIt6lyPkEmliCIneJeNIDGzrXpTXAo+uEcMc2p8YZQ/
         PBYnjUDokWgY6Kp6KCOHQ2W8kP+aAjIjiHGZ09vQiC4HkdTXbeVrteL9ALjZABOy0+1i
         nwp5fewTCkhjNfg2NU3FA1rZGkzrcQsJA8aPPDGQuR2j3Cp7G8j5Vp0EZfOmk5tpoj77
         8xsC8dJMg+fZ4oPLFekX9YdXHABUcq+BaII4RKrvi0W1E7fMKTJS32XubBsuxhFsItNS
         5hNHAhDJmqSl9O8s0dX7OvJh29NNBpzUi/1Z7GjJbNYL8fffrNl/HvIECR8S6/lCl3b0
         IPWA==
X-Forwarded-Encrypted: i=1; AL+hErEZwiu06I5r/Qb+zzn8GM6MZTnzexJBmpszUg1OliNSjPXbOnA70N8dcA3p9PCX6UFy4BeD7WtX5OhY94Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iIh+sISSHR8GnsTdjD0yPSjXmb7lOVqQqNZar70xhqWPvpIac
	q/q+eCZzZN6tOoNaJClwow8eNs5Q2MBTuPtIm0Sje3xzPu1RacXRKPSE
X-Gm-Gg: AZFdTZdFnaMmPGz9cpwKP/XLt7SQoGY7YwZNjsWD+41Bf7ZWE+gZ/T7FGr28NtTL/C8
	bRZGl0s52fYCCYHSiM4kJw0m9rYVQZqRBZKF6PnTw4MP+UDdpW/x4Cp/+CC6TGwu8j3lITuvw7F
	wrqXc4/d2dHiZwFAucxB9OnK6DPyOwO4kwp/NkHXgY4/WngdBLc+05Wavm0mg4h0c+FLl3tl7Zj
	/3m2bEtZ3ol+qbYX73et+ToEbIvDLqsvJ2jkqfn4Y4CFfz4AdLKBhXuvm2DgCRObb1atwoTtd0b
	mFaK3rrJIKsluUAocXpLEwokmbTZOLyVJyZpGeZ0F3if/d55uUYBNOAdFN6B1U+7ZA8ON+vdaSE
	2Mdv4WteoTrsCv4v6WO60VUYj5HZp3lwfJlKt72FfUyanb6aOqF+Bjm5QfaL6SRmlXYu5TjM4WQ
	aquwp+Wu+G0HKbyDfnvGfNXjljLYG5m8kuZweQTCRir9jvnvUw30BOIF/c09b08ATKA9vyLzleT
	NqfBK0oopRs9cNUTdY0OhI9ns+xB6AcQnP6fPtbVd30MPpCDFVVMDzwikI80tXw90QwSWa3pRf+
	TJ81Qss0yOeiuzMv/W0zWCEs4v1W4c24UGBm4P+zYFhhOQ==
X-Received: by 2002:a05:6870:55cf:b0:48f:e0f6:bd64 with SMTP id 586e51a60fabf-4bc871c5929mr30005833fac.53.1796057115954;
        Mon, 30 Nov 2026 08:45:15 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:15 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 11/21] ALSA: mixer_audient: Add integer range checks
Date: Mon, 30 Nov 2026 10:44:18 -0600
Message-ID: <20261130164428.2930348-12-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

Add range checks to integer parameters to improve error management:
- Reject out-of-range write attempts with -EINVAL
- Prune out-of-range values returned by the device to the range limits

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 4b20db9a82e24..433bb5479d8ef 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -44,10 +44,10 @@ static const struct snd_audient_ctrl_type {
 	unsigned long flags;
 	size_t len;		/* datatype size, can be 1, 2 or 4 bytes */
 	union {
-		int integer;
+		long integer;
 	} min;		/* for booleans holds physical int value for false */
 	union {
-		int integer;
+		long integer;
 	} max;		/* for booleans holds physical int value for true */
 	const unsigned int *tlv;
 	u8 unit;
@@ -425,6 +425,12 @@ static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 		if (ret < 0)
 			return ret;
 
+		if (val < ctype->min.integer)
+			val = ctype->min.integer;
+
+		if (val > ctype->max.integer)
+			val = ctype->max.integer;
+
 		ctl_val->value.integer.value[i] = val;
 	}
 
@@ -448,6 +454,13 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	for (i = 0; i < hwchan; i++) {
+		long val = ctl_val->value.integer.value[i];
+
+		if ((val < ctype->min.integer) || (val > ctype->max.integer))
+			return -EINVAL;
+	}
+
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
 		return pm.err;
-- 
2.47.3

