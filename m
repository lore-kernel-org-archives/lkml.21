Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598470;
	b=ulRcfaWczPaDEHQav+ylemcRrHzhkuHCDdyabIk3iJdU/SkkKuZWcJfOnFK+k0EA6FrK
	 +Dyw4CGHp0VrLVvx/ljuu7dcC+4ulMQe6Xk9zRYQG3Cc+Ona1Mc9ueACkiCidU3Ms2A9X
	 aQUeo5ljv7YKQuwzCe+tCzdchrR/LcYaIcZ1qjZJRAzv/h0rcknrkgEgIkoDJZyaQQnJC
	 dr7eYIeUUPC1YybLvw5MsaAhIX6ZMRXqssNC9SlQWFYharNRyYsnmrAbFMNFkrd3D4PwQ
	 LQVMl6vs5nD6m+L0vnhjWBHz6GX3i0QeAi5GPYCdNGw0X7KhqodIoAM0HoWD2IMDDlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598470;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=KN2DMbCYnYrs6ClC/K+2k/AqFN65/qiL6E9tyYPaADg=;
	b=1Q3ptAScfMyhDE5r2qcvGy6iOfzUwLJk4mg/rdM6QOU+mxYsrIOQ6U717G4VgzdsN0Mj
	 XgzE2T0j7rfGjInxRklyVwnaFYlFluZugngIc59enPYVxpVijZqovh/fTAHcJZtv4OZAL
	 Tef7+lX2oK61WcDu5zVe+E6/q9SGhZZgXV2A5usg1g5t/uIHlRHL72PK6uLIodWdIbT7L
	 yBpJTrSudr8EBGE4r7Pau+bKBVqhd09g8GdV8zbMXvjad+Hrta91ilWN9/luJ9RMmkS3V
	 0poCnWzG09ea9lSsD12FNcxxQIm2BrD6c8i8ooETWyF2E5JGXAsJR+d3fM5VtOo3iAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ab0w9+dX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6A3E606A691
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A3E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ab0w9+dX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 83DD81AC1
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:54:18 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id F20213F86F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797598461; bh=hn1AQ7UlBozQ3gdo4vLHreat7Me/V84HsWjzD/xPn+4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ab0w9+dXnNot6KXCeEO3GGMLw6hcb3abnOzQFhtrkJNDzuP3ccbIkIMrUvMeURA1M
	 gh7ak7K24NqhSn9+pyWgFtRHmNkOsrRz3bB+nzrFWdqi03Evw4bxOwqUeOIvavVQ7H
	 UUI8U1Mn6F7WAwFhk7y8YyJpzzu8N+rpnnOKRrRM=
Date: Fri, 18 Dec 2026 12:53:59 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Cunyuan Liu <cunyuan.liu@cixtech.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
	fugang.duan@cixtech.com, daniel.almeida@collabora.com,
	aliceryhl@google.com, p.zabel@pengutronix.de, daniel@fooishbar.org,
	akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com
Subject: Re: [PATCH v6 0/5] Add initial Mali GPU support for CIX Sky1
Message-ID: <ayUs546xRPkxUBbM@e142607>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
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
In-Reply-To: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>

On Fri, Dec 18, 2026 at 07:32:40PM +0800, Cunyuan Liu wrote:
> This series adds initial support for the Mali GPU on CIX Sky1 and
> enables it on the Radxa Orion O6 board.
> 
> The series is based on drm-misc-next (commit 215a33db8347).
> 
> The GPU requires an external reset before the driver accesses the
> hardware. Add optional reset support to Panthor to perform this
> reset after enabling clocks in panthor_device_resume().
> 
> This initial version keeps the PM firmware default clock settings and
> disables devfreq via struct panthor_soc_data. It does not read firmware
> OPPs or request a performance level. The clocks remain provided by
> SCMI. On the tested board, the core clock is 1000 MHz. No devfreq
> governor or GPU cooling device is registered in this configuration.
> 
> On Sky1, devices on the MMHUB bus (such as the display controller)
> cannot access the system-level cache (SLC). Without special handling,
> GPU display output is corrupted. Following Will Deacon's feedback on v4,
> drop the io-pgtable-arm PBHA patch and instead disable system-level
> cache allocation inside Panthor for Sky1:
>   - Add sysc_never_alloc to struct panthor_soc_data and enable it
>     for cix,sky1-mali.
>   - Program all SYSC_ALLOC registers to NEVER_ALLOC before L2 power-on
>     in panthor_gpu_l2_power_on(), keeping GPU L2 caching enabled while
>     avoiding SLC allocation.
> 
> With the arm,sysc-alloc property removed from DT, the Sky1 binding
> patch matches v2 again and Conor Dooley's Acked-by is restored.
> 
> The series contains five patches:
> [1/5] drm/panthor: Add optional external reset support
> [2/5] drm/panthor: Support disabling system cache allocation
> [3/5] dt-bindings: gpu: Add CIX Sky1 Mali support
> [4/5] drm/panthor: Add CIX Sky1 compatible
> [5/5] arm64: dts: cix: Add GPU support for Sky1 Orion O6

Pushed the whole series to drm-misc-next.

Best regards,
Liviu

> 
> Tested on Radxa Orion O6:
>   - Driver probe and offscreen rendering with pixel readback
>   - SYSC_ALLOC register readback (0x22222222 across SYSC_ALLOC0..7)
>   - kmscube and glmark2 at 1080p (using local Komeda display support)
>   - Runtime suspend and resume (including post-resume SYSC_ALLOC check)
> 
> Changes in v6:
>   - Address Liviu Dudau's review comments on patch 2/5:
>     - Rename sysc_alloc_disabled to sysc_never_alloc and sync patch 4/5.
>     - Move GPU_SYSC_ALLOC_COUNT before GPU_SYSC_ALLOC(n) and drop extra
>       spacing after #define.
>     - Drop drm_err_once() and <drm/drm_print.h> from panthor_hw.h.
>   - Collect Reviewed-by tags from Liviu Dudau on patches 1, 2 and 4.
> 
> Changes in v5:
>   - Drop the io-pgtable-arm PBHA patch and PBHA PTE tagging following
>     Will Deacon's feedback on v4.
>   - Configure all SYSC_ALLOC registers to NEVER_ALLOC before L2
>     power-on when sysc_alloc_disabled is set in struct panthor_soc_data
>     (enabled for cix,sky1-mali).
>   - Apply the optional external reset on every panthor_device_resume()
>     instead of only during initial probe, so the GPU recovers cleanly
>     across system suspend/resume.
> 
> Changes in v4:
>   - Rebase onto drm-misc-next and use devfreq_disabled in
>     panthor_soc_data instead of the v3 no-OPP fallback patch.
>   - Drop the arm,sysc-alloc DT binding and SYSC_ALLOC policy register
>     support.
>   - Add PBHA support to io-pgtable-arm and bypass the SLC for imported
>     dma-bufs on Sky1 via SYSC_PBHA_OVERRIDE3 and PBHA=15.
>   - Restore the v2 Sky1 dt-bindings patch and Conor Dooley's Acked-by.
> 
> Changes in v3:
>   - Split optional reset, no-OPP operation and system-cache support into
>     separate patches, as suggested by Liviu Dudau.
>   - Move system-cache policies to DT and use separate read/write values,
>     as suggested by Liviu Dudau and Daniel Stone.
>   - Drop Conor Dooley's Acked-by because the Sky1 binding added
>     arm,sysc-alloc.
> 
> Changes in v2:
>   - Use devm_reset_control_get_optional_exclusive() unconditionally,
>     remove the redundant NULL check before reset_control_reset(), and
>     drop needs_external_reset, as suggested by Philipp Zabel.
>   - Add Conor Dooley's Acked-by to the then-unchanged binding patch.
> 
> Link to v5:
> https://lore.kernel.org/all/20261216123226.1848422-1-cunyuan.liu@cixtech.com/
> Link to v4:
> https://lore.kernel.org/all/20261208094420.1363742-1-cunyuan.liu@cixtech.com/
> Link to v3:
> https://lore.kernel.org/all/20261119123850.2994625-1-cunyuan.liu@cixtech.com/
> Link to v2:
> https://lore.kernel.org/all/20261109120902.125242-1-cunyuan.liu@cixtech.com/
> Link to v1:
> https://lore.kernel.org/all/20261106104735.1651267-1-cunyuan.liu@cixtech.com/
> 
> 
> Best regards,
> Cunyuan
> 
> Cunyuan Liu (5):
>   drm/panthor: Add optional external reset support
>   drm/panthor: Support disabling system cache allocation
>   dt-bindings: gpu: Add CIX Sky1 Mali support
>   drm/panthor: Add CIX Sky1 compatible
>   arm64: dts: cix: Add GPU support for Sky1 Orion O6
> 
>  .../bindings/gpu/arm,mali-valhall-csf.yaml    | 51 +++++++++++++++++++
>  arch/arm64/boot/dts/cix/sky1-orion-o6.dts     |  4 ++
>  arch/arm64/boot/dts/cix/sky1.dtsi             | 16 ++++++
>  drivers/gpu/drm/panthor/panthor_device.c      | 11 ++++
>  drivers/gpu/drm/panthor/panthor_device.h      | 11 ++++
>  drivers/gpu/drm/panthor/panthor_drv.c         |  6 +++
>  drivers/gpu/drm/panthor/panthor_gpu.c         | 15 ++++++
>  drivers/gpu/drm/panthor/panthor_gpu_regs.h    | 12 +++++
>  drivers/gpu/drm/panthor/panthor_hw.h          | 23 +++++++++
>  9 files changed, 149 insertions(+)
> 
> 
> base-commit: 215a33db83473a5e9826301b7648084d1568092d
> -- 
> 2.53.0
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
