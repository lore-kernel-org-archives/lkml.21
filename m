Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376464;
	b=5kYlYd0ACCnnDrfhR1XP4AbzSiV9mg7uH4qXCXrNECN5SqKFuJfIPkai5uPdcfaX/1Mh
	 tfs1S/PbC+B0zYF0b3yq2A4Kmynkd/MNEdj0KEjwLQ/PMxPxRmlrlY+udbHWxycBozf06
	 ZFDByykn5JxpBxy1JVeTglyGe6fVFvEC4Sspx0DNc0r+9q4zTQkIIKtKhsBmBPZlvJP81
	 y09oUw7mxdblLiTklr/NTri3+itLSzOp7OHheJ4namHoy0FkwjGLDxXJXZUjOOxrEtqjN
	 TaLEOEyeOjaqjZokUB79yhiUi9DusoulnVcpCxD7ZGfqs225vHqtGU9qQPzdZzp3Iog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376464;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SukDlsrrtnBOxRGT8IW2VYIPCyASsruqZNCLxxkdY/M=;
	b=tVIuhMUPj/SPzLVZjMzNuLCwbORnUYvhCvjf71VOHRuvxWWnPheuJflIKaAN9eXGx0pW
	 VTomC3XQqL57abcfwuKupnDTw4qcQoY4+x8dQohLs+9LSlCEQEXf8NQHBM3Kh46b3QzjH
	 vvWbTC1sYoJGjepDfmQPffMTpJQSPmyJbZ26N2xkJeQ2yLafLfXWEudkQvlxZjdHQbfcQ
	 6+PoEgiWs6ojmobG3d8zsd78ghgG482eCTqvG8V+TUBqnW57N9xEq03jsTkWzN/22FFgp
	 2hIu+yrIwt1OjnAKVhkhMhBhiykCNU5H/TaJXM7wWOPds7hqhY2MYtnSgGjcGxD4kxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b="p0bf/iDE";
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C39B606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C39B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=p0bf/iDE
Received: from [192.168.88.20] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 5E02924A;
	Fri,  4 Dec 2026 10:24:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796376294;
	bh=skZNZpN9M4x7NXI3iQ/EnHxkspmGfXh3s4QkzGH8Jd0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=p0bf/iDEao+QxdhAiTxb0njvF630vX1de1VValud/9jzOo4TBp6+Ym2u1KJMXSBHH
	 sU+02LPhgTqEmVjPqWgePs8+dPxpweD09COIB5jmHgbhyj76E/uzXjyA56fxrLs53m
	 fXU+vEjxrxUIj5bfH9nEUsJv/x1G3j5n71E/kJj8=
Message-ID: <664aee53-e7e7-4e1a-a751-1343855a530c@ideasonboard.com>
Date: Fri, 4 Dec 2026 11:27:30 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 00/13] drm/bridge: tc358762: Various small fixes
To: Marek Vasut <marex@denx.de>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Andreas Kemnade <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Dave Stevenson <dave.stevenson@raspberrypi.com>
References: <20261124-tc358762-fixes-v6-0-bd38fed6460f@ideasonboard.com>
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Content-Language: en-US
In-Reply-To: <20261124-tc358762-fixes-v6-0-bd38fed6460f@ideasonboard.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi all,

On 24/11/2026 12:07, Tomi Valkeinen wrote:
> While trying to get Raspberry Pi display v1.1 working on Beagleboard
> platforms, I noticed various small issues with the tc358762 driver.
> 
> The series also contains a patch to fix the timings in the
> powertip,ph800480t013-idf02 panel. The combination of tc358762 +
> ph800480t013 is used in the Raspberry Pi display module, so it makes
> sense to fix them together.
> 
> Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
> ---

The series has been fully reviewed. I'll push this to drm-misc-next 
later today unless someone objects.

  Tomi

> Changes in v6:
> - Add Andreas' reviewed-bys
> - Fix an error handling issue reported by Sashiko in "Improve DPI enable
>    handling"
> - Link to v5: https://patch.msgid.link/20261015-tc358762-fixes-v5-0-7cd721a6451b@ideasonboard.com
> 
> Changes in v5:
> - Rebase on v7.3-rc7 to remove a minor patch context conflict
> - Link to v4: https://patch.msgid.link/20260907-tc358762-fixes-v4-0-e3fc3ab5cd83@ideasonboard.com
> 
> Changes in v4:
> - Rebased on latest upstream, fixing the minor compilation issues that it
>    brought
> - Added R-b tags
> - Link to v3: https://lore.kernel.org/r/20260513-tc358762-fixes-v3-0-6698b55008b9@ideasonboard.com
> 
> Changes in v3:
> - Add missing #include <linux/bitfield.h>
> - New patch: "drm/panel-simple: Fix powertip,ph800480t013-idf02 timings"
> - Link to v2: https://lore.kernel.org/r/20260327-tc358762-fixes-v2-0-3589d3c45f4a@ideasonboard.com
> 
> Changes in v2:
> - Always enable VTG. There should be no downside, and it fixes unstable
>    hsync
> - Add four new patches at the end
> - Extend the patch desc in "Drop SPICMR write" a bit
> - Link to v1: https://lore.kernel.org/r/20260326-tc358762-fixes-v1-0-65f479227af5@ideasonboard.com
> 
> ---
> Tomi Valkeinen (13):
>        drm/bridge: tc358762: Clean up register defines
>        drm/bridge: tc358762: Improve SYSCTRL register defines
>        drm/bridge: tc358762: Improve LCDCTRL defines
>        drm/bridge: tc358762: Configure SYSCTRL first
>        drm/bridge: tc358762: Drop SPICMR write
>        drm/bridge: tc358762: Improve DPI enable handling
>        drm/bridge: tc358762: Update comment about the number of lanes
>        drm/bridge: tc358762: Support VTG
>        drm/bridge: tc358762: Fix sync polarities
>        drm/bridge: tc358762: Move tc358762_init() into tc358762_enable()
>        drm/bridge: tc358762: Drop drm_bridge_funcs.mode_set
>        drm/bridge: tc358762: Set DE_POL and DCLK_POL properly
>        drm/panel-simple: Fix powertip,ph800480t013-idf02 timings
> 
>   drivers/gpu/drm/bridge/tc358762.c    | 207 ++++++++++++++++++++++++-----------
>   drivers/gpu/drm/panel/panel-simple.c |  14 +--
>   2 files changed, 148 insertions(+), 73 deletions(-)
> ---
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
> change-id: 20260326-tc358762-fixes-6f666500da9e
> 
> Best regards,
> --
> Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
> 

