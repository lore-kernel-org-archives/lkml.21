Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392371;
	b=Sr0qTGb16poZ36zLZ+5M8PElqDvQzrAcCQTJtfUO3vqsY1VFV+FzloP9s+imO6hpM9iH
	 3B4IcyE1DigTTSyL9kT67g993pDYXOKpyVtMRkf/PzGVSyS3SMpyiB33dZqB0BN6OHabK
	 9SItH8EQnmo2jobdt8eUG/fNb7qbpNUeEK/RN48pEtypmd3DBFwcTaW1YOWRE5qfZrxQ1
	 lJOKD7I/m/Tyz0+ZeD5O81op3dt+RwQmxyks/qjdL80dmdnlnpR4Tg3BEXOJieJOoIZeb
	 X/G/rHud0ce8JBIwaIggCK35/cOMmdbztdpnBD9zZ/js5uGW6U8PdVjZ5ekAgxzlWeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392371;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vSvM34HHvppw7GdUFgFdQ36DOxn9LPHbwY3QpwVQxcM=;
	b=rIaXLnvIpUHOr/3t/v3+czeQ6pxv+Xdlhbk/sSIwg5VirphqwGwAE2lFbMASltTWr+Ao
	 iXf7u9eZ4NN7FT6tEEDtwpagaHmb4QBRSxPq34brdzBO7O+G9QbAqMMgZcPpVmfEZ9Dh8
	 BVRuEH8lzDSV6AezfqQ0ypVR5iL3ZYt+DsN1bpvwoBZLZkK5cUT9tgpb1HcOJSWzuH5EZ
	 Tvk4sZDcIYzwKnK1yOT42q4wP742n2v2jKf7F1ydrWB1bJzxszEsynLTOsCOVXF3AHmMb
	 4g8UYbTKsysZzJEjPlhGn+Nyw/2o/93VXSCR5gNq24rUD5t9r6FQKQH+CU8iWUvvjdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=fzq4wi7x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E44F606A33C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E44F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=fzq4wi7x
ARC-Seal: i=1; a=rsa-sha256; t=1796392336; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=nO6nJVn9yMLnCgqILE9aWPTsqdlp32Ng++UICuUINnSX/zfHt0dcLEvfe1MbmwgXM7CEuSVNYhrrSMXE772poBTL5m4Daysfuc0E06kjqI8q0tXYLHeJUeutYU8ghKGupMozWHOx6jGMaSwUkg4pOIO3MRZbz459hIHor6djP74=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796392336; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=vSvM34HHvppw7GdUFgFdQ36DOxn9LPHbwY3QpwVQxcM=; 
	b=WIZtULYpCxgA1tfVNpWw5l7bglQOlkVrCyUJuw5G/kxw6gQMEwlL9VfpOd6WYlAI9NzSu+JAihMqqI2D+ndlOZJ9cPjuBGSz65FhOxM1nOo5FOvdWlGtccnOyk44lr0/rgR30ZfvC64wpvHo6qIO7eD06iq6DFJt1begTsgh4ds=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=robert.mader@collabora.com;
	dmarc=pass header.from=<robert.mader@collabora.com>
DKIM-Signature: a=rsa-sha256; b=fzq4wi7xq6P+w5XujwrD7fJJ+K2dwUFSymSfmDHfpfBr7NnDP6yBmOf7pn4uAqW1c3zQmhd2mkjGDcw1QtGObVM452S/dfhHw4ZCLhRufcaN0xBPjRotyFUg8C/qp72DRf0EA/tduXeycAsVBb7sGQU12SZWPAnPcGvlvLiDN9I=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=vSvM34HHvppw7GdUFgFdQ36DOxn9LPHbwY3QpwVQxcM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796392334762389.6689872465455;
	Fri, 4 Dec 2026 05:52:14 -0800 (PST)
From: Robert Mader <robert.mader@collabora.com>
To: dri-devel@lists.freedesktop.org
Cc: Pekka Paalanen <pekka.paalanen@collabora.com>,
	Harry Wentland <harry.wentland@amd.com>,
	Melissa Wen <mwen@igalia.com>,
	Sebastian Wick <sebastian.wick@redhat.com>,
	Robert Mader <robert.mader@collabora.com>,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Oarora Etimis <oaroraetimis@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Leandro Ribeiro <leandro.ribeiro@collabora.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 0/4] drm/vkms: Add gamma 2.2 and 2.4 1D curve colorops
Date: Fri,  4 Dec 2026 14:50:34 +0100
Message-ID: <20261204135131.195561-1-robert.mader@collabora.com>
X-Mailer: git-send-email 2.56.1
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

This series implements two LUTs that are typically used for SDR content and
falls into the context of pre- and post-blend pipelines.

It depends on the first commit of
https://lore.kernel.org/dri-devel/20261119195158.2546927-2-harry.wentland@amd.com/
and is implemented in the following Weston MR:
https://gitlab.freedesktop.org/wayland/weston/-/merge_requests/2157

In that MR the curves are further tested to match the corresponding Weston
GL implementations.

Robert Mader (4):
  drm/vkms: Fix inverse lut naming scheme in script
  drm/vkms: Make LUT test reusable
  drm/vkms: Add support for DRM_COLOROP_1D_CURVE_GAMMA22
  drm/vkms: Add support for DRM_COLOROP_1D_CURVE_GAMMA24

 .../gpu/drm/vkms/scripts/color-curve-lut.py   |   40 +-
 drivers/gpu/drm/vkms/tests/vkms_color_test.c  |   41 +-
 drivers/gpu/drm/vkms/vkms_colorop.c           |    6 +-
 drivers/gpu/drm/vkms/vkms_composer.c          |   26 +
 drivers/gpu/drm/vkms/vkms_luts.c              | 5798 +++++++++++++++++
 drivers/gpu/drm/vkms/vkms_luts.h              |    4 +
 6 files changed, 5893 insertions(+), 22 deletions(-)

-- 
2.56.1

