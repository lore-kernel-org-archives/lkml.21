Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351064;
	b=FzyPbviU5JgE4ucwvmYho6jGwXGNMrUykUROCnrP240l0xzPsDc638iy2ISUljE5C0m/
	 Qgsnc1jFlLtnkHStTjjwJbPHpKK+zmbVIyBa6dZdTETeow4Zejo+ev8cvdrQHH/V87Z+s
	 6k6yHCrRJSga1IIBuyMZmSV06R7vNqN8+nZBlxOCxPSaP6gmBVXR/wVkmBFNlBwbF34AL
	 16V0Ef5SNEYhdyO+YEUeRynizuLNVylXUGDD+/dH2nT4mPPHyaeBCpoBRICR+Q/mq2fh7
	 kEELxE4T2kUdSakt8vDLob70sh0k/KF7ZMbKr+X2Jja89kYsaR1F6Z54kknviCc6ddg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J6xIoW7YjxReQWkLL78Ng3LcP6kgTmTXrhPQzgbsp7U=;
	b=bYsmDQWExLBsze0Z2fsvwi6eGck/dq/0ccendbdyc9U7A4Ouz/Sl7zkqyGLVE/vyMQH2
	 MBHUENE2+mfvg4ytfpooEpZBxyFeGARlKMLXw3sTTEOHMEBsnrlvBRZ9oVGjI3bYCUVoo
	 T/uWmQDWPpc9S5H5Betn8iV4PDK/4KDfg/np6yWBY0r5MtST3SaAX6WHRviHhr+Vdi6yM
	 rEvnupuqRN0TdXzi7EvUvvuipTHr+c9oPVv8aywDwH462EGxtu1x7opIkxCMq7AUzX3/m
	 UHTMD3EMClXvKMhU4Utx6R3aGzFiw8b6siysuvnC+ste6z6Du5clj2IF/TOUApb8qjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MaPR6dC5;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24783606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24783606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MaPR6dC5
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so1866887eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351063; x=1797955863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J6xIoW7YjxReQWkLL78Ng3LcP6kgTmTXrhPQzgbsp7U=;
        b=MaPR6dC5UXYcHg9JWEhApaKqx3S18D38PeR/PiaaeTZLymegvnk43DFp6E8l+wQ3H3
         jI6Jx8RqacBB4pdEBGpQxlOnH+vJcGRGjTuU/A8gkTVkn3HlZ1ElH51aLWB3pE71q+i6
         nilDoifSGbL04yGOrz36S/ehWs+Ar9Qu13pUS+AbDUT2SIgLBLjvC6FhEVydsV3RHBTM
         XVo50wHbRPtYIgwo/lY5k1ws2lhAfI6l8Xgsy2IYMqtfYZnNZ+QL+YV38KyRjH5hgAWB
         nRiZqMApAiDcpaRYi4QmWpAuaYZdh4w+qXoN8JaCIw1QLo6FxtL7uID54XRSCultrx9K
         eMcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351063; x=1797955863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J6xIoW7YjxReQWkLL78Ng3LcP6kgTmTXrhPQzgbsp7U=;
        b=yZ9MRJDXK6ZBe6Z41P+m54HQzlfIcHSp20UH6wfM8pnku0svXiVX4w94yfkiUsh1GQ
         e0P/LGSSKulEzc7rSfgMYz5Qxru1k0S/UdICXmyz4xktwrYet62F5mXJF80nwlHiV9hu
         K5oRsZ8gnk0694kNYcmqihrsnz8ov3Qyk27/cQBMWT0/F3ZQcIl5YaXBdeUbFHsu4M/3
         50nXFoj0eX0soF9872wVT1N03WodRmyCpN+rI3ymbJGNVqIPftFImSN+YOs0ER1vVCQy
         hcFLJ9/9HyfBKUMLKDPVw8PuVjAGDbK1WR6yTssgH0CtmqjTY/4BsxxTWOgIxsnU00Jh
         ok/w==
X-Forwarded-Encrypted: i=1; AL+hErG+ZWyTgXO4+e1UBKBFkJ0agsGc6rPBquLoRMWfHh6egymRlf2hbi/1PFhmCGrwF3vBcnIWGtQiGhuNupA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi1hWH05TelpOFkc1eyR80D+Ppp9osFJeJbYeUOLe0scNQ9ib0
	vOb4m3Bt5JYQHK7gwZ0SBWGhsORPjdyo1/U4DEPS2QA73QP7MbWHcmjP
X-Gm-Gg: AZFdTZf/XsweDZMiNPsINAb8Dlikga4N+V9ELy7hMG1eHZ/O0De9i8XHB2u55xOK9B2
	V4HX3uoS/SwirTWFjiA8rZfmBjz37QhU24WQu5JrLmpYeZkZAgcphU8kolBsYOpGOkXDP1HX7mb
	m64uiXbLFxZMDgNyR9vszRTJdGI6vcZt7Obn6ILVng2FuX5E7l2ukAHy2QMPavp5f2Ay/4vlUlm
	1l4DjKPUX8lg6kqRh0kODDNIcLZhe56qzY+TgXO4WfmwW5myw1peC53XKeh7s/c4yl3LJYUNO+o
	CAQoMKhWUlmiwxYa7WSu73YId+r0upVZdA3Lq5VNk7maY+ysEfJ6/qCvcupoliNHIW6ZXMkTGCy
	KLRwxr2y0BdMuGDDKLaLo03PD3c+L7WvKIPlwYL5LqHpAyVitvSgeUTExk9RCROj1f+p/6TWnrC
	Cw/PKc56OqalXvSvfLHfZlw3pdiWcMlp3VzH5yRLAjqcM9CxYJ7KCiWgD3Et1YUDUNYiA+zVQ8P
	G4lYYKzyAxWjwKgVRp7HEIQiJU1vHu3tP517kccWX4vpEk2nJp7KEyFg259odS+7h4O/kO43s1l
	C6KaJjV+ONv1b2hsUqhFwZtklIfQVKw3Va+Zru4AJ6VcRc54Uz9Q2cZR45/rhLh5vN8wdkl9m38
	=
X-Received: by 2002:a05:7300:2215:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-389fc803c93mr13903524eec.3.1797351063112;
        Tue, 15 Dec 2026 08:11:03 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:11:01 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 8/8] regulator: bq257xx: Add platform device ID table
Date: Tue, 15 Dec 2026 16:10:19 +0000
Message-ID: <20261215161023.2055073-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-9-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-9-jerrysteve1101@gmail.com>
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

Hi Jun,

bq257xx_regulator autoloads on the RK3588 laptop, with both
"southchip,sc8886" and "ti,bq25703a". The devicetree has no regulators
node, so only the load and the probe were tested.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
