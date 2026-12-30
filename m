Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668029;
	b=2YSAHFJgRmWilFvT5mDgjJuLETlMRp3pOy5xf3oNENzzEIhIUd7edM4Nt+haaPQlIm1I
	 //k0ANlJm904ZfPAyNZaSYfnMNRTYsF7DUMeoYleaAhhUAoKJaYTkyRORfzD59ZNmhxcd
	 tvC+Mgo+ELj9CWMsBxiTlSGhobKqvJ4DHxuD/ZrFfC2KXIg2JvUE3CvI6jcuCLLbDGU9R
	 IQE8JBENqfUGZyRsQ1Cs+4QCCTAJLbbocR9gAynZ3+XXV6SU6OE/9dZxUhyaQT2M98RTs
	 pHLsq76NQSnWZ2jMI1V/8kmXBKNh/TuowGJIENscvXNUxPe4zKBhfJ/tVjh6SbYHelA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nmqG0xwI961SD76QOOuU6PY7rTewfpWo55emmboMl2A=;
	b=WKOd1giTEcK6iZ6c/MhAY8U9PcP/TgOPEcB+d2NHnAhGlyW4DJEQpAhkLU7IU7xsbfQW
	 TN3Al0RC34D0xbv80z84ZQTNF2AIkO8o2Qzo5mSgAnVtIQOlyc9pgPCSwO5YkEWy7MYFh
	 YU+WdkVDpbemh67jtFTTXeoMgWTsl/9nTp2Icm2J+OE3OhJ/KLMscti0ew81Ju4eB/IGD
	 vBQcyR0EtRfdoe27iP4JzGD7CJ6Fq1JesWJ1rYNi20hIGwXGrfAd9aW0Cuqm5zSCT6tQO
	 usnTAZ7on0Xw2POjJT5vVEE6m/RFbd77E53uHT6VnClEXV2B+7mcFm7JEyr73TeS/yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIYUFF3Y;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB3B606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB3B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIYUFF3Y
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso65670435e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668027; x=1799272827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nmqG0xwI961SD76QOOuU6PY7rTewfpWo55emmboMl2A=;
        b=aIYUFF3YwnpfxHX4UzkVmDF3GPG99sH0U11ZnwD/Pe672Sqk+kDEJ24mP/EKVbRAB/
         ONDZF1sDwpyQYafm8y9TxvfDTgSOB5CwbjV1HhpRZfLu5HcMN+s6vHuaEnerf4gkwWjE
         uRhuaO07zgqfhsppnd64AtTuEgbSqYdopOIFjRCbPFWzr9SlL4f5PInpr8LSIfjxsFpP
         K885w4mfyzacmz3e/ZOpqBKouc7NMjOsNMJx8nZfQNRLm4xe+mcmvPsipamg8f28VZVJ
         yWmzZz7dFIUueAd1blRZDOiwyX248hJ91isTbJZjPldjfIzPwKKvtGIrVWpKu95mw+QQ
         DaZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668027; x=1799272827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nmqG0xwI961SD76QOOuU6PY7rTewfpWo55emmboMl2A=;
        b=a5U34mJBHnQpF47KLM9x8OAKvriPMHDMjfbaX+6MjXQppmIKNKT3SOSlHh+UXm5Wbk
         ivdaO34xOK99XORmg0HXQ+kNyClgj5b5vOIXJb3uEgHrkFWtr0goUmYlMdLRAn9xgzgX
         E3vfOuip497tOX6qTp73qlOY7qVXKRvo9kOv14PGdmerbpl1+g/WsOk/PdEadqPV57P1
         lq0yDv2hmQQmkIBit+lyoFmV468eyzEXQVmOwwxwa8lmc6YT5Av7YrwzPxZEXziUztms
         1tDDFOQY8Mxfa2m87l58s3+Lc3E1CET1uLVnaJfKSKYrSdfpFfWwnhwUuHic+sIfgTbR
         u/Ww==
X-Forwarded-Encrypted: i=1; AL+hErHgE96A3QG2fRwRx4ISDjer4B4E1++yrdtP+8urzyYa0S75aIixeJpjqG5AVZ3pxrC9ad+eU97KGZYZ0Yc=@vger.kernel.org
X-Gm-Message-State: AB4q+uExL1dhWZZ8t+smYy7g8lZKFKDFV7yjBEJ3SEx3SJfbMofIUPKt
	OEUlDTdM0MwDiarhIeAeu6SQM2YNgHYGlslz8BRFsxwaPhwQ48qk6/rH
X-Gm-Gg: AZFdTZc4i7uNZmJ4M7r/pZG6+oqi8pcEHFqToLfJ30FXBgqaDTNFqSnd7xjB6TAixRN
	UfR/3Ior5yEBMZ2/4boJwHncG3ixB05rVz4ZtLEQ632YYfzBA6FY+o444isZbj9tcHBrkVMldrP
	lL+licsx9XT4cC5Q3NX19Rb/ncuGQA5zGug1wcGiTYEFek1MsXe6aDMkupGGx0L+afKFQgEHGwn
	A3vAu+DqsVuK+XLe2zSofBKhU4v4G1DRHRAEDJzUrX8Uqt+cFnurDw5SHF/sy25jByWCfqIcYGm
	i1aGn8/Fl/OcbierBMSzb6snMmgi/YsuAwQSgbudTruJKNiD2bOFE4nzmTg+ADMU7rjnK34Wr3J
	49D3PhLxTrwefLD5p5doZ2wK7kL673CjR9n2/0lsT6baO5/g7Y4F3ZI814CVYak0HO6B93Egx7k
	sMhFNoTCG5lRh0/MBqWh50ySmn+IeyF9V9f5LA0ny2QW4vqYVrxbGR7U6nRncCfl5w9c2L+VN8P
	+HdbDbvEnEhPGZ/mBkkvxQ0XJt7Wrdmnpx42Xc8I/JqXVG1UnosjU8o2s89k1b6zTtaT2VePjc0
	UlA6jix0KP0P5JeGzC58yEwxILr8aUaIsGvtt4bQj2E+rs/diR74hZxi
X-Received: by 2002:a05:600c:3e85:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bdcf8d67e4mr437167755e9.21.1798668026957;
        Wed, 30 Dec 2026 14:00:26 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm73525805f8f.9.2026.12.30.14.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:00:26 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: Brooke Basile <brookebasile@gmail.com>,
	Kalle Valo <kvalo@kernel.org>,
	"John W . Linville" <linville@tuxdriver.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH ath-next 0/3] wifi: ath9k: hif_usb: TX stops or pauses after a channel change
Date: Wed, 30 Dec 2026 23:00:21 +0100
Message-ID: <20261230220024.3867650-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

An ath9k_htc access point under traffic stops sending data for good
after a few channel switches, because hif_usb_stop() frees the TX
buffers of the URBs it cancels. 2/3 fixes that and needs 1/3. 3/3
removes a pause of two to three seconds that follows some of the
channel switches.

1/3 and 2/3 apply to 7.2.y and later; older stable trees need a
backport of 2/3.

Mehmet Fide (3):
  wifi: ath9k: hif_usb: clear HIF_USB_TX_FLUSH when the TX URBs are
    allocated
  wifi: ath9k: hif_usb: keep the TX buffers of cancelled URBs
  wifi: ath9k: hif_usb: do not leave the device with half a TX frame

 drivers/net/wireless/ath/ath9k/hif_usb.c | 60 ++++++++++++++++++++----
 drivers/net/wireless/ath/ath9k/hif_usb.h |  3 ++
 2 files changed, 54 insertions(+), 9 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.0

