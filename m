Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536601;
	b=G46FFH+ej6a6QgQdGQuBJsQg4K1F5dA78cofdEToTVUL5Uyr0a/jM+6HKPsPGWPgu4GW
	 p/9KEOXxy3GKMe9RR81IHVQJdF+5UiGMJ1XgWhcb2oj5MKUU88yd+kR66of4GdQpPYFNl
	 HaO/OOQYEWEWGJslYzhs4U6RY60nTfmkrbrvglwjalQk03xHUeGt3KFDuw+hzZnD3gk2l
	 ZrJIGBRkNn0P+aV9e19sxuffvDhhQBLkwwRWz+u2xv3gHPMEErqILg6w2OSXxH0WJfF5r
	 Dc01OP87RuiWWmtpFf2QhW4l3e3Ot2TO13mrBHYtQz8/ahMmeFOZAoorJ5tg5Ib6Mfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+1J79lwmgKpMprpmwx/rgNsMA7aTnqlhhgjwNYbcdJ8=;
	b=wdIecXJQsNgRiRVL994UUnbJMk5GFinuhhfmBpMH/u9tPZWISjvJ1a3+hLQvriCkD9Tg
	 IiTdjfwHscsbNf1WQnsUWeVY/ZqWB/Nl7idrCSCzCvMlM2SDaxINUMv3WCqCphabRSNT/
	 x/U1y1vcx3d3lfqRgn8tlzrlgbhrgN4UYVRkru92fnypNUfUF5RG/j1fpgBJ/kea3xY/S
	 5YSjlsK7PAWY+MaHh4Gtup4JeFYSvn8MfotrXOZ1sKDefEJcF6R+H1L/W8mtI8vv9bToU
	 WVcz8AxfvXxeeajP0Yd2p/B3bzIW5wU5soWYpp5itzgs/SY6hVvD8ovtiu8X/RbrPZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dLr/qwLz";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9F6606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9F6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLr/qwLz
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ec721089f9so731108f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536599; x=1798141399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+1J79lwmgKpMprpmwx/rgNsMA7aTnqlhhgjwNYbcdJ8=;
        b=dLr/qwLzZOdggsRNFoHpG5LpTrUk5SZNFFDrqmOpBs+dBvi47S3/LQI98uED1rLHz6
         taN2CNpWBX3dZkxTZBpkoXrdebKgFEJHoeHC8pIx+PSIxKirat3VwWG1s+P9W9Dot8gz
         kQwIaleAD1AlfypctpgAf+5+lfN2X3l4XvoWV89HQBksxi89ruoifhXF0Vst/lYpES5F
         N3GyUvNG4vJQtmFabTtTcazdv2c4jsglWAtQLlzZXcJJmVLAlS17XIPNQU8hbRqgy70M
         F1EMXbQS9OFrf3R1Oqo21zOM3iPglYAVwrXkNPcgPjv0b2nmga07cyxZc8q+nVvB/unt
         Kc9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536599; x=1798141399;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+1J79lwmgKpMprpmwx/rgNsMA7aTnqlhhgjwNYbcdJ8=;
        b=jeiYaQvhCHw5xyC0rzpqvHkf7/ZlsnUp4zSbQHy/yfSnx4iETfLFOjAmHlGN/bwA/B
         k8w5kvWnecVFpP7VAvmTwwq2SAqsFMKSUvhxwYqzXozdKNv8J1/LSmjVIwbM/N0PGOEc
         JrQBK5/mSBZKvjlzjC189pPxvOFYHuwXagdYkwD7/uC0S3eQaikRhKvbfVOwZZSvTm6/
         D122O972UzQzngtYmLa5nzwkdguaAATfan45f1C0jbR+/z/vieDwT3RmCtPw5Q9reXDd
         H/BxOhDV7Jfl5HYd3RqAHe/LtwDLGXBMv4brWyq7PwjBrlQ1gv1rU3Nz+kpL1ee/1llF
         Beew==
X-Forwarded-Encrypted: i=1; AL+hErEIZdh5O+uIQAO3zb//+nYVjGbDzvW6sIKanUTVq+45pfM7Z0WYqCRNfG4w14PM7pJjz9L2KL8oDEGKu1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8ENZFOPPwH7Ps6DRIwUx+5VPpMiaHfii9YgyFNZkbk5v9mG0e
	XTZ0OA1bOuG6KuOb2fiP37U994WkCpBjCXAVow3WwIzlT60XF8jV94dV
X-Gm-Gg: AZFdTZeK6rqLQGkfSzcu6JNRHDn0JdGEWiD+ROq6bt3wBevgD2lAfXyJaDNwu128Enf
	AumhVuO4RllsWLHkEWKZG5XuOePKmZcBDWijgl9SfnXYPdv39if5B1dHiBDFDBlxlKZ0vnJ1qdE
	WZDVCZqrcgJIYXXLy5IoDGFYnNXpBnkB5bqotENbGHB7fB37o/B64gpKK1+AQjc4Jd2tsPk+u2P
	H8N3SpTAJmAfkhHcppimx9HgKeHXeDLoWf4AJizbm1P1LrHXF71QbZ8MggTHBklYKGqEuSdQZB7
	S1KZvTd0ytWuTbfuF7PeDM1pB+Dt0Y81Clxr6fuNjVKJOnDBdt+nbi4UYA+TxFmj63eNjk/Qnqw
	yDSAM6s0uQr1pgy6uEC4WNPo0pzcynAKskVXZ2QHtcH8Ufo5RdfnLjud4Ymh/lMUUok3Gh9dp07
	eTvD4kELVJU1+13IsFvKToZI3HZgosrmxlUhzLhYroHiXmfXVMYtZW3B2vEftkx8Vj/TdTNoii8
	1vnUry8nc3VtX6vEq32hSnEpK/Yfh+YlB4upRIT2lcBKgIE7VIaQ5wf+7x8NKH5K6GQEbHGtkQW
	SrIY4fUCpkjJuIsdGlBGII2MoCxulFw2g4ibMQViXGgV7Q71Fx+RkSews4ot9WCM9QqIXVztmP8
	53njXdNUGXJxX82kG0+6uSczrC0oSsRVqbEP19nBFgo7U/qMPIhQf/sbbZMzA4AEKaoqa+JdPO8
	ICRxnonRd1p1KPH+6QAnc7UYwIr9Is2XkpH/yRskjHeTJ52A==
X-Received: by 2002:a05:6000:ac1:b0:4e9:a85b:f00e with SMTP id ffacd0b85a97d-4ec1e238218mr4261470f8f.21.1797536598887;
        Thu, 17 Dec 2026 11:43:18 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm16273088f8f.4.2026.12.17.11.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:43:18 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Nikita Dubrovskih <testname142@gmail.com>
Cc: Denis Yakovlev <denis@mfthesun.ru>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 0/2] hwmon: (honor-fmi) Add the Huawei MateBook 16s
Date: Thu, 17 Dec 2026 20:43:14 +0100
Message-ID: <20261217194316.20917-1-christophm30@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fans of the Huawei MateBook 16s (CREF-XX) are read with the same
\GFNS method as the ones of the HONOR FMI-XX, but its firmware needs an
argument of four bytes.  Patch 1 changes the size of the argument, patch 2
adds the model.

This replaces the hwmon support that I had proposed for huawei-wmi [1].

Denis Yakovlev and Eren Özen have tested the four-byte argument on the
DRA-XX and the CREM-WXX9.  Nikita, could you check on the FMI-XX that
patch 1 doesn't change anything there?

The DMI entry conflicts with "hwmon: honor-fmi: add DRA-XX fan support"
from Denis' series [2], which adds its entry at the same place.  I can
rebase when that one is applied.

[1] https://lore.kernel.org/r/20261215232341.2420890-4-christophm30@gmail.com/
[2] https://lore.kernel.org/all/20261216134211.61142-1-denis@mfthesun.ru/

Christoph Müllner (2):
  hwmon: (honor-fmi) Pass a four-byte buffer to \GFNS
  hwmon: (honor-fmi) Add support for the Huawei MateBook 16s

 Documentation/hwmon/honor-fmi.rst |  3 ++-
 drivers/hwmon/Kconfig             |  3 ++-
 drivers/hwmon/honor-fmi.c         | 17 +++++++++++++----
 3 files changed, 17 insertions(+), 6 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1

