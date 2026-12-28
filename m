Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439423;
	b=pE6rKWSaKtDERWaiSm+GPj4wTE17lHCJ9W4g67MALkfXbJcscwfM1WZALqaHvVIlJNRi
	 8dj0/bT+M1IuqnWdBbsxJLTVQOoJJNkBTn6Z8F2UyVV1sDDzvq8KFedRnHj5/EjSZMz3I
	 CRVC5sCeUtBvPxOfCESg6PtKDNstvMksf64fJ5ccXcbCEgyHdT5e3IPqsOrj/L79MYBfR
	 X1bYeOazGmr/t3C0WfNk+jibJqlUKatyCRu+QsmmadtLgZA3ml6M6raczluZd3wkYDtMg
	 tS0U7nnEpyG0bc9e4NRnkIjEy9Lyz31N5AbYPHnOwg9cNn6fxLcSkFMLNKwdJJkqIpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439423;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Ye81FHPfrpZ2kl+oXrkiaFg0r5/zDY5IKKJQPmx/hwE=;
	b=Z+dB8zRkIr/zgbCkpqgXZek5d597Yen+zFICFVTgoyvFfeG/+P8SWpvTd618IJmvZM4q
	 GysrliCQ1DxHLOHqK/p8VY+cugfmO+1meaLh+Ppsci+0g9FqNFhNW4xlSwvGIZLsxbfOd
	 0scrxbtawKry3TQpSFHMBWjoO9Whb91yRXmCPAHMA4mVYL1HkOxykURF8Jjg5IVvrCPAt
	 a4XJBDO8Nv0eTxgjxeTd9Ryvy4iUMynQQ0NNeaCIVPtXTTunOSt//qhr6S/odIxQjHCG9
	 kz7+77Y+o5TS3eyU8pi8HFQVad13Y15LIfcsDwJpwo/3p1xjiTSmGStSqTcK5lyyzag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eb9FU0Zq;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A47160A2621;
	Mon, 28 Dec 2026 06:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A47160A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eb9FU0Zq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=Ye81FHPfrpZ2kl+oXrkiaFg0r5/zDY5IKKJQPmx/hwE=;
	b=eb9FU0ZqYAfiaJDBjMy/Qt9LjRwHTGCoX7aefwOBlzdGENSEpva0SBS2WXafi0
	FOwSS5yxHBPOn4CroYAoi1QamjU8f0f/EcgkxwrTocw0gEA0yWAsIEOZA6cAEmnz
	7bMgIvPv2t7tI4Bu1rej9QaR2oBlQvGwJGxrIGTYeihL0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3vx_NATJr3x9lRw--.56109S2;
	Mon, 28 Dec 2026 14:29:33 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: lujianhua000@gmail.com
Cc: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] drm/panel: Novatek NT36523 support for Lenovo Y700
Date: Mon, 28 Dec 2026 14:29:30 +0800
Message-ID: <02-drm-panel-cover-20261228@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3vx_NATJr3x9lRw--.56109S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrCF1UKFWkuFWkXrWDAryUAwb_yoWxGwcE9r
	yrZFyDXw1UAr17XrnxAr15XFZIv34jkwn8Kry3Xry3ZryxWrsxCFs0y3sIvr1UZay7AF1U
	tF17Jw4SkwsIqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1_cTJUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7A7a3msyAc4e2gAA30

This series contains drm/panel: Novatek NT36523 support for Lenovo Y700 for the Lenovo Legion Y700 Gen1
(TB-9707F, SM8250-AC).  It is a focused subset of the Y700 out-of-tree
work rebased onto Linux 7.3.11; each patch is intended to be reviewed
independently by the subsystem maintainers.

The series was tested on a Lenovo TB-9707F running Linux 7.3.11-y700
with the corresponding board support.  Generic fixes were also
validated in the full Y700 tree.  Some patches are RFC because the
board-specific driver/DTS still needs mainline review.

Please review the individual patches for details and test evidence.
---

