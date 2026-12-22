Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970000;
	b=Zcu3ktE1ank8Ye1ShUBQwzr0U3Z9YrrZ7vIbPIJaHjniAeOiNguCYHvXaIPGFZRTGgle
	 692G4HbTrFdJdmUfUgSQ4+m8X4fVdmqJppoBxIbQJNx28pBYSwcYbAOsUmn/CTDIEKhxA
	 cy1e1hkOw1wEHeba2ZNB2i/Oh/TR14ub4PXahjjfnsvbjJPFHJxB/+GUhwS8wH/HIhV0O
	 JIudgcx8VY/PiGXXzgnGn6DlSJ1aPqPKxqCq/H1k2fFK1cvdgkY2rE8xgMC9emDOgN6Nv
	 FukuAxzHWBSffWcG9YxtCHk55WwtftA1Fjp5mANjEBJHcaHrXB2n3JQvQHPksV8E9uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=n6JeLUfefnPjKgNmRNyFfxYMeme5fAsE3le6umZFyGE=;
	b=YQqyAsHLMP62WYW6xlaMj77v3gIfao/4yHD+I3NOHwJ+2Ao/PjYA3ZEVJdhPjSCrAiSv
	 svKBCuCOJrgtB0pyhP1BYt6Z0y+SNComkrXXX5b+N+A3dPlPq7gl4TO/yXnpnTB2FYwm9
	 tGpCSXpYLmRvQosU56BLQ1M1TDfG2Hl9zRICC4zMnW2PsxHTG0eCfezvbF2CUBYTLlrfQ
	 Pf5fycDSRQfyN3qvkqg0aXC9AcAJ/mvQ6kCbdvGvrobY0ZRFXbjUAaDuuo/2sDggDtth6
	 WEjVEdNr06IoDoNWQovvHiIaYSywYvbnBTGjJ6bFH9lL7aNCq0cFSgLjQfRXEIIz5eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ADYL+JRH;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0FC2606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0FC2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ADYL+JRH
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso1067001f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797969998; x=1798574798; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n6JeLUfefnPjKgNmRNyFfxYMeme5fAsE3le6umZFyGE=;
        b=ADYL+JRHf780+lewqgAhbxvEM4508U08JxPXohOgNVdMcpWv+1OK85QKEXLCSGEett
         5s/QQzxabavLLUPVHeGt9UPV7yF1v1Z5CQn8vz9knL1Ok8FYzHg6OlruQIr2lT+pIEtg
         Ba9xtlcBtCg2f2JdH5Nt3UuZmpk7g0VUZM0yYLPJ3KygaMpX8YVWf+ZR2WUZh4+zlAM4
         Q6r28sq2TVrI8ogiBHWhEmGC/tBccn7/GmTJ0ONQVDn6SSUwh6RMjU6GeBzGA1juA1Ci
         qnI/vDJ6OHhNJQrkPnDvhImJ+uX5/OiCQZLXMLJz8mzGVn8/JJCU03Ea5eev86E73f7N
         MZug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969998; x=1798574798;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n6JeLUfefnPjKgNmRNyFfxYMeme5fAsE3le6umZFyGE=;
        b=t51+/iQfpMOaVj8vt2PElv3e4X53p0LtjK8Lo4sgBoATl2n2f0oedB45fhafvkFEhc
         hKh/LnRfvM71zQGEZ5Zpc6VbsEKHmmP2uW2h76NQusVTKYmfI8B0+WH36TqAKlGAEfzy
         eyVPFcLR6aUUEAwQqBEIVnjmJ2gIAQY6NSaBvJyKi/47N3ekK9bQbKDwjDIo2zo9bmoJ
         IzsP59QLG0jFfbIYMW/14bFnsrckH1fiJHnSyme3usP56ScnMyvJq5EZj15bhxUacVz3
         MxYYdcBlG3CPvjy3W5rZ1qDrDk1L+DLsFAGQNT/ltXOBa/fin//cSWtq6nQmR2UwEb5V
         kFWg==
X-Forwarded-Encrypted: i=1; AL+hErGzGUutJUknKun/XtijmXeEzjyjJAwWHHFmgpd9hA2so8xtjSMo8kOFktX/2BKosyUoUucuGuJsZItj+Os=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8ZSVkFEdpJqOJAs+x8XD0lgr7Bt7YeeL9RavxznYqQMtkxE7x
	2+AY/NTZnqkz975+R0iMl1mcC7fIduv6jM61ymo0HWiay9SQrVby/Er5d73KPJm3SPk=
X-Gm-Gg: AZFdTZffr5l914EjLBDYiBUG552c6XRVi57h7wlrF8YLJitEENM2gdl6BexrJMluGSU
	w30LLGZXiKhRREekB818o8KRO5C3y1/Z7HIr6v2g4kzyjYCzvLxjd3R1+2RwRbfe6oKi/PqWFld
	WBzKvC1cOzJ++hYiQqK5KM30kqA4PznU9ef2UZ+jPT8mszeLiN1s87vvve8wlhVTlrB4Qoxpatk
	0V8zi1hCtJkkqFwWRiY+ELEGP/YNspKVEymyLI5S9hoTbzyAp3KeraemArHZJnT0o9GLVnEp2Ob
	N38bbBxTXu+X9LCAMz0HW3/aYNDR6kpCgc7i1NWDEEaxCPTZeQ3iwHds5oUlU2S5J4a7fuQjzow
	LlzI5UAsk1mU7/TSO5W554VTvJMuotkAhPKDhAsK9LB0UTqyIBRuko74iRecqA4dHDZXQ1nrkmC
	5MuCXpjy9owoFHxAodHeHGWXNwXHVjddzxgqe/GA0Vrn18jJpMTsko8+v1FmoGuWp2LyZ8B02NC
	GpCcaaXYqfkKGhtkXkfHDx7BcfMUPElUhf0zZYqXi+73o1+VcWx8p+tXwMx/8+Phes0qm7jVmaS
	zrEGQ71DL4YzGs2NoaXO7n/Jrsf5YzuJ79Ntf8gm2Dmd5ONhyQC8zFhwPt4tXzfJDIpAaDfD
X-Received: by 2002:a05:6000:290a:b0:4e4:7bb0:8ffe with SMTP id ffacd0b85a97d-4effee7c909mr6451177f8f.12.1797969997987;
        Tue, 22 Dec 2026 12:06:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:37 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH 0/8] drm/meson: fix page flips after a vsync timeout
Date: Tue, 22 Dec 2026 21:04:44 +0100
Message-Id: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAOXXKmsC/zWMywrCMBBFf6XM2sEktUX8FXGRx9SOmLRkqhRK/
 91EcXfPfW0glJkELs0Gmd4sPKUC+tCAH226E3IoDEaZXht9wkgyJRyePOPAKwmeA6m27axSfQd
 lNmf6BmV1vf1YXu5Bfqk/teGsELpskx+rFXLEyOKPf4GJ1gX2/QM3F8iNnQAAAA==
X-Change-ID: 20261214-meson-flip-fixes-8de0335a0065
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=2637;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=QUhgOjO8qswkyL7f2amnc3j2zleG166jVbHOgFOn2vU=;
 b=Y82LncYgRudpxHaE1aUMQ8TH5PicOTfNxRj+OngsFa5BRMCAdcz9P/AN/3L0ioKCIg6fpL9TE
 Y8Ft8//N0LwCBtaaWyCRKdL+WZvDiG+wbddpybIAdnhGnFVNDu4WETm
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

This series follows up on two issues reported during review of the
OSD2 series [1]. A late vsync can deliver a flip event after the CRTC
disable event. A lost vsync can leave subsequent nonblocking flips
returning -EBUSY.

To preserve event ordering, drain the vsync IRQ and stop the planes
before completing a pending flip. On G12A, RDMA can replay the AFBC
registers even after the IRQ handler has returned, so stop and reset
RDMA before reusing the table.

On VIM3, reprogramming the VENC interrupt after a timeout gets
flips working again. If the encoder has stopped, we still need to
keep the old buffers until the flip completes or scanout stops.

A flip can still be pending at unbind. The series keeps the CRTC
and planes alive, serializes unbind with shutdown and prevents
delayed commits from programming the VPU after IRQ removal.

Checking the teardown paths also uncovered a bug in the bind error
path. If the CVBS encoder probe fails, the driver tries to unbind
components it has yet to bind. The first patch fixes this.

Testing on VIM3 also showed that changing HDR_OUTPUT_METADATA alone
turned off OSD2. The HDMI bridge requests a modeset after the helpers
have collected the planes. Restore unchanged planes on the next vsync
as they won't get an atomic_update().

[1] https://lore.kernel.org/r/sashiko-outbox-254912@kernel.org

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
Guillaume La Roque (8):
      drm/meson: only unbind components after a successful bind
      drm/meson: restore planes after an HDMI HDR metadata change
      drm/meson: move the G12A RDMA reset to meson_rdma_setup()
      drm/meson: stop vsync and planes before completing a pending flip
      drm/meson: keep the CRTC and planes alive until DRM device release
      drm/meson: serialize component unbind with shutdown
      drm/meson: serialize commit programming with IRQ removal
      drm/meson: keep the old buffers on a flip timeout

 drivers/gpu/drm/meson/meson_crtc.c    | 332 +++++++++++++++++++++++++++-------
 drivers/gpu/drm/meson/meson_crtc.h    |   6 +
 drivers/gpu/drm/meson/meson_drv.c     |  74 ++++----
 drivers/gpu/drm/meson/meson_overlay.c |  20 +-
 drivers/gpu/drm/meson/meson_plane.c   |  63 +++----
 drivers/gpu/drm/meson/meson_rdma.c    |  14 +-
 6 files changed, 347 insertions(+), 162 deletions(-)
---
base-commit: c4b75eeff93cf05527ce68286612324f7ba2e084
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261214-meson-flip-fixes-8de0335a0065

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>

