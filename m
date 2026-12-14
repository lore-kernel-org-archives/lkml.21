Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290428;
	b=GAlfEHR+orTBw7MZG/QVEeGnJlhhPs7E1F0g6k1vLIib11JE876DFi58dwgA+x3cERvN
	 FPOA/LY1RToIzhrnzU4ohj6oHFQC43veTAKwKVqcgqFA7vnY1q7olVqxxRkMVzMhdhTQs
	 2bMu6VH9ii2YRKSeKfU7/3+3hIXrbbAWr3OkPF1UccmDZdF8TL0IAfXrnu5KVIKV4vYyU
	 xbZqMtVJ+j+v2lQ2+I1zfXHBcPH7lchtFxsUX4l8oT5cZFTwRYs/YnH51AtWUklBjPF1+
	 QY+D932S9xnqV9YuQKP/5auokDvsTrbWKsivtT56pMr8OIvuvp5yGLuQdCE/45iGgkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290428;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hpt4eda4IKk21XLn9iJvpV5kAWGu7yD4aHDdJBooj54=;
	b=dud62EVsGy5Mc7EdX8RQ4RtTmMGvrYbepkt08r48aTHCEOb1va5elk11uIMs0/YM9JfC
	 2yM3pE33t5G0OSldptXky5uLH2LASlK14aN0n/vYjZ4l4sPTWPEuGjm6fqPMZPVLkXWgv
	 NwPUIeCOiAFri0I44QpuLI8Bh+E7QN/Rx/zM5WwCOqM+pQtm3iYVZLKb0CXbrZXexSlyF
	 KRmAbdNQXBItlIsgwt+UYvM/9S/8OAgBv06FPSo7QeoL7hPqfa82TJ3MFWNx8fi0cuTDb
	 98mUkDGp9N9FF6Cctpq1hBC++gOFWXnCVdHmy4vKvzWUxw7RQnuzQCYCZ+2yMrlxWMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=empyreal.works;
	spf=pass smtp.mailfrom=empyreal.works;
	dkim=pass header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=OKUYuFX5;
	arc=none smtp.remote-ip=79.135.106.105
Received: from mail-106105.protonmail.ch (mail-106105.protonmail.ch [79.135.106.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9280606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9280606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=empyreal.works
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=empyreal.works
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=OKUYuFX5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
	s=protonmail2; t=1797290424; x=1797549624;
	bh=hpt4eda4IKk21XLn9iJvpV5kAWGu7yD4aHDdJBooj54=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=OKUYuFX5i/oqLR4JqP6bbsZp+e/PtecMpryJAnvWQliAmhnQNBcWhvRlC0oimTqQb
	 pLb5NDnaZ11l9PkVag14JUDf4ntIUiroTCk7mvNdBqnLCrawsL/teD5yDCKWT9haO7
	 8oDxK8+z2ZvEbXFjaY+suYPED2pRACz8CDRBH6BBAGBmuCZMXCern3zUUExjTyXrIJ
	 lUq3h7FLsBH4EugklzKd4WmArJVLhzREpHexOhWlx8X18SgZ37bAyJie9YJ0bYBNpV
	 hT/WeyR4ui6OuEEU0cCaXVB03iBAfSR3w6uzdpmd3tSx1nQ/HAoe8fg5kzOcSzoQpJ
	 SKmoVDzjgs+mw==
Date: Mon, 14 Dec 2026 23:20:16 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>, Alex Deucher <alexander.deucher@amd.com>, =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: Fangzhi Zuo <jerry.zuo@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Mario Limonciello <mario.limonciello@amd.com>, amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] drm/amd/display: scope USB4 8 bpp DSC cap and fit SST DP-to-HDMI FRL
Message-ID: <20261215-amdgpu-usb4-dsc-v2-cover-7a41d9e2@empyreal.works>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: d5037c9e17df2b3cefd7fa9cd2b8580b9cb65077
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Commit 0d7ee3341609 ("drm/amd/display: Cap DSC bpp for USB4 DP tunnels")
caps DSC at 8 bpp across all USB4 DPIA tunnels when USB4 DP bandwidth
allocation is unavailable, degrading single-monitor USB4 setups and
multi-monitor setups connected to separate USB4 host routers or root
ports from 14 bpp to 8 bpp.

Patch 1 scopes that 8 bpp cap to enabled DPIA links sharing the same
USB4 host router (dc_get_host_router_index()) and root port
(usb4_topology_id[0]), rebuilding surviving DPIA DSC streams in either
direction when enabling or disabling a second tunnel on that port flips
the shared cap.

Patch 2 handles USB-C and DisplayPort-to-HDMI 2.1 protocol converters
that clear DOWNSTREAMPORT_PRESENT and appear as DISPLAY_DONGLE_NONE SST
sinks while exposing DPCD branch/converter identity and forwarding the
HDMI sink's EDID HF-VSDB, bounding DSC to the sink's FRL DSC line budget
and rejecting uncompressed timings that exceed Max_FRL_Rate.

Changes in v2:
- Patch 1: place DPIA helpers outside CONFIG_DRM_AMD_DC_FP; identify
  separate host routers via dc_get_host_router_index() (usb4_driver_id is
  0 when BW allocation is disabled); clear usb4_dp_tun_info on DPCD read
  failure or disconnect, read it under dc_lock, and fail closed to the
  8 bpp cap when DP tunneling topology is absent; skip CRTC locking when
  usb4_dpia_count is 0, lock all CRTCs for DPIA MST pre-validation as
  well as modesets, check crtc_state->enable rather than active, only
  rebuild surviving streams that use DSC, and add affected connectors
  plus re-run drm_atomic_helper_check_modeset() when adding surviving
  CRTCs.
- Patch 2: require DPCD branch/converter identity or DSC passthrough in
  addition to the EDID HF-VSDB; keep uncompressed streams when they fit
  both DP and uncompressed Max_FRL_Rate; compute FRL DSC target
  bandwidth from the line budget after unreduced 24-bit HBlank tri-bytes
  without dividing by h_total twice (and cap RGB/4:4:4 at 12 bpp when
  DSC_All_bpp is clear); reject uncompressed timings exceeding
  Max_FRL_Rate in link_validate_mode_timing().

Andrei Rusu de Castro (2):
  drm/amd/display: only cap USB4 DSC at 8 bpp when tunnels share a port
  drm/amd/display: bound SST DP DSC by EDID HDMI FRL ceiling

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 108 +++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  11 +
 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 264 +++++++++++++++++-
 .../amd/display/amdgpu_dm/amdgpu_dm_crtc.c    |   1 +
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |  41 ++-
 .../drm/amd/display/dc/core/dc_link_exports.c |  26 ++
 drivers/gpu/drm/amd/display/dc/dc.h           |   3 +
 .../drm/amd/display/dc/link/link_detection.c  |   2 +
 .../drm/amd/display/dc/link/link_validation.c |  14 +
 .../display/dc/link/protocols/link_dp_dpia.c  |   7 +
 10 files changed, 457 insertions(+), 20 deletions(-)

--=20
2.56.0

