Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796396114;
	b=0cExyT3YP3kYwOlow3zB5ZPgnAJt0Fr+aV0OXe4kLMsLftiNU9bZ/aiHYbCqI5T5Kb9R
	 9brg+iqcbzviG08M4cBYDSb8n9S2nuPxrH4aAo9G4dMFKv5MEzOV+NR5jh+GlFC3a6jqy
	 Uoyy0ZDue83erFu2xdu2r86JfMTwN2HMdUwrFQKC/3mGxNnUdooHAu7Kzs1mUtEuhuJw2
	 ecTVAIeRynEeM9/id8QNcMtm2xNMsyMciD9/SwhvzlEEobCAgxvyEpnSSciYfS//JcH5r
	 J/PllFvWS40bzSflCxFO4imDyQgFjqQhQYOk778gXg/r75+d4rb90ECdqyMJ5hSoNJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396114;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hbaHuTc6sKXlheI1nurnVr2F+5BEwFq6dD76/ai/1mQ=;
	b=wMbE7aYzH7O05MfLTEhMVVwWqNCMpTvsSQ1Ql4ObXiQb1xG5earh4wFP62/k/yudIUn6
	 0aWiUfGAshrNDVs6fVHa6sEzadwEAkfoEjw9eUMKPtwbwkchhzAmYpmUysNxiJkXiqn/O
	 wsXK2qRUrnbW6zmPYbGuMMy3Tmff8afJmJHWU4c6zNzt3h7/lB6zH1Y751j/k2FjNV5DY
	 1t9yUCluujKX4/Jsnfs7n1I7ml8wtHbWHNTIYaFHafdWAETGZnMFXVypqq0d4ny+V92hM
	 aaFpdlqSKlRWNaRXXHJezjnT9ZPZ02sHXJpULtlIoOGi/ZtvQqOGXFr0mnM9FRLzgug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=cGVxQWPF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F3D606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F3D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=cGVxQWPF
ARC-Seal: i=1; a=rsa-sha256; t=1796396086; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Uh64MGXvw02VQwFT+3STo9cq7DpScfrVOdcrNkRWtdXY3dKWeifU1JPoYzFK7ZakEL4Tw+05K17YO9PGXsFY8EBLgdAaHEcPI3MFqbwDJscOcXnHV0pwSRiqf2a2lJZMKHJCH3zVgqRsJAp+ce9yNxDW8K0uLAlwDTKEZCmlOZc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796396086; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=hbaHuTc6sKXlheI1nurnVr2F+5BEwFq6dD76/ai/1mQ=; 
	b=ZG/D/pj0fVgYdwg4syIgLC3Okf0Dg8V/cJ45P6UWR6YnnXFbN1aITzGiUcBcMQqWOoPZOBM18bOh9tfRSUW6aAx3lZx4FSK/ZWPdM+SDFqJkYpGVSIiCQ+VPcBmi1VX0QI/MfgtmIAsXazCXJ/97Dx6rbG4bgnhpcCC0XfyYR0o=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=robert.mader@collabora.com;
	dmarc=pass header.from=<robert.mader@collabora.com>
DKIM-Signature: a=rsa-sha256; b=cGVxQWPF1F3WkKE96YcnQofoGJjE07QrTZxkBpmYiCUw0/pTh089Q0G/+DNJW7/IURlMY3x7M/84O7YcA8eaEEdX1lABvDWT3iBQa52+7rp43CcfzJ2XQPqs1QMdM3cFsluceN2LBjCqmVDG1Byt94mIBCwpxLIkmypydTQ/Awo=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=hbaHuTc6sKXlheI1nurnVr2F+5BEwFq6dD76/ai/1mQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796396085231150.52789826625144;
	Fri, 4 Dec 2026 06:54:45 -0800 (PST)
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
Subject: [PATCH v2 0/4] drm/vkms: Add gamma 2.2 and 2.4 1D curve colorops
Date: Fri,  4 Dec 2026 15:53:39 +0100
Message-ID: <20261204145427.221618-1-robert.mader@collabora.com>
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

Changes in v2:
 - Avoid overflow in test
 - Fix wrong values in gamma22_inv_eotf

Robert Mader (4):
  drm/vkms: Fix inverse lut naming scheme in script
  drm/vkms: Make LUT test reusable
  drm/vkms: Add support for DRM_COLOROP_1D_CURVE_GAMMA22
  drm/vkms: Add support for DRM_COLOROP_1D_CURVE_GAMMA24

 .../gpu/drm/vkms/scripts/color-curve-lut.py   |   40 +-
 drivers/gpu/drm/vkms/tests/vkms_color_test.c  |   44 +-
 drivers/gpu/drm/vkms/vkms_colorop.c           |    6 +-
 drivers/gpu/drm/vkms/vkms_composer.c          |   26 +
 drivers/gpu/drm/vkms/vkms_luts.c              | 1607 +++++++++++++++++
 drivers/gpu/drm/vkms/vkms_luts.h              |    4 +
 6 files changed, 1704 insertions(+), 23 deletions(-)

-- 
2.56.1

