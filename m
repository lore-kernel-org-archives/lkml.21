Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868311;
	b=XxhIHNLk8LSK8JyAYoi0F9Ey4Rs+zFp/GMzKQh819hKIeEm4xeDtC5Q0t6cnekUYlBZ9
	 Ur/UWVt5y8PwxtziOj+GH0ADXS3VdM/3z9sPJOdhKQ9pdQutk44n0OWIFN20gSp3DV5VG
	 otjt58CR+cDvHcWFA6fvEJoPs2N48gTM6wBy2Pw387Y1FuFQtZ2Y4ueRo0vSjVgDG9Qs6
	 MLOTYfU8b1FhKfjLCafjmgbJCCYZNTxNC4s0j+7c6eD0OU16YlUuHSClDD5FQyyJC2OXa
	 qmxQBYyepFQ4qsF9nTbLHRWDywA97fiGaDlcmmEcxSFCPAL0q5wFext3B1UQZSVXomQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mhluDG+UdCJ2fllONaRNE4JS6iuVjBP9WXIorxpgnY0=;
	b=bcWQ+RATgEakpH31RTiMWIoTh9O27ydGFNsViEKaSOKz8oWxGWH+/7f9P+eqO4Pw3utC
	 yUgBXiP/X/0larGnsjWpuZyhNOTzsTLPa2IISs1O37aJn1UKAIt+jn06Rd0fnEIUImSqx
	 EuPRnrn3ciL+uJTYYakjAuiGMGVA7KvD7xXK6B+to63H4d1piYmyNPVdiKd6gpY6gLqyL
	 fnrB9+uCEwZh7kqQlWJnhe/V3/By8kcYliEa1wq7z6fLoZbCuAduXG1wkSg2ys1y/cR/f
	 if6G59Q+JKuw9jzeU7Nx6zUOh5dNcnmx4aFiQ0X2z1saWw8kx3XrqMWuHMLXN6PuXWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R8j/Haru";
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327F2606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8j/Haru
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86653b3fa1aso666561a34.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868310; x=1798473110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mhluDG+UdCJ2fllONaRNE4JS6iuVjBP9WXIorxpgnY0=;
        b=R8j/HarusS+iEg31FzaC2kt/zNZ9Fa6T2mYY5Zr00QXxiStwZXCtQ427ANa2iIb+zC
         ph5MWNGhk5FyDrj1Y9L/4WS3WIJf1WiemAeY25V9NMYlzZQLNG0CQFiaobXXPlKwSk9+
         jwule2SdLRjVnKhHAMTfWcqUlqyJIZs2JDbn8Cfs1pReSHUifPgWSLj/AGH7smYN+5h6
         0gHU8oxNyqGj1GwKDtquntzvBiONXMU2A0RkfdRNOFi0c6uErwAEpFwmsscNBBjN9AFk
         6/YLkANOG8YIxK+pANVfapFhPj5KBFHs9fHMhZQ0urEuCkSsGQstr0PKI+dsY6ZD2YX+
         Bclg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868310; x=1798473110;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mhluDG+UdCJ2fllONaRNE4JS6iuVjBP9WXIorxpgnY0=;
        b=M7KOlRGs20MbCoW8+1WY2MNkKghwGscnbeDB/9Axr1Ponl937tx6emqmPwdM8j7gCI
         uTvhnGyxhbMfTkknIU/bRVRCWivXKQnR6AtuB5eMpEIH5Y4GLLcPVxIqs1pH7pIhwbOU
         574btdk8OaAQHaO2HvhZQ7vckXRTTbWPwrxvPu69L80UJBGqh6ZfROwAOemR+IxIYWvA
         5D/qWASjHfLWr0Hs6vAlSZGN86NQQK5qQzTy8uWnSgrBVSqwnGOiV0dBbiFkY5I1I/+b
         o5fQyut0Xxmgwm+l9BClFa8GA74NcX7aNwIfvO9mF54ecLNevxOVALDfzjW+0xgWiQvz
         GhBQ==
X-Forwarded-Encrypted: i=1; AL+hErHs6GFFVdGrbSiVd3UJ+twMnRVmDg4MksmJQf7OMr3aqZq7E8uJtsm/JUiZzuPDTA4KQythRHVgsPnSafE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdzatXfRXn7U+ikiMeG75oNkESn5sZgfk9ibKLrLX9Q1AZQb+g
	+75LSNITeiXftqsWlcN43SNQdrWX3K542jwDECfJ4kkuXojPOO0G3vxz
X-Gm-Gg: AZFdTZczyvwhvBrFV2bBavhWmKILlNgkwt1f5K/pRlDDEXBA/NXG3Vvxel57pvi/9iO
	VlUmx/ErKEd93zXZEQJiR2RVHfspI9f/5rVktF76gD3cmQZPdLHNNFqvzDaF2mFSuJfrIhDqJ48
	IMxS1OJSwKod8shh6UP1cjv7Cl/GcVs3k4DgeCBosBQDHZAliQnimUROruhzLsVAss7himE9hzj
	RzpwwD7usqDDk5QiRI7PPkE0b/FKYnmyy1Zp/wkkCWi1l8vrykRPdVOeKnRSg3uiTtItuVO5/9m
	XSH65MnCW9Qfqcr4U90sGpVBngoHFRBnM4sSEhT0n3oAWrDzTZFo6CYtjs0F1wxs9b8O/czbYRE
	lqOZD4FGrKnzSAIx9+fYNgUyDmIpSxc2wHoGmstQ72jtx+VDUW7gqWyULK10pzUaiIn+caCGyD6
	tt+LG2MHFRYeEA3Jk/zPcmqPZEbtF01K9oNaPjvwTO0UBtSYv6l8HBJruTH1lNF8xZ2D6ZRl6aV
	GvRmgmTvZP9CJ53CgiI62+P6vfuyUF1BnUpBm4YjD4WgEG2LpKVg6WDy1ynwXULgXKMrKGZnvRV
	JWIhJ8h/UzxkjPeQSefH4L/biRhNcJRy3erxDXFBi9xGJZhEe5Cn6a6KypUYf2OxjQLMQT1Ax0w
	j3BlM1qPxKeHEER/3jxtkZGU43dBp/+kBNjIZLju7MBL0u28JyTwsvljLSrNXtVHn+NSC2LX8jJ
	BBo+1b3i5fMn7F
X-Received: by 2002:a05:6830:448e:b0:864:5160:dfac with SMTP id 46e09a7af769-8664e538f0bmr5784705a34.3.1797868309959;
        Mon, 21 Dec 2026 07:51:49 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866537172e9sm7129126a34.2.2026.12.21.07.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:51:49 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Gonglei <arei.gonglei@huawei.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	wangyangxin <wangyangxin1@huawei.com>,
	virtualization@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/2] crypto: virtio - Stop done_work before freeing the data queues
Date: Mon, 21 Dec 2026 15:48:41 +0000
Message-ID: <20261221155142.705582-4-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

virtcrypto_remove() and virtcrypto_freeze() reset the device and then
free the data queues. A data queue interrupt that comes in before the
reset can leave done_work queued, and the work then runs on the freed
queues. remove() cancels the work too early to prevent this, and
freeze() does not stop it at all. Both patches use disable_work_sync().
The probe() and restore() error paths also delete the queues without
stopping the work; they are not covered by this series.

An LLM helped write this letter and the reproduction test, and ran
the test.

Tested on v7.4 (87b69755cfd3) with KASAN in a KVM guest with two vCPUs,
using test-only changes: QEMU completes a data queue buffer and raises
the interrupt when it gets a kick with nothing available (standing in
for a request that completes in that window), remove() and freeze() kick
dataq.0 right before the device reset, and done_work waits 3 s before it
touches the queue, standing in for a vCPU the host does not run.
remove() runs from a driver unbind, freeze() from hibernation with
pm_test=devices, each on the vCPU that does not take the data queue
interrupt. With the crypto engine thread kept on that vCPU, the
unpatched kernel reports a slab-use-after-free in virtcrypto_done_work()
3 of 3 times on each path (details in each patch). Without that,
stopping the engine thread can wait for the delayed work, and the report
shows up 2 of 3 (remove) and 2 of 5 (freeze) times. With the series, 6
of 6 runs on each path are clean. W=1 builds of the driver show no
warnings. No crypto request was sent after the thaw: restore() allocates
the data queues and initializes their works again, so the disabled works
do not carry over.

Yuho Choi (2):
  crypto: virtio - Disable the data queue done work on remove
  crypto: virtio - Disable the data queue done work on freeze

 drivers/crypto/virtio/virtio_crypto_core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

