Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186415;
	b=T8BmTg/B6dJJgBEM2t+WGrDv8YoEukhRTuRMyAbH+MLH0M9ea75uJkX8cSPmRt7kinwY
	 PfkMPTRiZaOiZ3UFrmKDdnlQKVV5dU0xfAACJDtS4FH+byE1PNw1AE/wCorFUCFXwMfA0
	 ITwQgcT0GaBVs+3UtXdiv4eQ3mvMRYiFz6hsfe2OCHnR5mJJS0MJdBCzEWNLU/LcaJcZM
	 6ckYa7HHIVDOJ+4zsj0RKDXuh6dMkpwkw/yc/IqAjJ0jYM13m6MrA84WTnFklxY7AKm3F
	 UnFwkQaeIOeyiaZH7JGRy0lgbdt/Sw1nmyt07BACowZ+howIqqbqxwjo4wHJF2BDKVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xxdm9KoSKDX6sa5bu9+tNXqj5UuP4Gyx2QCFzIs7E5c=;
	b=M8t/EZ9iShawR2KTH7XfVLJLwxqBLlMTj9vAhQfQ0T8A2SVbp4ieqEloFKM+TYRMjmHp
	 VWo9kpxFRO37PhmZDP3zUmCxGB8HV/qU/jYu4S3+YLhL2dd2AjyZ1V1JsBLF3Ueb0b0y4
	 AjH/oMRWohZ1Asf0woQm5qammiWavp3eDFwUkfZfLe38JLSMCMCAWXB/tlbA75rwA1Uky
	 uzy4CXJuS+1XyukNCm17A2VWnesI6FBir4oqNDr45V65QvCMa1YY5SBjXXqpJbazErqlZ
	 R1IjnNaJxbng57xCFPXIuffdOHmgSQimXQVwNyyhsgV8AwnPlEQWIuAfSSio6HZgrgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+hUwiaB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BC5606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2BC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+hUwiaB
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681ead3b7d8so2992697d50.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:13:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798186414; cv=none;
        d=google.com; s=arc-20260327;
        b=YpacyV8o3sMamsDNBAqG4Z7i4mOXYCAkSx0JPcvUxW5XD0zIowl3z80MOh9FQd2xjc
         57hxiUpZToGwVnkhjBGCmnAHBhnlt/72fPrf26yMuJXzr6ZKp5+6NpkXGr4yoZrFChsC
         jvGPM/c8hSZ8OFJYg7+5UQfRtImZ0laj07/N4TKr7rV21k4NcooZhI4WSQ+JC1YTkGG5
         V9R8BHsRmozkTSnWUA8oNshuGp5QdAfAzNs6qvo/i4T/sfW8czTDZN7zcc4DPpRVEzSz
         be8AYaYFz+oBZlt3FjTTvwwy8kOql+cDvRSE6XPur0Q0t4zCR8ZLTGcLg+YwGrbCdc52
         7L5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=xxdm9KoSKDX6sa5bu9+tNXqj5UuP4Gyx2QCFzIs7E5c=;
        fh=YkGiLFtQXGBiBta6TFiD1sNmWN1EYsYL5gWJCLA/uYk=;
        b=KRCDfnRalVtd5v4dfl3CcB5ytXgWlreuOASN8za8lOVzc1u93LvlxWIrjUHrvAxcpI
         i39v32rWEhvlMbWGiwLJGB/9fIC+FDDZPjiPzV75m3B4/Pj+8aYl2C7rUtp0sUWMb+D1
         X2h7K/LqCb9Y9sebGFQ9uQE2Rilva+Fg6GXLqOthst41GTNj1KRMf9L3jtiASkj0tEJs
         T7IYNRN/TnxlKvXR75BJL6BPDLw1rILgk5S3sNd87ZbYfrEW7w2z/BNRWEMWucWikQ3E
         U5w0MCVO3/4bIwlFQALH0gGtZ8ixcErh6vmzibcCdVHPEbEzj1OFNTtckimaCYpwsSY6
         ElwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186414; x=1798791214; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xxdm9KoSKDX6sa5bu9+tNXqj5UuP4Gyx2QCFzIs7E5c=;
        b=X+hUwiaB9IYJ57jTDCWIkSFDYHkdsQPi/cOOLZJ//ei1LZFnxSsx5SsL8rMuMtLIyk
         wsxB6O4hFTt5O5drI/1ppXwCpgQlCWCzXzIZPazVlk8lOw5qjGSAs29lT5b9qQ1/isko
         BodawGc6I4BlhkxwMPqXzSlR3GAYCUT8aZhryaG5qQnh6Mc45WEzUJMTB3wV9JoDmqnZ
         wvMqvIh/j/kMjbohpHYre10vTpTGNQtlOt+3U5ImDi+uzIWiQJ4DgcOPqmK1EF6uYPQg
         5hHNaeneu+lTFQ8/GCFox4jOJ0Jg7opHtHgNRAKfLIj9zzH97gcAuFH6qhyOT6cbOLjB
         z7Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186414; x=1798791214;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xxdm9KoSKDX6sa5bu9+tNXqj5UuP4Gyx2QCFzIs7E5c=;
        b=zkTFy0WmuaEWpl5DCRqTE/16pSmRDLc8NapfeV3xEyNT/BCESRtw/UXnampwNSqhBE
         jS7u1HpVYFqkKE1lXooeTof2Q0WCu4+bTm4Ye3hDwPwwwnc3BbWruMZUTzlqAJy/HJtf
         JXCFwyKuUudZBFwwGIuNrfPXOm2R9z2MD+FvXhT6bMyJyiqj3YabSjnweLztZOQCCHCY
         I5QPJqYlk2yx6pIy/B6Gglul04NSaVQk1ibuwUmtep9UfrwN6hP5QfJxVDADpe1inGV5
         rgpxPxXQbMDWp07cINePJw+pZhJpKT4KXbsvJjabwKDVXqZ0vjszdARR6sAjgXgzg63a
         i1yA==
X-Forwarded-Encrypted: i=1; AL+hErH1nK/eWY1Iq08JqZn8w2t2sCottO/bFVtM1t0NOiJecWvCP5GkrUYK8WXkDusmy9f6VlC8rrpbRIeioL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uECN2jxs2iSuIXWfba36JMT4se4ejQN+oOhNtxK0d0n83XRjF2q
	wDLZdmqkOg/nXZ5TmGBJOoeXMhXGTXxCW3PCU6zpb69TRe6CaYfURW7+YL2Xaab5YrErZo0koPj
	zOhcb/C1akHIWswfNY6pKMJ02KtNdVb8=
X-Gm-Gg: AZFdTZcQOThFL2kfxutY1uyQEvtH4ciDXMqHk5PojYtqs/WdQ9sK3729KovUOm7vNP/
	8Smfr7lXH299wkr1o5EVI0HPxycEocOWrlS9a+vmoQMgztUGpT5XUbQ9bIwukGUT1BrzVOWMepZ
	xjWnmrymp0eoWr7YmBzTQqfHN5GIHv3+HlV/SaT1BwkqKNqlsEOFX3VIk26FGOqZX82qucQLSZn
	JeuOHDpwiK7ruWi6X2YbZqS7zbo65KrYMGTxSsX4Vkd+d4U7wY9BSY/Iw2kurO61C+vy/p5jJrM
	sbiKWcyXPDTeYM0kTulwPGEaUN2hMZVnLT/oT1lrUe7ytMsZZ0E1Nn2d3FXATq27wgfC0tQHAxF
	TWYJm/JcdQbQrANLXzyugOjIvU1Ojarh9oMXj9ZokeitM2JNuDbq8hNNrFL8=
X-Received: by 2002:a05:690e:130d:b0:680:cc34:5325 with SMTP id
 956f58d0204a3-6820eb21961mr2892376d50.55.1798186413734; Fri, 25 Dec 2026
 00:13:33 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 00:13:32 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
References: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 00:13:32 -0800
X-Gm-Features: Aa3M54quUdexPA-FtDXu3RSj0JvRfXToeltnoyVU9pDg8BE-XPGIR1kbD9E_tnQ
Message-ID: <CA+gYdc2R0grbZtjg3X7n6YnrqvNt0EyF5wBYhwN4e75oc6idSQ@mail.gmail.com>
Subject: [PATCH v6 4/5] ASoC: amd: yc: refuse the ACP function when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

An ACP6x function is present on every Yellow Carp platform, including
boards where nothing is wired behind it: no DMIC array, no I2S codec
and no SoundWire peripheral.  Firmware does not say so.  The ACPI node
carries no consumer description, and the _WOV method on some boards is
a template that unconditionally returns 1, so the driver cannot tell
"present" from "used".

There is no reason to initialize a block that no one consumes.  The
HDA reset timeouts seen with the function bound on the boards below
have a separate cause: an _PS0 race between the ACP and HDA functions
in firmware, which is being fixed in the PCI core by disabling async
suspend for the pair:

  https://lore.kernel.org/r/20261016135042.44914-1-diogogsousa@gmail.com

Refuse the device instead, so that nothing is enabled, mapped or
initialized and no register in the shared clock domain is written.  The
PCI core suspends the function after the failed probe, which leaves it
in the state firmware configured.  Boards in the list keep binding and
registering the DMIC card as before.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/5529
Tested on a MECHREVO JIAOLONG (rev 0x62): two s2idle cycles, no CORB
errors, onboard HDA and playback unaffected.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index 943ab3e304fb..01c2b2a3ca04 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -181,6 +181,17 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 	}
 	has_dmic = snd_acp6x_platform_has_dmic(pci);

+	if (!has_dmic) {
+		/*
+		 * Nothing consumes the ACP on this board: no DMIC array, no
+		 * I2S codec, no SoundWire peripheral.  Binding the function
+		 * would only invite acp6x_init() and the shared clock gating
+		 * in acp6x_deinit(), so decline the device instead.
+		 */
+		dev_info(&pci->dev, "no ACP consumer, not binding\n");
+		return -ENODEV;
+	}
+
 	if (pci_enable_device(pci)) {
 		dev_err(&pci->dev, "pci_enable_device failed\n");
 		return -ENODEV;
-- 
2.98.0
