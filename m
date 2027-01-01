Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817064;
	b=Klev4wXcIJ+FYRfkEgD2OeII/JcFpXeAqzhAr7vGPbvHjjNRydBV6b2qkC6TsJEBe4WV
	 wxp/Cv1sbDkUFjZUrq7Wh2lE5Eweg7DGXX7DUC8gIykPpNnmSUpRj5HitVoaN8JKnpFua
	 ysTpmyEKLb3/6JKwTRI59cz1mrFepZF6IKuBT7/yBI54XPDkXcmFk+FWovEPXqC8myBP3
	 E5T3FH+t++4vwwXHv90E++wsbXZrMyNOgtGWtt9f01gl4q3k0ClXDqKBTd0pITp/gfRzf
	 tkI82i5LvSsCGasvcILbH/MWvcxKawA1GF2MyZsF30GhKPrvper8hFkt3s915dbJk8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SNqpowSJQiFslX9VoIVRjrS8Ez/SCKOenpJZGqjObUs=;
	b=xPN5tzvY+8cudrhI0WolO4rnQerfF3lNbYOzbv+VwqUKGk0qbHGSdLI5kgI8M1rvO02H
	 h/K7kNJQ00eyzQraLFyyA8cm3yByCXwqiu9MbDQC3zQaaIVW9mAGSBxos4QnI03aW2YQK
	 s6k78dkJ5/ZEylAb8qRpLvdC4xmtec9HaglbvW78d5LVhafFVQerM0EJPTEf04UvDOMZK
	 JDTAsMOw5TLYvjKP+goe9FFVgNZ3HEA0Fyrsh0PSfQ+LTEloIKmM1KtbjZTs/hIYeNT87
	 8/ok7wb55PoLzX7kFYOvdF1r5kqrpBRL7uL0ZPzg/DnJZQ7UGnd7MD5BZIC5urqKc7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AiY52p0h;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD31A606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 15:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD31A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AiY52p0h
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f743644693so49526705ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 07:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817063; x=1799421863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SNqpowSJQiFslX9VoIVRjrS8Ez/SCKOenpJZGqjObUs=;
        b=AiY52p0hTUdVI4QmYtJT9tliWEVWD5XRlV/IOdKC49MIwNED3RFX2y3Adj+2Jpzoxj
         CvzLMbLWoIES7eJbCq/KyeKOFxw5bHEfLDERz1V6vxZcGJKfyWDKTJNNyOZBE3GKo6kP
         Llxn2o9F/mswZc3WKGNN5QFrBTXEV0mIcVwwlSToViFTSe68hmONVWSmVARxIRvrS1RE
         BdEdcyfBWPxm5xEzXbneBhupBWbcIvgO04sY7C3NA8z11BMnC4Cj16TPT5KdjwBoWMlq
         HGy64WDJO5dDkqRFbQWY1KKlukSDMSmQaz1wz3JR6tZ9IRpxIkOIIEw8Gz3mDl3AXt1x
         e3Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817063; x=1799421863;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SNqpowSJQiFslX9VoIVRjrS8Ez/SCKOenpJZGqjObUs=;
        b=G7qqBlNd6xLGVpYwy1jW6bzEESZfOPNovjQZYTY6Jo6Y3x5nwWShW7rDvrk7rXZGxZ
         FRX6bKXW1SsbXo3lK+Gr9I5h2atjwwkOJp36wAx3CVG2p343yPembNcZ93I+GxbRmWCY
         8Lxn/7OMwU+7LW+Q2+HR8x3JG4lHZGkE1Wdmquf1/6RxKeIv3gYQzftwds+aJij9qfs9
         rKe8ZEkSuYlWWvpfQw1W+0H/YXgFvPAFW4jOdCeZ6x0FLPw/d5fqsRvjRV4Zl4ZV7KKO
         iQU6zw40UfUp/gEwEV7BGzUezs3h+tv9IskzBPbwwvpYwJ6sQPxglMkdo35S4KoN6gfn
         /cQg==
X-Forwarded-Encrypted: i=1; AL+hErGMtHhmUBP3PG47lSvJL70tB2OqRZsisFevWe9aA2oBCBTZ8Eln3A6BGdUdWt3R76sR4EXcO1k/7/eVCzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGacpZdHAlbIGaVcJPAg6OLS2NOd4XfNVWdbkb5DexbR75felAW
	MBAPf5sArtfFwW00mPY0odINarw34geOLG/K9z1h05M878ZECBuDBpcXCk7x
X-Gm-Gg: AZFdTZfw3nM5Jss83+17lgHTSSgUcoLf/Ec4deu+0HWgHH8lM4EJyIWKXObQTtquPcf
	N8KtlFPu7I580hEK5N3aLpdINrMmBqB1D1oGWrx69kIPjcduR7ntF6g4k4b1WnFcFMkSO0JETV6
	XW6ZWXbEDjmeLvzRbbCsy/7ZIHN3IvgGxuaG/0FzWRkC8JgX1KOXZm3zHCN3ED+aipJy8d5H50E
	tp4qf00476I/W+0uzSQ23Tz0I0J6OqKB1+5lVQmyzEdJ8yMUk2vUMpeWjnjUWxt7E/hTFjVqY/a
	CLztjeHcBpIfNs0onMilCzeT4iLv5uVQLejYAH/fHWuO/E4/OVC00gTSLph1Lj8GZaNgMGi/3QV
	gwIUMHOGD3eIYjZ97laOR+bRvkqqEaNs1DqiNq+iLSdcTjeuzI2BH9PRII++06bylM37VxpYqwp
	vj0CZSI+59dGk4XkQ8Wf2iuwhagW4IjLlaE0hFBgzoIeRmK0FgJ7zRc3SsWGfzl6l/maVeXoFIi
	17b/aK7GDCKR5K8tsKESuOV+LHOiG5vp3gl+UhFLjG2i9K7rsQJ3Budao9nRtC7faDV+VbLbvnS
	E2mJGujJ8K0iT7KLKmNZjjs3g/Rt2Yn/9q1hbunhlaRD3zqIc8a5/1kdJwmDKlztYtswUWCo4/H
	fxh+hz45Z
X-Received: by 2002:a17:902:d48e:b0:2f8:271a:e0ba with SMTP id d9443c01a7336-2f8271ae26amr129170885ad.60.1798817062990;
        Fri, 01 Jan 2027 07:24:22 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ee188cafsm138273355ad.23.2027.01.01.07.24.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:24:22 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] accel: ethosu: Job timeout fixes
Date: Fri,  1 Jan 2027 22:24:12 +0700
Message-ID: <20270101152414.685388-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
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

Two fixes for the job timeout handler, based on drm-misc-fixes.

On i.MX93, 16 of 45 job timeouts hung the board. With the fixes, none of
204 did.

I made the timeout handler wait up to 30 ms for the next job to start. It
cancelled another client's job in 22 of 27 calls without the fixes and in
0 of 27 with them.

Tested on U65 only. The soft reset never failed on the board, so the
fallback in patch 2 was only tested on an emulated NPU. The two issues
fixed in v2 were also only reproduced there.

Patch 8 of Rob's v4 series [1] touches the same function. I can rebase on
it if needed. I can also send a reproducer in private.

Changes in v2:
- Patch 1: Pause the scheduler instead of disabling the IRQ. This closes
  a remaining race, and the IRQ is no longer re-enabled with the clocks
  off (Sashiko).
- Patch 2: No change, only rebased.

v1: https://lore.kernel.org/dri-devel/20270101122322.637080-1-congthanh.ml.2509@gmail.com/
[1] https://lore.kernel.org/dri-devel/20261029-ethosu-fixes-v4-8-4aa25e22578e@kernel.org/

Tools: Claude (Anthropic) assisted in spotting these issues and drafting
the patches and tests. All changes were reviewed by me and verified on
i.MX93 hardware, except as noted above.

Nguyen Cong Thanh (2):
  accel: ethosu: Fix race between job timeout and completion
  accel: ethosu: Use a soft reset on job timeout

 drivers/accel/ethosu/ethosu_drv.c |  2 +-
 drivers/accel/ethosu/ethosu_drv.h |  3 +++
 drivers/accel/ethosu/ethosu_job.c | 21 ++++++++++++++++++---
 3 files changed, 22 insertions(+), 4 deletions(-)

-- 
2.34.1

