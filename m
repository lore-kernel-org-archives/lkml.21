Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882119;
	b=P9P5+MMkQEwOLntR+EWZShdD3VQY1jQiLK5p1662d/VuZr7yzfgqno90fqTqNrXPAcub
	 rUhXscb//agVksiZnYPfDo1XAsPtJdHTewAcV8PFqWQpjaDCO3L4MwICKAt67pzdSqECh
	 bJ5xaoh6AzomY3QVVUJoyc5RN64fjMoeh4QR+CAoStDf5yN8WWwkGYteWPQ0/pxlI02iS
	 zVoZBn5Cn5YdHkf8zLwKKJEvwUqoOks8qjjqTzhylk4ScNfWNPWbw5MJFIT8QEzKzfLRB
	 sE2m6zhV5lA+nd/OlfXrnRhzlntgXeIo/Nsw4g0PLVjhE20Y68T0lJJ/apB1b0ki8HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7/7/LNEFOP8h2fPrrEUOU7TS7/btNGkCdr+ssrBtd9U=;
	b=KeLtMNYdUkUB5hGCpSi0MGriq8qeUzxlUQD304J57Nole5IBRJxMXL52j3U/oZYME2dB
	 aOrwJYfR+lZQj896drVHywGbg4F7xP1vgg7jqVM1q/4A+gc0f/M2WiwXANvi8Y6E0IH6M
	 pq6QH5pdZCVW65MWrYITfCy77L5IW9NTvTPM8Sot4KJhauZX+Nhwt4GsE5h93l23G9FTn
	 43yQ/6ZU+8j5Dwlp84grU3nw8ZxAfRGZB6D2aXQ7MQMxwYREkBGy2jWy1SS4DC30traoF
	 Bbn+6BmFEnhbIyAkW4BMrN3IrWMtPvRtglNEWqCwTN7cCdhh41zhiJnbjZGnetiyBkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzdMxiCm;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EED606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 09:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6EED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzdMxiCm
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa42d64daso15693071eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 01:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798882118; x=1799486918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7/7/LNEFOP8h2fPrrEUOU7TS7/btNGkCdr+ssrBtd9U=;
        b=GzdMxiCmEI3gtq5UuMg15iMcdqcNtKkqVN7dy2K0e1PVoBEHYCn2uWoyFrpMZNWfbe
         ELKn+H2qAxy9eT/2RS6Gs9nAPnvtxT/RTYJMI8ockea5IUzlW+Y7rbvv/6VIvLyX0bwX
         PS5mD2MSlSrnnYIqZ9HdJw4vBVP9V4slQaXNNvnfV0EzSCqECpBHa+d63a63mrddBuDz
         avem65gv/t08R9Y1RN6FeV8ncPEYvMGaQSLPtiX3Y9WUrEdAGNo1exNmzdliEV64nfRJ
         pNekwQfzd9wJAbf6hE43O3iQnn2vIQnbiNXZDj6KAFqO7E45QqL2hMoyILslS5RYCbSL
         9evA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798882118; x=1799486918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/7/LNEFOP8h2fPrrEUOU7TS7/btNGkCdr+ssrBtd9U=;
        b=xRuc8FUAokjkLrFZao74gXGHgR60Qo7IBXnRn+gFaAt0WB0mNoSNvXIGqbFc4FWpIp
         MVScRclrORH+XmOmSjKDjc1yD8GWA2z32zvnRu6mFzJv5fyNNiRrdgcBwNg/fsk3RsRl
         yAoQIbyHmbDVPDh9GYeFp5SOJzHeG1bDhE0Wja1ruz+kyBbWTIg+eBWB9qAmIYybKm2Q
         ygBE41O2PgAP5HchbPFBnbgbd1BT+lAI6cFQ5VsEtMLOcLtLTjMRfbrW8inj4Prxc9Bl
         9XpbJxZo/ugqs/mgaznsRYB5fgapY04HFnKzZo3ny2OsC/BO71oUeC6WGPwb/14e4k+N
         nq2w==
X-Forwarded-Encrypted: i=1; AL+hErE755v+15tzaDT6QLvpix0UhC7vnFw5bsVh/YbtlGcXklDwYsKwpenTAzctSt0iM42EEghB6vpRBSnZobw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMOca2BCVpxiIOkqmMZg4TdELAYE+HPIZv3H4Tx/aNMRofOSLp
	evowUIALG8MeRxSqxqTxb8uVYpAYsvMPPKx3xlB0lP1ky9I6HpU0ei/y
X-Gm-Gg: AZFdTZfIm9uuZtYWBGrKkWUlJwLVguqhkkfbyhMScUerY5kyxsjJ2cokfjATRa/7lRN
	/BBAEUxx+rk6X1X5+TiKEYi/mcHnS++nUHzJJCLy24XIiIihxIIdXo21V3wP1obvCobn3tiK1ZI
	jGiiPpFn3fw3dltWAeCD9tiFOkv9QdhnUdtBgmCysFmKDlmBe3krz9uMBfPJguD6WfatLaJaisK
	yoZT450FqXVA872dTIqJIvmzyQQk90ZHZ/MeBU29N9tVHswYzELv5AeHCB7onfB2hZt3suwwcBM
	VubIqhKhDYS7GaRYwk3MW4dYbZbuxtCOfoKDdl3OgsC8u9VFb8IuVTe5kzpBN5hVqfVKNzguuEp
	V7EhznwCRKh/FTU9WkzrQmVdT3veVRIM8w+efBVgjyuwwvXWOtoZNINgfmkUHn0QHFu46Sj4q34
	FtLH2Yle2fH7HT3ZgFHVFETOA9+I37jC9JxL4RnPiR0F22tvR8NSWyjWSvh6UcWaCBD505eWs2e
	UOEXz1BRn1e/rvCpzAOZEXIKArJkdKV/qKw5XjeVCrDy0PZusxwUkfd01rY2erxWcygE8+HZ93q
	Pc+dknG3BU5NEKEYUJ44HkuP57mHYUeOymb8lau4/N5oxGfY/vCydnTgcGy4AcxFuRXLwxBmaJ+
	FRohnqUHhR05vZvNqG06RDwZHp21Ud5YVApAdx2W1fUPdoBop53AGqaUalWx5z4ryHEo802Lxau
	TuDRBGajrRcoX1w6yUJwE=
X-Received: by 2002:a05:7300:fd0a:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38b1487b239mr44468964eec.2.1798882117577;
        Sat, 02 Jan 2027 01:28:37 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:24f6:c3d:5912:f4cb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm111885425eec.16.2027.01.02.01.28.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 01:28:37 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] iio: imu: kmx61: fix runtime PM deadlock and reference leaks
Date: Sat,  2 Jan 2027 06:28:30 -0300
Message-ID: <20270102092833.58448-1-grondon@gmail.com>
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
Content-Transfer-Encoding: 8bit

Patch 1 fixes a deadlock between runtime suspend and resume. Patch 2 fixes
the event enable race Maxwell sent a fix for in May [1]. Patch 3 fixes the
reference leak Jonathan suspected while reviewing it.

I do not have the hardware. This was tested as v1 was, in QEMU on a v7.4
kernel with lockdep enabled, on top of an emulated SMBus:

                                         mainline  series
  deadlock, reading accel and magn       4/4       0/4 boots
  sensor left on while suspended, after
  setting the sampling frequency         0/800     0/800
  leaked references, racing enables      100/100   0/100
  usage count left after event and
  any-motion trigger, all four orders    1         0

[1] https://lore.kernel.org/r/20260513013638.147606-1-m32285159@gmail.com

Changes in v2:
- Patch 1: instead of using mutex_trylock() in the suspend callback, take
  the runtime PM reference before the lock (Jonathan). The callback keeps
  the lock and kmx61_write_raw() is not changed. This also removes acc_ps,
  mag_ps and the runtime resume callback, which have no use after that
- Patch 2: drop the reference again if the event is already enabled. Fixed
  the description, the enable attributes are per axis, not per axis and
  direction (Sashiko)
- Patch 3: no longer needs to care about acc_ps
Link to v1: https://lore.kernel.org/r/20261230094856.66025-1-grondon@gmail.com

Gabriel Rondon (3):
  iio: imu: kmx61: fix deadlock between runtime suspend and resume
  iio: imu: kmx61: take the lock before checking ev_enable_state
  iio: imu: kmx61: fix runtime PM leak when event and trigger overlap

 drivers/iio/imu/kmx61.c | 129 ++++++++++++++++++----------------------
 1 file changed, 59 insertions(+), 70 deletions(-)

-- 
2.56.1

