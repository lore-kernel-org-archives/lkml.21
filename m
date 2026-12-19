Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691446;
	b=4ukwQAmZfG+gGmrthNhrKvg8P+Rkk0L/1OQ5LB7m+2+Iun7Vr5MCm4voHDYQJ8+ZtwU2
	 O7e3vtZbDRAYFPyE3TKiFjwzhQEOzkf93CMwddYknNB1GSQlWYp3vgyXNfbWxYAqCmRk6
	 mqYKl/qYL31v81mTApb6Zd5jIJ+5fq50MAkWrbfQAYCyxQjY5sy+LAJwUix/h4YxDIpyW
	 ZThULp7V6y05b0hs6hlp5F/R6EiWX1zNcnZY5R8vEbA0D7lDVrXOyMl7Rcl8V/sAfskJV
	 vMul33JKrVCniQXF9wooG8e7njoLMMa6E0rHkGxZ+lUnJRrS8GMsQc5clFzwOouVbHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lB1zVMgz6nOsOZgV1Ot1GRU4L7LnyxAikb1HvZpuG+Q=;
	b=keO7pghhphiq4Gcy3eqeo50ecs8dIl82WWPruGE+mWTMknA+dNfrj7+0vTPrd56DeTBx
	 RHUF+ZE2rDPQG1vTqB1oO7JHykKvsdR+nACvzTiV8j+F5dvJB89I1qv6d6VMd8FvM/jaq
	 /r928Q0oHGITS0oDsx0RffYcrz/642LXhNYoQh0dxCQ4GdoHopQb+g/NVXIF5Z19Gv99Q
	 dtzQxi+FOyamByxleJ+/UOmAQWxyPF57cDq85CndHbNhuDp3kNU3PtQgHLEhY0m/A1uga
	 mivfgIkzKGRvQnmNAKCGM88ViDoVRhHWQKQHhD/Z5Fe95g7q/lVuixfhO/ngeOwQdjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1iYXBUo;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085A6606A336
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 085A6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1iYXBUo
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1400402f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691444; x=1798296244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lB1zVMgz6nOsOZgV1Ot1GRU4L7LnyxAikb1HvZpuG+Q=;
        b=T1iYXBUolnNoxXATtv22CDbwTEoI3mKLBBgdAFIq6b8nXx7epOHpQQxPwXrkutZ/41
         435gfUDt1aDNNXazMma3rX/65l1Ahpz4u9iqjMlpqw2bGlem3r2c3X1CfETgM/THetzr
         8WqQW2Y/Ux8aIt2XSXpX6Hejy25bfTPWQk0lwmUpRzQhysbkxiXzXUG4P+9Yw8nK42hP
         jG3m+S77ieVpnFcVHf5ajFhPh2A+DYdsZbnntCqCTR+jVTshy9H7EcJWSMz65/5OR1uN
         wLMsCuvdB7/kgAZ/WFK6QBqHFbpxpvL2qhc8n/LycVpZkFoxTa5ouPGQgvP1RlfrnxIa
         4l2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691444; x=1798296244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lB1zVMgz6nOsOZgV1Ot1GRU4L7LnyxAikb1HvZpuG+Q=;
        b=AtAB4MwiQ91GVVO6SzDa909t87bOpg9TRerW8wI8bCuySmsN8uTmfYaWPdQ92dJ0cn
         cx7B8iAEywzCJJGj+EHt2fZjIdytDMpCgEnhccls90G2Qjpsu+1FkSIDcrVTdhdieICv
         BcVeI2YkMTHBVOxyLycqXc7qa+ldGvGyxzWGKYNqwCVPA85bfomZ6vgpnW76L2k1NJHp
         garhi4supaTbiQ6UcvzPAmSf8OPnuMLcJOWnRX3XWXlVdUBTcl7wvb6MPnLCka6+Huq9
         ZAX4y+HcIY9Wr0K+IoiKmeLqNfZyq4J7HLTmjf5zADvKfLWGw3fhcGppYpnVYy+2WIKW
         cgnQ==
X-Forwarded-Encrypted: i=1; AL+hErHQzCaqzEWCwVDLW2Z9kiWNOOgoyBxmEvJ8v1CpehK0Wq3aMVoeOzfSxMNJNlSF071o7yolmWGDnkApmAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFINNhk92CLJWbPSoGa0LzZpcg0xDG9glE9IczMhdIWNM26C3jI
	qoVeXomP2mTlSE2I4ipmQDP9AVjNstksw0X4e8yqmPkcSf4whnlHU8ku
X-Gm-Gg: AZFdTZeP1KkwqYB7Tt+7hDS1rNN+1QhU8rbGMbFk8yTN2CjDYOv7j00qddAPFNa10n/
	GNMEeW4cmTi30WHeQoUQHbjR/8JBGBQimbTOHnTJsz5i4bguFxyRM3RV7ZM4d6Uab8TY56HlLiS
	fRwYY1Y3n3Xiar8u7WP7uFkwKwVSveUZtVSV7KND9OLqk7DOXwBJyISiI3+G/juG2SdUMp9rqlf
	G+4VrFVVKHsBca9eho8uWUq0iV9LdBiQGhDUL05Ld7I9YZdKEzmYBHA/bzjUkhe89fJhMepRKXr
	0LeJmOUtxui4frseQ2+FzskDlINq0UHFzES2DSTUNqXiZ6DnR7eTRM4dpESK29ZBa+7Epyjx6Mo
	2UX5UmmV5ONfkxbZfnQ25ADt3iBYnVg1JDB9nGdoPB0ON8XR2H/M6EgsLr3zgJcXZ8+BVr1nP2P
	mPRLjFJb7bpCy18eyjxr/Zg5Q1x6aos3eH3jbj427dr7oCyF9vmLRVMiFX3DEuaa56ycZ2Rw+iL
	DxIn7LBV+4Sry6Jg/8GtV3OGpuVcn6m6PpRcudVHGDPgw7psm7S6wRAbqc8FOwskfwV/CucUaVk
	xNDy+69UZXiibRK2auZGvpNGk96AVBPRD+8BAc1Yp0lsJB8/AqIN06Temv6Rzzij8GSAhnoaMpD
	FNecZYQlyX5sz7KWP+SinTbzV1WGdJj5wZwC/dAmSrxI1AScAL+vFLgMzkp6SZe4zn2yMXc0Iim
	X7dBz523WFYcnDlgFaxFR+p6EPJ6ba2zvIOw==
X-Received: by 2002:a05:600c:4e15:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bdb257c95dmr31482915e9.35.1797691443876;
        Sat, 19 Dec 2026 06:44:03 -0800 (PST)
Received: from PC-Marco.lan ([151.59.115.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm43731715e9.12.2026.12.19.06.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:44:03 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Chris Simpson <chris@nilk.net>,
	Tony Garcia <tony@loafecho.com>,
	Simon Kruse <simon0x+git@proton.me>,
	"D. Manresa" <dmanresa@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/4] media: i2c: ov5693: Keep the Bayer order when flipping at full resolution
Date: Sat, 19 Dec 2026 15:44:00 +0100
Message-ID: <20261219144400.71270-1-rylos78@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <f9140df7-0fba-4461-81da-205a79fa5aa7@oss.qualcomm.com>
References: <f9140df7-0fba-4461-81da-205a79fa5aa7@oss.qualcomm.com>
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

Hi Hans,

On Mon, 7 Dec 2026 at 21:02, Hans de Goede wrote:
> The proper fix is to x-shift by 1 for h-flipping and
> y-shift by one for y-flipping.

I checked this on the Surface Pro 5, as the green-diagonal test I used
before can't tell BGGR from RGGB. The front camera faced a screen
filled with pure red, then pure blue. I captured raw 2592x1944 frames
at the four flip settings and compared the means of the four 2x2
sub-planes. The plane for the colour on screen was 6-8 times brighter
than the opposite one.

                    unpatched              with the series
  flip (h/v)     red at  blue at         red at  blue at
  0/0            (1,1)   (0,0)  BGGR     (1,1)   (0,0)  BGGR
  0/1            (1,0)   (0,1)  GBRG     (1,1)   (0,0)  BGGR
  1/0            (1,0)   (0,1)  GBRG     (1,1)   (0,0)  BGGR
  1/1            (1,1)   (0,0)  BGGR     (1,1)   (0,0)  BGGR

(row, column), with the flip state read back from 0x3820/0x3821
during each stream.

So on the ov5693 the vertical flip keeps the row phase: red stays on
the second row, and only the column phase moves, the same as with the
horizontal flip. That is why both flips together give BGGR again, and
why the one-column shift is enough. I'll add this to the commit message
in v4, as the current one claims BGGR from a test that couldn't tell it
from RGGB.

The test was scripted with an AI coding assistant, which also drafted
this reply; I ran it on my Surface Pro 5 and checked the results.

Regards,
Marco
