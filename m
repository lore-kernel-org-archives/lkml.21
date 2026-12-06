Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575584;
	b=cLNvXEBTmhv7foynRU5Mat2tIJBE4zdxpTgTAZ7BzyC1V2D7MiqZq+u/I6C3wqJB575S
	 QIYM11ELjvkkTgZ7KR91dWO+LH6ZdLe85VIq7EljNTj/alZn3npiT6OqYyYDQoBvmRm67
	 Ig/w4SW0KJmTYnUrqlO76hQV+c59ZNkw7vED0BE0Bne/TlAdeJFfEGVmaqxiY2FGkOXMK
	 CdJlcw39rNcDfj5lxVxUWnW8DsQJhjwmjXVDBaD8NVQcYUJSFmioXHHYMyTDtU9T/q1+F
	 keoIT9xwoEPaCTuyHFbm5usQ9ONx0mD2pi22+FSPT8mEJKu+StyBv/IzuU7Vo+ZeLEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=odNXaPZ4Asw4kkaQbFAKAmp65Ukmh5UkC3mU0mEIyRY=;
	b=3QNWcI1jC2+qrPF4anZLkHewbRIj4rGOj57u2qbrvkXEd21JfhczY39oe3i6XF3ya9v6
	 0KFSfvpbnB8r7JBemnX67fRqKTy+Ms8buEF1pxcBGZQ+iXCACTXQbz4VrPWm6g/TCxbGN
	 WRIanZIICsCP/yR8ADtsc70zbfgd6sA1AzgQOHgVohFtqApLTGrf/0XWMLU0pF5D/Jn+f
	 vrckmYXNG2bh6dx3Kyj6+zS2xJjGmiqi/pEIjmbR/CH1JXNuNUlLHtsa3wYsprsMZskRd
	 i+RPTM3Aj36HU6Ahhm/TqF7s5g/6JcJBjZ/rZ3C99syQYRz4QLxotqb6V872x3Z6zxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BY3uXW6s;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A5F6606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A5F6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BY3uXW6s
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-70b875f6f13so2192617eaf.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575583; x=1797180383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=odNXaPZ4Asw4kkaQbFAKAmp65Ukmh5UkC3mU0mEIyRY=;
        b=BY3uXW6s1JWRtPD1tSv4M5MX7de4Od0K/YssVfmZAIlcQB+NQir83fqVPRUvc4kV+i
         YDMh/F53buHSNjH667HPGztgj8Jz3Kh0utpTConDk6Nk7p0pYPzkAm/7EmifNEj3w/lc
         2R5qVBKFbeT40CfyY777FyU7LWBlo5xs/eusQbKmHw+WdZJjFxXI9jLxBQzo+iNS0c4g
         Pl80V5WmyflJb48+apBy8d4bczNz74DG/bjPMXpb7StT5m5/kJpnxv1gy/MbRmybLpkK
         Ynn5e6ZF++0lmHmw4VY7ELdFOvY0L3doPe2aznlC5iK/nNI8+B/DKSw9XNOs+eWTkdvs
         e/4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575583; x=1797180383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=odNXaPZ4Asw4kkaQbFAKAmp65Ukmh5UkC3mU0mEIyRY=;
        b=dOmqWzfJkcCH2Fn4XHbYgTm5fksnretPw9MUQzxMEA7KzwiMU8FhRfqj24E1v7bJWc
         BTXlJAe1BN7yGcB/A/nw66i6cc6RinlmZOWUxzCe04uUBKO6WiVi1rHIuADHWtttts8l
         LkA0vzssGfZ/hCfI+Twi485NXOCA0C8M7vFCF2SZkWDEJ9FlHt4Y9N+v79IwWcmofqaU
         NiGjNFeuU7Igqok9u+CgfsW2nlpjAAGL7eV0WfTyF4DF3KyVYP0gxvgN4u+tV4DWRoWz
         sVblORrNSk4994X0rV7z4kjbOiSQUsGq073NrPpNI9Xza2whg4K2L8hl1MxY0C45Ldcv
         a/OQ==
X-Forwarded-Encrypted: i=1; AL+hErHS2brm8H/1ucervCBLYaVHpK/E4a0mh6vq9/wlUT5ZtkjUt0sFxtIQt5h4B71Bl3DeIXg/6v7cwCwEPf8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9i9KR6inTDJ9Ssw2uZ2mMp69XOjdS0ZaQBBiBZaEUeJz/E44bR
	SEP8U2tqV00Yq07HxT2vP2P4+1/Cg17ddPIU037HNryo0uZ0G8g/xBAZ
X-Gm-Gg: AZFdTZeZEOjv1Og//3yFRuv/D0b9Pydnbhkm6zzY3OqgXg04xgKJ/fJcNOm95V+G0fe
	CyOeg/Y1siigN3QMI8MfcRqNPrvr2UsT4KISCjaX+uXZGHIgwMMWbb1qgZ7BKzSIy5s6WGlAlHA
	FGZ4mp9EbbXAcTpWn8gcwVZst0Z59fIfV6kGae8V94/cB+qGC5wgJpvb6cJAuahM/Hp5JknPRfM
	atFzNtqI7PbUUbpNVTO+Qrf2saeSCj8rUSI/d/51mxCuqpuSntZHXm5DDdsk0gamfWkvXP1TPmt
	82mjx4G7s//OZ3uAywlHR0wJhJOBSZ4lXFo6waDPy/prtukU4MLSFqprm1RVR80mBCpAWkRTsDB
	YOK9rkB570xLMxzRtLHxCj9SHN4H+fvVfElr/eQWxcL9fiDiYRERVv96TCghsArcg/kDl9kyI1v
	cKj3kMWOWvzt8KcUkjKenCis1R7kPtlnksIvRVJKRm1e75r9kHLTVyAN4XsFLCPIejbEjTB6Zyg
	6xlJ+3MwqIy7Ze8a/89YbZVBAqvkwxlNl051JpVsC9xmujMFHs30ZJDVle0v93Qba7CYRzzct6m
	fxC01WFmxjEaq4vdHYgXVyK1w27JbLKVV9M4Hh9Wamac07E=
X-Received: by 2002:a05:6820:8594:20b0:700:52ae:7e48 with SMTP id 006d021491bc7-71bf206bc74mr4445113eaf.47.1796575583116;
        Sun, 06 Dec 2026 08:46:23 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:21 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 01/21] ALSA: mixer_evo: Remove double end marker device list
Date: Sun,  6 Dec 2026 10:45:45 -0600
Message-ID: <20261206164605.3509988-2-mrwillporter@gmail.com>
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

The evo_devinfo array accidentally contained two end-of-array markers.
This isn't harmful but not very clean. Remove one of them.

Signed-off-by: Christian Ruppert <arc@gmx.li>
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

