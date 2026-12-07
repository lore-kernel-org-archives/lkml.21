Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640909;
	b=GqGDgY1LbQYOq38TOP8Tu0c2pDCeV3CnsUosX48rg06yV+7/ipcCMpMq9l5Ij39+PoEQ
	 FueCqPEygoyW+So6fgmMJ/1/mn45zbxp7ha9ogcSyPSlbogchff/KrX+1jxv1SSoKeAZI
	 QZ+jbYKWVXVZXuipKrKsA0W1OARBo88nJgIPscwSzrZKB56rRdbJbwTaj9DMFTK6b6O8X
	 6lTF4e9jlrKu0MAxH/9Z4mbXzqgOBEErjH+Z7CUjB2bOCWcHNnwj8vlS29+XCjGhuzT30
	 E4bFZPCQ4SKf7Fu/7+TCpCcq+begQ9ZR3PyKyqARN1W2/48HiysocU1grwX1YU4ctMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=93l/p79YU3XfBywse6hOP36NJk2yVQswYwdG1AVaBUk=;
	b=jzFXVUkdn/5LmMqGANxfbMPLXwAFfOO0+GmSCMlJNuQomQbZdLjIMDE8Efi9PX3Y0gAP
	 zrNu539E6UGu4RNQwBIbBkehN5OpsCl9ZQaUqNl/t/pGYkLOdihPOG0/27l9CymkaRY4E
	 UZEi3tfrLAXWJ4et5i31zHHtZi71A0SVG/qL5EI1Y9U/cO8V9DFfQRIzU287lVqHn2glZ
	 2I3x/QFHKJEMVbwXiAlVen8Bbw67m2VSX5DfCvjOHhgI6GiwyRlzT3Ag5Q5Im9iGzc+vI
	 Ik5J1oPOmG7SLqTSZCTLEz2I0mL4bT2tGuu66RM/gsgL8E9fXrpqQrFPUOLQ5FfqUmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0VzM/TZJ";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB8D606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0VzM/TZJ
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so931135b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:55:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796640908; x=1797245708; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=93l/p79YU3XfBywse6hOP36NJk2yVQswYwdG1AVaBUk=;
        b=0VzM/TZJ/Lfjh7Pg0ouMtVURhbz7iJk8nboXwfLamoY4nCp5qhlNN5el4qXhoDy92o
         hbRBhWx9mE9Hz4Erltv0Hf6lq8UbCVeVhzhLN1jTBvwJOglF65D0eW/XuxluVzM20jcg
         EZeXYvuLkRIPArjemOp5psIJFC/JJg1z04whaCKP5hWNtY/D5MgRutqSE2LMVZPRBCj+
         WBGkQcVT3JI3Ai87SQcdl91E/BrW6pxAIS/NpbJI6efNjmma/azN1fMr4k2KlqP8u7Bm
         H9tA5csvBlaO5nM3ufM8dEbZipSpMSlOpO2rBQxnBH+PnB5erEPKjm48sWqeW93CM5Nw
         lKLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640908; x=1797245708;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=93l/p79YU3XfBywse6hOP36NJk2yVQswYwdG1AVaBUk=;
        b=qMOApRARZiJm8ljgX9975oyyffq3ENKRmNd9FUz/AdksARK2Se1q/1UGmN2rksA3kN
         ZnKLEmIbQRN40SvhR2TSalS/JcXp9YDRx8pvg9NqBlzv9lF0YNyvkiprurfmSmETb402
         L9f9HWZvVjgg8RBmKqiB/hurqTjTS+PfRtfIAAksdrbWNgbogLCQelFTW0RdQL5KvXtC
         V6GtCrxtf6mNo1OjHTJmXTvrKi+4Y0uT7HdcA2REaOMybe0Y4tx9fL3I4twQjs+Pc78W
         k88XeE7EGhDIuXZcMnMKty/hUHlO40wSd31nfGas+V80mXYdCgKZa87fG1OWJiLRSVyM
         PNcQ==
X-Forwarded-Encrypted: i=1; AL+hErGXwWpGoIiZJm9KifPaKmBNCZ5nIUC+5PJv5vqEYBKKFfNXnoyBDpQTeHEyQO7iznvEwS4wA4eUFNVn2t4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQILsIf6dQo5qj/e9lec7tuoM7upFvD86bFdPl10ufoHP3XiZ0
	yqHPzkgmgjzmEt4+xH6dYNaE3O0a932uK1yXNm2uQtgMhy3GNkG7T1W+
X-Gm-Gg: AZFdTZcJoN3WvU7A4Mvvv5ftvWhiFsFEnrD5OwTRSh451e9/wF33rkz33tsD4raaH7f
	INuGf02oyusiTA4Nbc3vor4w1smvijr49XjcaW+pUiM+WSPYgO0BrNi+g4eIQrRqWvUaJw2D/7q
	75chrKUyo+TY53tIE0qf4RJNNoW9K6X1j02DX/liSH6dva7vTIGbYy60yq9bSbEVuCakhdQTFdY
	6DwPKkummDRyyi8v/khJMGJacNab/LMep41IDHn4pLTY1Mp3C5MzdwcGvu6H/+s8FO0dtCmgnEK
	CNOUVYu5yO87Ws9HXjYNEDfgcIoK/j808qfM7iICQAzU0Nwu6DEqmWxPvR55xQkws5xUpfCm9M8
	ax8LepX4ezms3Q/xrbu/XHgIqpw6uT06dTVn1jzZl+UI9TnVYX4VL4EDnmwCueMwryuK8w6op59
	d0Frbw4DGvWut/84X4r8KHZA+7La6MVkRhgIB5YXF4vLpkxllM6HmXELpzXyUIjJJh/ZbamzO7P
	i8pZ+E2D6PiGi4WDFbACkinuHa2cw0hrUr1WDlk0sCxAtUrspzSsjjgdu3A1fPbuDUux+Azw3pB
	hFEGaJ0j6xiUTStxYBPLQ4HHAcOTqFq0lT19Q+ORTePUnLR6tguwym9w0fsWpEi332xRKl1nS2e
	zV46LGvEU2716qsJq7X9NBjg2
X-Received: by 2002:a17:90b:380a:b0:3b5:aa21:c5d2 with SMTP id 98e67ed59e1d1-3b5e0672663mr9883546a91.54.1796640907885;
        Mon, 07 Dec 2026 02:55:07 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm16292869a91.14.2026.12.07.02.55.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:55:07 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Wei Fang <wei.fang@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] net: fec: ptp: guard disabled PTP clock and
 preserve PEROUT reload_period
Date: Mon, 07 Dec 2026 18:55:01 +0800
Message-ID: <179664090134.2827242.12739381858639574713@gmail.com>
In-Reply-To: <179662729618.3307.14659914233958299434@kernel.org>
References: <20261207070110.2593457-1-shunsheng1218@gmail.com>
 <179662729618.3307.14659914233958299434@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

The issues were identified through source-code inspection with AI-assisted
analysis, rather than through a production report or syzbot.

I subsequently verified the problematic behavior in QEMU using the FEC PTP
code with simulated MMIO registers and /dev/ptp0 ioctls. No physical i.MX
FEC hardware was available.

I have also included this discovery information in the prepared v2 cover
letter and commit messages.

Thanks,
Yaohan

