Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077559;
	b=CdT/Tc2LEGAM3oEa2md0lQBHuxUW4pbvRvQzU41RT9lN1y8kHAS52ZWF0IyVpvXaxmdp
	 A4kllJ1zYX2NB+54LSge/vbiV07bcC+kxrPigHXQqS0kkPeZMN4rRJ7gCnA/5Ce25/v5A
	 bIwHHH6nRxF274hPuHZrgwvfh5WvM7p+7Wdkualae06erBTcrOvbrZeu779R3wkC2sBBN
	 zQfHTR8drp9Fn0SCLbj57kUFmvc2FCOScAe1tbZQj1etsHqh25Wz7RBGaLSirWjapgjsA
	 eEG7rGIKaCkbJvZK3o4XqjtCm1+0BrYP8Bf94ERI8g6KGwlECrtjyt/570mA6RbBZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2Pzj9LEXcBdju7/iLR73JcbRnyi1taWbqqIIrh0RvAw=;
	b=BiwkLZ05emiTIid6na0gyo0tN8pRi1uqj9bX+3owb2XqKBUsAig/ZQA0l07GcleFAOS2
	 EdXyntRNVqo92Z/oVsFPuN4m3Ut6luPA1fJP+L3EntYOtOvFLf5Bp6PCOQUJwjZowtnTc
	 MZ30aA8KpV56DdnTrX8zpw8XWXbsDO98OVpvE0jHKKCP5eCprSBzpRUCbmD1YaO0vEEU3
	 Nn141NLFxRPlWIdJjLvFrjqcq6dozWBP23Kaye1VUVZrmEPR4eMhJfOAJd4aeY2Xh5Ykg
	 Y0BrOfm2FlBrBLevNgV7t+LlKpONk+fvNTzH6o/0M1POwzNFRXQx9DWD9E2H92RFO+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKA7yL7a;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8FC606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKA7yL7a
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1979229f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798077557; x=1798682357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Pzj9LEXcBdju7/iLR73JcbRnyi1taWbqqIIrh0RvAw=;
        b=TKA7yL7aLteNq67uvqIb3tk3YnXkCUSvvhRrhrWB+p0SzNjPjRF/T8IfwY+9yzcXf8
         m3QDditNVcgje6mHUPL6hMvjbD6iuOeHN5E8i136QKDpBrxiROEOpJ5USSfB+AdkMiMc
         g8VVjPCSpcbtRXvPyjOC4NeSKIs1xPBsqsPMSDhwXZdSyGqt6IRcY+cmCQWGYwdB5GlS
         DsjRba09vY72ZJnmsvuef5ihC1fOtFou84l0Vz8Imf2Cc83OiSokR7tgI+E28VhAeT19
         P5J+z2VjUl09tzQ8NhUAG89a/54KmUfeBT0sj50amcDu3GhHjcoN0Ns0nEEYJLMFMrtK
         uW4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077557; x=1798682357;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Pzj9LEXcBdju7/iLR73JcbRnyi1taWbqqIIrh0RvAw=;
        b=wNY8IB28vhvML2xjmJ47Y3NwyF+B7E7ecKePiY+cL8FwSmPyHJyG3NUMd3wgFtRNx4
         x9TW4GlC9zs61f2rRAHrPlrsJvQPch/HkNgNgofQZi8AQYjyveR6mQQSqxMnZRYABbeX
         bonjGpbhEgmLVSzsp5Bri1RvTRZ7QWaqea0YD/RYhtL4FWQ35n1yLNisLkhK2F9xT6Fm
         P7mNRMUR1/IMMJI66xpS+Rd2Ll0RqmfnSLEeOgSgiQF/5kAvJ/kiwVOEY964g6si3Rqx
         /tRjNnc4Uet3DfAjdjzhqzmSanCJkBM/v19AuLuE69EvIHmdHhEROerjq8AGCz07m5ah
         foIg==
X-Forwarded-Encrypted: i=1; AL+hErEq20eE78UKXZgwMQZZzHha0SLSQOQhc+qz8SGSeoYtQFNCD3HhaD2GgZhyHYapCgJf66kcgwL1g+GSesM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsq5TsZVVi6pvAGT8Eyh0zatsgN8aqgIGKKW0z3BZRWWTpSvo5
	7pmHyHC1q7A3RZcz8H2RrmRpIatMPJdcZxZ3d6GeCxmBqHRUICU9zFsn
X-Gm-Gg: AZFdTZe002P1UwTRcJo34UKlGmjN9O//hPxm0JeYFENyVVHQEXbRCgKkEHsVwI3r9Jy
	jyRHS7Rsbac074C1NxRZMjfG+coeD8Rllbt1I/uA/fRPcz1soGtaRS6SkMwJpl5YfsdDSvsSBAb
	21L+MI7oh9gnSJ4aPbWF4eOr2E8TPLf0JMcZSGPISlNQTFfE/KaQ78wBZFwsVq2i3/rBpgiiZ7R
	9oJNwL7ZxnhN060RVCgrowgptJpkTNpm1m/Sg952e3k2OYuh8Jq7qvvmRyZoPkH8eeDIrEf8tNr
	FfBCt3C+Pw2aMYvoA6Wl3AmzANXBICwM1KheWkZm3bBt9jp2Y7L7wH4Vn4M1gslvFgsS3aifN2C
	TzHLw07LsWrEU0ZAf65rx6hc4/dbr/BJJcvt9mljAAbOyKAjnVUQI2qtlknHwMtjYs6oDmScwBI
	D13DbGfi003LxgzE+dQ1vCyB1oYvg+uvjHu2gOp3uG57EoYCMZFE08fmY1p+0rTkcGfhLLbHCq1
	R/hbFjDPjezMfr/+WxsaLCKBaqLUPJO2Y77D1MiwmrDA4sdAnXm9fJEwicJALS+NSTagmdVf1UH
	jhM0D9bix3q99toZtccaCXvDMevexb2dQkvhObA3LgY4smkQ0AT0gAn1miIgQycnLz4EngETInQ
	Odkb08iQx/AwF7uix4QAUkYEhU53BzXouTzo71NCO2tcPC0NQuQoIiInH
X-Received: by 2002:a05:6000:1868:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4effe8ba48fmr13842323f8f.9.1798077557392;
        Wed, 23 Dec 2026 17:59:17 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm18273532f8f.26.2026.12.23.17.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:59:16 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] platform/x86: x86-android-tablets: Yoga Book headset detection
Date: Thu, 24 Dec 2026 02:59:09 +0100
Message-ID: <20261224015911.1697193-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Instantiate the TS3A227E headset detector on the Yoga Book
YB1-X91F/L without making fuel-gauge registration depend on a
second client.

This supersedes v4.
https://lore.kernel.org/r/20261223231945.1332841-1-mauriziocasciano7@gmail.com/

Changes since v4

- Isolate optional GPIO interrupt client failures and release the
  GPIO on setup errors. Let the client request the trigger type.
- Keep the 2.7 V reference and one-second insertion delay.
- Drop both live software-node attachments and reprobes. The
  separate Input patch handles haptics at probe. The companion
  ASoC series handles codec GPIO lookup.

The fuel gauge can now remain registered if headset setup fails.
The sound card still requires the detector. A skipped client is
not retried by the one-shot tablet probe.

On a YB1-X91L running Linux 7.4 with the companion changes, the
battery gauge reported charge and the switch used GPIO 77. A JBL
headset was detected with its microphone. Play/pause worked before
and after one s2idle cycle. Failure paths were tested with mocks.
I did not test the X91F.

Sashiko identified issues in earlier drafts. OpenAI Codex assisted
with analysis, implementation, testing and patch descriptions.

Base commit 47c288728a64eb14e1a8f739bcb6309dcb0173e7

With Best Regards,
Maurizio Casciano
