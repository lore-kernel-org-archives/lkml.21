Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278586;
	b=uSZsYSQWQb2QprEIHiCL21PpcvQS9HdreIZ/lIZlXJNSGx/u3smhTa9M8KFCrfV+pk2W
	 43ap/RndWkUpS39K6hItEmIumY/SVYC3K9zgfETJNt/sryTOCT2Op92vxNfjwgwQdYngz
	 N2K9ove4OGOzhNSEdzjXhTDXu198AOqriKEHQS0Jr9TMzXnSxO1aIYTO+6Mwk2pf3OUdw
	 dC1tJcxU8XI0GsvDLX+1Z4PUw/e6mz1rNcSUtR+/NqQ3TFHsdTwl/MGMbk7jQ0sVFUwIn
	 yIGZ+gXiSHVWgyzo59Dc8B84+1qc5v+Q5WCu5aoCq0mLpt1b86tNJy20E5D+bF9k14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278586;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ND3PYK4ooMhAwVJi3lF/WONjk0YMw17rXtK4Ce34SPo=;
	b=kRnp/c635OHc0zP5POfVhnFRcWtcZA031MjJsWbjARld0N+j1NSrR3zVtiivKV2ldcdj
	 LRrznqSt1ER4hGy+Y8O5POyyM82u3qhwMeY9c+3buOdBtNq7BDVQ7LFBY5PfghyQrdwhB
	 Wf24X2Vm9Ylc7Nh21FstxR00wxm2szGTngIMkJxTNVfWsk0zyTTFBPbScRDVZHMKv1NKC
	 E1rT/LsU2WTm/Jz6yluJiuB/GUGtgHfQ9EEBJ+5QU+Ts8UdtWbPmasq74NH+9qlqyuPtR
	 Cpz8+qwt1MqKhoSybd1fZbUDm3/3W7vZakYraCa5QCZQ1VTNT7RehcDaDvlsrG38vPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=empyreal.works;
	spf=pass smtp.mailfrom=empyreal.works;
	dkim=pass header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b="QhBkwi/D";
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84499606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84499606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=empyreal.works
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=empyreal.works
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=QhBkwi/D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
	s=protonmail2; t=1797278573; x=1797537773;
	bh=ND3PYK4ooMhAwVJi3lF/WONjk0YMw17rXtK4Ce34SPo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=QhBkwi/DRV6C4pCceiBk2nekbuHuQr9iUjdDCR8qBrTHSOu4D1THIXxTfNk+ZiBsM
	 Sji1vbMIOi9Bl9ZDEeTFu6wm0ms3dPShjgATsXImyJ8KItL8ob0SVDT5FeG9ezEjRg
	 uqzlgYBLyn6zAU9JSYCFvbyLiD0GqOeDKRu/dy1Gd7e7b9GNPjVMjwnB9TNc3rp1lY
	 NYiWB/+/DNcot4GtqX/bAiLBeEdZ73agXLnOdzE68ygcgsC8AEn4He3FnNfW6bRCZb
	 21lNn6mSJvrh21nn0iKaJcWTpJhNnPdfOqbAgKJkQ9QwcUfRWIQZXY2gLuPLJAxjFw
	 mMCQS+DHXCh6Q==
Date: Mon, 14 Dec 2026 20:02:47 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>, Alex Deucher <alexander.deucher@amd.com>, =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: Fangzhi Zuo <jerry.zuo@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Mario Limonciello <mario.limonciello@amd.com>, amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/amd/display: scope USB4 8 bpp DSC cap and fit SST DP-to-HDMI FRL
Message-ID: <20261214-amdgpu-usb4-dsc-cover-5b92e310@empyreal.works>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: 49e34369e79cc7225e8acd8aa26cb7cf9ba0b0cf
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
multi-monitor setups connected to separate USB4 ports or host routers
from 14 bpp to 8 bpp.

Patch 1 scopes that 8 bpp cap to active DPIA links that actually share a
USB4 host router (usb4_driver_id) and root port (usb4_topology_id[0]),
forcing a modeset in either direction when enabling or disabling a
second tunnel on the same USB4 port changes whether the cap applies.

Patch 2 handles USB-C and DisplayPort-to-HDMI 2.1 protocol converters
that clear DOWNSTREAMPORT_PRESENT and present as native SST DisplayPort
sinks while forwarding the HDMI display's EDID HF-VSDB, clamping DSC
target bandwidth to the sink's advertised FRL DSC ceiling so passthrough
DSC fits the downstream HDMI link.

Andrei Rusu de Castro (2):
  drm/amd/display: only cap USB4 DSC at 8 bpp when tunnels share a port
  drm/amd/display: bound SST DP DSC by EDID HDMI FRL ceiling

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c |  79 ++++++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  11 ++
 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 142 +++++++++++++++++-
 .../amd/display/amdgpu_dm/amdgpu_dm_crtc.c    |   1 +
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |  21 ++-
 5 files changed, 246 insertions(+), 8 deletions(-)

--=20
2.56.0

