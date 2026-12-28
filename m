Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450104;
	b=nLQNoQSmFgmQiuvSqQwaKYzxSm0IqV9kF4Um7wC60xZVbtGzXo8hQuefdaJr/7Ic//Y4
	 R4QlNhXfHWYpRam5FNm+IbJSbywaG2BMTI88DiRXViPB4kHPKcpUAlqdrDilMbNoIwWSa
	 0kymQ5VbsSWbvWdnUXwNjiLVHcsefg6jfAx6NVjotyJyvxMZ5F8MIgel/uBZPFwjFMykz
	 4faFAGJBMQPqMWl61T2Cik3nJ+Clhodh9PzwnTuunjXQrP6oFnGUAt0l53TvxCmEiqXya
	 EwHHxuuBfek7dmpBrsqngQAizVmPfUOpG4D569PPPbbep0j9z8D2kf2eSYoKJkBRp9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oUEnHZJM6QB1mKVzhcncgnVbT8d/Nyl6tWtiuvYplSA=;
	b=cWerOBBKUsiqj6OB637OGYn22sUxkWCnI70/yLAmh7i2TTHuvK3A2Bq4i9XAXXTizAlQ
	 eAl1CEZsgIYrbZWz2IfYYB0dVYyz4izYDSMCIfXpkj54f1rQkRpaMNBZ/02PrXgQfXup6
	 e47+1Dh2EIw8MnBe37rrKJ621MFQj6tQx8K/5nqKdIHj9yAiqeHNZRgvaX0V2q3dL03bX
	 jnyJ8sv8XDSF989oBIg18n8bLR70NmjRhBJTofJDQAVdhZbZQC+x7Unhm4AGBPA7mw/Pj
	 0YsC4T/Cof/iuOu+yZsD1Az2kkWcYXqRpbJnhunxR+cadPs7P5j1A29wO96nHtvhARg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tEJkRUG;
	arc=none smtp.remote-ip=74.125.225.74
Received: from mail-wr2-f10.google.com (mail-wr2-f10.google.com [74.125.225.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7F2606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D7F2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tEJkRUG
Received: by mail-wr2-f10.google.com with SMTP id ffacd0b85a97d-4f13d8d6e9bso1789977f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450102; x=1799054902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oUEnHZJM6QB1mKVzhcncgnVbT8d/Nyl6tWtiuvYplSA=;
        b=0tEJkRUGYilqQH786A+5rlnN7HhfHTAaoFmEXzswmrXi3U0UIP/+cn5lcskbiB5xJC
         lnFXMpoMYIrXjyb53J2EkKuiKiy72CVm5EzfZaFOtpcHkqUCBm7zlraINStcMBJ4Hf2B
         5YuP/IxtVYhWMH+Fr6pTUvG/ZYHCKd5EzHJ7MnzLA9ArPIC4q7eT9yReHg6vwZ6kHerA
         btBkBIn3U5NEAV2fWpwH/prXVJYI2sRA56na4iwiOfaVo+sEQGABereaf3B0XtkNThpd
         qhfXYJmAEhT/8NfRs/+2UGhw1zGJ0haM1yyHmNmWXd31EDWtQCQSMjLDFZ18vNEepUi9
         Fu8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450102; x=1799054902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oUEnHZJM6QB1mKVzhcncgnVbT8d/Nyl6tWtiuvYplSA=;
        b=I1uL8StTP/zw3pwie/QwAXPhE01xhK3Ea9vzo2hBWVQnSmZCPYze9ZPih7oaNiWRm0
         GwIaX4TsovSXuly44H0ORO5opXBh8inrHRWnA+Zvd1CqrcLyaWEdb883KXmjq8bcWMVy
         AIyQHZofHjZLzlAC1m5MGQPAgd3BLcNISYMHEWn+Bz04D3h3xCP4ym721+KjWV82TFpU
         XODXlF9tEa7x20n/K95ZBxTMkXddpleLBOKSotY2vewqLN8dYl92oXKyjIgvJ9qAuSD+
         AWo/GAzdJeYQtZf7UuPhwX5QbL/NkKBLLgNFlIzkGEibvzDm1zBNLveS+5A6kY5fiwKe
         Jz9A==
X-Forwarded-Encrypted: i=1; AL+hErGHigADNKDEmmMb73yLoRXvcTwIk2BWpUQ9Da+PaFVdjhXIKhGRDFfG+XRI6mQDi1AAXafm4SAZtMD4Bmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrl1J/WVeff6Ogj5bnR284MU2kJxtBUvakka5yWOzBE3ZnA9lJ
	zlGkJzo2Xl30waRdvhQMOz6+NOnlPszxNhO1kc50N+cVm6nEe/DlTZqR
X-Gm-Gg: AZFdTZcehso4kXQVuWNh6EaJlfyPJTvKdJCzRL7dhLnKXLbMpyPWCPMJNQkuZ/nf8XX
	ATbnHJrv6nUMlaXhtJZnZfD/Fw2gNhK5FU5NCqI1kFlyNVT5EJlRigOQzG6E/OJ5ZXivu0BcCEy
	EQeKtme7OUsI1rmkqu9La+HgPSZ8Mq6HzHt4DOCDRyax7Rp2gHoOlLv2WG5M58EzZshRLPnpNFK
	fezdwO8tB+fNGOsEL6d/MZ1Ny3gCR3bdGSkTRLb7CQAzdcBAnQj3Tp/ZactNQceT0uiCNu7dsIE
	GpCmWZRQ+FyF7Bd2Puxs5KlK7jJun7aAzU+6emO2wv4GXNJFEEeJo5Zr4TL3ParIH4Zlt1V+Dq8
	Dni2SiUtzZAYcL9bd2CMw+KqotFgchm+RHlVQQRCwKNB5eGYvgRm3eHwwqxSk/7K7f+4SvSmQ70
	qXwQNv5UsT6t1XwkG0XqIQBLFZaqRoyZOxXXS2OYhoY/rFHqxmJIjm4Laf3hRMNXRUiWM5oPqtR
	jOzhhiS1aoDVSlAAITJRN4JS8hjgPQd0YhA4gi37kQU6UUtxgoXpEr3XKlkWm2roAXMGraknaIK
	KHlAmY2dp+JBevgYzQvC14Wnoa0D7bKxS+lOQxLac5x04j2JKHQUR/xTey0wdOv+82ECUbbcS39
	NBD0/YBDD1H108UCpHgQu4/Jdt40zh2xaNw==
X-Received: by 2002:a05:6000:1843:b0:4aa:812f:4cc6 with SMTP id ffacd0b85a97d-4f00dbffbb0mr31047937f8f.22.1798450102284;
        Mon, 28 Dec 2026 01:28:22 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm26627255f8f.5.2026.12.28.01.28.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:28:21 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: zhangyi@everest-semi.com,
	broonie@kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] ASoC: codecs: ES8389: keep the pin pulls on power-down
Date: Mon, 28 Dec 2026 11:28:20 +0200
Message-ID: <20261228092820.3731118-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <03d601dd9678$8f217780$ad646680$@everest-semi.com>
References: <03d601dd9678$8f217780$ad646680$@everest-semi.com>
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

On Mon, 28 Dec 2026, zhangyi wrote:
> Regarding the I2C address responses of 0x10 and 0x12, this has nothing to do
> with ES8389_PULL_DOWN,
> and we do not recommend modifying it in this way;
> the cause of the address error is that ES8389_RESET is set to 0x7E in
> es8389_init.

Hi,

OK, I'll drop patch 1 if your fix works here.

It's odd though. Replaying the writes from es8389_remove() one by one
with i2cset, the codec stays at 0x10 until the last one, 0xF2=0x00. Then
it's at 0x12. Writing 0xF2=0x7F at 0x12 brings it back. There's no 0x7E
write to ES8389_RESET in between.

Only writing 0xF2=0x00 while the codec is running doesn't move it.

Is ASDOUT also the address pin? That would explain it, if 0xF2 turns off
the pull on it.

> I can provide you with the test code, and then I'll provide a patch to fix
> this issue.

Yes please, I can test it on my board.

Mark, please don't take v2 yet. Patches 2 and 3 don't apply without
patch 1, so I'll send a v3 once this is sorted out.

Alexander
