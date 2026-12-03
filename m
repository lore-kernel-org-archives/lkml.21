Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311484;
	b=xPq1LygQfLvAGenN82JsOZg5EMyx4VIUf/Ugctblj2Tc9BL7fJfTF3JMnGbWBvwYy6wC
	 mPYB15xfg8TGtFBAsi5qBlTPwZCtJ7JR00Fi1EgJb0TDNpDIfMMVtOcrXct/zdV+boL+s
	 YkxydMIg8NO5HlyTgC5r0jgXqyvUHZ8mK/UDZJD1IaGhzyU5Kd0flbIf2v/iCtVi+eYYT
	 /WRN++n6nB6bcC+qP8XHFeKrC3Whr5eqRXPGPusGRf1KCKc8NHvKaNW9RrQmOke87w1gL
	 QHUp80QbsPSWVQ8vFn3/YfK6kVrQkoHlAPEA+LMuNYV4OYCBM7tDS8eQjsMdS6/uBgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311484;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=LTiyctMyL/jSpm7kflSwmmanm4lEoIMjHdAe+As0v0c=;
	b=fT24IX9tH4WOAZqWaktgbJkoKHLWYk74Dk00LAsjW39orp8dU9KnQUEnUIsJEigUhNgf
	 m0hVjfy1F3brDhWMws3Op8Hy+TX9nu6ikbnYCFBAt7mQoASeIWl71iubpJMNnElmsXZMv
	 XHj9i2ytbiN4lf9xl50xNBg3f55MfBV6ACfSj+VnwosmYak4pKSl+OPQi1Tvc8yMNQtuD
	 jjbrJnshfnyQDyBDI5SvnhXly3LBrPk37Mq3GBQnbw4QAfg+hqbPvRhGOA6T4iwqKpLMR
	 jI03AXGChbTbrmBios1KNfHWc4f75kCmaiZk22kZe1yIAu6qcC/vxOTy5Wzv5CZhggg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qcKdLdca;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C606606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C606606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qcKdLdca
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B337714BF
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:24:40 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 53F6A3F7D8
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796311483; bh=ur9ztxi0AbPBSclMo8AQUXiym4ObBrmPZRB9aSZStbk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=qcKdLdca+rwn5tBmb0MUGdKMoE3pHi+JSYF6W1mZT5bFcKlkjD5wugjJZ/nCpW9ej
	 RojrmHY6BBGeZX6UCH6602jl15ggv5ofscgSuFLIlqViYgg6JwPy65k1FjjczEN1cU
	 91TXdZ1IxsW/rhknyHi2S9QgVdXwDtnUOTezYFI8=
Date: Thu, 3 Dec 2026 15:24:38 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Karunika Choo <karunika.choo@arm.com>
Cc: dri-devel@lists.freedesktop.org, nd@arm.com,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/9] drm/panthor: Add initial Mali v15 support
Message-ID: <axGJtkVXnUJ8MXhp@e142607>
References: <20261124161952.1053586-1-karunika.choo@arm.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261124161952.1053586-1-karunika.choo@arm.com>

On Tue, Nov 24, 2026 at 04:19:38PM +0000, Karunika Choo wrote:
> This series extracts the initial hardware support from the previously
> posted Mali v15 virtualization series. The remaining virtualization
> support will follow separately.
> 
> v5:
> - Collect R-bs from Boris.
> - Removed unused DT properties.
> - Link to v4: https://lore.kernel.org/all/20261119154604.2519184-1-karunika.choo@arm.com/

Pushed to drm-misc-next.

Best regards,
Liviu


> v4:
> - Collect R-bs from Liviu and Boris
> - Squashed 64-bit GPU_ID decoding [PATCH v3 05/10] into v15 enablement
>   [PATCH v3 09/10].
> - Defined devfreq_disabled flag panthor_soc_data to disable devfreq
>   if it is set.
> - Link to v3: https://lore.kernel.org/all/20261118175332.519657-1-karunika.choo@arm.com/
> v3:
> - Split out the initial Mali v15 support into a standalone series,
>   leaving virtualization and arbitration support for a follow-up.
> - Rebased on drm-misc-next (fb191ef626555)
> - Drop the $nodename constraint from the AM GPU binding.
> - Require the arm,zena-css-mali integration compatible followed by
>   the arm,mali-gen5-am fallback.
> - Update the binding example to use the new compatible, three-cell
>   interrupt specifiers, and a single GPU clock.
> - Omit drm-maxfreq-panthor from fdinfo when the maximum frequency
>   is unknown, as on AM systems without an OPP table.
> - Fix the missing blank line after declarations in GPU_ID decoding.
> - Link to v2: https://lore.kernel.org/all/20261110153907.3241978-1-karunika.choo@arm.com/
> 
> Kind regards,
> Karunika
> 
> Karunika Choo (9):
>   drm/panthor: Ignore -EOPNOTSUPP for shader-present nvmem lookup
>   drm/panthor: Rename neural accelerator feature macro to NX
>   drm/panthor: Move register access helpers out of panthor_device.h
>   drm/panthor: Parse and store GPU_ID fields
>   drm/panthor: Move register base offsets to the HW description
>   drm/panthor: Derive MMU AS register addresses from base and stride
>   drm/panthor: Skip devfreq when explicitly disabled
>   dt-bindings: gpu: mali-gen5-am: Add Mali 5th-Gen AM schema
>   drm/panthor: Add Mali v15 hardware support
> 
>  .../bindings/gpu/arm,mali-gen5-am.yaml        |  63 ++++++
>  MAINTAINERS                                   |   1 +
>  drivers/gpu/drm/panthor/panthor_devfreq.c     |   9 +-
>  drivers/gpu/drm/panthor/panthor_device.h      | 105 +++------
>  drivers/gpu/drm/panthor/panthor_device_io.h   |  84 ++++++++
>  drivers/gpu/drm/panthor/panthor_drv.c         |  14 +-
>  drivers/gpu/drm/panthor/panthor_fw.c          |   7 +-
>  drivers/gpu/drm/panthor/panthor_fw_regs.h     |   2 -
>  drivers/gpu/drm/panthor/panthor_gpu.c         |   9 +-
>  .../drm/panthor/panthor_gpu_discover_regs.h   |  42 ++++
>  drivers/gpu/drm/panthor/panthor_gpu_regs.h    |   4 +-
>  drivers/gpu/drm/panthor/panthor_heap.c        |   3 +-
>  drivers/gpu/drm/panthor/panthor_hw.c          | 202 ++++++++++++++++--
>  drivers/gpu/drm/panthor/panthor_hw.h          |  61 +++++-
>  drivers/gpu/drm/panthor/panthor_mmu.c         |  47 ++--
>  drivers/gpu/drm/panthor/panthor_mmu_regs.h    |  23 +-
>  drivers/gpu/drm/panthor/panthor_pwr.c         |   2 +-
>  drivers/gpu/drm/panthor/panthor_pwr_regs.h    |   2 -
>  include/uapi/drm/panthor_drm.h                |  23 +-
>  19 files changed, 554 insertions(+), 149 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/gpu/arm,mali-gen5-am.yaml
>  create mode 100644 drivers/gpu/drm/panthor/panthor_device_io.h
>  create mode 100644 drivers/gpu/drm/panthor/panthor_gpu_discover_regs.h
> 
> --
> 2.43.0
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
