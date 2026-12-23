Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021084;
	b=ZEdJAhGHhbS1RQHcY3/k+f21UnHlJQaOpQKwg6xY+7+3frQ6D8HuTmeVUis1lZIupsLD
	 AvZVGsyQvTUrUD35rvUeoWvK6Twi6c0WEtHsDsVgX+IXEndBSZ9JSQnbu1GiUmfNkAksZ
	 PxSxDcd7F1vob5KO1hb0ZMSHJYi13KHe5ppr+SUdqntNh9nA9g1Cd1k+fhu9KpCSC1SLr
	 LUGR2kluVSKwqA+6GYeggeuC3zYvhJqgn/gMJFZt+0/snMJwTLtc3PT8luyG3Zh3dNI6I
	 P9AV2mW4mgjna301TJBV9eOugT844dWq6CRXuBow8f2BYPaGzQZG9YOXc4EE2NjY9hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021084;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=bm3kFdqKS1F63kl2+UPXm+n94xteiroKbb/ecmT08OU=;
	b=POfVpQfHh5ls++B4HtwC6QzJHKUX5p+5MFz0+4gfTKPv8frfWARCYPZMkRZleY7CInvk
	 dEdeaXZtUZzdsDrQuzoev0CDeqDGNz6olTjo7EqWSBKeTQ4cc93C59+9Tlqcopqihw8sn
	 Mv7VJrDd9p1JrNeKeqk9wKAvaAo6gQ39xuKZzvxMsuvTjIFu1ksHALIQbdi3eJNW7zNfy
	 qGQ4aiKS/HLJbCJRyD/Y6Oqp/uVGD+QcRTkUtePGe0AeW3rF0L6WTAl6U4axA+wgYwYQM
	 DXR8egieCqJJDTbx19ihkwqVdB2xOhEUqhGS9FFK9T+FOcqP3zAuRj9PuzEz1HHgwKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=W1iAHRu6;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587CA606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 587CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=W1iAHRu6
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 6FE311A1B87;
	Wed, 23 Dec 2026 10:18:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 345506088F;
	Wed, 23 Dec 2026 10:18:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 57FF5103C100A;
	Wed, 23 Dec 2026 11:17:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798021078; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=bm3kFdqKS1F63kl2+UPXm+n94xteiroKbb/ecmT08OU=;
	b=W1iAHRu6CGYdtrDtDb3U4Rzoh4BYmL07mghjqH2slO9647zJu5Z36qitiFXCe6FewrBngX
	FVnHEUrWEPK4C1YB7oNnDTbJ7Ru5PBKChZM2NHCCC/qaayj5Z5Gu2CatnWtCXEHXogzjIr
	uBKlLflgQ6hXMRuJZ8X7u3R0vix83b1FvNbxSBTi6WcpEZEuX6MBwOFxPLkeHSoAoXS+5a
	sM9RV5wTCDm9cYloYUYb1V/JtMnXyRFNZ8ODkieQetmGGz+W4K30bnOcUaLX9pv2Wd1SXL
	j58+DnUgX/6kKokU7gsGJHV1HGXlQTQbLx665+tQtPv67zXIGdx30GPPY2BwNA==
Message-ID: <45dfb446-3857-4b05-a513-6ceca38033a7@bootlin.com>
Date: Wed, 23 Dec 2026 11:17:46 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v2 01/10] drm/dp: Move max DPRX link rate helper out of
 i915
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Mark Yacoub <markyacoub@google.com>, Sean Paul <seanpaul@google.com>,
 Manasi Navare <navaremanasi@google.com>,
 Drew Davenport <ddavenport@google.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
References: <20261125-feat_move_i915_helper-v2-0-aa04d39bc415@bootlin.com>
 <20261125-feat_move_i915_helper-v2-1-aa04d39bc415@bootlin.com>
 <179795865565.362218.9987237846579725559.b4-review@b4>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179795865565.362218.9987237846579725559.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/22/26 17:57, Luca Ceresoli wrote:
> Hi Kory,
> 
>> Move the drm_dprx_max_rate() helper from the i915 driver into the
>> generic DRM helpers. It returns the maximum DPRX link rate, either from
>> the DP tunnel capabilities when bandwidth allocation is enabled or from
>> the DPCD DP_MAX_LINK_RATE register.
>>
>> Keep the Intel eDP HBR2 limitation quirk handling in the driver.
>>
>> Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
>>
>> diff --git a/drivers/gpu/drm/display/drm_dp_helper.c b/drivers/gpu/drm/display/drm_dp_helper.c
>> index c22a62169920..b090769071a4 100644
>> --- a/drivers/gpu/drm/display/drm_dp_helper.c
>> +++ b/drivers/gpu/drm/display/drm_dp_helper.c
>> @@ -37,6 +37,7 @@
>>
>>   #include <drm/display/drm_dp_helper.h>
>>   #include <drm/display/drm_dp_mst_helper.h>
>> +#include <drm/display/drm_dp_tunnel.h>
> 
> Looks like this patch is making drm_dp_helper depend on drm_dp_tunnel in
> the code, but not in Kconfig. Did you try an allmodconfig build?
 >
> Also, there is already the reverse dependency in Kconfig:
> 
>    config DRM_DISPLAY_DP_TUNNEL
>            bool
>            select DRM_DISPLAY_DP_HELPER
> 
> So I think this patch would create a circular dependency, no?

There shouldn't be a circular dependency, the patch adds no Kconfig 
config. The code dependency is optional, drm_dp_tunnel.h provides static 
inline no-op stubs when CONFIG_DRM_DISPLAY_DP_TUNNEL=n and the full 
functions when CONFIG_DRM_DISPLAY_DP_TUNNEL=y
I verified with an allmodconfig build, it compiles cleanly.

...

>> -static int max_dprx_rate(struct intel_dp *intel_dp)
>> -{
>> -	struct intel_display *display = to_intel_display(intel_dp);
>> -	int max_rate;
>> -
>> -	if (intel_dp_tunnel_bw_alloc_is_enabled(intel_dp))
>> -		max_rate = drm_dp_tunnel_max_dprx_rate(intel_dp->tunnel);
>> -	else
>> -		max_rate = drm_dp_bw_code_to_link_rate(intel_dp->dpcd[DP_MAX_LINK_RATE]);
>> -
>> -	/*
>> -	 * Some platforms + eDP panels may not reliably support HBR3
>> -	 * due to signal integrity limitations, despite advertising it.
>> -	 * Cap the link rate to HBR2 to avoid unstable configurations for the
>> -	 * known machines.
>> -	 */
>> -	if (intel_dp_is_edp(intel_dp) && intel_has_quirk(display, QUIRK_EDP_LIMIT_RATE_HBR2))
>> -		max_rate = min(max_rate, 540000);
>> -
>> -	return max_rate;
>> -}
> 
> It would be nice to split this in two: move the code to dp_helper with
> minimal changes to intel_dp.c, then inline max_dprx_rate() into the
> caller. This would make the diff more readable.
Ok if you prefer I will.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

