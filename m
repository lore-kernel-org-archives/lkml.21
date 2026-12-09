Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841262;
	b=T5KBluw1RFEs5eH7/dRQvYQzGQTmqGe7FeAr3EO35h15OA8cfYSeA7srxKoZqGqCpB3e
	 xIvPDt1rquCpkCtPRkM5DVk8Ek8bkvqfT6oNWdKA/Lz4LwgqrzKs6M7Ftg1hMAuLIk8Jn
	 gTH96IfsXFipUdw1HXFPKkIItvVN9GCu70v8W+WiG+r6ajoXxBr5TqXMmkhEsdFqQfcqh
	 zl0mK+G0tCAUuqAu2KTQGTk9gnbscgGGI5FhaIHoaXYipUn4Pg+yn/W1ugbwv7hG+LKaw
	 WpLSkCkpThvb5A3f5QgjsSHSQXvPVAkGTUZ7nD1/qWMfNKGlB3bt2JaBtE99zYQCs7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FPM6Su4DcBW/z654Np0ZGRLvRMXZQRFyydqgAwYA4js=;
	b=37g5RXhCScVyAmRhqC96w4s96H5LNxf7iKGc976rXIPmbduHu8gDLPKSWoJ4I74vk8mE
	 3MV/jLfQH7by8JMRx9Ask2JqVUGD50TdOSNuM+K6sD69HRXXXfYKqQTkpBDVG9k73Po5I
	 2gWsNAe25DAUCT3KYIsg7sJGM0m+kQwQ24EFANLthZfmr11xRZp7/jkUCs9EmRzynmrg7
	 hfT0iJcTPciRWutXAhtcaZyskgEkgEbdNbBTZPXutZzDerqFYCXzNtvsCv+Jv+UsMp1Ed
	 sPCw7S2aPQucrjJfMBWHQkYcTq8as8TdqMU7t7N1WZ7Gfxy47y2QfdFWTqjE/eRVguQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i8yh/lIX";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2CD606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8yh/lIX
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so12163525e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841261; x=1797446061; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FPM6Su4DcBW/z654Np0ZGRLvRMXZQRFyydqgAwYA4js=;
        b=i8yh/lIXQTfQg42R8SvGS+K/X5EjbuO+4d7syoOzXFzSm3RSaCmp9iTC2hCUf89PHt
         XsMrG7jIwAOLna35Jv5o1GSEWnqqn8+U916oxh6nbs8wqgpxZ70yMKmV8Iw5aGcN3BcI
         V17gJtjx6GwPj+G0RBBQOWvkNUDQ9rbq8UwupMp/IgKapz60301Ky7IixtjJtsPdnoZd
         doCgXqVApJNYHZZVZoSkltS5zxY1Lr2NkCvXBnf5j34bXiu0NAhWoocx5rnTPt/uN5zV
         JFZvEWgRG2iB87vBSg7RKzV5Snn5EW+bo/xFYafinNshCI880dyFVgK551i2Uen8plN4
         2Krw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841261; x=1797446061;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FPM6Su4DcBW/z654Np0ZGRLvRMXZQRFyydqgAwYA4js=;
        b=yrGJE0GTEV7AAivJL3MCHa4fisDmmB8BOAm5F6nBmkVTQhPav1dDdts0RkdmROv4hF
         eAk/c6BLoQ2ghrmX0VPJOE6P2jVWIkSbY7ymD9OyjSfOFNlT6l+RUVaHEdrq9qcZFnJS
         P+4ZfJUt289byWQR6ILK691hSiLfYaA4cKzUfW/espQSmWBSTjENUlkOZJFfJNGAQ9Ma
         17ZS/yCluxXjom9xFM0p25Q3UkdfJsTAcZOiQwBzeTtJR9kBPRV8z4jR2EKVtSpjbenf
         MKvYJlxoofAD4QTI2XISSs96w+b6JQWBsrjKXxAR8TxzNq+tWAoxYLTnA+K/tyxe7ELJ
         2bHg==
X-Forwarded-Encrypted: i=1; AL+hErFy0u2B2QMMUcJtqhv2a378bX4vBST2mGBVLTE/VVwzaaEqvXSx9NovLHauyN1NtJuxrlVtsNJPVtOt6oc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MeFTl49yqYCgFQf0EQUxF3iwjG6lRrb8EmM5HrIIo2wmBqwxZ
	Eg8aB1W7Z4c2F+Rk3K3BoWMSI9cP8pwBAwIs78yzbEaOPrH3Cd9XSvLy
X-Gm-Gg: AZFdTZci0QTelHJ5MIIRS0vzvU9p2hp0DKdLIKCYMrdUFZB5nUFkRSxbciG/8lo1WF1
	iz5LvKhgoQAYBkp1kyu2iCTp3cCTbaDnPC+mJeOWeR2Gg3Ea6WXAKBn2oHT6W/YJZA+GK5XhrbB
	g4VSeJxSWeOBKxfPObWxCEpehm+njR4cEAa4jfCNqn6NiXtT5XzXt7OIvhYnr0XQS1+YjjYn7j2
	wt0cCopMXPJOjA3rIMU0GGSZEIRjfhkCx13fxfY3GOAIzsujbhUDmcidX8CecGyYGp7kJDdT6au
	YWgfA5Nt4oUEQ4AkKTRpz/5H/lFTB0bip5fKiQ7oqkMGiytXXzSAzBSYV8i0KUP+aBIKTMgqbIR
	AutwZQ4gtU0Vf0kbqGtifdwd8vr8ZxSM/XgcUAEvzcadfpwtWKX0o4xJAiR67Lqq8juf9gXKQg0
	kbvxd6D9ae2gJcKYnxIBY0Sq48VE87wFh+xuL2vzvB5TjEvHiZ5Vy9AweKzRA9sMnc5Ahc65KKP
	3fCggiuvwPu/YOGhhHWHiD8tkhYufkVcK4SY2yUljzkfEsZUUWN6bF6OvY4X8tg8pvSdaaKIWrv
	rZOKGrOf2WAzUiYraoTW1swfDIaNWccyd4Glqd06kOU0/7HLcxb+2ofFL4slJBqss6dNPk/Ooyy
	nG/3j1I3KlY3I5onUicOH0Wlv9TPYibf+xcpJo5mKJnUtiWabbenBwdR1yQz5W2m12Q==
X-Received: by 2002:a05:600c:8b70:b0:4bb:e92c:b10d with SMTP id 5b1f17b1804b1-4bc0ecd648dmr70415745e9.2.1796841260786;
        Wed, 09 Dec 2026 10:34:20 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm7979981f8f.44.2026.12.09.10.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:34:20 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: surface-hid: support keyboard backlight on Surface Pro Keyboard (045E:09AE)
Date: Wed,  9 Dec 2026 19:32:44 +0100
Message-ID: <20261209183246.316058-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <06ca6c0e-ba61-4ac7-900d-8f4d588ab4d6@gmail.com>
References: <06ca6c0e-ba61-4ac7-900d-8f4d588ab4d6@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Max,

Sorry for the slow reply.

On 03/11/2026, Maximilian Luz wrote:
> Should this whole thing not be an HID driver? I don't like the idea of
> hard-coding report parsing here.

Yes, agreed. The keyboard's report descriptor already describes the
backlight: feature report 0xd5 lists the levels, feature report 0xd6
holds the current one, output report 0xd5 sets it, and input report 0xd5
is the brightness key. A small HID driver bound to 045E:09AE can work
with those reports through the HID core, so surface-hid stays a plain
transport. I'll respin it that way as v2 and drop the changes to
surface_hid_core.

v2 will also address what the Sashiko review raised on this version:
locking around the cached level, not stepping the level when reading it
back fails, restoring it on resume, the LEDS_CLASS dependency, and the
teardown race.

Thanks,
Ramón
