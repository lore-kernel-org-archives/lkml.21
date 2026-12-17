Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487123;
	b=1cAfZ4vC+q+bFlq3D88QtsLF4N5WtPgOaIdjjSl9qXcey+hRCNQ09G7c2asGvZe1BmAT
	 LeQFWH2GJpJqOBNwRcyIed/ACK5Fp5uvHIjSJaIgrDQoBJJmpZdxsY8HdltBTvKev2QZa
	 j2aLFtm7e2kkfmUuLzxPRC0Sasn5KgPAzvsillE0W40CKCkfwgcHHbeHgTPxSGIHr2Z0V
	 lRbwBNBA3ptZb8IV04Mfiqe3xXhvAo9M8osIqTcA/Z6UQmivfWaX6J9CDvtw0KQrYGYmL
	 aGWFuPqERBQ4825Vaw7tVflxiGQsrsIjPuAQ9cEoxYUoc7cUgANLwKE7DXu/mGxahmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eTVOOZ1jda8DyqeDw1MO4+JonnqMDs6apN93XejM62A=;
	b=x9r4XOtR65Cb7nAw6nlYyXGQ1HFJMV5IpcF6QzwPuIAcEqLCW+Plyh2AX6neqYZUyNY8
	 YApGvj9RCqzY1+cYgWNB+rtPuuGEu8bUml8CBGJlyYUUTYnJGneGvazYyBxcr13QKOf7G
	 Ok6wPztiIoaZs1bY7VO1VD5iO7TNkQJtJm2YzHDCW0zgJcoQxYTN9rIC7mlFzA9klzxE5
	 9iHTyxo4YCNamif9jow7KoFu5FUrMI2DQ9NKkjdVnSK4SQ2IZ8aplEBbyGKd34D4wvK5e
	 /ibl2LSrr6rYyZeMOXHkFBjcxN6IlmjIniG6OW+ZOOdsf3uqzM/2yvOnPU0Cy/7KyHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASsoo0Sy;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9010D606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9010D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASsoo0Sy
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so382875e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797487122; x=1798091922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eTVOOZ1jda8DyqeDw1MO4+JonnqMDs6apN93XejM62A=;
        b=ASsoo0SyaC7xPLa4W6LNNObMxid+C7dirM8KE+KqV57A8OCwIeBVbFjJTT5NDAxm4Y
         Sr/+nfo9V5eebmiBHXwjI+IKaEwLmBubBVPE5yIR0OjbBVnGKyQhvobwIce9PGmfXRAC
         XgIZ3fvvRwEIjFumxotjuqZWagkGvcHMs1tZcYZhD/XiQy+Cu/+e2P1IQNkKnSS0U9vN
         ghSz4m4ET2UHV87OESLetujJFLpayxgKyVR9/1c5FJGKEe4o1c3OnEG4c3crUQY0BMhg
         /E8tclTf0X7xrTjwtgzzQt1Jt1tRsBSOXeIjSZ22670fHMDmCx78g5VF2QdRbI0K+7Qm
         Teug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487122; x=1798091922;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eTVOOZ1jda8DyqeDw1MO4+JonnqMDs6apN93XejM62A=;
        b=sTeQ1b6pvzOfGL5X8RXP1oZhpPExl9XzHlX602YkuCeIZRa/byZ5Jd9q9X4peXc5vs
         ULCKoLUczi1G6m/90Ni+JqgBzq9KOTHAqB3W4DIoP4kg+JLqVx8wklEaJCHuz2TxJ8Qt
         aTPKmMaHWvwqsRtPCH5vBrRVQypaRbY91GcF7ZFBDo0/V6p1fz4nrtda2RSQ6eYDot/V
         A/X8XZwBzK2liPmhgyXCVaYMjelAjbRdWdJDFT0N0qx1cdWJCQWRxCH1HC/JhHmdiwCz
         4Q+T/SSDVSJhgsmXNbgRclVNXDXCifdoWNfwOWswPEmzYUpLK9cQ+moQL9SDkLNnboBh
         61vg==
X-Forwarded-Encrypted: i=1; AL+hErH7BVjNjyzUHtIG+EcTAfC1c6GIsT8trdHL406Ts5utfU2uli9hAgH3EYrHuOTTeCnZqanI66YnBLRC670=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBs8egaZuK0Smlk8Q+sF12eRU4dpNxIh1+qtskNOrrmO3qm7s4
	gYCCpLca4yO+ETRzTchnsYk5pUGvcchcZ/t0XAmRQJhflpCP5Lc9TQ7z
X-Gm-Gg: AZFdTZemRbaB7F/XLqkbf7UCEQPVg6r3sBoVdwZOQyeS9X6CNwd8pcHt9VgWEx7oTqX
	7ME3/q0f2jYpvf08W+NF83LKu7IB9CgTacwFeaUSlY7Ywmv3Nm317GuT14reRvKo0aNcIFbV6cH
	npCQ/BqBGrlGlNqSGnMVz36Bwz8XDYueN5DdxLbqmGn/+YIKLz3aV0crglXZmsOnEpbSgqAGrJs
	QNKcjaTDGliPr0Ne2Yai1Gy19WrhekyMfrSojRTHL1+7jD1QERrZTuw6YwN5lbVxY7tjL5OcnbX
	v5JEl4L08huOLRgY74bxxlwZby/4oQD3dps14BpXBk/Up3HlkLifJRujjQk5e9LPWo1S9+BYm3K
	QMwCkmWnjH+8JPiYw182m/GdxWAk8Tm3kA/QHJ1LtC0mHVS0xWdYNwH2EPk7ddcwsqga2A5LoEF
	9hTRexFp24V6aaauxid9oSMIkPtyzoitc4otlXhuJNplNfcbtAj0vPqCSjUOAjOkiqk7IOPOnp2
	Z6GzM+RgDaAQrn9DJ0Z8PDYXPHTSODU7HUHIJacpEa1JkjlnuMTU9S3rXlKzPmJKYekrk6Pf6uu
	7r7I9DguZLPsY8KNdb+H6LzKpEl2gNpjOv5sq0flgXPFu94UtJiNJtZmV5wlW5gf4ZaAuSqfX6R
	kqiUxxunf+oUmaIulBpxmD2MzypSDc3A3Yw==
X-Received: by 2002:a05:600c:a309:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bd9dee8f85mr8969855e9.0.1797487121712;
        Wed, 16 Dec 2026 21:58:41 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93499b26sm42811725e9.4.2026.12.16.21.58.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 21:58:41 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Antti Palosaari <crope@iki.fi>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH] media: rtl2832_sdr: fix buffer validation in queue_setup
Date: Thu, 17 Dec 2026 08:58:35 +0300
Message-ID: <20261217055835.91945-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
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

rtl2832_sdr_queue_setup() overwrites sizes[0] without checking the
requested size when called for VIDIOC_CREATE_BUFS. This accepts too
small size requests instead of rejecting them. It also increases the
requested buffer count to ensure at least eight buffers, although
CREATE_BUFS should preserve the requested count.

Validate the supplied plane size and return -EINVAL if it is too small.
Otherwise, leave the supplied values unchanged. Move the eight-buffer
minimum to min_reqbufs_allocation so that it applies to VIDIOC_REQBUFS
and read() I/O, but not to VIDIOC_CREATE_BUFS.

v4l2-compliance -s on an RTL2832U stick:
  Before: 59 tests, 55 succeeded, 4 failed (CREATE_BUFS)
  After:  59 tests, 59 succeeded

Tested on an RTL2832U stick: v4l2-compliance, MMAP streaming and read()
I/O, with KASAN enabled. Claude Code helped with scripting the tests.

Fixes: 771138920eaf ("[media] rtl2832_sdr: Realtek RTL2832 SDR driver module")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/media/dvb-frontends/rtl2832_sdr.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/dvb-frontends/rtl2832_sdr.c b/drivers/media/dvb-frontends/rtl2832_sdr.c
index 0330e7f0881a..1e46d658ea8e 100644
--- a/drivers/media/dvb-frontends/rtl2832_sdr.c
+++ b/drivers/media/dvb-frontends/rtl2832_sdr.c
@@ -440,13 +440,12 @@ static int rtl2832_sdr_queue_setup(struct vb2_queue *vq,
 {
 	struct rtl2832_sdr_dev *dev = vb2_get_drv_priv(vq);
 	struct platform_device *pdev = dev->pdev;
-	unsigned int q_num_bufs = vb2_get_num_buffers(vq);
+
+	if (*nplanes)
+		return sizes[0] < PAGE_ALIGN(dev->buffersize) ? -EINVAL : 0;
 
 	dev_dbg(&pdev->dev, "nbuffers=%d\n", *nbuffers);
 
-	/* Need at least 8 buffers */
-	if (q_num_bufs + *nbuffers < 8)
-		*nbuffers = 8 - q_num_bufs;
 	*nplanes = 1;
 	sizes[0] = PAGE_ALIGN(dev->buffersize);
 	dev_dbg(&pdev->dev, "nbuffers=%d sizes[0]=%d\n", *nbuffers, sizes[0]);
@@ -1376,6 +1375,7 @@ static int rtl2832_sdr_probe(struct platform_device *pdev)
 	dev->vb_queue.mem_ops = &vb2_vmalloc_memops;
 	dev->vb_queue.timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_MONOTONIC;
 	dev->vb_queue.lock = &dev->vb_queue_lock;
+	dev->vb_queue.min_reqbufs_allocation = 8;
 	ret = vb2_queue_init(&dev->vb_queue);
 	if (ret) {
 		dev_err(&pdev->dev, "Could not initialize vb2 queue\n");
-- 
2.56.0

