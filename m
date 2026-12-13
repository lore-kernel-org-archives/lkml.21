Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157560;
	b=1CuskTrD7R6dVmJp0AyiQ90zFdM0OI7w35umoYGvXQuGx4JBmbfNFuQp36z+f3wccwY0
	 3pQgfbrdJl0BDY8fmvY8q26TVl7htQuhJq1M55qcTnmZx0rfE54csmAITxKWJEteT7t8+
	 Hkx7zWe7rhLD9Odb16MD+26haxnJY1sCrBVrYG9ZZldzJPc6wO87uiAVjoRgCXX/diCEW
	 Rg7ynnH2y3z2CbCcPkl5oNHqPSQvhrjZcCtMYOZWw4CBHDfrxZrJidBLibBjLtDtzdZZE
	 U8vhb0nN7AuiqbY7IKzeO7x9ngMiT7+VWqfMoKJ1CWU4IBbDk7zpw1B8Ij37qLTdrhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IauKeMc/zu+SOczeApH+XHMR3mSEtsGzawhHqLJrSHI=;
	b=5JuWwcp+xyS4nBarwBzuFsqVc2v7yRGBKH+sMJecij925ZSBNfBg47o+fMqAPICVdNxa
	 jZnqvbPcYGqh2RcXPZbLaqr6jdGbZbLh7iWt7qWZc4SbQbhY5aTVX1+4G5FGFTZve4U43
	 mjKa33YJ96ChyckYp9cXHZpegDniJIVlF0hn2FI67A0s0ChH4xSb+yOvMlFVEzBimmQ6k
	 udnHyWIt8oSSdz6y/BMG7o6zqsK5c+x2Yv0IhqK6nRfMFD8ktGU/WsKdbh1L9ot40jMFk
	 uCynbwC2go6tL6nh27PDNXr/5MpNkxbOFqFTILaKJG+qv39Bc1j2fzHQnAjCGSSTrhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tfzwcPsY;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2ED606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB2ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tfzwcPsY
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55ca0025c1so439651366b.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157558; x=1797762358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IauKeMc/zu+SOczeApH+XHMR3mSEtsGzawhHqLJrSHI=;
        b=tfzwcPsY4uJoT8WCRUoQgkKh9aYdoHcOhHXKrB4oRC/UbdEvH8pxU//AJhssTqo6Je
         iFLNI9G9RdIvrmsy3fgEtaJ3LTYtkCJq3+aRsj1niHn1650emanUN6gB5qI9S0akb496
         yoL3BXWsOQwgOV2qrKz5N1iitChRHRW/l8uH6zQ52cqFv7dIJlVNdUnzqKdY5hVHc59R
         qDqR7By4Ohjz8dlGJiu33MQBzORZpqscfgIj3ucFjZ0Njkcu+38hiUBFvPW/gh1eugIo
         1MhPDLAoMGbypisgBfBXpkzTUovRZVWknvGAspU1PVCEDaWRUpisZtY5qCRCkjlYnGs/
         gv8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157558; x=1797762358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IauKeMc/zu+SOczeApH+XHMR3mSEtsGzawhHqLJrSHI=;
        b=Su0F1ElRK0zfoZGe/1fisnAOGF7JMJcp62vKWNtQ/fqPmaioDfuyl9o+kSe9dyLaRd
         +JXrpUylp/5MQpLdaRsLa3scn/P4Ca1xcUNdiICfbcrKqFSX2JYTVPJzH8cYZV98jINQ
         sHuZWkjcVUSv4Ejcv5+lNpGV3jmBetos1Zd8Jy9AHDvR/RjawmRZt9K9lx6pBs48A60s
         MWlalQ1dDU+ut8yZE14No54C7WOx5xzvlLjjiw0LPzZgplxgSpfa0T+PfrW+WUGiUuzN
         f6c98rBVmC0vXyaVeMATKtzdPqP6adc8wa+I712ZBN8qg6RAMfvtAJd6aHqqnh5qJDCF
         n+pQ==
X-Forwarded-Encrypted: i=1; AL+hErEHqzDFjXOraqOqPHuxW0dCjkr/7d9sot2RarMszI5ZT8DuBwV8hpmYvw7WbI3FUQSoQ7BHpGTPySwKvkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uETkmvZJxKFtPfuzsFHhUAFgVB0e8SQ0dN8Ywx+CYeVJoggyt36
	QyL8vDt1P757JyYvWOTYCdfbf24qODMeALDHC4OISwyN4N1bD3+sxLaiv9y4IQ4SmfY=
X-Gm-Gg: AZFdTZfdtPXyj5yNe2J2GouvL8gBDyl3caIbdja//vhH5JvIwEgieDHdcOfm9V94qi5
	yH2mWrBsN3JCFXOu61lsLaJXFeer6HY/8AikglhPcIpQSWPHFZCQiZLYPN4D2CLOTNn/FeV0pHf
	y6yH0/aaLWnFX5wPsvGndQsX3oQcskfXl0IoiudJIKDwC9zOB4XzM3LRwTf+RmNemNoCalYlFQ/
	9cdOJ83IMCQeNuDU0hPcQr9IbQuGzPSCrA/D0rKAV7HgEwnwD82di2a/aiH+3HA1XHRlBbAT+ax
	QCJYVQZirTjS/Pl/VtreR0X3s/BnXZET3yZZzOv2qQbzZxab4x7sQqWafEJiMF9FFtUF396PQeh
	tNqkxiwBaxNxhf9wYS8/RApc299p8bd22xu5SC16p1Bucy8+OgzH0RZIhNYWCDCMhKKtC316xRF
	jAExqKGFeEe8dla7QfVx3xNlQ/rcjAsBuW3RuYMj/gDKaqtWrH9UXXrZuXUmt16+p20Y9EVE5iu
	bq8smOqtLsL46Df/vdWolB5M5xHqRSudp4mE0+akQT6DWU5TT4FLdbd74bAUCpVjOcP6/V4vSbQ
	wBTsDtQpoH/11cQaCcbQj7Tl
X-Received: by 2002:a17:906:730f:b0:c55:78a0:cf5 with SMTP id a640c23a62f3a-c55f39aef10mr195321666b.36.1797157557909;
        Sun, 13 Dec 2026 02:25:57 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6811sm53230166b.49.2026.12.13.02.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:25:57 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	jonathan@marek.ca,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH 0/2] arm64: dts: qcom: sc8180x: Correct the DSI PHY revision
Date: Sun, 13 Dec 2026 13:25:47 +0300
Message-ID: <20261213102549.870390-1-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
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

On the Huawei MateBook E Go 2022 LTE, both DSI hosts bound but the
panel displayed noise. Selecting the v4.0 PHY configuration restored
readable 1600x2560 scanout at 60 Hz. A probe-time PLL warning remained.

The generic PHY binding already covers this configuration, but the
SC8180X MDSS binding restricts both PHYs to the v4.1 compatible.
Patch 1 updates that binding and its example while keeping the old
value as deprecated. Patch 2 switches both PHY nodes to v4.0 without
enabling them. Can both patches go through the Qualcomm tree after
DT and display review?

The visual comparison used local overlays on Ubuntu mainline v7.4-rc3.
A separate RAM boot on linux-qclaptops b46f2b89ca3d used patch 2
unchanged, with both board PHY overrides removed. The live DT showed
the v4.0 compatible on both PHYs. DRM reported DSI-1 connected and
enabled with an active 1600x2560 mode at 60 Hz. This second run had
no independent visual check.

Host checks covered the binding and the Primus and Flex 5G DTBs.
Neither board enables these DSI paths.

An OpenAI coding assistant compared the sources and hardware records,
prepared these changes and messages, and ran the host checks and
the automated RAM boot.

base-commit: 90a44fb36062b767370792952417b1bf5ba729dd
