Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167707;
	b=D0RnhqM/upgccWehBkO8fCLwqrGBCYJxZZUNpl6tax3TyLI/YJ/8wnmYTDOc0C5Qy4eM
	 6col4+YkYVHriV1TbFbt/ClHwF03rkB2Loeqtslhdf2G01qLPPh7TuhuT+39O+367Kuc+
	 lRcKno3lmpbcKP5Wc4ArNuPP/1qkJC60vxnxglL04UdWthq6qPeKkIUQW8U/gTztSa27b
	 CyL/9YGLEkQP3Zb/6er0iDFK9VwaatJ4/4Kd32MiMppi+uoc7Y8DtTENHclD6xKzV3GW7
	 wYX1aX7sqnr1TWSYNG5cyG6wrktc28ckXJXSaKPUOEi0fPVcAz0cLTuqQVR+QFCY+Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167707;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oh5RADzT966WXHD9pRjvjECL7D1wd1YBtGvJ0DmKOzk=;
	b=mWybURgbfrboGgSMTcE3KACdvB2K23iYZVUuuQvzwAx3zQykdFevXn0QzV+fH140FsTb
	 VrloEZDPHDC4TTQ4V4QdBxnjeZE/iPQWDKRUs/tCLJSnur9wwg3X3gwoROoAdntyO4F4M
	 RHT8FA8aPpXnuMtXktWUXcHi+YAoH1ivs/EaKxp2G3uLiVg15eO4nhqo17vAbRNns5toR
	 N+b33qstd1jAmgypfpA1nN7JDUV8bRv21ajsr+aeV/fhNd7UvHgnPdDOhcTNnZ4Ikerto
	 N7MhxE/rZJGUryi6GfxznXzQQEKz6Dxkcj+yD9/MdpMv21rAdHANZY3gB7/QH81GzEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekg1xQ6o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C19F606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekg1xQ6o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FEC41F00893;
	Tue,  1 Dec 2026 23:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167707;
	bh=Oh5RADzT966WXHD9pRjvjECL7D1wd1YBtGvJ0DmKOzk=;
	h=From:To:Cc:Subject:Date;
	b=ekg1xQ6oPlk+NntQdbfX0CmvhOtr5eA0MwiOr0giGu5k4jA5bi74dsqcJXG07AdLe
	 41xqzjDZq8YenRqrHddnWP3Ap4H6AZ5W487WRvEitG2yOo7taqnSZWXnhOShXNGUXj
	 yqjoyJLUU80ouKFcVzhs2UGUqHRWm8iuAJpMRnN/cZfPu+O1BOZbqywPb9KzgT1Mch
	 Cdxv16CbbT2nWmB0Zj9ju8xYKHr3ilpddVrT+Li187NPOwM77EBbKkQqbmN+VfYnlm
	 BDQTiUdQCEly/s7hXCGbbSOKB885iCR76L/tNhCbbaQBe38SsvbaKiMOISlMbfwky8
	 7QVHyxkbQI6Ww==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 0/2] slimbus: fixes for v7.4
Date: Tue,  1 Dec 2026 23:28:13 +0000
Message-ID: <20261201232815.537957-1-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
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

From: Srinivas Kandagatla <srini@kernel.org>

Hi Greg,

Here are few slimbus fixes for v7.4, Could you please queue these for v7.4.
The branch is based on char-misc-linus.

Patches include
	- slimbus messaging fix to hold the lock until the transaction
	  is completed.
	- qcom-ngd-ctrl fix for potential DMA buffer leaks on teardown.

Thanks,
Srini

Changyul Lee (1):
  slimbus: messaging: hold lock until transaction is completed

Guangshuo Li (1):
  slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown

 drivers/slimbus/messaging.c     | 10 ++++++----
 drivers/slimbus/qcom-ngd-ctrl.c | 12 ++++++++++++
 2 files changed, 18 insertions(+), 4 deletions(-)


base-commit: 89f33682b2c34b12b3a7a549ba94a808f0c7c98d
-- 
2.53.0

