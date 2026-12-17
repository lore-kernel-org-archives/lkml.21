Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491925;
	b=fCn98KxKd/HOE/03ZqRS/ImP1idql0m5/wgzHD6BUSIqsXilBoQJ0DqGaL5TA2F1Mi24
	 ZCdTQLL6AqR1ExHIU+P+uXAeY0XeMhZnmPEUVEq3T8gWj3eB8WPs0oalUq7IzNG+4SJaW
	 mHOHCxBNx7SpQLLEZ6O7wL/bIhyihGpcTe9IRkltI63pbTJ5CeOpGCXq//uYnmrvUxZ4l
	 M/aoVF7HJz8NnTJmWIN/23eyoyeUjv/UzcEiIpHcsAT0tnLFYo/A1kVStxeALC6tBdmbc
	 SnTgZKaE8WB9lQtIV/wYToQz+eEZtuaB0Ix6Dz7R2g5wfKvCJRjvz1QHgl0ZRHXLZ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7bKaP8623olGT9kMHTD+lZjxC+QlHP7d0NVBTPumi3A=;
	b=5GEDIdqK2DaPK77udY2pQESgcf6rQWfhoNbxEtPfs2+vCJT/eBgPoXj82muSt4d0cfR3
	 iwLJZyHSgz2n/06F36ViKCgiksPHpt57EuggQLEeBJFLCQUTuhHwtOjgKCocPl2BJ4G1N
	 nZFZPFTarw1ZY2KTQ5paeeIhsaGM6LYpVttg+cin/bb3QUJPfy5eVFTPu6ItvWTpUEdXy
	 6d4OExLga/jIDXoVZxNQWXuTHcX4iuU5beynZfywxjX8z+H6rPAKU8zSJdZANUiYOKCtU
	 /9lQLspA7EKRxb+IXRXlJitavAVr4Uq3RBL2RW8kaMGceaNluLUVyTEj/fUbvMHCbzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dH6nv5gB;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA5F606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dH6nv5gB
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921cf98f9e4so1287536d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797491923; x=1798096723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7bKaP8623olGT9kMHTD+lZjxC+QlHP7d0NVBTPumi3A=;
        b=dH6nv5gBYN00fssmYJKhu+TevV4ZJ9MQiJhDrNFJI0Wgo8aN3c2W95OVba+t/UtVFa
         ElCUa5lCjsx34Qa4UnYDhVlvFdVkAXd6czWiWRzqZmrQ1pJNnjBWDJmu9+wbucB4KeTq
         a7/XJs06/e9L5O1zJzyd8BX8Zt1kVk7Wcl4/tkBH5Qan11piDDtZ5Qac61TpOCZcFmaT
         DEAESUzbTx+hTjvBL70UmH+dZpq0mpL/Gtt/aVTsr4MjWoT6vPxKqdA+2PHQ20MmUPZh
         +gK1C5ujj9SJil5JB5LyiV2zofmwTwyLjvKZGd/GAmfgfT7bW+j1bwXjyBhQqH2MyG8q
         veYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491923; x=1798096723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7bKaP8623olGT9kMHTD+lZjxC+QlHP7d0NVBTPumi3A=;
        b=wU2i5KhKRnqddq09ItC4mX7EEoyhXrRT7hYYdRtzG7fLcVWKEUaQ+TuF0NGItFSUwo
         ehn9ky+qg92weZ0du3FC4lGI+tPlQ7/wkorniY319ClebiKIPWpkyFCN5riVjkmFtS62
         UsRwb8lrX/yJ3pLd5vbAWgTlVxVSc4EIOmiXP31U1UW44qyV0Zp7Z0fTVXHcRGXJ0xMa
         UMCUiDHAazcw4VG2dQBaB7jhlFfgV6j0IT4mo6i5sZ1umLFLJrs3p1QgUWfrSu59F/3Z
         dxEAOXgNMZTB9u7shjJ3hESZa1buGlc7hygq950CO68A9cjYowdUxjvLsz41XhMkDVGU
         TVpg==
X-Forwarded-Encrypted: i=1; AL+hErFvlu6wtvTvWaUJhPGu0EdtrWEM68DNNGcg4zXiF+0+kl92LsBu9BsqEFZ383JviISIWqa7X4WUsqQAsEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKBTckqtotnG4mFlB3Usa7j+h2U/M650y8ddDDHykUUuz4FP0z
	Fm3KelArCOx2fHyNE4XU+p9XDC22VEQ292sSmB6PlEXfPIorZ7u1Reim9FngtUe3vgM=
X-Gm-Gg: AZFdTZeeltFEon4L7OcjCbC7BCO59D8FXqqV6Vwwlx1HDWGfb8H53mLOl4GhkaWItH+
	NOTg+y6r3OhAcywW0zkGT1nQgtCphgmbTffN1lsdD3H9CBmb8JA0XNf7ExIX6oG6vIc4ULE3pZm
	348m+E4Dh/SB3ktlhB0IaexBuTd0t49e6ZcDU4Q2rR8ysXs769M7dL8Ul9vd0M33up3nVQBCHaY
	YhAd2undDjKXV4BAlaZkZbDQ/WiwVLHmiSlsTAE57/4AWetvWMfexi44gNlVoXiaMHdpcjUvRQC
	WJkt0SfeyBHRVzvX0qYprTgGqy7bAfoqEXtqeWP1tLtSYaBb8bQs3TAYVpI8iYtmiJZBPOZd5JC
	YKqyWT/k1rEegSJ7irmhqhcB5ELL3ceH4GPyXSGxgVkXRBhwZ5YnzV/pQrR2tcfpapM48UU/lz2
	5qp8JGKPDFXdnDBKfQJ9B7oD7AVRxjxjxiG+qKA7sxGJ7d9C3sLrwblZB4eU2jQIbI2gX14Uo58
	BJ0lkNcxtFSUK2gFhjnD8JAAaTU3ENsawVejDgafxLz01Enk0VouIhQPZc6oQM2NJyFiMExdwy6
	xwZ4Q3iE4ns2E9ITMU5dNnbp8ONLcq7Wsn7liQHkg8OHrT91Wn6pQjRdNN5CeKlXcaapS8CBppd
	gGtWgEoE=
X-Received: by 2002:a05:6214:434a:b0:921:1e1e:6b35 with SMTP id 6a1803df08f44-924532ceeebmr17717216d6.4.1797491923496;
        Wed, 16 Dec 2026 23:18:43 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm38094386d6.15.2026.12.16.23.18.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:18:43 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	dri-devel@lists.freedesktop.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 0/9] drm: handle IRQ_HPD events correctly
Date: Thu, 17 Dec 2026 12:18:32 +0500
Message-ID: <20261217071832.28308-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
References: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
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

I tested patches 1-7 on a Xiaomi Pad 6 (SM8250) running Linux 7.3.8,
together with Yongxing Mou's "drm/msm/dp: skip sink requests while
the mainlink clocks are off". DisplayPort goes through a USB-C hub.
The port is driven by TCPM and the typec DisplayPort altmode driver,
not pmic_glink.

The test was to pull the charger out of the hub. The hub dropped VBUS
and the tablet took over as source. Shortly after, the hub sent
Attention with IRQ_HPD, and msm_dp read a link status with clock
recovery and channel EQ lost.

Without the series, msm_dp only ran the plug path for a sink it
already had, and the monitor stayed black until a modeset. With
patches 1-7, msm_dp_irq_hpd_handle() retrained the link about two
seconds after VBUS dropped and the picture came back by itself,
3 of 3 times. Hotplugging the hub with the charger in it also worked.

Booting with the monitor attached also showed a picture (1 of 1).

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # 1-7, SM8250, TCPM DP altmode
