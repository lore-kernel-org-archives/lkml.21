Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431295;
	b=SisAGcNfZJDuVHfOILk1byfvwFw9oaEJMZkTKSB1tt12HRhlnR1OTkZ4jA1VgjIp2bP9
	 O2Est0llsII+4uVLjB8ZjFsN65O0r+8aLUIZcNv8HlSCzoWKuEC0IPyLT5yzxkCwjlb3O
	 eIeUdFJLWp2OM9CNMXQKGbLbQiTQP2WQZTVavz9dXcZY7nxB8jYrpwz8zbrbQkne0UDvY
	 /3lDPZHbBH1FzIe8t1sZqwN0dZ6iLZkYR2mD8LDMj0ilh8c+VI8w0JTQR0D5O3u0o+YJN
	 jAP10MU3yS57tQ4Ulffep3cjc7kdL2ZzrKBpwpjVeSIj+LpktnQGutIrP+2QpnVCHoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RHDcOdCfTO0h8Y5dtKnu5MUteLqmWAPMWpL+RrV0des=;
	b=AMQ/pyQFRk/LQnQE+7OYN+oTgMXg3U/Fb00naUW3gJunv0poNCBhNMN2FthAiS1go2yc
	 M+6lo2AUszvpq9prB09tTCBIhC71HH9T2H9UxB+i/As0KXmmUGc6VCZR8U8wVy2DlcKJn
	 ywIFtf/pKDpR191q24EuqaihPJBUOqc7pjrELORny9Mr0OYtemwp92iHHEUg3EVLruhtQ
	 Wqn0NdxZdZcZsRFYAzGDF6dZpNf0ffIlndKNond/GD6XdNTa1t68YU14q3hnkBnlzapK+
	 ZrtHWBZMfFOgnoMZzNOAvDpxb3ga05iCxPVjazhm0po+XOnL5W3uPkx9IU6JxU7hgTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ky0780+a;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1BA606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1BA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ky0780+a
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2efe591a1f6so8474405ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431295; x=1798036095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHDcOdCfTO0h8Y5dtKnu5MUteLqmWAPMWpL+RrV0des=;
        b=ky0780+aZiOiWQLYKiQdo4XcAZsZeXLjcULVbdaN21u6mruhANj0eoCjlC8bXtIr5O
         H8DnLjiaUvM1Rnh61dLAbxgytHsvHaYvCXMVI8xrrbPLCz4JhjyNJFgdnzdySbF5SDh9
         /BqZcs+aqjOWEAM10/GPHPiBFdAqxFp2LCkOzZgdGFLwVlyAmQlUfGJOMPQniRsXJM5e
         hZHpbr4OoJR3+K8FyACjPnFxZy5hPezboS/kTglej7FAHd3D0t6WKhty043Ccdn/zFcM
         Hg9HcfDcWeZlByp42gW9qlGsl9X9f0RbjJhvf7rjnApcsuPPWCbtdrirZhCXPWIfZX8X
         WbRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431295; x=1798036095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RHDcOdCfTO0h8Y5dtKnu5MUteLqmWAPMWpL+RrV0des=;
        b=xx7WkWii//5COAqx507do9DXrqrtK7IUJKFs0QpzB8vRIpwhySSqWP+ypG/LKMR6Wy
         LF8R3SyxdGJTxwfTVR7P+lQwVk4HtgjDTFWL2mI33ndozH3dIaFt9Utp429X7FGDj20+
         7/rllyeNWG2UIu5EyyEn4l3YzkVkDD4XgmsJbOKpP3bqzJYGtpKY0qD5CaJbGs2L0WS6
         oMjmRmczqCdqxX93EmiSiyIy2YH47oTugScqiogtKOUEtvrIUiF6L+FoEa9UHwBMkC4r
         YzureQPMKTi4hrVw/Y3eoebklwxgUCTVl9yM2QQNq/6XwCqxaw+7ey3U9q6l1j9FqgIp
         B5hQ==
X-Forwarded-Encrypted: i=1; AL+hErH/ttsQLcF4lpeR0sGLRJvGo89qhCUGH7qTrVzV49y1hgTjPQTkcApLGXJioJXvtwEOMLn72RfzX2gaeNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHV24A+8WQ/E1osBOfcSo1PmUSP3YRGowSdNIaqNjdbiPtiSH/I
	YXtN7XkZtsdELKlrkllI0ahCMY3Vj1tQpe9mQG//QmUy7VATGlTkOVsN
X-Gm-Gg: AZFdTZe1EMRPe1OP9V49GuCtPu7PHmsT/YfX0oQz8nun3BXBL8xT2vU7sTD2DWxXKOn
	Kc64I7NGY6lL1MVs4R5XhtsEvdvtKSVy0ONN0S0R5Bjwo3TYg7nv6WdL+1ZfBQV6lBSgbF9br5l
	syXF2CGwwjVDx3ycZZ+TWIMHE3yJ8K60TZbgHg7ua+qtXv9M61SMEoHhGKOYZfViiFZfPZ+Sk4H
	ANOpqyUbJGF7v86WAZRvc9E2hCJYpac56+/fUJj2YpDvR02gzD3N+dusRbk34PnbezVzQPzMrg8
	ejf3d7S/Z9henU6YUd7/TI+GqyytrjZzot0msiGR7/0MTrh77BJEmcIHk82ja3iPY6JGEuwTXMe
	V528a1UfCKU9aq1ZdcbB2tJklkwBRbjTBpblTVqrK2qhuUJxuDW9NTQ8DiAd6inSi9KLYrPFV6U
	wukRqr2U/xWWe/3HegJKUJ67rD9/iFfTOIfAn7cZXLYxQdO7WN5y/W5HlyCkk53VhMhmnJJMOJz
	qzzylb6f//4+KgIEuErtrIn6Up8IF3R2M6OwXiaFXJ1IlRaIyp5dovP8WN7npm3y6zyU4U9bZet
	nnfpwadTyYnbA4TCtuyCWxAgsbrFfLzjHaHKgzB4zccEFL6FGl2DEuG4mY8NjU8saUWs1uIhDqJ
	Gt5lfAw==
X-Received: by 2002:a17:902:ef01:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f5211daba8mr24280975ad.5.1797431294345;
        Wed, 16 Dec 2026 06:28:14 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:8842:f437:1e12:8a3c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm50071985ad.13.2026.12.16.06.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:28:13 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: ramonjesusmiranda@gmail.com
Cc: abhinav.kumar@linux.dev,
	bod@kernel.org,
	dikshita.agarwal@oss.qualcomm.com,
	dmitry.baryshkov@oss.qualcomm.com,
	hverkuil@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	mchehab@kernel.org,
	stable@vger.kernel.org,
	vikash.garodia@oss.qualcomm.com,
	Shigeaki Asai <asai.6265@gmail.com>
Subject: Re: [PATCH 1/7] media: iris: return pre-queued buffers as QUEUED when the instance is in error
Date: Wed, 16 Dec 2026 23:27:53 +0900
Message-ID: <20261216142753.59936-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-2-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-2-ramonjesusmiranda@gmail.com>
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

On 12/8/26 18:42, Ramon Jesus Miranda wrote:
> Give the buffer back as QUEUED when streaming has not been started.

Tested on a Radxa Dragon Q6A (QCS6490), kernel 7.4-rc6 + the Radxa Dragon
Q6A DTS series v3, BOOT.MXF.1.0.1-00549-KODIAKWP-1 version boot firmware.
Video firmware: qcom/vpu/vpu20_p1_gen2_s6.mbn (Gen2),
                QC_IMAGE_VERSION_STRING=vfw-3.4:rel0059-6b205d3781e0dbd192a3ba6fb1ef00733bac58a8
Also applied: Vishnu Reddy's "media: iris: Fix issues exposed during
decoder seek" v3.

- Without this patch:
  When interlaced H.264 (MBAFF) content was passed to iris, iris
  reported "unsupported content" and the session went into the error
  state; meanwhile, each time Kodi (via FFmpeg) attempted to re-issue
  the STREAMON command, a large number of "WARNING" messages from
  vb2_start_streaming were triggered.
- With this patch:
  - Following the same procedure, no WARNINGs related to
    vb2_start_streaming appeared.
  - Since iris remains in an error state, Kodi does not switch to
    the playback screen and instead remains waiting. However, it was
    possible to return to the menu by selecting "Back."
- Note:
  - For this test, I removed a patch from the Kodi build in LibreELEC
    that forces interlaced H.264 content to be processed via software
    (normally, such content is not passed to the iris component).
  - With this patch applied and the Kodi patch restored, there are no
    issues with the playback, seeking, or full-length playback of
    standard H.264, VP9, or 10-bit HEVC content.

I used Claude (AI) to help check my English.

Tested-by: Shigeaki Asai <asai.6265@gmail.com>

Thanks,
Shigeaki
