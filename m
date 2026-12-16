Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442443;
	b=dHijngL1vQaA5kf8JV7sawJricSV714BAf4OaGqKDVcjrtOtUP6Idl23sQUAm/iUR0kp
	 uobQCXPQfg+HiwnV52DFLTfuSOX3mRbYOkG338rvBkZGrrPp9P5guQTsO9sHegz7+S8nR
	 JVOxkxs3oPbvmNacu6pg7j7XXEl1xUcPcUyGcrn3tg6tr2EmzcK5WFYhsyRcTWY4MH8TV
	 UfTr60VOH29NV2UR1c/9N6WeH+H9KBn+r0gXl8uR0SRc4bIZRWqTmSKxzU4Nmwd8uqqN9
	 iYRQR/U5vVNTW528l+yhyT+CSfZJIiiaOZ5Kwk+aU+VRrYCRAlhvo6l48OuIunMHwkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=afMNvajUc/QkCH7B5d6FLRmeyIgLqdpLjj0Rld9UmBU=;
	b=0/LoZ465HPOiZUrWqF3MogmbPVKJooseItIy8BqXDb6/M6WOVjkJ9bcXQmoYE+2G/Src
	 hAxdta+3evwxOqNMc4wnV9Kt5tcpNeWMZ6uakdJ2MWtOITTyF49vNmZ1gZagISJToQdGy
	 YlO6lmhtUSTJqfbhFbNaAyUX7oZQGm3l6R6h/dvy03EttI2A2EEKtaKC1eOk5lud6lLWu
	 DIgt+d0JgYeFy5GKbq+TAipj+PkV8+cjBqL3Oe+xytBmwUDsQZPV2sBqW9gZytBKNa+g7
	 RH9UPPDZkAclRHRqn6yyFEfXIhRziiUF8mbw9mXgRpf8BIbzaCLCEG+RM2taQrqAt8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXKKVVMB;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F646606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F646606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXKKVVMB
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-560369dd52dso2157891cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442442; x=1798047242; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=afMNvajUc/QkCH7B5d6FLRmeyIgLqdpLjj0Rld9UmBU=;
        b=nXKKVVMBvMNScjI+QIEOhX7Uqvm9TX6sp5bdvp+LCeUqFaif1lGP3/D64LGbLiFnsi
         0jdR02pTZGzI7nzYtzxyFozpKwFufRw0jNcYbAgUiiJkcV4n3TYFgEX7RT6e8zSzVn7c
         RzEoqx3yZ/Etn0mETfWpn35HNMB+qAJb9idVWn/zxdanq1k/wYxqtbPCoeEaaDFtFYBA
         QVfIKp77KKyGx0DM9DHWHlwlTM+0imUPaa1zPhzEs93DuNHKU484VzlET4+LkIihn/IP
         QIgDwGKD1lCKWS/FH3EbINoGJ0A0JOc2oxGT2LcaeC1u8CBsi72C9IKhnBIMuHYJ6iA5
         0CHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442442; x=1798047242;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=afMNvajUc/QkCH7B5d6FLRmeyIgLqdpLjj0Rld9UmBU=;
        b=PGiwxsY2HhjkiIt6rvxWI73yzAPL1LKcHoDOqfYrM1bthP9o5J5sFbp3Eqe2tHtK1R
         HKyyL1sZ8WNQpA2pMb+WGxY5Rl7tzPPXoaYKUoWiKSEfUcVNI+Y+9F0pz7DavfWKiLIW
         ry044yMiLUtNJRKOpALRUDKSpunGkIKTXnl4pJ/WeiIFtmhDXLfpy47CkWPQsHQx4NEK
         TlNL4k+7kY4NO345WHcbDOL/12/upYELRqe4ffzbkM3UjtHxvwfKdPFkkr9qYRRNiCdt
         g/DLq7PlJRTsb/WLRrMgC9g3Ogcv1sU69oB0yZmvkaoyjq6mhk22N0xYxToaqbV7oTrZ
         G/SA==
X-Forwarded-Encrypted: i=1; AL+hErHrJb+guvPRfwPBCy1RsyYTr51kzNIFUPGXw6LiLE+goEo4PaRuFYQOmztsxoJoYDB6bLJbPJ9HUykPR9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvVvXwt/N0bfiisiipKno5JPdrIYWBev6ilLQagXqQsKjmUROr
	PbGJeClb4hsyk/+/2vFdeCPe9wpBQNT/8aeAfDJNmWNVpzbgH2mE7kli
X-Gm-Gg: AZFdTZcJSfhmApyxhUDavUEq2Bl5lKKY3zYcHG7zY2fPtd0zoxwPBmrAcipRy7hFWAm
	LTlTY1nDC2gHYoXyJOcsl/h3Em0EfMFapHtdcfGK1qj3230k29sJBd5NE2XnWDf+SKdPj2sFNh6
	sJR3+aH/MIndEi5Byoyeg6pauYPXTPRtx8gQJGoE+F0VBJsQP/sPZREdgJLXTZY+0tCBowwY3oa
	x5sEgRHqH+YOdhN3DGrFEBCwC2fhLMQ7ZZbe4l7jZeK4XpFyH3EhK7KsAaKNWCTykBUupNyXZQq
	/MOxRw6kidiiR+n1GThPzJ0gu1r3JEp65Hov1saLXTQzkLogaBLDayt/4M1WUOcFNROmDU+UJjV
	POV78/72c3eeiNrUru77sH1uYhzvWlbm5C81RFNUR/WsoPMhy5WKHxWjdKTQ6MFoMP7B79fEMZQ
	1yYCeKy3dkjGvW7rSArl4gPAe2Chiuzu6XN53k8ha31xdruqZoI/NlL+HnnHnpyMS4viFxBRcM+
	C1D4ZV9wUu1dqcJnXfLS4Y9Pp8bOUZArzlNzpP4iShhWt3t06dwOZDf1ZvuXb9fNXSVB9AmbXfk
	Sw42mmS1atboDYXgdh+oMiKvRYmZXrDXL/TGYDVvW0118qlpodMRvZ5Sz9bjSTrBDjsUpZLKcd8
	heiRahHSkbSw+lVjdkIk+OZ0g1bL48j6k
X-Received: by 2002:a05:6214:d87:b0:922:f0e7:5e5e with SMTP id 6a1803df08f44-924358100b4mr77908556d6.4.1797442442162;
        Wed, 16 Dec 2026 09:34:02 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d1b4bsm23142926d6.14.2026.12.16.09.34.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:34:01 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Subject: [PATCH 0/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2 to fix value
 returned to userspace
Date: Wed, 16 Dec 2026 12:32:50 -0500
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTuQibWiVxEXSfytI6RKpkqg9
 O5GXX6L9xYyFIXRsVuo4K2mj6lBNh2lW5hGsF6ayTs/iJeBY8/ZMo8ZmWMwcNjXyge3FRf7XRA
 kau2z4Kr19z2d/7ZXvCPN3xmt6wdWHh/OeQAAAA==
X-Change-ID: 20261216-b4-msm-gmem-base-a7xx-90310b45a1ec
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Connor Abbott <cwabbott0@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442441; l=2852;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=52pLggaDIvU6/+OY4NyqT9Udwnaa1+eoGk4/cVTbUDA=;
 b=Pr/kRlEy3z0h4Fih4MpEjnkRpxTFN5TfD1Jcgk5pUVoq76OB7Ysp4cL4cDGMoQH8YFy/kuYyW
 ybT5ZnNSL19DyeAq1ms9W7p80YuyGWrH0c10LTLxD7RBzIAiG+T2r9i
X-Developer-Key: i=cwabbott0@gmail.com; a=ed25519;
 pk=dkpOeRSXLzVgqhy0Idr3nsBr4ranyERLMnoAgR4cHmY=

All modern Adreno GPUs have a "GMEM aperture" in UCHE. This is a
programmable region in UCHE where accesses are redirected to GMEM. The
kernel programs a base address for the aperture (the "GMEM base") and
communicates this to userspace via MSM_PARAM_GMEM_BASE.

Currently, we only use the GMEM aperture to read the contents of
attachments in GMEM as a texture (i.e. framebuffer fetch in GL or input
attachments in Vulkan). This uses a special tiling in the texture
descriptor, and it turns out that all the way since A650, this tiling
makes the HW bypass the GMEM aperture, and the base address of the
texture is reinterpreted as an offset in GMEM. We assumed this was only
true on A8xx when bringing up A8xx, but actually this has been broken
all the way since A650. On A650 (A6xx "gen 3") through A730 (A7xx "gen
1"), this was hidden because the kernel also started programming the
GMEM base to 0, but this changed back, with an offset of 16MB on newer
A7xx. We would've noticed the breakage then, but we forgot to change the
value returned by MSM_PARAM_GMEM_BASE and the kernel kept returning 0
even when it wasn't. The two bugs cancelled out and it happened to work.

This all fell apart with mesh shading, which uses GMEM with "normal"
loads and stores and therefore still uses the GMEM aperture. There may
be other cases we want to actually use the GMEM aperture in the future
too.

We can't just fix the value returned by the kernel, because Mesa before
this MR still relies on the wrong value being returned. We also don't
want to fix the value forever in Mesa. So we have to add a new
MSM_PARAM_GMEM_BASE_V2 param. If the kernel doesn't support it, we fix
it up in Mesa, after the change which makes us correctly ignore it for
textures. This is kinda ugly, but is the price of backwards
compatibility. At some point, Mesa can rely on a newer kernel and drop
support for MSM_PARAM_GMEM_BASE and the kludges for it.

This is the kernel half of the fix. The Mesa half is at [1].

[1] https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47521

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
Connor Abbott (2):
      drm/msm: Split GMEM base determination from programming
      drm/msm: Add MSM_PARAM_GMEM_BASE_V2

 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   |  4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 16 ++++------------
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   |  7 ++-----
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 27 +++++++++++++++++++++++++--
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  2 ++
 include/uapi/drm/msm_drm.h              |  1 +
 6 files changed, 36 insertions(+), 21 deletions(-)
---
base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
change-id: 20261216-b4-msm-gmem-base-a7xx-90310b45a1ec

Best regards,
--  
Connor Abbott <cwabbott0@gmail.com>

