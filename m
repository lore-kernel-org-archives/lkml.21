Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789191;
	b=cbAlO39QScE8h6voXzIaI+HISccK3BW6MfhKKz1QaTigQ7rE4dy9XEeqhNF7rFfh9uHX
	 xNf2NFXVs8nwJOWGEK8zHgJvrftOQROW/TpxKICCUYa13qwy4Tpd3scfAROXbkzVOTw5T
	 /xoxqWdMchz4xFnOTxW6sN8Q0UdE4f8+0oyged3t/kl4KkVZHv4RI1KLXGRwUWLAR5fxj
	 ZE59FX+MSJci+G5vgWPirb4qekEnY/mGLboJohrPCOWreNyEhfzkqWak/kFBuHeY+8KUr
	 P7B1JFKL1l1s9n0nDAHXOywOXLYoVsRVAtAanraVEjUA+AdGSEn6H8quqf9cJZpmSzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pemim5Cc9Rex0q03tXsl/YeHHzX2cwzFqVnoOZ2mETM=;
	b=KluyndffyKhPnBXicRie5izEOLWrfq9OqOk6mIlSPZlF3oGI1PGLpp5ofi8vKm01qY+j
	 1HiF224yR2CJw1CTMAplSKiY67Ftvhj3yDyUslT8mGUVkdNn0emtN4rPsX/C+kfpf0rJP
	 4XvhkobkvUn+pv/oprXNp2QL+U/HVG15PLLW4t0ScQgLBxsQZESCE5UopQoCzTFtQx1rN
	 te4FHUe1ibD4H6eyj5GfixDY4Ieyx5vunEiUlrVUiPpdGIszcx+fU81RZkHFjGSNvuiER
	 9yi6kkd/ezqVuTE/siQLSB5+W95k47RumITb52KuBG73WPXYpXgYxj/NEGJ4sGYlIKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0qK1VWn;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056EC606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 07:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 056EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0qK1VWn
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a3a7cb097so16114930eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789190; x=1799393990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pemim5Cc9Rex0q03tXsl/YeHHzX2cwzFqVnoOZ2mETM=;
        b=a0qK1VWnB+aUkIIY2bMGruNd2MnbxT+YkdmNq6O+DdvOrqE3Hu6x2sLOmwjB7pEx/X
         7uaAt/aHQ/Da3g7FejHHJk1KLGaS1msiggCxD8ZzBP7w2gwbyuj+UmYUTIKUsQuzvkRM
         k0ZfGpK2OKjC8VFhYhQHG4kWhaaq/ycYR7fkE2TqiyBbtuDlPio+v1Xp5T5cYYZPQZCI
         iNVBv7fHK/vqhvVbEgYcMI2ZE4gCvVTIHTNhZjHg5PXiNGnSd2tc7+uc/Vp8Dqu66byx
         AH/E6IzZ4x5irPGIQRQyyBe9knFO4xEIA60F39abBdeG7jB8nSR3LaqjpOjH4AVGBQLV
         zrDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789190; x=1799393990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pemim5Cc9Rex0q03tXsl/YeHHzX2cwzFqVnoOZ2mETM=;
        b=cRomlzDSHLyMu8f/3AUX6M4F9zNmVVIaJ2ZR5MBieZyvnPZlcUyOluiRaBOG1L/RWz
         OAihyrAcCEV9uYW12kn7D9oT19HKxSzLlV0LiKX3PT1VhQL737EmTe1IaJ7Wm1GHbPt/
         3XO0CkKZpzIFheYtrpn7H1wPIQh123JygGzf2T2686oHH0XQHPB6Iqty3scP3Kl4mHeR
         bfeHiJ001wADWuV4blm15AZ9QWIMizWT1ZiHOwdcPsx6dYbTM5SkspaaUHCErpEFg/Dn
         enkfF2DZn3Wmi6u+aC+7TJGDHufMxTepVovrqbVW5aLkklMO4BFxFrAdwgO6omqpF0xn
         mb+w==
X-Forwarded-Encrypted: i=1; AL+hErHO4OVPZiCVlLq0WeQK7JJrgM6O1ih9TmbrtkPy/m6cGV29H6e5u8ivJUxZHs6duarrmKvooTxG3p9FsUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtRJjeGQHcfb7N/PqRemc5YiTHrgntd3agVNIivUIXDMrWvk9R
	+3387R0R0nasoSNjGNxkkcQ/Pn0s7biP7MKx36dwgXuLSpAzK5aQF5cq
X-Gm-Gg: AZFdTZeBeZ07VaRIGgviKhsyT/8RvH4ppG6gIJNkPG9ttKImjfe/U44R7ZYminuH4Md
	fW9P/Ued2X//u3FGtHxX2m5yWuxoLqLrd43UhHt2bxYQ8eNZ5rj4xwlfRQq/Wo5mQaUSjI7gmjp
	CP3/+Pvu/q6WLzp5+j8u2dCKl/jm6y1WMZNzB3K8pI13MjHJ0qZUR3O3K1AsIhz8560Iyhwb989
	55WawAMxkuCqlBK6z7yOwZhbjeAUi1Q+yQDX68QTTAGuKvuH+H5+MR3Jx4aMDUO47JbnYWLBlfD
	Xjxl0Z3ODqy041L3VmaVJmsaO8RgAvDyCW+xh2LwRglbiB8yO04QmIGHoN8h7kWVG+CtmzXViz5
	0XPwwYkQcnjaABy40G5FXjhnDLwksqZJELCuP1/WxiSTy65dwZofaELjotiGRukMtSjTQHIHoJo
	5j6A3d7j0cgqN1V4pZ8pHddab6zbAYFLPfrHbQK+RFk4OnoBzr96WVDpLxIfd2OGphoUCMLeELQ
	DHhMI+uvyuIFEyafHgdV5N4uL8V1gVdQf0fNlpIyZ/KYc8t3H/0Ys4kSeW967Y3D1WLpsrqbzPf
	jL8o96vWmg7bQtpjlIg2/vDIMP2CMlO5k+A/F7X24BwWlSBvKGQEo7tQ
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id 5a478bee46e88-38d09cbf4admr41431012eec.16.1798789189902;
        Thu, 31 Dec 2026 23:39:49 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm59967420eec.18.2026.12.31.23.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:39:49 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 0/2] iio: trigger: serialize pollfunc attach/detach and fix loop configfs UAF
Date: Fri,  1 Jan 2027 15:39:41 +0800
Message-ID: <20270101073943.3638705-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This 2-patch series serializes IIO trigger pollfunc attach/detach under
trig->pool_lock and fixes the configfs removal use-after-free in
iio-trig-loop:

1. Hoist trig->pool_lock to iio_trigger_attach_poll_func() and
   iio_trigger_detach_poll_func() so pool emptiness/weight checks,
   set_trigger_state() transitions, and IRQ pool updates are serialized
   across concurrent consumers sharing a trigger.
2. Fix the configfs removal use-after-free in iio-trig-loop.

Changes in v5:
- Replace lockdep_assert_held(&trig->pool_lock) with
  __must_hold(&trig->pool_lock) on iio_trigger_get_irq(),
  iio_trigger_put_irq(), and __iio_trigger_attach_poll_func() in patch
  1/2, and drop the now-unused <linux/lockdep.h> include (Jonathan).
- Drop the Suggested-by tag in patch 1/2 per Jonathan's review.
- No code changes in patch 2/2 (kept -ENODEV per v4 discussion).

Changes in v4:
- Add patch 1/2 to close the pollfunc attach/detach race under
  trig->pool_lock in drivers/iio/industrialio-trigger.c.
- Drop `if (loop_trig->task) return -EBUSY;` in
  iio_loop_trigger_set_state() now that patch 1/2 serializes
  set_trigger_state() transitions (Jonathan).
- Move `struct iio_loop_info *trig_info` inside scoped_guard() in
  iio_trig_loop_remove() and drop the redundant NULL check on trig_info
  (Jonathan).

v4: https://lore.kernel.org/r/20261230062749.1388607-1-0xbeac@gmail.com
v3: https://lore.kernel.org/r/20261229095310.2922822-1-0xbeac@gmail.com
v2: https://lore.kernel.org/r/20261203193202.550807-1-0xbeac@gmail.com
v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com

Gemini was used to assist with code path verification, QEMU KASAN
reproduction, and drafting the patches; the final code and changelogs
were reviewed and edited by me.

Yuansheng Yang (2):
  iio: trigger: serialize pollfunc attach and detach with pool_lock
  iio: trigger: loop: fix use-after-free on configfs removal

 drivers/iio/industrialio-trigger.c  | 36 +++++++++++++++++---------
 drivers/iio/trigger/iio-trig-loop.c | 40 ++++++++++++++++++++++++-----
 2 files changed, 58 insertions(+), 18 deletions(-)

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.53.0
