Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312063;
	b=0SA1rINXq/HNVEZrIVvjH8R4CdLRL1OLRAgoOxl/QJXQVjYbw0ZRLr3fEB6Yp5AW+Vlf
	 N3F9anUz+Dp3oNyxYs8CWrpbZ9P57WXBlVRB0qqR/1Umj3QPpV9T9UJ5gOAKpkYkT867l
	 dK4Pil/L63eww2Jsx1gWXXGr2Sb0zfP/jwT2IUx9n5cGcZHCaoq9YgVLeZwR21Kyd1fPL
	 zJqWdTbKXrddOCdAnWGFJUcq/u7MgudsMrKqs2VJ58tL/Y5tDnUrC/Xg6rChfKX33Jy0W
	 ZFnqYup9PZfZHCixphVIrjfWzX1lcCB/OBGysdeq8wXZhIb8nCTUlSDKiTA3Gs6JYIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312063;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=IItL3ojw3mOkM91gSPCUbV426xoBFVlBFiVDiaqxze8=;
	b=Ol9UqZ/DFxwkKzrP5j68pIc6XVkZx5zGJLRdjwblW7NHP37yjG9sRh5sgLUQ3qlp0hGf
	 JA+JTeyE5O+9mKoc7VEuvvzewJNljSx/92jZf/cIZ+tL9Ypggu2DGWnnjktAQ4FuIqp2X
	 Hbu5FXoY45H9ZS9Wodle/v16g4z/dKHC0lkvecf5UPw6bhyBORILeQIBXzIP1evG8hhZ+
	 Sw6KWeIPNmMhkrNypWOXe4gM4vicHKRI+h+ok4MCWzOefSyRVA/UI+MXvqa2cnpOpntzZ
	 DvWrrKbpTVS/kNtN86IE+qxMf5Ski2wxJzMHADDEOJEo0+1jbWZsqjWjKZngOGfckww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="NQuO/qKg";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 678E5606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678E5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NQuO/qKg
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DF759497;
	Thu,  3 Dec 2026 07:34:19 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 56CDE3F7D8;
	Thu,  3 Dec 2026 07:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796312062; bh=2mZzc05jfwxNL1ngynoI0EmCQ4uKXIOB4HTeIohFiSw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=NQuO/qKgK6ZWgQeKVn3F/nCimsNMG8I6xlf6z41R7xvZIm/Pb5SsmC40RFxMZDEoS
	 HLGS4dBMbuFL5LeXqBseMa9FZt1Qz5RFH7PcZ/VACGnfF6aAnjn/IvEYexnnERLtmT
	 PPMYU1xadk5huiw8wv0g9+rX2wrO6JntS+7vJzw0=
Message-ID: <9436e317-4d14-47c0-8fee-4f2cb5721090@arm.com>
Date: Thu, 3 Dec 2026 15:34:16 +0000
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
Subject: Re: [PATCH v5 2/9] drm/panthor: Rename neural accelerator feature
 macro to NX
To: Karunika Choo <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
Cc: nd@arm.com, Boris Brezillon <boris.brezillon@collabora.com>,
 Liviu Dudau <liviu.dudau@arm.com>, linux-kernel@vger.kernel.org,
 Akash Goel <akash.goel@arm.com>, Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
References: <20261124161952.1053586-1-karunika.choo@arm.com>
 <20261124161952.1053586-3-karunika.choo@arm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261124161952.1053586-3-karunika.choo@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 24/11/2026 16:19, Karunika Choo wrote:
> Rename GPU_FEATURES_NEURAL_ENGINE to GPU_FEATURES_NX.
> Update the panthor_hw helper to use the new name.

NIT: It would be good to explain why, i.e. that Arm now refers to this
block as a "Neural Accelerator" (abbreviated to NX) rather than a neural
engine. So we're updating to match the newer specs.

> Reviewed-by: Boris Brezillon <boris.brezillon@collabora.com>
> Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
> Signed-off-by: Karunika Choo <karunika.choo@arm.com>

Reviewed-by: Steven Price <steven.price@arm.com>

> ---
> v4:
> - Collect R-bs from Liviu and Boris
> 
>  drivers/gpu/drm/panthor/panthor_gpu_regs.h | 2 +-
>  drivers/gpu/drm/panthor/panthor_hw.h       | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_gpu_regs.h b/drivers/gpu/drm/panthor/panthor_gpu_regs.h
> index 5340966caef37..c7581b6d4c5be 100644
> --- a/drivers/gpu/drm/panthor/panthor_gpu_regs.h
> +++ b/drivers/gpu/drm/panthor/panthor_gpu_regs.h
> @@ -67,7 +67,7 @@
>  
>  #define GPU_FEATURES					0x60
>  #define   GPU_FEATURES_RAY_INTERSECTION			BIT(2)
> -#define   GPU_FEATURES_NEURAL_ENGINE			BIT(4)
> +#define   GPU_FEATURES_NX				BIT(4)
>  #define   GPU_FEATURES_RAY_TRAVERSAL			BIT(5)
>  
>  #define GPU_TIMESTAMP_OFFSET				0x88
> diff --git a/drivers/gpu/drm/panthor/panthor_hw.h b/drivers/gpu/drm/panthor/panthor_hw.h
> index eeca936f44bae..f770dc40e6216 100644
> --- a/drivers/gpu/drm/panthor/panthor_hw.h
> +++ b/drivers/gpu/drm/panthor/panthor_hw.h
> @@ -64,7 +64,7 @@ static inline bool panthor_hw_has_pwr_ctrl(struct panthor_device *ptdev)
>  static inline bool panthor_hw_has_neural(struct panthor_device *ptdev)
>  {
>  	return (GPU_ARCH_MAJOR(ptdev->gpu_info.gpu_id) >= 14 &&
> -		ptdev->gpu_info.gpu_features & GPU_FEATURES_NEURAL_ENGINE);
> +		ptdev->gpu_info.gpu_features & GPU_FEATURES_NX);
>  }
>  
>  #endif /* __PANTHOR_HW_H__ */

