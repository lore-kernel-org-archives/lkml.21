Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354666;
	b=VqvYNNmcjOTpd6taW0qz6VgOLUaBl8j96nfzNHfAtD1eTBlQ8j7w4tu/WB2pjgR9J8uW
	 VNgxzwAwcD30JolPI8GCxQceznfXj71j2ckwGzF9kf28T1Cfv+KvxPysLto8yUwaFTELC
	 91mMYhq/R987E0UkxM7Rwo4K4bSyhlJXn89AQbT5paw+cHeQfNfIptF4gvUoU6uRq/zpI
	 /EKkpOgMYMyHIZhV680nSxDp/+M6F3k2TGThBbNK0r3kPWVmGEr/3xvfmKbiwEtgFINop
	 fZ95Wk+W1wFB0S9+7dk2kMvnloTN208MQRG2YwgM08K+ZDCXOy9MSc1DD+GtLqD5h9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BT5zQhjmJOw0PmP583Ad7viv2mQNwWXjCzPz6wloEbU=;
	b=00Oxks8F8Nolt+Eb/5pFwDLeUhkF9G8EU9vnYQmZtIl6JuwmuZwmVRkYRfHTqahlHZPp
	 5au4pWoX+Sho+5gRbqJOOlUbDRGn3MbaDPSk7KjFq78KC1z8N+MzGiY+0wntsUEpGEvLr
	 KZbKDnZ5MFcNjdtKeFoSAu3pxQgsKSNdsh6FnfQhcmSGqtWaSXyygwYHwsRIm19TzMEpE
	 qikWQXSs4HzpGwArLFFBOwYCkTeDAlGHiLSCkNqE8wkV4e4XKi/r/wq8KPQ3it0InD0m+
	 b0GPM4bSCe4gXiIgPymME+S2X9hC7mlIWh0UQkj16irGSKc+h6X9yvMSQ7yqBjCSrBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O5HiUXp0;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC165606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC165606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O5HiUXp0
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38692f62b22so1838865eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354665; x=1797959465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BT5zQhjmJOw0PmP583Ad7viv2mQNwWXjCzPz6wloEbU=;
        b=O5HiUXp0fWFeGdu/wMkthghJRPKziKVc8F29O0Qa4SRty9E4fZRtcEBsklE/JNFmPB
         D8ardwO8Cc+FBA+MWRglOa6aAXvEnx47K4WTsCnT0nzI0odNWb0BTZCq0sDpF4g+3lFu
         q3a2L+R/m1j7rqkrquC7zh1qQDesyQPf3ff6kbl6I7p/8rBnqE/C3vt73D7kvLRx5KqC
         femCb0Ms2uOv+n2y1xyC9GkCYh2IO3gWH/FVHCzrxv6nCNv2+A6Wk8WskQHMpRnQszOi
         mwIZxMNlKz41WCeGnMvA9+x+6qI8k4UpTRBERrSOXTwMddGzz0vwA8nnkwnPnLBqsSUW
         WXIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354665; x=1797959465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BT5zQhjmJOw0PmP583Ad7viv2mQNwWXjCzPz6wloEbU=;
        b=i48whb1djXkUoefSke0q3pWgksvC25UMlg6sHhq2YkEck+lqBHxw2Yxj4E98t5YSh4
         5lAMbmw1r+Hz9bT09J/Oqn5i7KjLh406XelIssRFva7HHTh0L+SLB3ZOs/QFuwOfgvge
         /g1cYkNHottU4v+kDsHwCMnA5W0dz40Bfbq3jtllKqATOcuB8aFlRFNwDqefcTUOCGSv
         1ri9NZjyZjEDou2gK9uygPOp89XkzhAGBSMgoT9/DRcm6Ym6liFv65Jn077TCyfe68zG
         pfBpefsFH+mQ7KdCesn994M4/1OSVFdvdcjl2I+A3p3/v/y4sM3b892EUIlIZFzFm3Si
         AwSg==
X-Forwarded-Encrypted: i=1; AL+hErHVmAYfuRr5xTO/POKgcI1Qx2MKPM0D4CPXLru8Fw2oTNqLBOvMXzfneTgznK8NFo7OUXV2znYclm71Zok=@vger.kernel.org
X-Gm-Message-State: AB4q+uEem05SzaqwD9gKaE6/k6WltPr2m2Z6ziVnKklHbBxxmVV6XxjY
	Gqw87tUxR6EjGUg7CSKl9wGfw8WoYHcqitTOBeW6l3pqTu4sV7oL40X6
X-Gm-Gg: AZFdTZcQ5GqX0hI66ZAfk6rnJ1nYIvcs/GVsD0yAymcz0Ozf/b/3N17PJDDqRaaf2tL
	L7sv3tQVJAxF/AU/1QVF6sYUUlFURpqXXutIc8Vg0OSE/Mje8jRSSatohXEbhY0j0btn2UdUAGH
	KJL8oOHCGfq6VTpNDvuCRvxnlCUzr6uYKTcjU5PJZDcGdufso+W08p1RNg616NqKQ0C6Hpnc5Cn
	jK1O9whgZLdq+79NWgzMSgjw9lJAsWjZUMwtYyuYKFAaXqCT3tqkCMLUbR9ztUITyJE7baCWSnQ
	uDQ36UXoz63JHK4euzYvJ7F35Wvjqwkyw5UzO0+qZwI7YueZSFRPZ+KvhArkN1x2ywlqEgwYAtl
	v9uWmmBkNUdyRNe+7e8Oclz6ResCxwLEVv6y2Q08QZROGN7qiTAdYb10ytWTRgJnCYpGRLQG8MT
	hTwKsgVdnhcLvQ3ftdn2n37eiwpZx4I/pzNW/m6JSNdPBmjVnPOXF3Og4bTIxt9qDQZSmv+If9/
	2Wrjd5DBTyRvwVc8szF1CRzN1onnost830C4HDWQNkWXzx1X7pSdxpcYDJb9p+i3ttZ7/GSMFeu
	sO28ohbjMXWDe0puacEqs0mTy7SizmmrVoRxbjN973OfEpLzePxvd3x6XHTlyoCMgUmYfqt6PBk
	=
X-Received: by 2002:a05:7300:f692:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-38a407cba4emr4331142eec.5.1797354664698;
        Tue, 15 Dec 2026 09:11:04 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:03 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 2/5] media: verisilicon: Keep the encoder coded size in sync with OUTPUT
Date: Tue, 15 Dec 2026 17:10:44 +0000
Message-ID: <20261215171051.2074901-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-2-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-2-07357d84a64b@gmail.com>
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

On Thu, Nov 26, 2026 at 05:00:54PM +0000, Arun Iyengar wrote:
> Setting the OUTPUT format leaves the coded size at the 96x32 default,
> so the JPEG header does not match the encoded frame.

Hi Arun,

Tested on an RK3588 laptop (VEPU121), v7.4-rc6 plus the laptop's own
patches, Sergei Khomenkov's stream-limit v3, then this series (3/5 and
5/5 applied by hand next to Sergei's min_size lines, as your cover says
they need git am -3; your lines unchanged).

With only the OUTPUT format set (NM12 1280x720, YUYV 640x480), G_FMT on
CAPTURE reads the same size, sizeimage 6768 as your cover says.

1/5 (a format change while CAPTURE buffers exist) I didn't provoke, so
no tag there.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong
