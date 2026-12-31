Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746317;
	b=S0n5W7aFKK7Rmh6VL8AJZ0tnHtF9FJWbmrojbCDbtaLshsmA4a+DHw3W+GMFEXtxfQAh
	 nW5V+1T/9WT/RCCVi88G5ktRjc8K4J25btoUIBXVg7DRD+6GzGlFFNhqj30wdREJxEGXn
	 DDwRTAHisOWVRzSfhP+zs0I6uz/Hg3FyK4ZLwdknXedF+Pb85z3vJLIGV+NitTmnlhAnt
	 Eg3ShYKBblFJHuQrhlApyaJj71/i2i3AyQUYoA3yP2jb0dmGcrBDpwq4/s1fbiCrqa9fl
	 C3NMYqBYSnJcol/gtmQQQqY27hwXXWt/8HGgKS6yk3j4yTNsW+0C9lAas54tjkyx51g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XeMfsfX8Tyf4A94LYUjJjn33WmwbQjwG9BKv3594q7M=;
	b=ZLTxwoRzBKO1GKZZnHwUe8Uuvr/c4hv5Ti2uOGj+NO/Q0r7rXqg6PEt9gQKT46LkYLay
	 D0lTB19xNXPACyE5gxk0B7e5iUCfxgMjkF2GcWM37zJ6qDraPNG4IiadXwVU5/2bsX941
	 rSb86rtVDLiq8KYvCjKGKmKLjEwqbMw0f/G6lS3avkTIIkvAeCSGkUfsQpwUBhOe96psG
	 kBt580ilaBJXW6Pvo9mZRmz5nzgpL/2LGwaxdDsR74NG+LHx02wJlAmTvWfwAuZLMtrV1
	 R2F6kKMcZPxk6QWwvPW62ULYXxtXpF3uF475g+BxCA0ZrNR2YUWvmKmd2AjSW8j46tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPjfFT75;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72AA8606A688
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72AA8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPjfFT75
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a3a7cb097so15593114eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746316; x=1799351116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XeMfsfX8Tyf4A94LYUjJjn33WmwbQjwG9BKv3594q7M=;
        b=sPjfFT75CPa1mvGy2XU0PWzrayx1m8JJTLXN7JRU3H39gqtlxs/v4WnSI8t5I+RwPe
         X2UbrQ26fsRKDLiRTJc5j6UMMDZfJ/pvIMV71vfzGrg8aLU5RTZA3ByRaVaKvFjJ2HNL
         tXE4vz3IDT4iuhEzPqT0EMNAP9kSNydqDr6d+87w90QOsm6pBRyMThzptEpOtYSeJ+5T
         G0peiXsCa2Moz0lZcwmpaD+C0ECG8qDBbAkzTkAg4ak3aBqL7mebANHSafTM4E+IaVQ0
         Fo6d96CAFmeUl/Ylen2IzVhqLKRl7A1iL+MR10SMTXW950FWeishG70C0kj14S+jPZFq
         ai9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746316; x=1799351116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XeMfsfX8Tyf4A94LYUjJjn33WmwbQjwG9BKv3594q7M=;
        b=ohCbEcsrgaeNpp7sd8SXkqM2tX+EyoHbgM12lZaD+FuV6QHHskBA25xHvRHnGHvqih
         cGA4Y66eUIj54V9OlhPKn3DLLFeW4bSHq8VKv097tjkSFzzwfoz+9Eo2jhoK1En0YZdG
         aeHdrNxgPul8gqdrvcVylGDMBvc5j/VQeMxbxSBqITTttmbe1U3knxDucx9jyxtBBcDQ
         o64ZLpq8/R7+uhPaXSXix4B07b5HDk8//SIqnW2/FV5VT1ggVsGgFstzPl5Ph8mPBV4n
         BM6NohigSK717xsC1oUd6DRS1pfSi348aJ1gJW9YI0Ejz1xan/b6DWzZLXpFXuFLhGDn
         qUMw==
X-Forwarded-Encrypted: i=1; AL+hErHRdXW4xObkRZmWBNtPbpzpR7pWg4lZcVyjSA9TfCGh+2+DvSEHBh9HavviHqTeq//6StOJGwWerl1imsM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUj4XfK84CwL062my3mueFCR0BSzZ4wQyBpWZN3FdOoL5Td15j
	/MFBwOXO+6O9ufdY1aFdhsUgP4a43Sf7Fs8geOvXch4x3km08YAej0fbW4h36LTovTM=
X-Gm-Gg: AZFdTZd1MKdMkz92PiHC3dCInaNvJTYc7RuRwWUQVumF7/D+yKT1fBLD5am15eFsYTo
	fsQpa2VdYAApZinqvEjoUjnFNYxjdg6qzIZCU6yazp6dgS/qzTooBnDTIVYQWFdWBf4n1kUQyKo
	6qtOkjFE0xdZsCDdMHkiNekI1O1I0+bzMwFLQHIfNLJpN2JOhiPQQ0VrLYpy1WwDea7okFpeQIj
	w2S2BhE97MQBgv3pliTHfvOXIutalHwaZgnsqEsRQmL2tR2ngYz39I6qF7OkMlyvQmrPlKtIZa1
	E6golh+nF23hsXseoUbsjZXoxvKklXS3R/Kb9EkwDcALPdqDf/VHvvWP+etam+dedqY1yhHHBsF
	d3gEOpdRX+T/vpLoD1cswEv5UQhcEUDE2/IevqR6z+6c+TeNolZPSTCpwkxlK1kq38FQnlW4Ffw
	is7rtx5qxKgDhU+V3AYdw8Wl7clfqbZrLFRQHIOiSZGcqAeYSTS+ZUMqJC1rO1R1tekxnCyQBt8
	6w/J4IzS2YgfavTsk6hnkwxAu5CJ0H/OspCDnHRQlZarMu+L6lTwi0oTRcw+Qy4Tg1ua5WPlq5M
	N0SrCtOkInSeWCGzM8rlz94XAz8e443m2uQIVlRh1swjGhcnrKGylrr16T5hgLS+DWBurnXS4IT
	VJVxPWb0lSLoUGJY3SE81Rwx5fcGxXvPev6ti6bALaxhd/naWcOombMCZSeh4YMt70WR8txZiyi
	VVdRezenuZlZ+LPP4adEM2
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr42501322eec.14.1798746316379;
        Thu, 31 Dec 2026 11:45:16 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:348e:c8de:1152:4d17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86102398eec.11.2026.12.31.11.45.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 11:45:15 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/3] iio: imu: kmx61: fix deadlock between runtime suspend and resume
Date: Thu, 31 Dec 2026 16:45:11 -0300
Message-ID: <20261231194511.41994-1-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231160655.52ae9b40@jic23-hlaptop>
References: <20261231160655.52ae9b40@jic23-hlaptop>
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

On Thu, 31 Dec 2026 16:06:55 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> > What condition actually requires the locking that is in here?
>
> If there is a condition that needs it can we resolve the problem by flipping order
> of runtime pm and the lock acquisition?

The lock is needed because some paths change the operating mode without
holding a runtime PM reference:

- kmx61_set_power_state() sets the mode before taking the reference
- on disable, kmx61_write_event_config() and
  kmx61_data_rdy_trigger_set_state() drop the reference before
  reprogramming the interrupt
- kmx61_write_raw() takes no reference when changing the ODR or the scale

They all read, modify and write KMX61_REG_STBY, so a runtime suspend in
the middle can be undone.

If they hold a reference while doing that, runtime_suspend() no longer
needs the lock. runtime_resume() already runs without taking it. I'll do
that in v2 and drop the trylock.

Gabriel
