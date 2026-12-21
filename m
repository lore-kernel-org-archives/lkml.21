Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856714;
	b=zNil7IEiPgaKcSuvuVFr8lvk+SsYTXyU8ZjdHC4LD4Kr1OQVWBrJp30YnG3Wgk3wjioR
	 wVZPmrIXlBRZbWZiTJNCZKWorHk3yPtKHaUeu79B31MRX99F2yJ4LzJRPhuV/jO/IJCca
	 OVMP1lZb+PvWMrg/Fow08K8vrr4plvC8glteLJbkuNgZJOnR8le1YWeVxCe0A6L4GGvii
	 W05oLMHp2NHZGseVD0enzG21XHyt7AufSoI5GQzaj8Z7UVcXhQkLnAFqoNhtGCfJZcFOS
	 NgxElGGUAEVNTC7CArgWHCEIVCxRKoSPWjDzweiscAYGzKfim4Ka/ke0JUnqjBsRYMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1sdDuaxNW5U4MQQc3dj0sSnbXyKjbS4Hsc9yd28BhoA=;
	b=RTzFw27q2+XZAyb1ks0xPBJCsFVKi06xu1ZDw5R5k2MQza5dgmnK7waWe3lGxEpB0lvo
	 QZilfgMufzC2xlsdfz0VZ0j76UmQzsvKC480hQk5xnI+wnl3zA0MrkvOLb+6k6iGV9+qx
	 MgMWcNQhZ2clEHtXlqZ8Z1hPOidLCPJ00ZLQrPq8YZYH2vdpNq961g1hG2TBiYhY3M8TK
	 zOyT/Xel4KISiLrVH4kNNx+ftiukCaNe1DRYFhGpUn19yn1TyK2P5fPgWtKSXh/PpvwnZ
	 yJF9NXvSG7LBcFoky07Eg0mVdtj9q4A8pVuauimfjk4mJpkUIYxIR2kiM0OkMJ1fLNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v/4OfCXc";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523EB606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 523EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/4OfCXc
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1941518a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797856714; x=1798461514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1sdDuaxNW5U4MQQc3dj0sSnbXyKjbS4Hsc9yd28BhoA=;
        b=v/4OfCXcmw1C2le6AbgtZHXIlySE5cEag43QxZO09Y2MQiy7z7SKWAPwz4wmu6WidG
         XXNpX/CwyXNjhBY2SojuuzwJ/RrEiQgv+dojwkYhdS6kvWHkITsWXbZUjYBvKI26huyt
         resgom8cXQnkgRqo4Ybn7rMlyksqjeQ5WeCmzI8lHsf0BUHXhJxn23qiZPyYzLB2L4bZ
         LKXnCfu8LL4+x+u0HP7RJPv0ChKfDboVbr6HS1teX/itM279QjKi78n/yneaXN7Hq7jc
         Rc27ffHmhgEeUthY783wecPUJEjgy0JXuz/4QjxLls7iYrWpUPjxqzXLQ9XyvfFqMpp7
         uf0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856714; x=1798461514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1sdDuaxNW5U4MQQc3dj0sSnbXyKjbS4Hsc9yd28BhoA=;
        b=xx5z/W4lQ+T3XF17gj9ViN6ypXCHNKb0tA3KRUtrjTJCNFs7DJazLrSS1kj2RHx0WR
         NoY54eUthTGWyHbYsQDutxe5t34aZOdwrhs5QV++8JoEwP4kq5dowAeUlfmooqTBs7+1
         v9WwaFNtIwwgfTvfieyhUdEhk6Nu+feNqdW0YbJ4e1REMrOq/1NNf4BOxnzNjChBoG/A
         KrCU9KRVnp45bjAh2QSuJGmPSfnEgWnd1NhCwD5szT5a8WljUNvPb1vdwDOCw/QR9QuF
         0dy3b4LNiSdObFYdBMeTp41VDJO8cnnwRrPt7RqhDOoqqomtTyPSNymXkuH8siBqYF06
         JyLg==
X-Forwarded-Encrypted: i=1; AL+hErF/Cbxtr+rlje9w78Nef1uP6YWYFD7yOxZzynjdH6WVYkjqF2Or92lGjSzzJU5oUzRCi9qJdEOMpy2LEdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOdAriLyCuOCtbhu4c+4rptfeEBA2dIMkjWZNBONP64CWRlDJD
	CZYZ+4vavG6I4Gx7ty/N3QM8usKHh6dtV8sye9kaZDAVcKTJSCymuFuF
X-Gm-Gg: AZFdTZeB2eKlP8JbMRD0ZvOuDR3uT0+J5HSQp2zd9CzbbraVKvQ4HgLi/9cJhfO+lW0
	AiljItAbNeFMM0jWPIpAVI8Adne0ywNbrPQM3JClX5tEksPBzXuf5qJGLfdyqWmh+BUfrC6Uvp3
	yn0x2E3H48nfGDPZ507fKGgxG13QT/bJrTxPAAUPe+kx3pu/RGc9hMCL3+8jMTxg/TLIi9wtxkA
	tuDxskPN1iU0grhNjqy7l871kCU5kdlN265+CatjH7eey3+ccP+Qm6XtFSJe0czzw+yzmYqt8s4
	s4lmawsbVIXr3K9JgoRZp9fKu9Qabu72IQB0j0ajV83D0rv/r0OngGeT4IWN7U+d7PgX7tiRqHP
	U5NbeLPdDbOz7IJcR1CLpWiCAJsLnc+B/X44pZeLTtYcYRJHozl2w9BWjeuE023YL/OoOHhM4zD
	CoUnqnTglEwYIrq24WoUzAotju0tAw09P0hOfOqwL27TAwoniw9UW77loYnr8qxBwrBxYWXDBgR
	adNvBNUEBf8esPtESnTZygd+D/HbroHfF1WGLAIwUQ8QL3S/qQo+KBFpOFQejfS6ekE3a36zWZD
	R5whTr4GY6t1MwtliI2ekpN7Rw7X8aCwgSX1F1pTl5Zk4zB1KyB38dBByA9aRKBUhzcIfk8MolE
	jxA0E97k=
X-Received: by 2002:a17:90b:53cb:b0:3b9:58e1:d521 with SMTP id 98e67ed59e1d1-3b9b69312famr4804199a91.32.1797856713370;
        Mon, 21 Dec 2026 04:38:33 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:58e4:e0cb:40b2:55a1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm3744392a91.0.2026.12.21.04.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:38:32 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: kuldeep.singh@oss.qualcomm.com,
	wenjia.zhang@oss.qualcomm.com
Cc: andersson@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neeraj.soni@oss.qualcomm.com,
	robh@kernel.org,
	sophon@radxa.com
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC
Date: Mon, 21 Dec 2026 21:38:19 +0900
Message-ID: <20261221123819.304339-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <dcedd3f7-5095-44ff-bad9-b18b3921971c@oss.qualcomm.com>
References: <dcedd3f7-5095-44ff-bad9-b18b3921971c@oss.qualcomm.com>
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

On 18-12-2026 12:22, Kuldeep Singh wrote:
> I don't think I have a setup with spi-nor booting combination and having
> sdhc_1 also enabled. Will it be possible to repro the issue so that we
> can fix in firmware also if needed?

The issue is reproducible every time; it also occurs on 7.4-rc7 with the
same test build as before (your v13 1/6-4/6, sdhc_ice enabled,
BLK_INLINE_ENCRYPTION=y and MMC_CRYPTO=y).

Setup: booting from SPI NOR, OS on a microSD card, sdhc_1 enabled in
the DT, no eMMC module installed.

> Also, can you please share TZ.XF version for your TZ bins?
> strings tz.mbn | grep TZ.XF

TZ version: TZ.XF.5.11-00751-2.

> If yours device is non-secure, then we can have engineering tz.mbn also
> for more details.

The XBL log shows "Secure Boot: Off" and
"OEM ID @ 0x00786138 = 0x00000000", so I think I can test an
engineering tz.mbn if you can share one.

The Radxa UEFI has an "ICE" setting (default: Disabled).
Enabling it does not change anything here: the test build still resets,
and with the LibreELEC DTB the crypto nodes in /proc/device-tree stay
disabled.

Note: these TZ SMC failures appear on every boot in this log:
  tz_armv8_smc_call failed, TzStatus = 0xFFFFFFFE,  SmcId = 0x32000403
  Scm command failed to get RPMB provisioning State, Status: 0x00000007
  tz_armv8_smc_call failed, TzStatus = 0xFFFFFFFE,  SmcId = 0x32000109
  ActivateTzEmbeddedSecureImage Failed
(the last two lines appear twice)

Full serial log (UEFI ICE setting Enabled):
https://gist.github.com/ShigeakiAsai/95579791d0c88bfefe7cca9756ef4987

> For fetching TZ logs on device, I recently posted RFC series[1] which is
> not complete but I am going to post v2 very soon(by today or coming
> monday) and that can be used to dump the logs.

I will test the RFC v2 once it is posted and provide the TZ logs.

The problem was investigated with the help of Claude (AI).

Thanks
Shigeaki
