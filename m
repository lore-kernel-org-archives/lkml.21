Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214203;
	b=3FppznYMZ9B5qjDTv3O5vmdOAD2NCpM6uPVwDOeEoA5edSNqY32h6OCyB5N1/ZfaTZ47
	 upgNOIAVfxhZE0aldMrgnOYK8GguYGkNeIYP6kQ1pv47aoiQoLGAB0NnFPWAZXrrlJLtA
	 84sOtBBjmQL5ONimsH83jGYT8GiWBIXm106uE2DoKwRknkWzbr7fbvYPz5Jcrfz9C8jLY
	 5MId14t+RM7vsNReESh92xDPfHUp28E7kCDfyl6TmZZK0Ph2rH7/94QawcerXqkSjy3s1
	 vrGtfltxn2ZKao+fQy3ArzqNyMjqEDspypmINuyq8pIDpKcYVfrGh1Fwt9ENs8DYfrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4KgmG61q7RXHuTi0yD16nyEPgQA05y8Fo5mheKYsRMc=;
	b=meDsJsICc/KNcQMRXbbDtWlzebIBwPh4HEElIyPSc8OH7qlBAkMVC3xqCdzWvVV2aFzS
	 aKmwh8hoAXSckgWuymXKF8IXRbBuEAPYXXF8lvA+Zh3l2YNxGmgP7uRWzjPLIERtMgOvf
	 j17rNU8Lmqmo9rJSydK1bY9SdbhPAeBXa/XjY45kMddS0Y2f4ONTySr9s5wCybpL2QCfk
	 agQLgWrCA+DN4FDDAV9/c3+SJaK7UYOANWufMvwtS5kbNXUYc527h+OtciZIIbEwPSDXZ
	 tBI8i9dCU2HZBoAorJRmBP3RoPO1KKPOOVl0slciqSa3TQK9QHt+vyaZtGkyWSBb0nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjLYqgP+;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED52606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjLYqgP+
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4af81963f35so1344390b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214202; x=1797819002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4KgmG61q7RXHuTi0yD16nyEPgQA05y8Fo5mheKYsRMc=;
        b=bjLYqgP+9KkQ4XPsv7uYAS+R/WzmHSz9EKstxSdm8yCn/cenVnm1ibhTrXB4EXCExY
         t3+tdLZL1Wm1Lw7hJUnY8SZqbEb0p2wp4RmApbvttwS4j3lYZBbrpJB9IBG1X+Oi18g6
         +vHN/hs3OPokV0ndwtxofEf4WKMOYf+79t55G/zPCX+j2bhviIM9Bp/wwSKK6u3+H0u0
         GJk8lvUTUFKkSkrg+bGOp6VCPYu4qWDpfW7v45VFpQWDPOi2IsaljT1foDsDAYRqCaVj
         a1uABQn8HK2ZVNNYO7wGXGKKbdLJ4SfuSzevgNSng65Bq7+gFBPjrsIKazjb6XuqAXYE
         LhIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214202; x=1797819002;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KgmG61q7RXHuTi0yD16nyEPgQA05y8Fo5mheKYsRMc=;
        b=sZ/5FK045FoZygaGR9rbJFnexsYZ4Gv7jjSOlknTX3vRkraEf2i9WUfImpqLIfqDhW
         X3CLsmoR525uSnnNMh204OxL7CkD3lSVd8N3OR6FZuUuD5nZcq+3rWCE/duRD1xzBWEP
         FsO272AiXPSDptWB9ljo/JP8W+hwRlaXwfVxmu3W8rvq11WBeDd4DEnP0Ulj76c5/JFz
         A9xFx4uG59NXiR3USb6MFOVBimNESv/JhoHTA+WLIBYVIZhvtGveEK2UBYp7YTAycELm
         bMSLcvfcvAZiASd7Yt1IFimKwB8zatDO9C5i8mgjs+lBDGdYpJMiAdhfcufubQJKPihX
         9K2Q==
X-Forwarded-Encrypted: i=1; AL+hErE9BXrHt0lsEuhJkS2IX2oQUL0Lo+isJup12i7QfRw/TXoXLbTCsieoqW4NIHwg7U418PHq/pMFxOHwCBU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8S8LX1TZyfR8bgNGxToBToVrJUFbtmS86XI9vcFVdlDA9G7yj1
	HHAwgwWpAMOkOHn6a14MLTCIxmmvW7qDmv9MV4iFcw2P8R0jyG0ndRR/
X-Gm-Gg: AZFdTZeUUR5bvB4IO8rKjCHHP3qhDY4zHbq4ruaMatevZ59mnYI1EjNrY/Te8OlMuZa
	I/CjzJsENFJN24ZKHzwu7em+nsC/5yBg9FEAXg4de15UbctmB4Vk1b7c/fkryFgjHBFrb/fI3o9
	+2EsZqLb9DnUr7fTqBRCPvbJfQsbaRNJwCNyuMVVk23W9dUQyBmNyZ2D87IASmm0CUDkPiK0hnw
	FEkrQqDmiKFnkQVhwDp496cheZXYNJgITCOXGUQxfbaTYThD6tdCocvCwU+/7fhRG9BKIOF4zIc
	rz++6aGyyHfX3IEiF4DVYLuKQ2TEHkb6Tgj8+ed6cFnHnoHcq05gXCYCg3ROLN9tx7mni14Nunx
	PDZukD8t1EIM0SIzO2nDB46eJV/9gF9rQltMbIWl63Yt5tiN92nX0uJmGw453vJ8Ty60eoEB7uv
	JWbHAfJf31xtf9AW5flI4M2ZaGimkbj3YSOw27ZPexq/T89SbAMpyKHN59QkNGndICSpDL0aeDv
	vtGenIOLW23MW/NzeMJnz1IGppVCDILuHB2iqki6gxVM2cFB55NLYmhEYzY77Ph10GuJsRZbn1/
	C/fns+vNER3SfX+l8zCxOMlLzznM3/o/CZlLbnYYmZx67eMG4Wen7cf6qSTpnxC9Nd0QyPa6qST
	Bt2eFKrm2TgcUDL6tzRgAG8EL6qOFJA==
X-Received: by 2002:a05:6808:2219:b0:4c1:e6f4:f2c5 with SMTP id 5614622812f47-57fe97cdbb0mr6347071b6e.2.1797214202176;
        Sun, 13 Dec 2026 18:10:02 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7244c21sm4724567b6e.16.2026.12.13.18.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:01 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Michal Simek <michal.simek@amd.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] mailbox: Convert to subsys_platform_driver()
Date: Sun, 13 Dec 2026 21:09:59 -0500
Message-ID: <20261214020959.2367324-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261104113324.1634161-1-peng.fan@oss.nxp.com>
References: <20261104113324.1634161-1-peng.fan@oss.nxp.com>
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

[1/1] mailbox: Convert to subsys_platform_driver()
      commit: 0c86824251e7

Best regards,
Jassi
