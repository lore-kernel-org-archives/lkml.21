Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755483;
	b=s0Mgj4gMEViOR6yPwkvR4ToHwlXKQ0iPqWq0hcdN8WiLChyugt78nZHbSPmFJt2v6JJ4
	 RHDIYucKZKkIoSpibu/iAlDZuyoNHmuzoInDMwBpJoLba8tH3O6ggeq8v4si5MqC9gW6J
	 P4YWsgCpseC4dZFGENMTQ1oHdh1IqHbjg6HALbZtAZXRGiPYt5fVYxGbqYS+/9ErmwHKH
	 4seswHV9EP6YobL4TZ1QZy0KIEYnmSE2qM81HcvZyvp4Qqtjc8UEsJ9+gzdXu6wkEXk/0
	 LFnzEK3DmwT4iEty3emBZJ033vu/wvylQIEO3Ke1EnLIZlZ2/mlozCCoH3Y9tPFKoOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S/VQqIqOndH9X924lnvOT+SlRKcC0c8YhhKa+5G9xO8=;
	b=w27GDDXr1A/lEF456KsMlx73IbnfGv97WWcYu5jWpnVoHPLvZ7lxBsUizH7ARv6EWOgF
	 8eaAWmLIOE1tvNHm7XiUH1jzzY7NsBJYetSxgMRqbllF5S+KyxbywTlokhoWQl53WM7DK
	 0EcnAmoOaWNQW9n3zMrB7h9zTiE5d8gSdu2yQ525o4TxuHYLxYkvsXKYxnEsvv1EsGfQi
	 7FUaljsq2xu64g0v9P7PtHPUs68fduxbQEFgYQkEIT7XXRu3GtkAKFbCNTAxiUskJISLX
	 TYLg6hxxKcyIpsCGcoKv4P7Fx9bcPdSqzvqihXTyFrLsLIJxik4+TqLG+3HySZVQ73g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMqbBeXP;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D35606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMqbBeXP
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so132073f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755481; x=1797360281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S/VQqIqOndH9X924lnvOT+SlRKcC0c8YhhKa+5G9xO8=;
        b=VMqbBeXPLixj/6Op09dvY4mWroTI7Yg+EkOGF5E8m4uxHMGwlR6WGNNPNIDoLZPbUL
         GVdjExacOcvC64h9sOGWuZvL7wA8ejdeY2hDd320RTm5/BlCgpbrSmeKpPRQ8qEq5DOX
         Ngnr+IAuO0qVoqyj5zu7IlrLrgKor9kBcw6VZ61q9dY+iW3Mma86gPdtHHdQIyobwZiV
         ozU3mU9z5TSfqnhbmy6qDfLs2Fl5rAbdEBJ908pEI8dJ+uBeo+KI10jPfCIMY+JegZv6
         CGQwq9WH5qul/76jknUSe6AzW8lVK6GHNr1AwJqbrV9N/aCnOR0S7/5AreGuwu0QmeGu
         Vd8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755481; x=1797360281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S/VQqIqOndH9X924lnvOT+SlRKcC0c8YhhKa+5G9xO8=;
        b=DKU2/wYI6jhJevxs1fw0/nsC4qmu1Asl2e3oRB4BxKXTjG+rZ/b4jqsAvjK0jxERsS
         evhkmQriolp2nVSJGZKlzEDjWP0E6zU+vPZEwOc9w2xGNe9sKO8BC9nVMbGOF/DvpdS5
         MtNaHaAI94NnYhpDHav7lG0smQL1DM30O7qTCEZB9wAwGOBD2p1hYigm/dsh+6HlW8YX
         M4QGc0A2QXCYOZZlSrUQMNwABUDk690dL70YdUmpGeTt34l0udBrWR0kY/yqa8oYXRix
         e6JecemHVxqf0U3YVtlxx3Df6fGui9+rJTxykTygacrCaq2AjxyitG3tv7Ze/G6jiC23
         961w==
X-Forwarded-Encrypted: i=1; AL+hErEHVgUMgZnKY4IrFfr2JeVH1avdndrmEF0xTW+Wy0FGfWHfOt6lRKg3pJ+UAnZ+jT0FYwRGpbxyxdAOXVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWr25HjTKL6UOAdgy42CLQLcpvV/uIyr5EsETRhmTOeteRoyiP
	yXdZdn2HSSzEHZIbdTSxl54Ex/6KAI4y/dTbEEGln/dJslEs6wRU/zTv
X-Gm-Gg: AZFdTZdT/i5wDcic68X1ZVYcAsrYnIboXcl/jusjDTxxHh8iO3xqelLPZ5i0kkdqFy/
	oBI3zIJV0lCUCZrWt6luJtmVAl2HdRpBMapmOK1VGRhPS222fUeW2CO4fin1qUtG0vJmcEEgU6A
	vk2DGa+GktbT4EzbMkneSEkmCFoPuydsTU8YPkzWr1xNb0xi8dcUQ+GPtZ93VREiVE/yuWhoKNy
	X8uZOQKp3cfJbFFYwOrBWVbbcLtjBxtW65Cc0RGTrrlj3AIBVmEvvqnHl91qVZ08uRFyuy18dHt
	nkCnxsF0/wc9W77vKcJ8hvVhV0eW1bkx63VkEVNOwhCR47N48/AUzKE9tJF5GGiZgMK7L9dTsVb
	MufelqlRJq5ZY4/D5JMXfEBbDY6bwsdZC5yDbq1ZbsfiCNk2MuAO3VSZjMzMlxc2ClKZEFkRqSI
	9Mv7BsWfr6gSOmrdXoc0+KJCMt0y4bRWcJ8KHaP2XE2I8HCIMdhcyYCxeKn5CXK/04Qyfm4lL8i
	fxszSI+GB0NIKsRDlJYf9Eex6qhKs9FPEl3WHtcBW+qiO16SP78YZSLXG0bIwyGxtZtJVHr6LvK
	wMpKckTHcBjIdYW5g+Sjqz05NRqMyDhD5SqB1OtFyK+m2M7K/zWNMng1Q2k0IwkiSEXYu2ohFuO
	r8j4UBf2HiShMM6Ex+G+IKc3EZ2yiji8iyAbelraBhZkIAxxwPkrYN2kXDEVfXxlA
X-Received: by 2002:a5d:4147:0:b0:487:1ac0:32af with SMTP id ffacd0b85a97d-4e04a7350d1mr414957f8f.51.1796755481549;
        Tue, 08 Dec 2026 10:44:41 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1608sm735348f8f.40.2026.12.08.10.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:44:41 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH 0/2] drm/msm: YUV plane colour encoding and self refresh entry delay
Date: Tue,  8 Dec 2026 18:44:36 +0000
Message-ID: <20261208184438.3580083-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Two independent changes found while enabling video playback and
variable refresh on the eDP panel of a Surface Pro 11 (X1E80100).

Patch 1 adds the standard COLOR_ENCODING and COLOR_RANGE properties to
the DPU planes that support YUV formats. Compositors that check for them
before scanning out video now put BT.709 video directly on a plane with
the right matrix. The defaults keep the current BT.601 limited range
behaviour.

Patch 2 lengthens the self refresh entry delay on the PSR path from
about 90 ms to about half a second, so that a video player that misses a
frame no longer makes the panel bounce in and out of PSR.

Both were tested only on X1E80100 with an eDP panel and build without
warnings with W=1 on msm-next (arm64 cross build); they were not booted
on that tree, only on a 7.3.8 based kernel.

These patches were written with the help of an AI coding assistant
(Claude) working on the device; I reviewed the changes and the results.

Ramon Jesus Miranda (2):
  drm/msm/dpu: add COLOR_ENCODING and COLOR_RANGE plane properties
  drm/msm: keep the self refresh entry delay at around half a second

 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.c | 90 +++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.h |  6 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c   | 50 +++++++++---
 drivers/gpu/drm/msm/msm_atomic.c            | 40 +++++++++
 4 files changed, 177 insertions(+), 9 deletions(-)

-- 
2.43.0

