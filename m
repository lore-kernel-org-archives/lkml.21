Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158623;
	b=I4DEiHefKPiA1NjJ8RZXgnFx9wS/VB55fR/Ket+B1Y0ten5U3S4fMw2cWhHAdXp3qz2T
	 Sw6CIqCAlHnwuwyvIJSB2YLzfZWwid+ZdCoTc1UgoUUZL9frE2PCobyIo9mTw+/cg12Ga
	 qYEsTflJInn+lLrzZ7xU6UjnIvDmTlkDkNf4FYu6EJGITEsrD4kSiyEbPw1myWPxzFL+t
	 qf2yauc8TAH45jvWiTLMNpq2RIW3tUS/Yt9T8r/9r+tiTwwPsJZi7itqQvRcYOOesL1Ii
	 b/zidKuYxgZ+XMn17nFZlp+Q1IfB9WqpSTHTPQ8vwMUYMXKzCleFuNgCvvNE1cS4yRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FqdkZfMjHFE6WfQ3oiIgxbdO9LqG5jnK0aq6/+F9Qxs=;
	b=mV1NCKQvshAtjkeVnu31vdtrhH9gt5m1iWTdkv4mWUgej/PD15aKuzVGc4NjCatV0xxP
	 DM0jOuJ2DzlenCo1U2fsSEtEVB1xVtV9uNdWfzY+PJzh11ihyMFaDNl+astPOqNVmUoPW
	 Z7ceKhx4ZZRewCNWl+w6oGK/smade+/4vK+7Os1mb8GfnA6cldbV6++aBi3qX7Gwo1iI5
	 1D3xzuhTKJgxiVJ0GIZep8Czp+QaqGbGOaPzdgsz9e22xNUpBQ1Y6PBjTlT8Ga1Imm4cd
	 ENqu0jLBd07jf54JR+vTf4DoUL6vDNEvNvCtcOiy1t1DW9x0wK9Q7ERvi3rX6ANSRyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3krEvu;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6C9606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD6C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3krEvu
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso6434710eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796158622; x=1796763422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FqdkZfMjHFE6WfQ3oiIgxbdO9LqG5jnK0aq6/+F9Qxs=;
        b=Yk3krEvum1LIEVeLVzVksE/JvlK7OCJ2mqhtEe2uHVnJwE4jOuRWRW673C3UgpDcDs
         hb9/Pdwzwun0VPKy2Y4s/bjfJqHHxFMIqwaRjGDTu7+YJSFCw7IUCCn3v8lmy2hI9C5b
         UP0bSQsFsZ8gPq4yMDO/ireUI7U657LQDDpxzn4YiRuZU6eRTZLlaXyTMe3QhjJslE/n
         HR4tQK06ZhcZx9QXNTfkddEFXWp4Tbb6bB8sNoZ+gkp9ndfFN3fmBknGwS5q+k2GyMgM
         2YiQd1CZ2un9AQcMLuFjtP+IkZzwaSZ3YisJ5ivIo3Cs6TXlo4vR4YpTOO047C2ndwZP
         ASQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158622; x=1796763422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqdkZfMjHFE6WfQ3oiIgxbdO9LqG5jnK0aq6/+F9Qxs=;
        b=m7NSmL6LdSuObQiXmzFa3eFh8N/Xwc1IVs78wgQw7lgSCg6hM3zJv+evZ7agMUG4VI
         PFWCLiGdD1pmUFYluKo8jLaXkJZGGi/qiRs1GvI4RaiiyT/1ta1J+t3SYow5sKrrdfxB
         +Y1xn2/2WcpmH4kgDTeTK2D2vU7JwBrp3oLazcOuvub+PRuLT33k0GZfzBMrEpnRLUtM
         i1PKUUg/nI6tCZQRMQ7X5zS8P+GLVgisNk2Crn559KOmTsh2sPg63yv/oES9Hhkcnk4X
         ieU5NOciBCJUzOd+G2Nr2QXZigzvY71opMExcf/7gs2B9v3LLI8Kn/1ubBGaXQymd3o4
         istg==
X-Forwarded-Encrypted: i=1; AL+hErFCMyrm28W07p/0cVGPuDj/HeR5XOBrnJUlRpMX4ptGqXYp4309paFG3QzbFSJuXFrEMzTd09b87Lj7OyQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AwDMkgeSnkSPanO/D5ku3ZGvnvlo/Rr2vQHsmHs4b5NCEhFG1
	QS5dgzDflFNr32KSvWtzKnPw2LCoV2sfk1zKvrk5pEv93YjRLYJTG2AL
X-Gm-Gg: AZFdTZfDIP6g1VFldUuegCRU6jOY+1FxBe55X3TN9IZ2l432Bow2Vcv9XIclAn3pNH6
	p99UDb+mKFURlKv3x9fHZpw7xUimWHTB9tHMg7TQvQCN1PNHpE9+W0ZlonE+aQywqwXA28iO1mJ
	APAbuvaREyECwuLSjkJuzjYOWYM5zYc4ZglrQJdE8f4ghbu7M+/6oCRGkSVRend97RBpgBzCGs/
	scrPlmvmHP+9c023N7myNKt/kK1Gv5mWv5eP6+3M0N+sWZzJZ9yPZd7+HSV/PL4egwX6EO761OR
	y5REkozLxShn/acZ2tEF9kg9JKJwkoQkZQ2a8CF/CJnkdTDzGZadijEienKCeakfy5OAn+N0T9z
	5qyU/meQvztTOv/OC2+Y+tiGXuzIZdkGiQHdt/+Gn03borUk8GbcUlT8ibjU2YEKelkFiHii/qs
	1d4D1F81C0V7NfpVlJuf1NLqKn9CkF99609qsVwz4FgPC/u/eAOHYo/siHqgryZrBrQyc3nQ2hc
	6U2Skunq7naKxaPmbfb0fsGK/x0LB14PQlqG24Kth7/M+mAHEeBp4rpk1LDIRmHuO8piw0NSvp9
	aorP12ZQXAT/Ex7q6tRpUpVUAlUOjmOJpdH0D5IGLdt6F4oVBtaPrNp0149jJjoaM/MLTi/u8LS
	waKHTKBN6A1khkqnAbgpYLG0ePU9i5P4QVL28BddolN4=
X-Received: by 2002:a05:7022:f509:b0:1b3:ad88:b9c5 with SMTP id a92af1059eb24-1b5568b7e07mr38739107c88.24.1796158621706;
        Tue, 01 Dec 2026 12:57:01 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm103208079c88.6.2026.12.01.12.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:57:01 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: vikash.garodia@oss.qualcomm.com,
	dikshita.agarwal@oss.qualcomm.com
Cc: abhinav.kumar@linux.dev,
	bod@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	mchehab@kernel.org,
	hverkuil@kernel.org,
	stefan.schmidt@linaro.org,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v3 0/3] media: iris: add missing packet size checks
Date: Tue,  1 Dec 2026 20:56:39 +0000
Message-ID: <20261201205642.32436-1-dennylin0707@gmail.com>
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
Content-Transfer-Encoding: 8bit

venus got two fixes in May 2025 for packets that the firmware sends
through the shared queues:

  49befc830daa ("media: venus: Add a check for packet size after reading from shared memory")
  06d6770ff0d8 ("media: venus: Fix OOB read due to missing payload bound check")

The iris gen1 code has the same logic and has neither of them.

Patch 1 rejects a packet size that is smaller than the size field itself.
Patch 2 makes sure that the size field of a packet did not change while
the packet was copied out of the shared queue. Patch 3 uses that size to
bound the walk over the properties of a sequence change event.

Changes in v3:
- Patch 3: end the walk at a property type that is not known instead of
  reading its payload as the next property type (Bryan)
- Pick up Reviewed-by tags
- Link to v2: https://lore.kernel.org/r/20261126212904.27207-1-dennylin0707@gmail.com

Changes in v2:
- Add patch 1. A packet size of 1 to 3 was accepted, so the check in
  patch 2 could compare bytes that were not copied (Konrad)
- Link to v1: https://lore.kernel.org/r/20261117204946.21359-1-dennylin0707@gmail.com

Hungyu Lin (3):
  media: iris: reject packets that are smaller than the size field
  media: iris: check the packet size after reading from shared memory
  media: iris: fix out-of-bounds read in gen1 sequence change event

 .../qcom/iris/iris_hfi_gen1_response.c        | 75 ++++++++++++++-----
 .../media/platform/qcom/iris/iris_hfi_queue.c |  4 +-
 2 files changed, 58 insertions(+), 21 deletions(-)


base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.43.0

