Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626858;
	b=zCF1z7l8k466gBf0aK4Mp/3mWb6qbSyJTitRoRM6Hj3EV9iaR02UvdYFtQvw7J2Li8rL
	 y91as3gH1Tt6S4h4iwsYw8Gp8B4YYxYIukPpGop1M23G4Oso/2k7stbxl+OU0LQZuSSbv
	 79+Nl8yxaDNgGc6AcobNIKQvaKLdLNhUKYCzcYvnm32EJiLB3h+aVn43TE6CPcRrfc2g4
	 Lf46PaSXuqqgrF2Lz+SfZ+YHe5/i+pbBSuvowwgwNxK8+GCjt2/wYhs5msTB+J1lDFcpE
	 wzuPfjzqd/zotPvuT72taaaqkAQ67lvSohIz1pR/2dBPsM50Aeoh0dTCgeQkUwPZqBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ScEQc9p/+QdDSTd3apKOh3Gwh/68Bnntb+opuo3ikqE=;
	b=qbauc5ew11gHJ6W5+0s0aK5eUQ1iJBs2I9yyjGjhS13pJ0YyGadW5uQzGB+YZ2OUdWns
	 ZwLuDps18YxAk9XViYZVKFMXV765/bvYPM2qIjx5epNISNXqxAWPsGqgmv6XbWh+KF2VV
	 z2ORcH50bOFwnGi/co/a0O6GYO8q89wPJdFuLAUCAWorSHXzNCoVs2epkSOQATe9l56+H
	 XpKuSlaT7Dd3d2zvowezfm6LvADqegMqU7miNQcKUY21ICQLrdmGRUV27pWiE2eLOpDPX
	 rMMnXUBi9GbtNLH+AwI01ess0ayiGOgK3RrbOS8egmy5TB36K4HBMTIGO+7IDCmQStA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhSUDZuw;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327F9606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhSUDZuw
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1204262a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626857; x=1797231657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ScEQc9p/+QdDSTd3apKOh3Gwh/68Bnntb+opuo3ikqE=;
        b=KhSUDZuwjffUeQb3gtoAuHhgp7+h0UfWstRETXF0BQh6/525P4OBmyXTZ6oz3+dwFK
         plVfagj8jzoPiewiVhNCg83VvYaM8nyFk0TzVwHwttvevsO8NmQ45CG5EnnC49UhO30k
         Nml6S/43WQnZHUUNrtbBfoNqKTEyJr1PvmyR3VDJnLur0pE7raQaO1+WhhQGiSzZtmoZ
         zw6vkkNEkA2onS9DIMBtGY3msJAO2XlrmBA58eMdR9OvTm8+/BTrAVKwpD6Tn1YBvemN
         twGLqMyfuxTFBT5n5QfNJ/4EE5RyZaMNtzvRfLq1HlA77O84H4j6a3OZANpt6xPXtGS/
         Y1tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626857; x=1797231657;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ScEQc9p/+QdDSTd3apKOh3Gwh/68Bnntb+opuo3ikqE=;
        b=L7abo9ZE9J1IEHObl4nMLukozzblbWZIB/uU/941K0AzyOBFR27bztuY+3UU1Ohnz6
         4CVgxdob0A/h5dbnDpwGRCq65wy0UFb/FNglufcZ9QoNGLwEJFf/049nAsoeGtHA9+fk
         HgR16YVPqTK2pqMzr1adM3NHCEq+FHHLrz4II/njW9imltWCqfIhpTOy+jYgqqfXmY2M
         Zj0YiPYq78KtFOhO6KswseFBjy/Qv9F+Hsp0Aa1+ja/hDTb12lOCVNXivZcb1LqvDa3h
         ePf8zcr7a5skwH3E1W7NpWO988QEKZBEWN1iccy3xJ6udP5PdI6mleF0f/nhBBGe0UnJ
         S8dw==
X-Forwarded-Encrypted: i=1; AL+hErHt4p9kCAAumC8NbDJzr70jNnWVsM2cMZXYNShJuj4d70pzi+NxL7CintexHTa2aIHteJd1j1WPtyHOzsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNcNGPTrdff1QAhag4NCTrdoSfh9ENYqlBZkwCwPY3Nr+cvcDy
	A5rphd3pvz1weVe2W3D+6CPL/ned8AoZZfftSw+GuryYcf5tu6geIjMD37bW8xJguyK7Jw==
X-Gm-Gg: AZFdTZdvD5NW0HbkvnWtbe/tUCAsUn2YfCforMx+TrcJtqzGPR7cJ+ZB8HdfDk3gMdR
	s/IcuDVwEc74r3lYVSIXR9wVwDfVmvv4ADy38UF8Fhc+Bd1WOB2fkP+h0TrkQEwM7oHkz2WWZ49
	/8nLu58T5uJOKMBE8hqIRiMlUDkbGnVdbx+AC1RbvrDz1Pz9zpZdwAgPWVGcoy5vB9phg3Jg2U3
	UTizEFmA7uWBupXzgcY5dH8Jo9cV58sc9aOrFe/6rZdimR6tQE6IKq8ue8hRlNY8hMQtnvQTNnA
	bx/NF2Q8osAn+YIoi7TfeG3jizS8aTVM+zb6L0zp5z0HmCJsnIQpItYaseR9sQ6XTpYdzqd5FrQ
	q/O1qJqrN0Lfk+2CMbe680AXtQuWNdELeNP3o4UoAKB9XcCCkettT9N+Sv+Ejn4NhiVZ3mGPfyb
	BUeSLj9rfKlZ3g5OVbCRgxX0VYrqN+G2MS8eckK69tJzZLSeg7C7l4mXSPZ1fmZ3zCA19yudNtu
	SHAUSi5gDl1kQBlzH7g7BM8MpbLkUu+7BUJTyWL1L+AFPZj1eWcRjYeR8eO9c2odFGkCrxp9Z/K
	OAMRntjLcRmfIExFG6uDDnv9411admV+m2hKK+z4amOQNLkhKA8uGEiWVNIWHPbfe8cIcg+6YQp
	mHE4AdkkFpjZmVj3MRjHm4pzr0+zbLPQ3vG7zCahGfYjlDKbGALIC1JkdfbadcjcGcY4=
X-Received: by 2002:a17:90b:2dc3:b0:3b4:1336:4f53 with SMTP id 98e67ed59e1d1-3b5e0539987mr7273955a91.1.1796626857144;
        Sun, 06 Dec 2026 23:00:57 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b7d30ccec0sm4316085a91.4.2026.12.06.23.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:00:56 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Nas Chung <nas.chung@chipsnmedia.com>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: chips-media: wave5: use uninterruptible lock in release
Date: Mon,  7 Dec 2026 15:00:51 +0800
Message-Id: <20261207070051.2593032-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

wave5_vpu_release_device() runs from the VFS .release() callback, where
returning an error is ignored and the call is never retried.  Using
mutex_lock_interruptible(&inst->dev->irq_lock) lets a pending signal
(such as SIGKILL during process exit) bail out with -EINTR before
removing inst from dev->instances and cleaning up the instance, leaking
it and leaving it linked on dev->instances.

Use mutex_lock() instead so a pending signal cannot abort the unlink and
cleanup path.  Other close_func() error paths are left untouched.

Fixes: e66ff2b08e4e ("media: chips-media: wave5: Fix Null reference while testing fluster")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 on x86_64 and arm64.  No physical Wave5 hardware
is available; tested in x86_64 QEMU (KASAN + lockdep) by driving
wave5-helper.c against in-kernel videodev/v4l2-mem2mem with stubbed VDI
and sending SIGKILL during /dev/video0 close under irq_lock contention
(unpatched leaks 1 instance on dev->instances; patched cleans up cleanly).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/media/platform/chips-media/wave5/wave5-helper.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-helper.c b/drivers/media/platform/chips-media/wave5/wave5-helper.c
index c3d34be833ff0..035fc04dc0769 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-helper.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-helper.c
@@ -81,9 +81,7 @@ int wave5_vpu_release_device(struct file *filp,
 	 * in the wave5_vpu_dec_finish_decode.
 	 * So the spin lock and mutex were used to protect the list in the release function.
 	 */
-	ret = mutex_lock_interruptible(&inst->dev->irq_lock);
-	if (ret)
-		return ret;
+	mutex_lock(&inst->dev->irq_lock);
 	spin_lock_irqsave(&inst->dev->irq_spinlock, flags);
 	list_del_init(&inst->list);
 	spin_unlock_irqrestore(&inst->dev->irq_spinlock, flags);
-- 
2.34.1

