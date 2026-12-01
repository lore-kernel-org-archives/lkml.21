Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111300;
	b=z669HJtubHH6tuc4UKI2v2I6wCnfWwd92RMFqm0TkpaWXASdZDs/s2bkorqzPv512LUs
	 URf7x1FBpOTmtmZZhyEZgzEIRbNZQ+ssDHv516X/j1+mxnEFuDXYmmbkrMu+TshxE6Iqz
	 UZ6ksxXR6g5cMf9aqvZDMWfBtVN3G/bvahhlNPW+uh+vcd1psp1zrSuVYYVL6exmjaS6u
	 7CqZfch6mMjJD0et6MM1geXMJcBRVgBna1MS1ph0hCZbQ5EHJs0+rJUPlL45sgsXhI+Uh
	 V7w6ezMMiRbVVL4qs86Ri5bvqjCm3LQmPaDW+OQClCoydOqcjJ3gJaCxEJVbx4NyD6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111300;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m5Yh3/6kLRwZTkIG1OHQ9BPuFZhWufPIJ4yPwFHFxz4=;
	b=EnT8aVP0xfFNACwMHk2G2kn47ckj9CXPC+z/wFTVnbXDy5Ced56zDbTy0JYdN+t7SgOO
	 8Dzpi8qlFhbA7a5iLaKI3C+tBxS4gWXgWGlL3KHofG6HK74p8kjH+ZvbGl1Dj3kihp18j
	 73YRcayDjD79D8c2FqJwvOkbHMqAfiWR2Fw9qKibxUqUB0WykZmI2VeezskSVxRY3TLbQ
	 LGKdvPnzXX8NDebO8kbc5DV1S8Lm0vI1IlMh0o+c04DO4Q1V5hcrJ1RrbtizzczA9Z7EB
	 ZJ4pTs8ZMHwI0xFhr/Cb+XKmw3QGorPWD7aRixIcrZTUoMFfJ/YTYXMpd4zPdvMTBzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=OCprPKZN;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC88B606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC88B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=OCprPKZN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=OCprPKZNnJ+h2uZiHAW1LU58+oWfzkDRnh40OqbQ8KKe6efESEc8LyQ19G0eyXal7mFf0jIpw3UfV
	 YppPjNqj3A6AJKoMKO+mMd0Szl/2hxkMt8vN790kRe5DMp7Gb4ofIymqGNIkYdSwmf80JNd7efhD87
	 9HhCptTNtSBPOEKE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b0e7bbeda5-5066a;
	Tue, 01 Dec 2026 15:48:17 +0800 (CST)
X-RM-TRANSID:2ee66b0e7bbeda5-5066a
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b0e7bbf405-15c83;
	Tue, 01 Dec 2026 15:48:17 +0800 (CST)
X-RM-TRANSID:2ee66b0e7bbf405-15c83
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: andrzej.hajda@intel.com,
	neil.armstrong@linaro.org,
	rfoss@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	Laurent.pinchart@ideasonboard.com,
	jonas@kwiboo.se,
	jernej.skrabec@gmail.com,
	luca.ceresoli@bootlin.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] drm/bridge: analogix_dp: Drop dead error check for analogix_dp_init_analog_func()
Date: Tue,  1 Dec 2026 15:48:15 +0800
Message-ID: <20261201075000.1673-1-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261111094845.1673-1-laixiangwu@cmss.chinamobile.com>
References: <20261111094845.1673-1-laixiangwu@cmss.chinamobile.com>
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

Hello,

A gentle ping on this patch, sent three weeks ago on Nov 11:

  drm/bridge: analogix_dp: Drop dead error check for analogix_dp_init_analog_func()
  https://lore.kernel.org/all/20261111094845.1673-1-laixiangwu@cmss.chinamobile.com/

Since commit 917c8d192ba6ad ("drm/bridge: analogix_dp: don't wait for
PLL lock too early") removed the PLL lock polling loop,
analogix_dp_init_analog_func() only performs register writes and always
returns 0, which makes the error check on its return value in
analogix_dp_set_bridge() dead code.  The patch drops that check.

Is there anything blocking this patch, or does it just need more time?

Thanks,
Xiangwu Lai


