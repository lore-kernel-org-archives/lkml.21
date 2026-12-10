Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900262;
	b=ndsAxSQsQZv54z21Yaj0X76wJZBFMSPd8tYxqsyiKEeN7kRkdNGbrHsX4Ym6OXHsPqhV
	 8CG9tCeBEmfzcodgQcQYTvDUf2Bn+SFlts4pFzzQxW/0ZBjW3VIJnhOBZ2BH1C7Nwi+9P
	 S5AnOz+xz+EPWKh3AiE96I7Zx58eFLWgUu+he/xNwdhHIumSPkIFfoZStRalcgsrWz5CW
	 Srt96k7NP7JaQ5Ha7iZEFEW2IDv0bcJ/T8kL6deUPIkkd4UCUjDBsFybREs/CBzDk7wWZ
	 qiNj525hGI5u0mV99twnvdZ9BBfbXbKTWpAaMYElaQpSeRg34CIA0xPrs8/u0AiWStA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900262;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:Organization:References:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=4LgWEOMkkpAQRpk2rte3GAfIJ0D453EPOWhSgfw6PsY=;
	b=b/3uvwtiIeXoN1sKjjBSO91rhwAOHk5mHLcGXYNSSI3Pzwa6d8UDq3Fjckjus8SYzWTg
	 PCOzpx4LNvA0xLVLcSAFbLICY5jT7cgNnTlBLboc9vuVsDp8U/76vl7gK9OREW1H7tUQR
	 srmTHU10qcElNzRUMmnh43F3fA9gbwZvBHvV7aIHQETSbLGTnYYPiyixunlGBjQb0J9MT
	 gjO4mVmc10grwydL2K8sgZod3yBAGR/WmFggPXR67kffe3YFKX7ahJ5tAxXbjKm3xXGxU
	 vwYc6BdAGUiULyekbeStRHo1WKBmvRUMqqsXPkHp+Nx63nyBFoCLuWW6knhTHkw7YXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iuM3LpxH;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E84606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iuM3LpxH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796900262; x=1828436262;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=4LgWEOMkkpAQRpk2rte3GAfIJ0D453EPOWhSgfw6PsY=;
  b=iuM3LpxH9XKQzGwvBLVkWhcvHauosG2MPiWR2YygWmcoU6e1EWKbUbWX
   CkLhOR3MNHtIDMznBqcM9dF2E/e350EDG4CJyJSk5BJoBAJU55+1AFuOG
   2QSKxr6aXxyGHs3AFYL1Z7ORBGe1FbgLq9UpOIe23As+nTY68fV6ACIqk
   OKYip/GoKaN62B/OSBxst+U55EFe02RmVweNaE2QiAR3JGW5BBOPnJmyQ
   GEad7pwMMjmjYE5MiJjAVG8J12Y0F/QmjdY0B3e8DWI/K2zTE40W+ETec
   P/juYvF/b5REkRuIVXnyFYP5676aArtAmeycz71ejXNg+iOfZXWNhNYLC
   g==;
X-CSE-ConnectionGUID: QwD16jV3RRCnyA8vYv9MCg==
X-CSE-MsgGUID: 0j7rfWw2RACpwNxHz1gK/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5919042"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5919042"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:57:39 -0800
X-CSE-ConnectionGUID: Tml5O/p8RNKNfOt1DcAQWw==
X-CSE-MsgGUID: ir5P6h2xQMGFsahwKQEuzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15667928"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.32])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:57:34 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Matthew Brost <matthew.brost@intel.com>, Mario Limonciello
 <mario.limonciello@amd.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Alex Deucher
 <alexander.deucher@amd.com>, Christian =?utf-8?Q?K=C3=B6nig?=
 <christian.koenig@amd.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, Thomas
 =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, Lyude Paul
 <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org
Subject: Re: [PATCH v2 4/6] drm/xe: report the GPU type
In-Reply-To: <axnGvuHHEADEz+wH@gsse-cloud1.jf.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-4-8d301401c16b@amd.com>
 <axnGvuHHEADEz+wH@gsse-cloud1.jf.intel.com>
Date: Thu, 10 Dec 2026 12:57:30 +0200
Message-ID: <6cf54a48505f052ea6d27e8a9ec5af70115b76bf@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, 09 Dec 2026, Matthew Brost <matthew.brost@intel.com> wrote:
> On Wed, Dec 09, 2026 at 02:45:19PM -0600, Mario Limonciello wrote:
>> Set drm_device->gpu_type so that the generic gpu_type sysfs attribute
>> reports whether the device is discrete or integrated.  The type comes
>> from IS_DGFX().
>> 
>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
>> ---
>>  drivers/gpu/drm/xe/xe_device.c | 2 ++
>>  1 file changed, 2 insertions(+)
>> 
>> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
>> index 7e6027f49a4ca..5235eaee5dc91 100644
>> --- a/drivers/gpu/drm/xe/xe_device.c
>> +++ b/drivers/gpu/drm/xe/xe_device.c
>> @@ -1049,6 +1049,8 @@ int xe_device_probe(struct xe_device *xe)
>>  	if (err)
>>  		return err;
>>  
>> +	xe->drm.gpu_type = IS_DGFX(xe) ? DRM_GPU_DISCRETE : DRM_GPU_INTEGRATED;
>
> No opinion on if DRM_GPU_* is needed but should DRM provide an inline
> helper to set the gpu_type field?

Yeah, it would be helpful for future refactoring, should something
arise.

BR,
Jani.

>
> Either way, if this series lands:
> Reviewed-by: Matthew Brost <matthew.brost@intel.com>
>
>> +
>>  	err = drm_dev_register(&xe->drm, 0);
>>  	if (err)
>>  		return err;
>> 
>> -- 
>> 2.43.0
>> 

-- 
Jani Nikula, Intel
