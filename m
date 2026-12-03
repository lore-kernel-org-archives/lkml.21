Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287913;
	b=cJVno4EiRT69T3gBJ61CmZFvi3LmQAW0kf/Dlx2GQkW/20PtCPZilm3GjnzBEqGfliQo
	 kg8+Zkxn+igNC7JnelvQUeUw+9K/zkeYWlU4ioCQIdzQf1fPWpux8ZzBpaG7h6oWdzXwN
	 CwUva1XKr/VDfwA2xkirHcvixJk2AvF64Y+tKxwMM6Xuqbi0kQe5MB3sCEwSQn1XZqVir
	 wFux9vGRztWiV9zL2nVzPTOoro+57h+5GCxKEV7aDuKcf2ewA3LNqjL3PA3UbyLQRBHDY
	 O2AXF7774cB+6uLfnsIK3bE4S3lIDd4KZq3oQ3gIeOOsftBBl0nHDiILXqNgme3XgTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+e3+rJZ1utwSZ20a/519xql+jvpbb3LlgRpBaywiook=;
	b=RuOjtj1ibMsSA2c5SXfuJ91Ws8HvMChr0aWA1mVrvusbmh7nI8fb0xPZP0osfknBD5ZB
	 7W5chxzBDiJ7zzVBxRKXzHEwYs1tCq6FMk5E35nOm/MaLF5ofVOCAJOxyxZ1iNDWpCQQj
	 kUX6JRyTPdhh99W7vF+Jq0unKiIq5iYMi8FqKsw0XggjPrNo2PD4aEWydCt4kdlQ/VgU4
	 pdwWWLcgpAvF36EBTCBCPXfcvvNj5lkrdSeoux7UjYzZFU06Z270i6uNgLTxM/21nG2IP
	 TbogHpRvk9NXqy+/kGA+KAL+m0wAp8u9WXoA+C86CZKRTFXUu7X9lShK9vV5ONb+9Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VXvWR978;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472F5606A339
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 472F5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VXvWR978
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso169739005e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287912; x=1796892712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+e3+rJZ1utwSZ20a/519xql+jvpbb3LlgRpBaywiook=;
        b=VXvWR97800mVvzrV9s6iHt10QbtmQO7/Rvt9eXrKUiVp0AglPx4nXRwnM4cM4GHz+x
         ktykLIWzJRf7oq5+LX/2PRK/YFFp7nFa4DROBCQDx0EgulyGtJ/Ao2WEJuw4BG8aTDsD
         TvU1odP2IUBdp9xkl2RZ5qmbSDDfQgV3ydslA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287912; x=1796892712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+e3+rJZ1utwSZ20a/519xql+jvpbb3LlgRpBaywiook=;
        b=INQcJdyOUKUXpKxWLnr7e+3XXlP90mUHdmNhJvifj76NwWLOAHYXmnX3p/ZQZJx0Cm
         PEKkdChXPXUs91taqWI4Dr4MUJhjoNDp+/dkpuI7VrGTuD5eRV/xHzdyOdSU0lOFXs76
         tRU/eXsby7/+1aR2ViCIv9lFmorOr60SRPJKfrNxHX5rtHF8UCwvQFZQx7U4U3xeiD7t
         bw9Lo0BNjTBgaO6W5imNXmgoItQ6N1rKm/qNQzseY9IWUMVj3tDrygVDvspRosusXmJJ
         7ZU+aKtzNfjI/jymyn4qxkXpWUxDZBvDUB5pek2LZqAUFT2qi7SoJkI6Zdc19lrMcO1r
         09ZQ==
X-Forwarded-Encrypted: i=1; AL+hErES2SUD5dEwr/S6AFE/QT0H5udrrg05ylSYaQ8dfU9skmFDZ8Uqzpz5oBpLu/CRDe7jy2Uhnjlmc2fp0JU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6NoZFdX9I2NfBL8F1bf7UCth8kz62wcDy6b+L0prglGUnREG4
	7ESVX64kmkis2/Z7EMWRzVoYPzy/2MkncMljwJr5Td65xEhxQi4LwvMBIk7RXbVi6YA=
X-Gm-Gg: AZFdTZdYcIoIHQgSgbF1exBAaoD3QlKGj6kAboobU/YePOM60uptZGaMGSz5n9Bl8xV
	K8YMQDHLiiaCPAvugh8xcTGZSf7FBnYM+bMIkFm5EfS4kl9qzrqnYzN0mQMbWAkH2vurUbSE081
	nTSdowi3RvaeQwn40O4ntnMD8eyYQDMl8mJuRcfiQqh1kKJQnumwrqhGQRqlgjX7vie1+Xumh1O
	J9Jc5rH2dB4fYmUWPpn+W5wJDaEI16EeqaoZAs8rj8NEo/stFol6dwOR0ka5kzZWinZSJm/W2u6
	buDErTl6zTyeI00bAJ7k64KrhcyIm6yJX0DMhrr+PswQW5DcKEy7JLssZl1/nwVpRmX2yoR60Vt
	uFqIiy4DDaqEeFXTOdT1xhw5/FNv4c2GqGkukrZovxNNNrLRb2KRi8xGfypSiPy4FCYLWuh0kZ2
	gu1VPaCxfb1GrfUF/+/4iXrQvzcCJPSaGCUoCHpxozli7cSDj4P30CS6gxaNF0ME2igU5h8ctTD
	MGLsHt8VjSY9As7TdqYWGx4KBvmkWm8rNvJ/tNeljVyJHYpY+iRLqZ0CVmydmnduI5j+POUDCuP
	4gXbHcnEjYDHkjW1cegqxnqLjULlrLIfm7w54rzda7puwuDsgim4fPZVMCseA3d9fPscngcxMwS
	gIJV6kD3LuA==
X-Received: by 2002:a05:600c:5487:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bb88813157mr842168775e9.26.1796287911835;
        Thu, 03 Dec 2026 00:51:51 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm80450783f8f.7.2026.12.03.00.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:51 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:28 +0100
Subject: [PATCH v3 1/5] ASoC: dt-bindings: Add ti,pcm1795 and ti,pcm1796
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-work-v3-1-e8a96f1c44e8@amarulasolutions.com>
References: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
In-Reply-To: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

From: Michael Trimarchi <michael@amarulasolutions.com>

The PCM1795 and PCM1796 are cost/power-reduced variants of PCM1792A.
Both are register compatible with the PCM1792A, so they belong in the
trivial codec schema.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 Documentation/devicetree/bindings/sound/trivial-codec.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/trivial-codec.yaml b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
index 9a35dfb17349..a24a21c855e1 100644
--- a/Documentation/devicetree/bindings/sound/trivial-codec.yaml
+++ b/Documentation/devicetree/bindings/sound/trivial-codec.yaml
@@ -36,6 +36,8 @@ properties:
       - sdw3019f836300
       - ti,pcm1789
       - ti,pcm1792a
+      - ti,pcm1795
+      - ti,pcm1796
       - ti,pcm5102a
       - wlf,wm8510
       - wlf,wm8523

-- 
2.56.1

