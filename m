Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090085;
	b=XW7BAaCCXaitgBj9ZYIAE6zDOzFMhmvEgkFO1N2KVwG1Ea/Xj4g6dx0LE0IB0c7DvQB4
	 6R/IqUfq9SkgZIBkXcJIGZH+YT3mhQ6rl3RNM9Wd1MkOljiNpDQsRYEsy/65ZdPcYM++q
	 C+NOw9UBjjzWuiGpQvC9I6GZ38uL+45wOht9+ip9cYju3RSSM+gkQOpki0TLV46Ho4r+2
	 zjbCdoY6n6q/mzH2vJNMqHgTjr8YzGYhoQxZqRwGtB45qTwZOdJEumwiM79npdEw8L2VO
	 k2+05xRH5/DOik13v2N5cQev1gwIFGpJdx1IjSc/Qp2ZUA4612g9jOnCbfjlb4wDXMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=G3VtjAPHn+GRAKK2tNPlKhuiYTgjbS+rl6KynqPGo9U=;
	b=PowoLpFPy99MH3s1Xg4GdnapPM4EzgeJR1v5K1jkEddEL0dCBmZUysTCOMITQbTzdytz
	 bQ57BL14y9zGi5lqF0TKpvJOhCylbWl50ZJN/EmlrDUeumi5sZCrT2cVM3+xVMrKxBqUF
	 1mN1ELvefjTsr6igWAkW9NTLC23mF7Fd0gyA2KRkTrRPxoMkSZ1S9mTR3yw8SLuGYgHLt
	 ll779P8LSiJAbHVInb3YruOzJuTZ3vttaXnjPuv5+kw6iaoOChu2Z24SC2aSb1LjI4Dsf
	 LBjMWnrorwPYS3ewf8h/LW40XDO4keDPEWOnOB9MzliydNMxaTozVRDUFtkBe7/oEHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00kyxeqR;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D213606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D213606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00kyxeqR
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so19397295e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090084; x=1797694884; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G3VtjAPHn+GRAKK2tNPlKhuiYTgjbS+rl6KynqPGo9U=;
        b=00kyxeqRKxsqCG2QslhwNG4zICaA8rVkp4GLFG7Npxvu6arejwmtPxcZGd55SN9kge
         CUTjmwnl2jIuSatcTfl/CS5G7UgdLUlu/aTkVD06JMKv2gTJWPJT7RoDkOwwrOezz5d2
         W/f8jY0NM0fbAxDFRbnZLyBvTILNCyIUZr5QoEh/NlLqmXni+Pikv7Khln01gN1aeoJT
         H6S6IVJBoDYGo0+/g9cS7Zupm9NZpGcmXJy4uJSbkn5SLHLDQ5nppbH6qpE6nu7rNcXC
         QdGFIkGZHpJ7/OBIHSmi28ek5FR9IoHuEEgnhhntgcrl1uwEteLwFa3ci6uwhceP+gNx
         OV1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090084; x=1797694884;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G3VtjAPHn+GRAKK2tNPlKhuiYTgjbS+rl6KynqPGo9U=;
        b=r3nDtCpyaFslxnW6+RfSbaqJu8LvHwav/udDpcFLslVzngiPp9IPz3lH206oSCWVQj
         vyGdWunESdTWQGU8HctnO5eCV53l8LSkkQTUfKq+NS2qhK5xVPJJ2w1gMu5kYTIHpuA1
         6572kJn4fALVo6z2MlTCscyo6rkAp8WslTRbBlFZCTDXB/Fv9oijALnAg7vD6aRL1SjD
         P5IM9NASG498Vk9WRtRwE6OqZ+PJl9iazALGX4AwzI+gC6jp8KSdoRua0oAhuFtV45qE
         e31suLvm0oO8dI9rymjoxxTiZrCg6BzTMXUfqnlQoy/X9tYyFZXqOJfezzEpDNuOywNa
         bwfg==
X-Forwarded-Encrypted: i=1; AL+hErFhDnVBaWuI7B1azBKSOAz8wRS3Gsu9bUTJlIKIZzsMLnsfaAJR/PiC+WROpqER9VUrYOK9wd5lCZ/hlSQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lwLVRG2gFQrSZsTlRzqhPlr9f8KGFlyH+S+Y0L41eICefhHK8
	QU2d+Haf4+VrghcI7xrCmh0z5qfRnGWOXsHlCdZvUjfW68vljtzSS5E9
X-Gm-Gg: AZFdTZedgHWmoJh5bhb8YahH1FTZfe1PutUy956TdOUMOmujZRdoDye5d2x1X6NLwK/
	rQC3XUUo+c5m6V6thfkTF1pweXQvMhDNXw80t+XrwaLKYEPwx7zKNBXW51HPCKG6E4lxDnkpeTB
	stsWefjD9tqVx0V7s1qbkHrUSI1J5UdzlbRNcDqIZBlEmMWDrj2cr7yuvY9uvNTzFAUSsP0c96B
	RJfBHxKjREMZXxkqZnZkDUQnovLgQWd7eR5dwjZlQKmHQLleKAkeHlSIcBdFR/LMPRR5tz5dGXf
	mUDJGJJf3i2P0eObuQykvg2qUTl1Kd8jsz5PBpOctGp158qcq+cC9IbgBF1wOYHmWDxX9t9MJTl
	s0jCDFCKT6BhHeLS1aVE9Xwd3J4+ms6K77VN5SpJ0SAdtUuW9+cd2c1VNgc54TbCPwSGlfKo+GX
	onpaWpAtapFRlWcUQ8MUhKIyKi5KATKK4rXO1VAMFSo3WCNdMweKf0lO59Euci2v61REINu1xwI
	I6L+pon01RdC4nz8GsuFdhvghpxkPIoz7tGKSDJgzpUJpnfUiy55ert4kPHqPZEeoRRMiYoEEqJ
	iHpIY3m93fJhveD+8CDvNuXH/RRl/YXYsRhvrimsWZ+jL4aKeyZCZfOAd3WKM1Hxqk7xR2PhJXd
	4+zJGAV9Gaa7+hZrcnLI3K8M+fbVYspVEe8CGg+WOexylcKnoNrt5uQ==
X-Received: by 2002:a05:600c:c4a6:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bc368aa081mr28259435e9.24.1797090083671;
        Sat, 12 Dec 2026 07:41:23 -0800 (PST)
Received: from [192.168.31.84] ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm170466585e9.1.2026.12.12.07.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:41:23 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Subject: [PATCH v2 0/2] platform/x86: lenovo-wmi-other: Expose fan sensors
 without Fan Test Data
Date: Sat, 12 Dec 2026 16:41:22 +0100
Message-Id: <20261212-fix-lenovo-wmi-other-ro-fans-v2-0-99106e414897@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2N0Q6CIBRAf8Xx3HWBodlT/9F8QLwqieDAKOf89
 9C2Hs92ds5KPDqFntySlTgMyitrIrBTQmQvTIegmsiEnVlOGaXQqg9oNDZYeI8K7NyjA2ehFcY
 DrWVZZiJvxZWTmJgcRv/IP6of+1f9RDnvzd3olZ+tW45/oLv3X9EL5TxLi5xxlgGFQbgJzWCDF
 s3itQiMFfduFEqn0o6k2rbtCzU+LDTPAAAA
X-Change-ID: 20261211-fix-lenovo-wmi-other-ro-fans-1bc993a6fa85
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 platform-driver-x86@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797090082; l=2202;
 i=karpenkovladyslav227@gmail.com; h=from:subject:message-id;
 bh=4Kat7SoZT/9v8AoxU/Yrmd/hCnWXF9Q9mv9f7zcdUuU=;
 b=x9+uLFUbzDjniXejdYIjji2oDem8l9cz6cw4F9n8YAfI/I0HhiJSACQDvqJFGKtRe3hICPpXB
 pB7gOZyNpwaD3owPzxExNiLm5Q7kghUYLSY+1LnTyvDmf6wqOLD2YXa
X-Developer-Key: i=karpenkovladyslav227@gmail.com; a=ed25519;
 pk=w7IGqmD9QlFJxWxRLOSj23do9QEIuVMCQHSHtzenNJI=

This series enables read-only fan RPM monitoring by default on Lenovo
laptops whose firmware advertises fan channels in CAPABILITY_DATA_00
but does not provide LENOVO_FAN_TEST_DATA (such as Lenovo LOQ 16IRH8,
82XW, BIOS LZCN45WW):

1. Define LWMI_FAN_RPM_INVALID (U32_MAX) and return -EIO in
   lwmi_om_fan_get_set() when a fan RPM read returns it.
2. When cd_fan_list is NULL and expose_all_fans is not set, probe
   readable fan channels with GetFeatureValue() and expose working
   channels read-only (clearing LWMI_SUPP_SET so relax_fan_constraint=1
   alone cannot expose unverified fanX_target attributes).

Based on pdx86/review-ilpo-next (f5982feac39a).

Tested on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) with an equivalent
v7.3.6 backport across default, relax_fan_constraint=1,
expose_all_fans=1, both parameters together, and sysfs unbind/bind, and
compile-tested with W=1 on review-ilpo-next.

Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
---
Changes in v2:
- Split the U32_MAX -> -EIO check into a separate preceding patch and
  label it with LWMI_FAN_RPM_INVALID (Rong Zhang)
- Rephrase commit message to describe cd_fan_list NULLability instead of
  emptiness, tighten the intro, and drop internal EC register names
  (Rong Zhang)
- Drop " (RO probe)" from the visibility table row label (Rong Zhang)
- Change dev_dbg() failure format to "fan%d read probe failed: %d\n"
  and trim lwmi_om_fan_probe_ro() kernel-doc (Rong Zhang)
- Pick up Reviewed-by from Rong Zhang
- Link to v1: https://patch.msgid.link/20261211141553.762523-1-karpenkovladyslav227@gmail.com

---
Vladyslav Karpenko (2):
      platform/x86: lenovo-wmi-other: Return -EIO on invalid fan RPM
      platform/x86: lenovo-wmi-other: Expose fan sensors without Fan Test Data

 Documentation/wmi/devices/lenovo-wmi-other.rst |  5 ++
 drivers/platform/x86/lenovo/wmi-other.c        | 67 ++++++++++++++++++++++----
 2 files changed, 63 insertions(+), 9 deletions(-)
---
base-commit: f5982feac39a9181dfacf83bd3ee93b6ec79c14c
change-id: 20261211-fix-lenovo-wmi-other-ro-fans-1bc993a6fa85

Best regards,
--  
Vladyslav Karpenko <karpenkovladyslav227@gmail.com>

