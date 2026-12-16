Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440891;
	b=3fAyKj2bJetNuOrgkCMnlXFwBYQWMhnyrIOkTovrW2qoIQ7U9JWMl2yvOiFnZEmOkyH8
	 RFDxu/3YHJy5GReqZ+qKFfhA3tl8R4MANI0gj1+Zi1xdBUb/nwrTPFpXV0eD7fawsvr9a
	 xOGKpX1WsP/s6vfUwijH0cT9ozq7D0mDQawNMFczs2yM4V2UHxLOswGRINAiadtD5ztK2
	 /i4hdplotrm6PV0cgtutFCEknxGSPPBs4favVRcE25ONg8jwyxxYNav6TEM3/LyZZDKxq
	 EDQOOcJxGncozZdQ9jTZn6PaOF7++Aw54gsvYvXWgPOni6kNSpoVik9kCad3a5IYDzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440891;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rytAjBkUhyPX7qLRs2nlRllrKbEdrtcfCX5w6dFveVI=;
	b=M3vV4hHY46pYnFsVeKPgS496X4en6JT1SYW8UiLXWfW2oTYxTSAkHGcB4lGUAE/guhNY
	 TAEw7Gxd1JYL2+aRDcqEW2fKC7vwSH240gt13OfdiOLIjKwWGXU82BFi1jOkHkdsFtvcM
	 s0A+4Kn7liFSceIDcHz1vDHcrRJbOlbcYoBXFyWcbR83gHNi+MW5PuqagQhjWa0i46Gwi
	 AYFqwkRH1aueR95hLnHYChejuVJgpH6bnrM+3U7suVznjkUJwHaEf4b/Xi71YEioMn9Cm
	 zmk8ALcQMtQ/jISjt+T0Y5dXMhSHM8YXO8ohHe6XzHRd5lVODlVGEG+4vu63OwanmpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kCdFc3Hw;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87808606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87808606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kCdFc3Hw
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 524D0143D;
	Wed, 16 Dec 2026 09:08:06 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6CAB23F632;
	Wed, 16 Dec 2026 09:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797440889; bh=bFzNXmp8YVAQuZncd0Si9shaH67Trq6Tj6x13o7kWIQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=kCdFc3HwlOZ7cvfSnmiAO55IAh30Dw2f0ZWmb3HEAPzFPi7XS4WW999ACIFhhwuuv
	 ufoDXuK7yOmpGLYcwPcuceDNIf78rnMRXjPgopaJd2XEQ4dwJxBp0pnVAXlUS/A1SY
	 R6++rqa68yIDWkhsBoNQdmTfpBIqGG7JwozFl7e4=
Message-ID: <6ea77e23-d2b7-441b-aee0-3fdeb87a6d2a@arm.com>
Date: Wed, 16 Dec 2026 17:08:05 +0000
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
Subject: Re: [PATCH] drm/prime: Respect the max segment size in
 drm_prime_pages_to_sg()
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 hanindhito@bagus.my.id, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 intel-xe@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>
References: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
 <0ff0f498-d5c9-40a0-8b67-bc84483186b6@amd.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <0ff0f498-d5c9-40a0-8b67-bc84483186b6@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 16/12/2026 12:14 pm, Christian König wrote:
> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
>> From: Bagus Hanindhito <hanindhito@bagus.my.id>
>>
>> drm_prime_pages_to_sg() limits the segments of the sg table it builds
>> with dma_max_mapping_size(). That is the largest mapping the DMA backend
>> can handle, and the direct and IOMMU backends return SIZE_MAX for it
>> unless swiotlb bounce buffering is used. The segment size limit that
>> drivers set with dma_set_max_seg_size() is not used, so physically
>> contiguous pages are merged into segments of up to 4 GiB - 4 KiB.
>>
>> xe sets that limit to 2 GiB - 4 KiB, because with larger segments the
>> padding that iommu_dma_map_sg() adds for the segment boundary can
>> overflow the 32-bit sg->length. Its dma-buf exports of system memory
>> BOs did not get the limit, and a second GPU behind an IOMMU failed to
>> import BOs larger than 4 GiB. A pending xe fix builds that sg table
>> itself [1].
>>
>> Use the smaller of the two limits, min_not_zero() of
>> dma_max_mapping_size() and dma_get_max_seg_size(), as suggested for
>> the same code in videobuf2 [2].
>>
>> Drivers that do not call dma_set_max_seg_size() get the default limit
>> of 64 KiB, which is also the PCI default, so their exported sg tables
>> can have more and smaller segments than before.
> 
> Yeah that is clearly a no-go.
TBH, for the regularity with which this seems to come up, if we don't
anticipate any real DRM device having the DMA limitations of a 1990s ATA
controller, I wonder whether we shouldn't just do something like the
below...

Cheers,
Robin.


diff --git a/drivers/gpu/drm/drm_drv.c b/drivers/gpu/drm/drm_drv.c
index 0cdc606af8d1..d52be252fc31 100644
--- a/drivers/gpu/drm/drm_drv.c
+++ b/drivers/gpu/drm/drm_drv.c
@@ -29,6 +29,7 @@
  #include <linux/bitops.h>
  #include <linux/cgroup_dmem.h>
  #include <linux/debugfs.h>
+#include <linux/dma-mapping.h>
  #include <linux/export.h>
  #include <linux/fs.h>
  #include <linux/module.h>
@@ -1055,6 +1056,22 @@ static void remove_compat_control_link(struct drm_device *dev)
  	kfree(name);
  }
  
+/* Drivers forgetting to set max_seg_size is a common issue */
+static void drm_dev_check_dma_parms(struct device *dev)
+{
+	size_t sz;
+
+	if (!dev->dma_parms || dma_get_max_seg_size(dev) != SZ_64K)
+		return;
+
+	sz = rounddown_pow_of_two(dma_get_seg_boundary(dev));
+	if (sz == SZ_64K)
+		return;
+
+	dma_set_max_seg_size(dev, sz);
+	dev_warn(dev, "max_seg_size apparently not set by driver; adjusted to %zu\n", sz);
+}
+
  /**
   * drm_dev_register - Register DRM device
   * @dev: Device to register
@@ -1126,6 +1143,8 @@ int drm_dev_register(struct drm_device *dev, unsigned long flags)
  	drm_panic_register(dev);
  	drm_client_sysrq_register(dev);
  
+	drm_dev_check_dma_parms(dev->dev);
+
  	DRM_INFO("Initialized %s %d.%d.%d for %s on minor %d\n",
  		 driver->name, driver->major, driver->minor,
  		 driver->patchlevel,

