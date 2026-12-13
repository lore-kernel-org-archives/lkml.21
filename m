Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128126;
	b=4BDLCDROYPNfvt+G1t7FRSGtE2FmH+mAn/41BncT0N9ER5/HvdglyHL7nl/MZVFH6TcE
	 9n+eRzIcpnMm/VRA5C4jtpjuG29U1SSOSxUBSOhPTKUHERiqDG/esmgE5D/xs3GmFjdlp
	 iYVZp/LUwBSrnapDbVy7NUBn0zbs23AqeGgfdvdHLGzta/9/nOucYQ4MMM9oMqUQXaW6h
	 eyVpUPjWMdbzbvedftnzGWsS5wp3Pw7v6iLHLETT3xO8BMmlmhQod3hb4tC9sXgqPtb8S
	 CoxmS78yE22wKatgymKdenFKdSj1kp2BdjRDoln9yCgQhmam5KXmI989D1TlTbrO/YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KhuHuSD9Txn7esV1YCdHUZUb5SfbBiAX06ctA/Rjoqc=;
	b=g7Q7PjijOVAts4W5XoEWQcg9x96ajOY7/OlnzYMyuyOTBBlbjc74IzQFl0etH4pfgtDZ
	 sL0EoFYxLbiT0KMYLWHtWHmnndsnQ5GjQGsS45+YluUROwWlsQ3A7d2zW4Gx7Do0jgrj7
	 CU0vRjNskapk4YmDf7MdIYV02OLwPC50PlEojl/gvTiUazK/q4hx5MRBIkaq5AzNkTzNM
	 T+isnrBiT85UjXlVA/0iXGtF0kiWT3111BkMGCJHxI36QY3yXikkHWrmCtcfWtqdglzsG
	 DOWPIsSjX8t+bl9ffq5FSLsra8ehaJqaNv8HUoaV3nWgQf8sKjpvqPUdYdeFWaOhhvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwK17j7I;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64CD606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C64CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwK17j7I
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so1151599b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128125; x=1797732925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KhuHuSD9Txn7esV1YCdHUZUb5SfbBiAX06ctA/Rjoqc=;
        b=UwK17j7IobjQcllrMhW55FwGM1W59/mdX3a0k+FitJ0uI+NKBIi92rDxhqFC2L7uq6
         2UEGdFU89SNcw4lyFm+jFZF2UieiFaWsfnmC6Sw88d7brIa5slG7u0N0wA8PNsm4kuQ+
         QMEBCxOILydScWpQT+z/Cl2jfaWfDezYA6g2JvvDm5PbYr1DNQK9ZEaj+efrHIUVTUAx
         irP3aVAb0Gbfs1tQfKmo7/Qe2fuFQzXNXcr99K/xQ7aDRKEQI3di6Men8ZClsZimPH16
         1mLsoe5f+ElUEISlHTAE96L/P/WbivUNOppEnNONHjsUgc9gTkwwVYB7KEpb53ScuAhd
         WHcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128125; x=1797732925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KhuHuSD9Txn7esV1YCdHUZUb5SfbBiAX06ctA/Rjoqc=;
        b=lEsb4MyPJ1+k2CcayjohGSbcXLtISZBWUBtUIvW351nCzg377gQA7Ft+oz8zOjUNRZ
         JsO9zHpIt9U9lhnkiAXxeBg09S6JSpbmxu+k/D3MnuYiXl95tBNo45dLTtH1KqZBLgUH
         9OMPJsEO82XtvDHL6pKC8Z7kJaupdqBNJ0A2f5Yj/dH19fshxZyNmHcqLTPGJHLho1Uz
         qv/QO8KLG8NqWNIM/x/uv2OMPfYiyh22emZ+YAsqECDHcQXYksALwIw0vVc10LfNdn11
         l+Yavpr1sh8q5Jpe7TvFR/Pg2WM3ppae1Quf4bgpsKbPB6cJGaz9N5YZg87+gwZgQA6D
         /Rfw==
X-Forwarded-Encrypted: i=1; AL+hErHx8rXISPzsd+l25CXlNkE20PF9c3LczRZpIbmaWGrxVe0zWfK3AZ+zq7GhaApoiFLSmXeCvCoWLehYWNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjIsUYlvZhP8Ty2b2uBCcHOP3f7V0zWoysssUFASVeHd67IVEN
	Q8HneWzvqTcw3wAjABJjfr20QSn1KnJP4AzNI3uFjSDxiF+EYAUICEQ=
X-Gm-Gg: AZFdTZc3oFda+LtTwKcva0NhKDrg4Om3KcTwZjAo9PUAiOkO1S229NXwVgRFU0/faEm
	6UAlONM1jGDqzNL2RtoZNaxz1HJ89PbScfdOrT4eAR32JFkMrkVjoRRqaVTpEJhP7n84TzvygKt
	bQicnoe668+nQf0khPDAY6eCu3l/O0VPrRk14Ey1R+vhxVK2b6GxqfYrxIICoUUXsOdeEOKGRrC
	Hel/xD4jiUrgBlyHvnry2pPwTfgUzuNg2PcTt7d+6+ELhEOBYojkoMplKcP+NA55/9GA6GuD1IB
	2VanFXnSXaSDshfKImeV9Im+QywAn7I7nS6ynIVW8QKeXOHBQChqTWWTuRValane2E+YVGdqQpM
	NHac9vU+F9Lsg7+bzqQi0x+Aiv1h2HSOwCAD9GsofJdE8vcqxCskapCWYx67ZCGVOEmE7foWchc
	aCjH+c/2m54sJe6pRejST2/JlDWLF2TO4wimaRLY5u0fZFOJpE4ESyJBw4Q1UJsJUIGPVJAh+8z
	YtFa7Nm19bKwa53QSYLClag3BFDhQYf2IiwYB8ZnLpYp/WdWlpqiiDTMd47U3HQHeQhVH7CrWU1
	dm4c92hif02N+yVW36fkXo82s/BMRi2qji2JqOiKlpPBf0r2qkHQjpjR4VjoRhrVZoqp
X-Received: by 2002:a17:90b:4acd:b0:3ac:7842:bd50 with SMTP id 98e67ed59e1d1-3b8e0624563mr2597260a91.15.1797128124967;
        Sat, 12 Dec 2026 18:15:24 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3078d56sm10822585ad.13.2026.12.12.18.15.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:15:23 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Antonino Maniscalco <antomani103@gmail.com>,
	Kalyan Thota <quic_kalyant@quicinc.com>,
	Federico Amedeo Izzo <federico@izzo.pro>,
	Helen Koike <helen.fornazier@gmail.com>,
	Vignesh Raman <vignesh.raman@collabora.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 03/10] drm/msm: release scanout framebuffers only after a vblank
Date: Sat, 12 Dec 2026 18:15:17 -0800
Message-ID: <20261213021517.1295531-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261024-fd-kms-fix-smmu-v5-3-a5b0b284aead@oss.qualcomm.com>
References: <20261024-fd-kms-fix-smmu-v5-0-a5b0b284aead@oss.qualcomm.com> <20261024-fd-kms-fix-smmu-v5-3-a5b0b284aead@oss.qualcomm.com>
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

On Sat, Oct 24, 2026 at 02:25:24AM +0300, Dmitry Baryshkov wrote:
> +	if (drm_vblank_work_schedule(&unpin->base,
> +				     drm_crtc_vblank_count(crtc) + 1, true) == 1)
> +		return true;

With patches 1-3 applied I still get SMMU read faults and visible
corruption when the compositor uses the legacy cursor ioctls. To
reproduce, with a single display:

  - from a text console, start Hyprland 0.57.2 with AQ_NO_ATOMIC=1 in
    the environment, so that it uses the legacy DRM interface
  - move the mouse around; I moved it over things that change the
    cursor shape, but plain moves should do

  arm-smmu 15000000.iommu: Unhandled context fault: fsr=0x402,
      iova=0x00019f00, fsynr=0x3d0023, cbfrsynra=0x1de0, cb=35

On an ASUS Zenbook A16 (UX3607OA, Glymur), with only the eDP panel
(2880x1800@120), about two minutes of this gave 728 faults in 22 frames.
A normal atomic session on the same boot, with the same mouse movement
for about as long, gave none.

This is Sashiko's second point on this patch: the async path in
msm_atomic_commit_tail() queues the unpin before the CTL flush. If a
vblank comes in between, the old cursor buffer is unmapped while the
display still reads it. One case from a trace, in ms relative to the
first fault:

  -4.01  msm_atomic_commit_tail_start, async=1
  -3.71  msm_crtc_queue_fb_unpin
  -3.59  vblank interrupt
  -3.20  msm_atomic_flush_commit
  -2.81  msm_gem_vma_unmap
   0.00  first of 128 faults, over 1.9 ms
   4.76  next vsync, where the new cursor takes effect

The trace covers 20 of the 22 frames, and all 20 had their buffer
unmapped before the vsync that latched the cursor update:

  - In 13, the flush came after the vblank interrupt, as above.
  - In 7, the flush came before the interrupt, but already after the
    vsync itself. The interrupt was handled 0.9-2.0 ms late, so the
    vblank count was still the old one when the unpin was queued.

In all, 21 of the 4747 unmaps from async commits were too early, and all
but one of them faulted. None of the 4005 from normal commits were. The
async number is that high because this compositor imports the cursor
buffer again for every update, so even a move retires the old one.

I also saw this with a USB-C monitor connected, on both displays.

This is v7.4-rc5 with out-of-tree Glymur patches. I don't have patches
4-10 or the KMS init series. From reading them, 4-10 don't change this
path, but I haven't tested that. I'm happy to test a v6.

AI coding assistants helped run these tests, analyse the trace and draft
this reply; the results are from the hardware runs.

Thanks,
Burke
