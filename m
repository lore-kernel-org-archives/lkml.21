Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028729;
	b=LhPFQgNR53AVv3A/RP92Adh7+zgvfIIuGRN+mtWHBcYdZZKTM8c89/hHaejV1aFi5on0
	 YhvojTb9D0TI3v+HZAFtLBl5Nb6wWb4PVlGJMJPTIbGwkAIrtujZj7UpuAg+93wdR2hCc
	 aYo4ThdQOQYkKZIjuv3bDlcn7+154TGEToQvfh3XYTBEa4ONbEYETiLcT2wKch7NtCk3f
	 +jPWKLm1nJVxmDKMe4oUFQOTP7oPiivkuMQTqMwpOQQxCSRmiwz901rzd1TsAcBdVjZo5
	 /N2PO+ghyAl6ckJRNzRNuvELbuZhPnyh/hn42G8jnDYOvow6NVQSR4teAKR3oqF6/OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
	b=uvOQZ2PnbOKNDzS2rXGA8AwX0K7TpxnMR97nlSVP/B9O8yZmMPSyhnDUAAoUfM3YI6OZ
	 5b+Jm7x9ZOF/zBPIiH3s5CrTy9+H7RXh1lZvSaoFtwuGtIGNG6/86zZHrsIeogD0haO3a
	 8Hb/iPqMoI63UtDrK+Nsim3OVwdxSk7zSKEqE0DrRyVrgDYc19no+BwcqQqbccHwJ1oVL
	 Qy/z3Zj1x7ddu/Bnv5sXvbVgNmA2MZzPTFJoM+Jz+fD/D9UAVeUsxMvzFyIY+XfS+XFJB
	 xkyFCph+AVJ6qHZ/Ny95H21O/bEINhiN1x/wNrx4dWlBcutAUflUqb289CtNW9PXGBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGmRTYQI;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8214606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8214606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGmRTYQI
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-385c497bf94so13138050eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028728; x=1796633528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
        b=OGmRTYQIVF4UQERuSpH/nBnkpBXnWvRyIYcGN1ZJ3LMFASQs0z1CIoMt094D7/5LGL
         uACZIiLC4dekfm9eImIbFGnK1k/qKtPM9514885po5WZLeY61ZWhdW8NK+kkUGRcw3zJ
         oxsN0mw1tHNDAJCwKDaFwaEOQqCYspPy49V1DuAZtiRuwstLUNZxU4yxAUYdc/6tO8Sy
         VHwMrNBgg0hcPGdYdU5B99P0r7iXPsFkTRJK6aYftzjdBN1GSpejwehHuK+v5n3Qqr6V
         1wp1XgNazNZ2Uh95z56EiDN2UW/bC8B+xB7WA3bw93fgOrJRq7vUo6l0y7xQllwgTsUl
         FkyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028728; x=1796633528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
        b=aZNZcqkAHqYVudZ2wiw/db66a8+P89HvqDh+oWHn62g9m2eaA6c23OXzhWXX+0Txw8
         chxhGF2L3Qr36XcFMEmnwa23RcYzkOxKzObvqZzYZcAmqtJiVQ2AHCcYkU4tPKeb+HiK
         5+H8LQZDeQrAGurfJiXhIc3wtCOkjMXGlsma/+jNb+ykIjlFZ28GBgrhDxiEFWeS4nWZ
         HftiWExa0KHj97Ar9YVgEoZ6BmhQ+465S0b6K0UQvx8+mJvZAAayH56GdXJ8fkTqfa+i
         bY6dTB8fz6Ho98GgzBCY90nBexiY9KVs0GwPqN5JXhqxPdQRAOWYcplKG4Bp0rz7lrje
         dwAA==
X-Forwarded-Encrypted: i=1; AL+hErEgtqBMGBvhoIar5IFOjqEkgp5l2NzCqbDnrsuhBzsAP9/CR52qbmLOeuHjfFto9xxxxIFo5TuxgNF9vhI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zxrc4JI0sn6D2+VoAPsZMC3C6sm4lP0TiK12u7oscb7hx11Vy
	3LgdYIwCCnCTaAqtPOt7FZ8eB9bo3nFZSKjdHA06xX42YVSuvA0RpoI=
X-Gm-Gg: AZFdTZdo1vcrNTqN6A3J0oNM5AOa8lidaRrmjlXmeHnYKYUiw00kqq7ql3mK5YwsRN5
	PUsKU6wNoEneRB7YFroUFPaW6wq5svt+T1r9NlxMxmmU+5kvQnBbNwNbYdsWIFCA0Z5eGKUdv0l
	dx2+BkiYEDesvPd9c1ibZz75E2ABBDcaqklL8GEaKcHbGJTxGaQKcxjsdno1v5jg1MvxDsGmSC3
	Ob/pHU/ioo8tBIxCDRK4A9mA13vtl9shotDk2qTx4K8RBdgw03CNOICW+hqZQpF2C2xqlY4BHai
	vb7C2n1CZ5DnURt4hAEitlQ6VSGKSX7ZVhYAD9ietAz47TJRLZHQjGHfCpad79AMce+MRM5d/0N
	l4QfMr8qaRNcagBF6P+wz+/fuJyyQMfM5gdvHz5H+q8zrmzRwvBYiYTzel7IAtmSmFOFDBzh8WS
	TxffgNfXAVZ/IRxG4llAchaM11poPdMZu9P2FPHIgcx7SPhJ+g3zxseQ4aIz7s1dehCrmGg3SfF
	nwqZV5/i2JcuHMHinqdh/1E3eEfuCQKaVbMpFX+jdxL5awE+nIRy+h7e80OMdp3SKxHk5y31ZKQ
	D/6kSD86oUYIqP0d2WKIQyxmP2qwTXy7eJ4i6GNvkufdIdogSwLX1ZPRTHNbzIXXaiL3WC0ubO0
	DJ1yPAgt+Tg==
X-Received: by 2002:a05:7300:f0c2:b0:386:688:7f25 with SMTP id 5a478bee46e88-386068880f5mr34131529eec.18.1796028727958;
        Mon, 30 Nov 2026 00:52:07 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.64.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm23975556eec.27.2026.11.30.00.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:52:07 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: atharvatiwarilinuxdev@gmail.com
Cc: gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org,
	mathias.nyman@intel.com
Subject: Re: [PATCH v4] usb: xhci-pci: Add Power handling for Card readers on Apple systems
Date: Mon, 30 Nov 2026 03:52:01 -0500
Message-ID: <20261130085201.1233-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261123223138.1165-1-atharvatiwarilinuxdev@gmail.com>
References: <20261123223138.1165-1-atharvatiwarilinuxdev@gmail.com>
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

Hi,

Can I get an update on this, please?

Thanks,
Atharva
