Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393129;
	b=TBN+unI1moHW7wC3rq0BsZWpMjTl2CBL+aTjDfaKScLgcVoT6H94EC1UzgMP3dmXiHtS
	 v+GWOgcp+89dpSN98DjDztpK7WxKKKuLfmoruEihtEvNz85uUe379WucJ99XaIDMiVEL6
	 shZQBxJ/1AI0mqQZfAKzWFoHgGt7jvNCogyN0h2joC0u0vQ1UnsCUV98M0kGIkjoYw7Vg
	 WIwMXhqYndVRESSM9kHPizJQzBdRSF4C6lpRrzP8Y5b/jkAEEprpJKOP43LZF4HR7RAGj
	 jWHcHk6OfbnNzRQUa0GcW0rIpRBoOlozPAvNAQJU8hOtnca3vUe9N8YgBkLYA3xg8WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2N/D8TH1z72rnKdssmCt9ZZGPpulha8BHUdN+OYTkXo=;
	b=1ng9secfS+NqV6nr9RRlXK3/UoC7kgXi4zK2Vji25CdVcWVQr/hXrC/C8HPWlkwWOaPR
	 tff8bAfG4jiN5TIlo30ZE0s584pP7rVnsGVmJpS8C/LPg61xrO7oH3ZqMfL6prWuquPcY
	 MUNFTxM9pIvS2wZ0nBei2ylRYPTdKA9MEWeqc0L3HaWl3iiZzQthdEBU6CTo3Lqp7+zpT
	 pijPaJGddmoGP1A9K9sO75No93z4tYrvL1bcLM5hV5aBA8k5XfwLY8K0Tic0ujnd2/TuL
	 OBmNtJVIedADjvMikZdCYx7EffeSoxzzcKR94bvGG1llw1j90NMW2sekriVLltCJALA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tVB7ldt4;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0DE606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tVB7ldt4
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so723493a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393128; x=1797997928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2N/D8TH1z72rnKdssmCt9ZZGPpulha8BHUdN+OYTkXo=;
        b=tVB7ldt4YRDsoHJbmG7/9DYdJ28snUlNGbfPJ4lWAi3dwmhTKSmZMYVM95iSZwP/sg
         L0nJEM3vxhkkgYlU1jAcwm/dOcCY+ncMEnSJHUWm7rOW1CCoV+6SOtQ6JD26l2gR00hS
         rv5zLv5ZKUvaHJIr8fbLc2MZdTVX//jIrFQBloJ+U57A+8ol87l5dcXWvZc5FrsOGss2
         /Bvbz2ZacHYLGK6d2nwu50zteeEgkhCsg7fS8N4HcN9dQ+ZnJarW1uGL8R3o2rluZAXf
         6i0ElK7fTNS5uAPIhdVBEDJ1u4dsC6lBgMrGJ2/htpHQDqG9010xgXxDwL4v6v+l5bT4
         uZhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393128; x=1797997928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2N/D8TH1z72rnKdssmCt9ZZGPpulha8BHUdN+OYTkXo=;
        b=ODCLx06VPXQILr+l0YMnCFLHBM3GhQC1c69QKq5XGysuXFSmOjgNrH1uwHoV5vqiW+
         Sc44OiEVnO9ZLa9Gs/YAXSOUnK2JFqx0NmBADeZ1kNjtqEOsAoNtR4KA9qVOy+chAP32
         iFNNI8klU6nDuk2+GFrDl1Y9t7V/3EXNceKQen8IZGqU1HbXwawYdHKIVYWEZyTRN3Yf
         kyLf6B9KnC3dUnNe50L4XZU/IxT7P/Cw5ahAH/0q2vQA2RCsROvjFcjE42eEvDl9P7gH
         Ln4fOk4NjOl/Swx3igPft4IiB0VEz5gvmVxVql1ENOiYUWzEWuXXu0/YgUpI1To1QOlB
         XESw==
X-Forwarded-Encrypted: i=1; AL+hErHEy2oYmx75WQZ4hj5j0HykLufEjEw7H5morQmR+scLlxrBm6GaK+B/1s+okSzKb3EyJBJ3K40DmI56rAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3tmTQp8riT+dQ4II0WsLbMCw+svV9OK1piyWnEaxfTJhYiXTv
	ihnUTlEUFi0p3yP4GgKf2ABTz7kBIPy9RhZf/ZkgXH64J8aESI3Kqksc
X-Gm-Gg: AZFdTZdmlJ/tY6IoUszx7yPEibBYlJm8kXprYiL8VysepWgQEExfck11BSoubWDH1ye
	+ptkW30F+L2nSFXqOTpJCqtbYt5oJs6qvtevc7RgnzupiLJmULKd9fMkeheAQpxdfTd2SsksVBX
	r+c+l+OdRIyYsJhlUWBTmqLWo1dP4/zY6+rvb0VcjHzHPcvNhjngmKgwOpI7hxyIy6nBhtHs5GG
	Rc4YK0oQPWNM/6eyqzVLg2oq8E2TeKd39csxJDfTmiu7LiCxW0IVHgRw/Q5H8zTNT8l4Tl/OpkN
	YF1LRPC7ZGi/eUhkWAxwIwJYUc6IgqY6mgzo4SpjI7vIMaZeyUgc7rz9bTpC/oWDs27XQ0VG/aG
	zgCqdf34Jhpda3a+ncSAnz25wvZH2yV4jfAlSOQXrb18LzWlMl32fciyfhoGDKg11F1V+/9dhUL
	wE+dPizugBKqbawT5WtbqSEi6hQvC+M017tujeNH7sEfihgctab2ixMhWW6KkxRv43YYJiwgseE
	XMeazaOyFqgT2nj6ButuRLOk5jJT8DgIWn3JzgQypVho9uKVmfpf03PnKhifvG8UgE2Xfisi1Gq
	rgJFPnlk8eekio5cLr1Kk3P7YYlOvC7ka0NggnqH7UL65UZ5VlaNIxU=
X-Received: by 2002:a17:90b:4cca:b0:3b8:b7ac:c945 with SMTP id 98e67ed59e1d1-3b9460779bcmr1184074a91.62.1797393127697;
        Tue, 15 Dec 2026 19:52:07 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94add6d0asm842352a91.2.2026.12.15.19.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:52:07 -0800 (PST)
From: "ping.li" <leeonion.muyu@gmail.com>
To: james.morse@arm.com,
	ben.horgan@arm.com
Cc: reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH 0/2] arm_mpam: support native control mode for the MB resource
Date: Wed, 16 Dec 2026 11:51:59 +0800
Message-Id: <20261216035201.2924164-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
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

From: Ping Li <leeonion.muyu@gmail.com>

Hi Reinette,

We have been running the RFC v3 framework on real MPAM hardware: our
SoC's memory-controller-class MSC, a platform bandwidth QoS block
that implements MBW_MAX with a hard limit and is described via device
tree. The framework machinery works as designed, but with the PoC as
it is the native mode is never reachable on MPAM: the driver registers
only the default percent control, so nothing ever populates the
emulated_by list and control_mode only offers [legacy].

These two patches add the missing MPAM side. They apply on top of the
resctrl/controls_rfc_v3 branch.

Board log with both patches applied (single memory-controller domain):

  # cat /sys/fs/resctrl/info/MB/control_mode
  [legacy] native
  # echo native > /sys/fs/resctrl/info/MB/control_mode
  # cat /sys/fs/resctrl/info/MB/schemata/MB/MB_L3_MAX/unit
  all
  # cat /sys/fs/resctrl/info/MB/schemata/MB/MB_L3_MAX/resolution
  65536
  # cat /sys/fs/resctrl/info/MB/schemata/MB/MB_L3_MAX/max
  0=65535

  # echo "MB_L3_MAX:0=64" > /sys/fs/resctrl/test/schemata
  # cat /sys/fs/resctrl/test/schemata
  MB_L3_MAX:0=64
         L3:0=ff

Two observations from playing with this:

- A proportional (UNIT_ALL) bandwidth control cannot communicate its
  absolute scale to user space: one step is peak/65536, but MPAM has
  no architected way to discover the theoretical peak. On our
  platform the peak rate will come from a device tree property once
  calibrated, so a platform channel feeding the scale of a GBps
  control seems needed for the absolute form.

- The legacy and native controls of one resource share a single
  hardware register per closid: after writing MB:0=50 in legacy mode,
  the native view reads MB_L3_MAX:0=32767. Expected fract16, but
  perhaps worth documenting alongside the mode-switch reset
  behaviour.

Both patches are PoC-quality, lightly tested. Once your series makes
it to mainline we would be happy to rework the patches below
accordingly.

Ping Li (2):
  arm_mpam: register native MB_L3_MAX control for the MB resource
  arm_mpam: apply staged configs of backing controls too

 drivers/resctrl/mpam_resctrl.c | 80 +++++++++++++++++++++++++++++++++-
 1 file changed, 78 insertions(+), 2 deletions(-)

--
2.34.1
