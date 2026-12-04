Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401931;
	b=bdGMhIfti8n06r1vxNNNER6HMceJLh9RgLimXcQg8orVKY0lV8+MnjPbq0JbL+sBYm7R
	 TD5bV88OxJq3r6RsEbvVLMjEPExl1eDf9XvYA3uhNBofRlEjMh9DuqePL4fph6M3OcHk0
	 NtI44N5XmkOLLGcWDdk1fKuaBoT8q7yzrRrrh6gG3LDYyyNvH0BCAxB2x5js/VNDOZ2Fm
	 yYLXsy+Jv2p0f0dcMr5tKc1JfcSop6VbdLYk4jX316XrVbFdHYWlq4WWXzi7AvPu3tboH
	 ulSkJCu0alXrEfFTomu4gN3TG7VRst1Zq9S1DSMejvKgcpPbKvEwIUpXWJZ/8Zn8T7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wHmO2IoAwbFjsErhe5XBE2TKV29GwDrZQY+L/2d8oSQ=;
	b=aiRfBTenuCtT1flC8ziOIe1Ui0YK8eXVsayQ5gcSazEYoal57eS3yQlxWEAnQpKMFRdn
	 5L4QdktEavulgtcSqU90cX12rBoXd/20G0Qb6wcOVObbKrLLOJS41ZsW7tt7IL6aeUN5p
	 z5cd08q9aSMAo/iS9LEs1TiIhUkys8LvqsJ5AmsvY3MnxmAkmOYnPPGS0MKMXXTugq3oK
	 q//rEFt9JvI8emyJM4WW5yvBc/7QlXCpx492xWLk84II2+rBYZJUujqISsh5XRy2TwcHZ
	 R7+AqoEqd8q4pi8jxpf3NvTSr7Wrr9pcUFPBLTHDv94MtEX6KC+Rhg+d/bTI+LbBX2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jod/wT/U";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4AF606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C4AF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jod/wT/U
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so83031eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401930; x=1797006730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wHmO2IoAwbFjsErhe5XBE2TKV29GwDrZQY+L/2d8oSQ=;
        b=jod/wT/UIUzRtQFShX4Ly/y9PQjRTGnxIJEO5fINwVUC1rZCiy2rFzfQ6WXN8gdWpi
         adU+FXnKyQFLs1V8UlK0e/7G0rTzAmPeLJ+htKunyL+bV6soOWbAiqTpZCk2Qp8oU5bO
         M5tj6bhFKj3hltn/dU1uEJcKvbFu/YvXB6nmwxi0oCs/+xSnmWQeTXgmGlrgq/+/hzUS
         yVDzB6dLfl3hsooEETpcSUkvGRfQLvid2HrbrF7fha/CGrNynEyh9+o3hDPM6Yr5EosX
         LqaV9t5kioPWahaCUZG/uCMeYQHWuafBBx7//gRTeW4v55N/cOLGmd71PG8CHn+d758C
         CVpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401930; x=1797006730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wHmO2IoAwbFjsErhe5XBE2TKV29GwDrZQY+L/2d8oSQ=;
        b=KcO6Iq0OfCZnfI3HvUS4AyoPYmlNuWGgcs/NZ7LBqSgQpTJzqt0SN7auHbDsPD/pXP
         80mCQLhF9kXWpTIfCSJ97OCWoG4Zwxf8I2QoNEc7JLKG2SZDpFOBumMBuTXQX0tIH7zE
         kXtqF5xvorCMj8SNPYtMaG/1ki/xVcGO13ZroFZO8SrxtoxvmI8XJ9f/XATjUS4b9U/a
         1RFwvtgOL0vhy1py5P4znNNmNFeFsfKuCA5eoqmTs6sIUP9E8k4BoPWa5KB2ShbaLeNv
         5M+MU+07EctI5Zxmb5QC3loVs2aOQ0be70aCf5sSkaXZm4BrtV7iv8UmjJPCWWzrGPrL
         9j3g==
X-Forwarded-Encrypted: i=1; AL+hErEYL6pcLtcW1EK5bZWSB8WNPQ3DwSiBavvDKaPRIzJk+cwi2/5OdgT3se1zjX5Xs44WEDE83SwEnGQaMPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOQf9odxYrqP5MRzkXy5/hdy2NxyqHMsHi8avatIGBRAdINIh/
	KQ6OymrwRtzk1oeVLGJ/c1G0/4vW0wjWvdNBc8fJqyycauIaThEsWNiX
X-Gm-Gg: AZFdTZctzg+dC6hn5qfB5p6dX5mG+5ZMQn5zxcg5deHLpmUrdiExgK4dXppfOcRJwwX
	WnCHVKa0lNhC/WlNCRhCo5mscd6gp53LRyh/HF7iVdF/8qDljTQmMPN16miB0WLgm2yVBBbGvIi
	zOYi8nsovX3ntLqDysiItyLIDGEBYYjJdKKXPP2cJy1O5YjwacvT43EbX74/Xn960kHkOF+9Ja7
	21nXuaGS75kvTSVKMYZKIWfoRUhCXoJSHBFV3UNa9Lu4C0ShWhOpkCP6xjfpzh/GqSnzeqIceWI
	/M1BQg9DPOIill4EFuYlWBSS0Cxxrhi8g9goZqEDFSDnJIsxKfwkLcsc6dvIfFdJM6P8zTPiSuW
	Y+1d671LG3APcbpq2wp1fjxvBOogIQpE0i1Wf+oaiHD0pU48No4xl5US2YqUoWuJfIx/3caX7XF
	XPEe+Y2QM29T6+yTIQ/gXXjC05DLxgGILdRZBqrD3zPhMobVN92ZbDx7wPGGQ/StDBn9XI6HT+U
	J/4gGic+R1geCZnxjKhhYFNmThsUe9C7QwfUzJVFd4GJUCUCBc+dMGPwLTnWmxiIud8ntuWoziZ
	Rxio7LskKGEec+nN93ofsHoZGrjDLdr5xYAKcoHm9TQfosqROvtTZ9o+T5nfYbHcd/wvligrdI6
	FyhdffezI/k2zL3UkTCY4t3D8J6HFzDemreHRmYYBn2h9njkIA9jC3HTRoqXmf6HthNppKWbiCT
	els+ZaulA11uaERoEYmlCuCMDnHQ8eXsTQfcBqDcEwkg==
X-Received: by 2002:a05:7301:4307:b0:386:e4ce:7524 with SMTP id 5a478bee46e88-38752199bd4mr2268834eec.36.1796401930140;
        Fri, 04 Dec 2026 08:32:10 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10070507eec.19.2026.12.04.08.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:32:09 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH 0/3] iio: proximity: sx93xx: reject fractional event values
Date: Fri,  4 Dec 2026 22:01:55 +0530
Message-ID: <20261204163201.924347-1-kapoorarnav43@gmail.com>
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

sx9310, sx9324 and sx9360 ignore val2 in write_event_val(). All their
event values (threshold, period, hysteresis) are integers and read back
as IIO_VAL_INT, but writes are parsed as IIO_VAL_INT_PLUS_MICRO, so 1.5
is stored as 1 and -0.999999 is accepted as 0. Each patch returns
-EINVAL for a non-zero val2, once at the top of the callback, so it
covers every event value and not only the hysteresis.

This is the follow-up Jonathan suggested on v3 of the gain/threshold
series:
https://lore.kernel.org/all/20261128115534.558478-1-kapoorarnav43@gmail.com/
It applies on its own on the current iio testing and also merges
cleanly with v4 of that series.

Compile-tested only (W=1 for every patch, checkpatch --strict clean); I
don't have SX93xx hardware.

Arnav Kapoor (3):
  iio: proximity: sx9310: reject fractional event values
  iio: proximity: sx9324: reject fractional event values
  iio: proximity: sx9360: reject fractional event values

 drivers/iio/proximity/sx9310.c | 4 ++++
 drivers/iio/proximity/sx9324.c | 4 ++++
 drivers/iio/proximity/sx9360.c | 4 ++++
 3 files changed, 12 insertions(+)


base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
-- 
2.53.0

