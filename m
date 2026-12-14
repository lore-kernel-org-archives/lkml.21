Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251521;
	b=W92dqNbkpEHWJe4ofuWVj3sxf51CUp9xmuhavlGtmFuTUOYZ7NXf+zQF6KHQiihyxrvu
	 ThXXMAQ7EiAwnQ82mlq7q179RK9LfsDf4NaZ0irb81hK+JMvSzLnlHGXOh/x7NdYFKhL2
	 ooTvJcpWFko7aNqhSOQ3rXmSSuhXM6gO9Djn4uQ0hAZvvfP3qIKEI0egGFWCi1ntR3qXC
	 5WZbVDCwIGPaB2rc3jl8BxcFT0CUXQ292CtFJ3lxsj4VL31IJIRXk5HLVO8mGkHzWbS3n
	 gagfgukjALjCRLzAqFOQ305Ot5TR28++p5CVbiF2vd20Fi7aPErxYDJgTNB5tdjKjmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
	b=vG2qsdmHa8vFDtc6/pQBH0ohxL4ANYpPDDyancqCJaNGAeIhTupsnytHIP89G9m2qGIw
	 ot2/iQ/Z15Oy+p71jbFxTeICHpjDQeOHXj/V5q0oUUdbV6aYuUkyCt70BTuNDu5O3CMdG
	 cUUqmGvJgWuOQ4dQ9LsyEhBgwsjayqTVJInMAuBtDYhwAWYqzKxK+mAkYe+AGwrhTChAD
	 laJKfKbKaR2VeNfmMA4a+bC00iZ8ZYCSSmO8lH0XowfG3dj1dB3t0P61YyxTv21qSYamQ
	 mLO5Ro/vAhf9UqGM52/8HT4V9+PkXoAVvuboOyX8QM4wIKFa/LagQrl9JOhNhlypjUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4gI2N4j;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9491606A698
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9491606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4gI2N4j
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so331338c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251520; x=1797856320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=Z4gI2N4jg0PYCWIduzKEYbnefIp0b04AOZfZ22U51mnuD0SZI13ICi/HeXwhXxzqpK
         6jY2m+h2n8eAgZ4tt6FTgFMss5SFCNgadEXNMs8FbMis1k+YMh0fZJXh/54IitzwoeQD
         tqYKd86HbXyOhLc4P6oHrKc8crzG82TJHmik2kR3aspNZZTMIUV/2LlBVC3G/XPz+ULn
         ApLOcAuYW7bFaBIy0NnT16VrgzPGH0v0oKtbW2KDwIIy2o1ZeKDszSL88QGeQ7uh3Na3
         MPfQko1p3SLZjSJ+d6/UsndnZD1Mh+Zu/neGsvRxA9HIErzrT7vPSlKFfco3e5fHDVZ/
         3bJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251520; x=1797856320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=LzNnjHNB6C3QH6tNW5hpfAo4lr/0GsWxYtZvSqboi+YyD3OJt6Pscsa3NcGWFlYoQy
         kpetqQdwwLGlJ6LuTjrLsLSQjrMU5fbv35cwBeT9bglasnq2p1NgotJb6MOOPlboTl7O
         VuOTo6LIaDeyUhDIH8HksoD4TtqyIOS7GzB+m6FxoMoUaRwhYzYZxBX0j2G5XH+TS767
         TrroI39w2cRtiTiQZtbtryRfxEltx0UQcRwozapY1Ah6aqoYcpVrOeCSn77gVMMZ6Zi1
         hBgj14a+B7W8dOZMQDANObhCNgf9jWpQBvrp1gieTPq7u65+Qp4kIDYDzmrHe/ckpWRB
         Y7Qw==
X-Forwarded-Encrypted: i=1; AL+hErEzJF8Q1P/ijUlrB1Owr/wOct/81GUYwnUGLvGNDOgxswnU0OHFWqvb/OkfG9s/zGhy7AuMpNR/uloRVk0=@vger.kernel.org
X-Gm-Message-State: APuU4Z88ckqv6cOu5tcoYNoROEqVBLFK6Ebpbw0/G8DqUGrwgH8OWrQM
	3EWLZ//IxDW/+LpP/RcIsKRrkulzeJDgUXAtMrBBMxX/pCrya9RkLB4h
X-Gm-Gg: AZFdTZctC7XuneLq7uEllJNM1DKv16TBWYGf3MSwrRu92TjPWp7vyj94CCsf+ImPvAl
	dXzF/Q0ew6X9s7i2gxNmmA6m2mLepQ21RyZzZZ1haZzs6PokCqFuZalIJ1ZW7vdqSDjWSqpHB0h
	ls9frc29dAEclPwS7KW0dT+5S9NYCZe2UY09lTUbycrobyUJUQQ0q+USp0Ge2/E7QZtSTzvC1Uz
	YsTsN7DP0UWBwNOEU5fWbFk7ADCyQg4q2iseJZfhBgrdflo//5ERE6ZwX2NHFlQ5J7WxdLyWZNw
	Mm56RbY2jorwuTlzpWUYae0wkMyJkbgQkp3LfcfAceSmp33ll2XyLswqN77E1J81U36coWXyEhd
	01FGopnj7sFmCyvaMnUHMQChcscT75byv5KvBxCdjYvqvM73wlFc5Gh6c7OPHfFzZuWWwLQaCUm
	m0bIfNM/5wBfzzL8KCZ9rihUzj1fQcZTHS06zjeGh9yN5IZhxbaoS/84t0tLfKDCZx19RGIfu4o
	YQ2RwHb/OxTmcFDsb+WyAeFl6eSxgIJhi4EYykA/W+immlgnLNkEXMYCjTZub8HtyiD1fwzPORh
	LK8uWx4yJgtXlFkwgrAI/rH6tHo5DAwe7EnhMH5zyPwJ3kCDOGaei+FERrMcFs2WBrsaP9vtdic
	7
X-Received: by 2002:a05:7022:b055:10b0:1b6:195b:e772 with SMTP id a92af1059eb24-1b6252bbab5mr5124691c88.22.1797251519923;
        Mon, 14 Dec 2026 04:31:59 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:31:59 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 2/7] accel/rocket: Reset the core before detaching its IOMMU
Date: Mon, 14 Dec 2026 12:31:23 +0000
Message-ID: <20261214123125.1896111-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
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

Hi Arun,

SIGKILL during MobileNetV1 inference on an RK3588 laptop, v7.4-rc6
with the whole series: 40 kills with no job timeout, no IOMMU stall and
no iommu.c:157 warning (without the series: 8 timeouts and 7 warnings
in 10 kills). Details in my reply to the cover.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, SIGKILL during inference

Thanks,
Weihong
