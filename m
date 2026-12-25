Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184879;
	b=rWbMfgMxoo+l8TlCnmV8PdRu5jlwXBKxbOZRNu/ePfjh3IOGUPgqQpmn1TG/U9vHB93D
	 uvX+gTHskvkjYKtPxaDD//VSoH6CiKuBCyjuGTc8U9uugD7esuHjW8SU6zf6TXsQWfpjh
	 I/TaoGESeQefm1vingDWmKC3QFZWr9ZzB0fKLymqzbRii573lla/HwnwSAe0Ls8KQViYy
	 WX/XFH0Ym7s/Aq1h30/U9h8SF4Zp2OBAIKNcfbAmouMYRcciIYOIS8rE46THjrzFQWStu
	 MMQjcoxzJe0WWs5muLSsT1dFqHKuybuDbtpzSBiZjVlxKdN0va8aI1W8no5vQOuRcLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xH5E4V42gW7T83w5AsVUUvUg1uh9ENceqkUqOtl9DgU=;
	b=hGZoJ+i4gCU35bu+OTFZbClH7xHDg/yHZmY7TsuxSUHzMnJQuZxQV01sA1qZ30mqbTB7
	 KuLVPzzmDFOevsQJc8WWNtofciRo1YjEd2S6Z2AaV4rLBdRxth5qAojW0zgCdipT7bhN3
	 6GAgb6GVVLEh0eDRFFcCqHO2Rt9Okjbd91DkKfcOHwO021lDpLvpaQMj1+D2KYcBS88Bd
	 5KOdR9dVdjsxfZL7i6+q8YpIuA5qiSyDMjgyNNLXmYhCNw34S6a9Deqc0/WZEBQ4+FYZs
	 EbHaR2sOHNtZhhmkZxjWZQSQ4ALJhcu+gCjoMEjXIvrcUvtUWSY+GXCLwab81ZkKgKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBajK9sP;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7FE606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBajK9sP
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38acbc73b74so3391319eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184877; x=1798789677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xH5E4V42gW7T83w5AsVUUvUg1uh9ENceqkUqOtl9DgU=;
        b=xBajK9sP4t1/YJVtJVDZG0mzJe7NbB9Lr5WGHYkAKT+vzm7SP3K+Nxt3vfLLtOvRmX
         800DZ7jyfn0G+Gg5h9paXLKaMjuHSL4rhWMEMtL5ynwHPmbyVBgLYRZs5CUmzOfCkM8Z
         cwB/IwXyT1lUwRcjPDtul2y6TeCvDadJ+5XVefZ4yq2eBDcfe27mPy2co24X5EU7FVeI
         /yH6uppQ66UwKwz2RZlmGajvnIcvMdEQEf3FDwHADPzI4l1M0CcoJR5tuiaPEQYbujeB
         Q3bVoOHL3e4yDMIUN30dtdGW+k6ZS06wfUgVM6sGPKhXNuor5Am4TVCkzTFUKbPY3ysT
         sS9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184877; x=1798789677;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xH5E4V42gW7T83w5AsVUUvUg1uh9ENceqkUqOtl9DgU=;
        b=sxhCNjvFlEKl4T/L79kViA2ONQhHUiiOT7QH5jaGFQGvNedMk2nJm6/TIRDTNf4bgB
         R9BIiQUvTUkrnhbSBepg1tJ6X6LHcmTZ/H8IG9rgF20hQsKZEfEJTuomnbc/DzQigylS
         08qLol/NVI1sEGOUy6rHeAjzeeKqbFPa35xDJu717tS7sA0h26i/tUfKzrxgu5UABcrG
         IQPIGR3ZDuVs4GeoCxH9PRPzRTYmraPLocrAxpuqar0xuyG0MoJ2XEaQwnMy+KgNtYoW
         pIkYOxcG92EISU1nMW+pFTuC5AB0gU3HFU3zbWYGTcxlIy2kKizKpjytjv0nmrelkRT4
         MOqA==
X-Forwarded-Encrypted: i=1; AL+hErHNUpLxDGo9emM9B6RmFv8AcS3Ux6UnlBEDmkWN0guS2fUfkArO8jn0lwnuPG2d3Oq3ZNWFwTicgk8lYjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzTYBDS369ng+UTg6J+NVJ3Ajl05SNbn8eiJV8PtfE/fhqv6IP
	qSB/eUrgGCyWUeGlfX/eMgWopirGqNNlB9Bq+mdiTf9lkF3tvfAdtI24w1hswLq2
X-Gm-Gg: AZFdTZd5z3cZO7wCpajLEtwCuRyJPPq4hEVxXYdAF73VFk9y2fus+9PDt+TYnHCkiig
	HQ8qZ5tiwHLpQYWMGTWRvNKJBEpx0+cCpoSpXRLA5U4Coo2nz4t6mH7GWIo9Ek/+G8we4HmSwhz
	9kkpL6UKfOaBTVnjeQRajtpXHp615NAAYFiXSWOj0pS7JjkqfH8ubx8AIaRRwxEwUaMrgk6bwgk
	VbTzxies88kACUrHvRtd3BbKMkh9SBhreRL5ejsXdpWtkla6FftA88pwAzHfzw+nKt4WrIwyXpP
	3y+ufz/WU2Nr8QzVhwTH+IGbioQX9vLl2q9c6Azit1zPAAj0SZs9fTOaWUtpRshG+vljFP4ZZ2+
	NdddytY4XqMVCVYdjLfw1B4FD98IKFwQjYkZdAMmuJBJN4lySu2VdLIgWf3zNH3MAeMP2I7kSj3
	IQeh81N4ioukj2wLKyTRtqZQ6WpC/GMmg6u0Uyn+JJ2mNIJYv2rwvdghPQbHz4IJw/7DAlkh/+0
	NhWkznXDdN+WDaV+M90dhrLG3+qYKlz8MQcCllanOFCyS1QLedSb+CQR09Tw+eGE2/1TU2dh1MT
	AT54TBkZp6rOquZ2H+0uLBJUps/wJ+zgPoyTmsPHY0tuu7E=
X-Received: by 2002:a05:693c:41cb:20b0:38d:2bad:2267 with SMTP id 5a478bee46e88-38d2bad262bmr2301126eec.9.1798184877349;
        Thu, 24 Dec 2026 23:47:57 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71766450eec.24.2026.12.24.23.47.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:47:57 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil@xs4all.nl>
Cc: Alain Volmat <alain.volmat@foss.st.com>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/7] media: platform: power off CSI controllers on remove
Date: Fri, 25 Dec 2026 14:47:42 +0700
Message-Id: <20261225074749.299670-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

These five media platform CSI drivers call pm_runtime_disable() on
remove without powering the controller off if it is still runtime
active. Because pm_runtime_disable() does not invoke the runtime suspend
callback, clocks, resets, or regulators enabled in runtime resume can
remain enabled after driver removal.

For each driver, if the device is not already runtime suspended, call
its runtime suspend callback and mark it suspended with
pm_runtime_set_suspended(). For stm32-csi and cdns-csi2rx, moving
remove() below the PM callbacks is split into its own patch. For
stm32-csi (which does not depend on CONFIG_PM), guard the call with
IS_ENABLED(CONFIG_PM).

Compile-tested only (x86_64 COMPILE_TEST, W=1).

Cong Nguyen (7):
  media: stm32: csi: move remove() after the PM callbacks
  media: stm32: csi: power off on remove
  media: sun6i-mipi-csi2: power off on remove
  media: sun8i-a83t-mipi-csi2: power off on remove
  media: sun6i-csi: power off on remove
  media: cadence: csi2rx: move remove() after the PM callbacks
  media: cadence: csi2rx: power off on remove

 drivers/media/platform/cadence/cdns-csi2rx.c  | 32 +++++++++++--------
 drivers/media/platform/st/stm32/stm32-csi.c   | 27 +++++++++-------
 .../platform/sunxi/sun6i-csi/sun6i_csi.c      |  6 ++++
 .../sunxi/sun6i-mipi-csi2/sun6i_mipi_csi2.c   |  6 ++++
 .../sun8i_a83t_mipi_csi2.c                    |  6 ++++
 5 files changed, 53 insertions(+), 24 deletions(-)

-- 
2.25.1

