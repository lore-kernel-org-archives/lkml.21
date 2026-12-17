Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489049;
	b=f9qDebzITSc4tmoKhxLZk8CHDdW6sMxhcDCMmjiIWeeTjn0k4VcP5ErE3Jj5yvkG34Su
	 ROWRbZECd0Vqcz6dhXo7Cd3ZZNqBpD1PVE7b5r0wXtdZ8sOw+g/Hrge+fqHo2pgxhEWBM
	 LFi/r8kQ6ExMA2OS13vlQB86JGnfcRXaCzMhUa48YVwofymN04KHCXqwvLrWq35dvPN40
	 xQ0lpkOeSS3/C8vzmYvvkNuY0cYY1EHZvRg9hwJUxncfFvnhq9C3y/aCVxmVpCErIWvCV
	 933PoPjJU9R0Hmr9keN+fpKdUPfhKwDoHuWdax5dnkrx/jzTwNx6Fg5Xid/Qr8yzPhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QlCUoKvai7ghuk03OOzSowvqbFQNTjgB93dIxz3uYtc=;
	b=H6RpyLnotpeZxqdGgPu3P+UlaxiATAs/f/loFKR6bkbyw/cbrUx+Ovi6NIpj0SZrS65D
	 aKw68xR1i5UXJNjXIOJoFqyd+sgaXW0cyY6xdMTRoBfiaIQrGx0p+Y/Qy5aTjyrnmnWnW
	 xmthk4sp6Scdbo/g7Ybsxqz6cOscctyDrGohDikQTwfmo0CJ2D3Jl5Jg/ssItj9MM1w1G
	 2pSRH+5pPJ0bxjOk9wnT9fKWfnjvggO8EPF5E/RgmNwTA8qx8LWuKj7kWZY/swxUzY1X4
	 p40GmRxrqRv7iHhGQVqBINyMHGnzIt/p9VihS3ddHK2UIPC28S+tn2XnoUHQdhRbm1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDX4KJMO;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425B9606A322
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 425B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDX4KJMO
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e62bd929acso257258b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489048; x=1798093848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QlCUoKvai7ghuk03OOzSowvqbFQNTjgB93dIxz3uYtc=;
        b=wDX4KJMO9BfvfhpIUc6fPVQBFPiC3EniWfMy5pKnmhHGj609OYZuuJxIJEeGYi7+zk
         Z8y+A+LyTfKH6fHLzDf8ZoIg9ytvF5gMOdN6XbdFmgfstZTpCA9usMHwkY+QWkzt7yMk
         QNbm63L1UINXtvIEZa+SNC/HccVf/f3XLL5WZ34BDVgTi5sgQVPXtbnDrHpu/M8JPpxS
         GIfdrkfBBaY6c7gprNFZTTwVGEpSLU/4gOnJEMX3HnDE4aNcXr2lpTlK/xSygfDRnhXz
         JEPRltagyR6skXiMOSdcnqyGWwqb5nSn+SvZU5FhCHvgXA2SQhXwL65xam2UON7/zPJS
         zC3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489048; x=1798093848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QlCUoKvai7ghuk03OOzSowvqbFQNTjgB93dIxz3uYtc=;
        b=2LieKWKZXXyQpYH5qcjzWplUYz1pbj+D/x4x6tgzD0CAU43DuKS2KOzPJbvT1Exv1k
         vbZ+kpzWc+EOTdZ/0SYZsL5njSid4MYI23AwTuVjo6tO5AFSpVG74HjpmVDTlfehu3re
         OnA6k2rfm20/7uFgD541TOGH88DeMTU9tvlOKRgAubaA1C7TKnte4bKPi89C1e047SzO
         C1vDTfNNydb8rkGG/bIMqHrmWMjRY63wT8mWMKB54AYHyMvKL3NP/fdMRB16PMDOxCmq
         7aioPakLAjUpkrwncFFyf/VceXpMIUQ8dBiKLeT/FZmy8z0DU+ZAB+GwmpoA0D1oR/Xx
         2eUQ==
X-Forwarded-Encrypted: i=1; AL+hErHiMjst/0+Bt3xKLFaFOoWeRdWjAyQZa1iZSWiq1h9kovid0ViFUo7NB49AiYOwmUpwGOmQdK1bgejJJWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZqYPQInOxG3KhI4R7gWI7mYyhljXnnL2/6EzKw/4opN9zxp67
	l2QMI2Vr3Jl2pNxHqF9Q7DFO/0FXTe+u24/Aig4sVHr7yTLni9m3E8LipkRvakw=
X-Gm-Gg: AZFdTZfvO5PQLpSFcwnQ0EvyJ9G8EFqLFH+K2YkjJreMf9CL3HqA6xvPORasrWW+msW
	AareY198KZneW7PLRbRMsfTDsjH6r7FvUSvbxd7hSUv6SMJJl8sByDj5iqsldbdU7suG6nT3Bx0
	5OdeGP1bqgZjHHGMYrUMYbofh9dJt6IBej4KGklF0rLMU5JP5uBu/nhsiL1v+hWKAiqRSojbCsW
	676PWUVKUOen7QxA9+uC8ms5rTZJIX2c9zzcBryFoj1iiun54k+rABnSY0VzRep1OuiQRujJsoP
	bxjv2F7LkSZTzYO5VFu6ZTynjdRmGs7thLOiG+JGTToc+0sKAV0v/flZLSCXjTW8rz4iOAeHAOj
	9ysEznQ+YP0I0N7jfMnKmQVsUfXIQiRP8sfOqoOVsfmk8niezC9MHJLxWeispqiAV9gFaotSGGc
	sv0R6kb5tXlIDzCk3oHRrLS04m+DWRUDVTpyUWzbxFMAmJyCm/q7ijZIapgqwagBFxw8i1yFBUj
	QX1UEOR3nz+bcs04WoY5oB68MLLI4pf0hVGI4+qxNXODpRHhXHPuCaG1n1G7yU/RVzkY03G9meu
	6IFHAhQUUM2g2IO2aZtkXHnF7fXxuhEwnJAaUz8SqwXZHjfoConlKITEj0wW77QADLX3ihEfA2y
	VJs8yLTcAZ8Bt+Q==
X-Received: by 2002:a17:90a:6c90:b0:3b3:b61f:52a0 with SMTP id 98e67ed59e1d1-3b97013dd66mr460477a91.22.1797489048261;
        Wed, 16 Dec 2026 22:30:48 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm14477695a91.15.2026.12.16.22.30.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:30:47 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: robin.clark@oss.qualcomm.com,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Nabige Aala <nabige.aala@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] drm/msm/dpu: don't reuse an SSPP that another CRTC still scans out
Date: Wed, 16 Dec 2026 22:30:38 -0800
Message-ID: <20261217063038.2052621-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213214033.1491655-1-burke.cates@gmail.com>
References: <20261213214033.1491655-1-burke.cates@gmail.com>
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

Saw Sashiko's reviews of both patches and all of the feedback makes
sense, save for the one question. I will send a v2 in a week or two.

Links:
https://sashiko.dev/#/patchset/20261213214033.1491655-1-burke.cates@gmail.com?part=1
https://sashiko.dev/#/patchset/20261213214033.1491655-1-burke.cates@gmail.com?part=2

I plan on addressing the following in v2:
- patch 1: NULL dereference in dpu_kms_global_destroy_state() on the
  probe error path
- patches 1 and 2: dpu_rm_try_sspp() picks a free SSPP whose release
  commit is still in flight, so a faster CRTC waits on a slower one's
  vblank
- patch 2: the async (cursor) flush can read sspp_donor_mask from a
  newer swapped state and wait on a CRTC outside its crtc_mask
- patch 2: the inline donor wait in dpu_kms_flush_commit() holds back
  unrelated CRTCs in the same commit
- patch 1 (Low): dpu_kms_prepare_commit() waits while holding
  commit_lock

The one I could use some direction on is the legacy cursor point:
- Without the series: a legacy cursor update that moves an SSPP to
  another CRTC is async and returns at once, but the other CRTC can
  still be scanning that SSPP out: underrun.
- With patch 1: that cursor update runs synchronously instead, and can
  wait up to a vblank while holding the modeset locks, which holds up
  commits on the other CRTCs. Only when the cursor update moves an SSPP.
- Question: is that stall acceptable, or should v2 keep the cursor
  path async (e.g. never give the cursor an SSPP with a pending
  release)?

Since v2 is coming, feel free to hold off on reviewing v1.

AI coding assistants helped me review Sashiko's findings and draft this
reply.

Warmest regards,
Burke
