Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214200;
	b=R3BhHrlZHa/bC0oOCAa7ZI3yuwg3xvRuXD8gtNV00yFsB2xMzgmWpFpQAlClGsasb0ad
	 7GDemEtc78HLn/+aw4xgbyXQ7GwcDHT5Ak79HKKfsEApqgVEL8W1HhbVnLl1X8+6294P7
	 Y3NgoY9joRttDFDzPNFXdIKsEluQfkt/2W3jZ3ePhibCDzV7Qw/5eN7d1BelnlX0iqQYW
	 Bx3ZnlB8YtZ/Qcwo+CHH3j055cL8oj0xILXQSLhja/vp5ZUtpAp18rd8PgOyTN3zEAaUn
	 We7QcE23YMwYbFSyUM4uqm8wPokwkp0TR+RKHr6/ZPM0Q1ICysh9i1+Y6eLeZvGM+Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ypi9TCAfEOVSxwHnUyUrnt9q8V7OMnynvMYk876EJd4=;
	b=19LbMZVjxedjnkeBAzFTmJZa9lGZqFQzXubTBAoIWHxqS1ld2XIhHO7RpQ0+fX88gCDv
	 xAakUmIXm3wTDfmQJ7NAJlxYVISwRoRLEXM/UJRoGdzXiEY9RSCrzVHrisOo501R73W2Q
	 vyRoXEyI8WbgUeXSD1AbDGhKq4BaA7LE8zISVnlwX8JqTPKUBjhscgT2dUjooiLoW/CIj
	 APv+NMGXM7/JrmpsLcI90/jcqIjd5bPS+3oz3clYkqwn3Z7H9q8EQqJv4XeGQktwvLwNm
	 uGi8cdIVc/meLVVEbvs2bGhvZWoCbAkJCl6DGOTU7k5LhsN73L7OCYAQhcjK/XPiQbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpkMGI5N;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492DD606A339
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 492DD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpkMGI5N
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-502576c8b06so152604fac.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214199; x=1797818999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ypi9TCAfEOVSxwHnUyUrnt9q8V7OMnynvMYk876EJd4=;
        b=MpkMGI5NONvuZsk1fcoUACX8PCBmO4YazdYled/AZr+Xddom7ZY0QmT/lcmU0uhS51
         GPNMUTXUPgyOcD3YfCEPK4lZ6Q6IJoEzaGXzWUSrmfxZ3qSITqzKtdhzZBagETrb0jYc
         onlpR069N6ZtplSmYuRxO9UHwApE/OFKPhQMOGllR3+2Yk7RWrw6eCpEXo2tXwpD+MDg
         JCLekvjJeLs3sVhhRgCZE9pftHECgBZblAoV3umboYsXyXW/OGTaIyEOp7rRVHeQIAQo
         oPOPUp6Vq9WZgix/VAQjDxnfzdWx9kjsvusUXv31cp/N8LcUSD/MxjRznT4jQCvTmw7h
         RH5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214199; x=1797818999;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypi9TCAfEOVSxwHnUyUrnt9q8V7OMnynvMYk876EJd4=;
        b=de+ebY3x5xlh4fCeKYESEbyWk2ZO8vWHuylaOmIerJVKDfSdUlpYg/722QAwKl6x4q
         I//v/21oBLa4ainG3KuVMCemp458kBQkl4Ftia6rr+QMA13DpegkyRt3uRp8AE1b/Qpb
         Oa2Vx73Y2iqtdWpl0LK7rYaAuwQJ2MYsIAECpY98fM/xL0/+wbpHA3/T/+cg7Gn+dbE5
         JuOHmJI8Msdajd40KtovsG0ly7FiiRyn6zGo6JEC2dJvhRfDUJ0EhJL07JeKB2zJXIMN
         v+p4Gs7ZdcEAXC2yjd3hsHg84LJn37QoTUXl4RgHXo83tDD+dejCNuZz11blRr7SM+KA
         a9cw==
X-Forwarded-Encrypted: i=1; AL+hErEp0pkk7otpQHqXkJI1rP0m9bDGSE8BDUvKgykTGhZvO8fB/VThakMNt1EM8QdLJ0nuXyfEXI42u9WbpPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsWkYprRc8xxO20sRE1PkvSn6hFA+p8tN8nN+CTd48WInluBa0
	oeKDAhYCAP9WTlBdlI1rI57uRF08p9rHqkt8J84wfRkpRSGjTDHPsY1OC2WsowUfPcg=
X-Gm-Gg: AZFdTZd2ikclrYvXLaEruY7ffbc2+hI9mlsrQKkbLgUXehhn3tfSNwWN/AX/eoW3pXM
	Ot2ihOPvxHqCHIwtq0xRet2W1S48s7v2BeR2FuTHtP+s+UpsPNA6JWYPzaq8qy/KJG887XilTmp
	Jwufk2suo5vUobCwhilMNEIQdT0gLJFPRa02LqZEOQPkT5Fe5sfsoe2CpCqdehx53915k1y6RBP
	pjkP3igxGO2QRjyXGTdjhQr6eYTIOsK/ES6n9xRPo/E4CndcEAJ6/rcltxg1Sw3BWGrJW785yl7
	uz8izcGRtdn/CzhAPh8G8H3UIK493Kvsm4Isi9A8BB4t4Bz6Yt2xrVnCMq0NHKkwGEEZIdA7+fP
	yxNVDJb1nMmpg+xllle0EpNuMnh6hVrVHSyZJnmoxNR8vf2yK+U9pEpshSOO6g0fEFNaCBg1nM3
	gM2q/S8A7ZiYD8RhNx3RoO08TDMTZ8PNKg6lRmkjFf0WdZxTEyHZ/LsoI4QQBxIIN2PP/aQsn7J
	fd7ELYvN6iLwdED89Ql0UMY6jfSvUka91786KC2xiGTFGyDe9M+J93Lm4NC2ZqvspIGtXoZtPzv
	o15ihrlafJSYv9JuGlFEQ90b3dmcGNAUncCPVcym6bGipvl/DXbMQs33eV9yA07L/PrqlC4MmJ6
	e6HgJ6Ju9iecbDcfgcH+J+XcwmOnUzg==
X-Received: by 2002:a05:6871:8914:b0:4ad:8707:dafa with SMTP id 586e51a60fabf-4fef2d74fa2mr5262784fac.28.1797214199318;
        Sun, 13 Dec 2026 18:09:59 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5afad116sm4148295fac.10.2026.12.13.18.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:09:58 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Thierry Reding <treding@nvidia.com>,
	Scott Branden <scott.branden@broadcom.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/2] mailbox: bcm: Unregister controllers before destroying DMA pools
Date: Sun, 13 Dec 2026 21:09:56 -0500
Message-ID: <20261214020956.2367295-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261103-cmc-mailbox-bcm-0-a4f6f65a1e@mail.sdu.edu.cn>
References: <20261103-cmc-mailbox-bcm-0-a4f6f65a1e@mail.sdu.edu.cn>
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

Applied to for-next branch, thanks.

[1/2] mailbox: bcm-flexrm: Fix potential use-after-free during removal
      commit: fa27ff5ba4c1
[2/2] mailbox: bcm-pdc: Fix potential use-after-free during removal
      commit: 588c5c4957d8

Best regards,
Jassi
