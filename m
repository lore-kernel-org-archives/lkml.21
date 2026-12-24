Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086847;
	b=lyIfjQL906ErY5ywA8GrNZwvLyilvFjJa+9kFVDHK9jDyD2Z4B8w22SZDjLlpkQbFOC9
	 uCY3b5jY/OnTBWLAo36S9vuX/1f9Q+FQDOsqZHRLVrt8TjiQfT4+W21CrSS/eFXZBSPAE
	 1hmcF2obOmQ2i38pNXdhfun4p9C3THq8w9yd4QX5bkLnUdZKqQKr+Oit2jjCcdgDySOqf
	 CE+QaLkMkv+Wb9b/81seyiZscC9vKeBuXM9o9luaxlM7TzPWp53TflHBR8VV+/uQtmkLW
	 VKonByGTt3TBD6E4/SWXMkpQiyzlQldO6dysISvez3u/6CbEps+0W+IPhMLhTN9uVNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i27iQAr0bhMweMGNHJ2KDonoDj8b1EVb9vN/FDVHyPM=;
	b=hTV4T9V0BKfTC6G0e9VeIU12wEa2hJhKPWHEkZUmlPuUnzVq4HMFQu1U3jeL4zUiv2AU
	 sFGn08exXxD2VrK2YWbfESNW1PctWz+O2kXyzdbUUiVESW9Ruj436wrcfENV4Y5TyXLpi
	 +MVYx7utn0vWPzlcmcaA5aZfSmnnSqKXfA0XKp60bHkDxWXYS1MGNFX+iXqTBU2TDWqq+
	 mX/NFe4OlLVu8g8G4rpeCcx/ZTHJS8kQygkHUwxaro4wmAKnHFK+8CpeLPJPfTyQQj1ZH
	 YRL+cBwsgVBCH7/zKW1dgQlIgy7qxBKdFH0s7gQLBKYeA2i7Gq2g5EGl2AW/6ReVw8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFqpzabo;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB4B606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFqpzabo
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38abd922fc3so3929326eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798086846; x=1798691646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i27iQAr0bhMweMGNHJ2KDonoDj8b1EVb9vN/FDVHyPM=;
        b=nFqpzaboHEw/vvvuQtFoRHFseCHsIw4KSjWmTF/BLbe7A6jEnR6XwenPBaBpl3RD3u
         dWu7UN38RW0GZhs5mWzQR/0YvL23dcAfABOnvAvq8o3PSpPL8ITw9H+s5a2nZU6tsEBg
         Ms3McXfE1wbSNV6qHI4LvgvJjBzwYFfsc42o2EBQfCQM+5S0VHnPHaopOl5GWwOiUf9E
         FqzZdBk4n4T4qjpBjW9rpmP+2PnZ9Naqw92F7+x3t8cLXURIVkebq4PcXJ3G5VWUcxVL
         lQQ5/D3hIAAEl8KlRVDgr19yvdUiso2jE7qjXegU9E8Be2pkDgYC9ArVWfn6eBN/Py/V
         QHNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798086846; x=1798691646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i27iQAr0bhMweMGNHJ2KDonoDj8b1EVb9vN/FDVHyPM=;
        b=w0Snm/lalnTyEQU4Np2bs4eCb5Ed0tmRC6z4lpB54x80I7+kkYJhzw3SzqkQSYQ7HI
         f/bz5Ontdih7Xy5etZOIILVyHh+eOOaXGjW9K60lgh4S+bK5Hj8PPvrag2WH/bj9NOYS
         p0pHrW25x+Y/j6r1utOXOmiE7Mz2ZYuHFKXwkozsJ1R5vDCjNHq3quz0bCF5KELscX2k
         tJMiyLPGQ++dtjXVPh/mZwo7qukJQTwyl+szyMcy8UsUHMi+EtLGbxVuRju78x7N00S8
         XU7t3rUX1ERQaHD0IqeQei6XAYApayMeJZY9m0Vq87DZQ5Jy1sjqRgEhgKYIkq5GzggO
         v2bg==
X-Forwarded-Encrypted: i=1; AL+hErF3hfHpmpSt489Qf0PQrWB8xkA77Fw6IF9gXdz3jyhOi2HOhC29Jey3phcIbm1LYXpSkzbg/ZDf3GzNpE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQM809ZyDrlijlRD21l2XHwR+Vr8qbvsjaZ1IReBk0voXZt+yC
	c0PpxCkko4BTiDO3QPtzb8Ha//CrU1n05pMeW70ICiTNgvZMtAZwvV4s
X-Gm-Gg: AZFdTZdo9iS6upj2Nzn9H+ffCcNXqrIrvbIZyGyDUlTwPK6yhjdyO1DaGaMzy4mjerl
	G1UmMah522Ym8p4NHBvjN1kcQt3D0Buvg4xQ/4Kbn8vr/+qvA8jt8hjyYSP5uMZQjmGbayvCKP2
	ocuWl7rH+BTE2yq/ID7sf3xM9Woncr/U2qeUPYkic0sMZQyIMkbYr/LCQ1mKYhbjX/YvcsWemBg
	tBAn04o/cE5u/dFYYu1G8sXmP1w5ux1MVqfoZy5C54n9o5nEnjpsEc1gVx0dXjimEtmjm0ycJ5s
	kM6HbfnteAF5ibkdXAkBISTFsYGPr+qZVJTz8jiiICj3Gqc0tSDMBaPgWoxApXM6+yVFTM/Lsq+
	MTCoWUQHkDSeVxlPGCnzqhSRrgKAOze1+r8THMOlq014g6Fgww6AwVfTEhyAoe1MTxs0redEENn
	pq0qYuVSt5wbI2LP4SGfdYCmk7K6pG5Lpm06HoFC5K0C7LSwjGMPk6qm7xcRhvNzV14Xl8hWufI
	Gdp5yI7qEbL2u8uZ5qOmNWpuaafH1+IuAV1Dvw2QtpV2VazofKGS/p9nMq2R087+9DqDTc29haZ
	P3Xb/WJSUUHVcLQ6O6KaMOOuq2C+lPP8cwEtMm4nOlQ=
X-Received: by 2002:a05:7300:5b83:b0:38a:43f3:f05a with SMTP id 5a478bee46e88-38b278826acmr10676190eec.13.1798086845796;
        Wed, 23 Dec 2026 20:34:05 -0800 (PST)
Received: from jm-X870 ([2001:e60:112c:7e44:b0fd:d9d2:629:7d9e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm12649890eec.23.2026.12.23.20.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:34:05 -0800 (PST)
From: Jaemyung Lee <ldc.jml@gmail.com>
X-Google-Original-From: Jaemyung Lee <jaemyung.lee@samsung.com>
To: Eric Chan <ericchancf@google.com>
Cc: Jaemyung Lee <jaemyung.lee@samsung.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <len.brown@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pin-yen Lin <treapking@chromium.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] PM: sleep: core: Skip inactive links when clearing direct_complete
Date: Thu, 24 Dec 2026 13:34:00 +0900
Message-ID: <20261224043400.437432-1-jaemyung.lee@samsung.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211152825.652122-1-ericchancf@google.com>
References: <20261211152825.652122-1-ericchancf@google.com>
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

I reproduced this on a Samsung Galaxy Book4 Edge (X1E80100) with a
v7.3-based kernel. Three unbound CoreSight devices were affected:
10048000.tmc, 1004f000.tmc and 10b06000.replicator.

Before the patch, I traced 10001000.ctcu and dummy-sink clearing
direct_complete after the suppliers had already disabled runtime PM.
The links were both dormant and marked SYNC_STATE_ONLY. Even with
pm_test=devices, disable_depth increased by one per cycle.

With this patch, I ran eight consecutive pm_test cycles (devices,
platform and processors). On all three devices, direct_complete
stayed set and disable_depth went from 1 to 2 and back to 1 every
time. The unbalanced pm_runtime_enable warnings are gone.

With pm_test=platform, I used kprobes to sample disable_depth at
function entry. All three devices showed the same values:

                         Before    After
  device_suspend            1        1
  device_suspend_late       2        2
  device_resume_early       3        2
  device_resume             2        2
  pm_runtime_unblock        2        1

These were suspend tests, not full suspend-to-RAM cycles.

Tested-by: Jaemyung Lee <jaemyung.lee@samsung.com>
