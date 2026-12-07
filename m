Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660452;
	b=t5q+Pe1kq267E6qTPgrSnxLdvlc0pOocdU/8oeJIoPfXEHHL3nNKE9AhK7AV8r3/+RBi
	 fNbYsbJGrK6Ed5y86fh6SZfIqpDglndnxVMSCAkK331FYx33n+pPVoGchbAzKvqkssMWV
	 s2H/uxKuZnNIzlfC4TKk6odRgtmuBvGQ7d6U7cf1NdhhpA8TslpfMYAwRSs+m10vYEYei
	 yfikrPu9MERlPUJDdp2oLkNqO6mWjRvwVq+MhIdRi8h/2thYF0HvefcoUWfAg5QN80+kK
	 Gxo/795kziteKiKGss5nqgOX3qdhsIXwgexfIy3JVwJ7CFfU+kLUUPAfRNiyBu9lTHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660452;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp;
	bh=ifWJlSgCfo2R+Ij8/jLNu1BhLLssCgS/tU0aftq4MGI=;
	b=EG96g1Vg98LWTth0JSscRQb0gBxiz2nk9GbbrID5WqppbXj8DBDOi2hxD7ai+nmeAkeK
	 juuvoSBidXW5w5C0Ko14Fgjz4R9mwnaX3bxRZgIE7u/QGaQv3c/TJ7lxZ68yz61kSDpFl
	 LqpYr6E3xDI82hbjIizi/KKCgLAXZMOhRiRYbj1oNgBueVQHFsCaRw3OrUaVORBZbsTRD
	 +oQ5+CbK00E7gXN6onnvBpyVK0Gb0iz1kw+FTzbs4EneNehzsaRbtrSEcmUT9iwyU+tEN
	 6AJeWGTHcCbip/F8zF0vDalI37hrdXvdPsYgQDmlxSmoAzgZMxjhl0/Hi7flSYHTl1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=D9EKmtx2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0BC4606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0BC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=D9EKmtx2
ARC-Seal: i=1; a=rsa-sha256; t=1796660428; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=kVbU1Xhc5GoI0TVDtjemyJZ98zqJogtblR8qKQx+xFkyBvXvTyWieoEulftfC4/EKGAboqjAmmCNOZTQUizt6MURFMsQTxXUbaPSN5smDA4cIaynAaT2TO4oby93/lQRvA195w2oWIi2o6SkdTR6g046yqge4r1/j2gOuV4EPxI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796660428; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ifWJlSgCfo2R+Ij8/jLNu1BhLLssCgS/tU0aftq4MGI=; 
	b=HfrtUOZG4JilqVJmczbGQdaxlmLfXC+6IM2SJm8S4fdVv9f50szxOIZYgkWcaEYL3w2GTDvDB63OIdhs6TjA6Lh7zFtmCohgpMAi8DYKUB+vvwaEGa59E++VmGiTLup9XZoipjDYpx9xIwvJUdPSBOPo5/ksc5jhpBReYm3Tsss=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.larumbe@collabora.com;
	dmarc=pass header.from=<adrian.larumbe@collabora.com>
DKIM-Signature: a=rsa-sha256; b=D9EKmtx2WjJVisH3VZZsgfq4trKYyxhM96Gk8+jYPbEOfYkHzRW/JumghfhJ8rFJr4Lvp4U0mcDzwkuHMnfcLK5e0bqQFztT3fCbD3oL+lS5loVq0gZWHBlYNCF0FQgxqv+nei1VG/V+Fx1X2b0GZHnYsRG7x2YGBwt348JfVtw=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=ifWJlSgCfo2R+Ij8/jLNu1BhLLssCgS/tU0aftq4MGI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796660425399368.05243584178663;
	Mon, 7 Dec 2026 08:20:25 -0800 (PST)
Date: Mon, 7 Dec 2026 16:20:20 +0000
From: =?utf-8?Q?Adri=C3=A1n?= Larumbe <adrian.larumbe@collabora.com>
To: iav@iav.lv
Cc: Boris Brezillon <boris.brezillon@collabora.com>, 
	Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Heiko Stuebner <heiko@sntech.de>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	Daniel Stone <daniel@fooishbar.org>
Subject: Re: [PATCH v3] drm/panfrost: Enable GPU_PM_RT for RK3399
Message-ID: <axbctt5FThI07pJd@sobremesa>
References: <20261123-panfrost-rk3399-pm-rt-v3-1-04c7c58d1140@iav.lv>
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
In-Reply-To: <20261123-panfrost-rk3399-pm-rt-v3-1-04c7c58d1140@iav.lv>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.651.51

Pushed to drm-misc-next.

On 23.11.2026 17:33, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
> 
> The RK3399 Mali-T860 matches arm,mali-t860 and gets default_data, so
> panfrost enables aclk_gpu at probe and keeps it enabled until unbind;
> runtime suspend powers the GPU off but leaves the clock on.
> 
> On ROCK Pi 4A restore from hibernation hangs in genpd_restore_noirq()
> of the GPU when the hibernated kernel had panfrost bound and the
> kernel that loads the image does not. There clk_disable_unused()
> gates aclk_gpu, while the restored image still holds an enable count
> on it, so powering the GPU domain back on does not ungate the clock.
> With the clock gated in runtime suspend, as on the Allwinner H616 and
> the Renesas RZ/G3L and RZ/G3E, restore completes.
> 
> Match rockchip,rk3399-mali to default_pm_rt_data, which differs from
> default_data only in GPU_PM_RT.
> 
> Reviewed-by: Steven Price <steven.price@arm.com>
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> Tested on ROCK Pi 4A, drm-misc-next c408466a4dfa with the rkvdec fix [1]
> applied: hibernation restores 9 of 9 with this patch (3 with an HDMI
> mode held, 3 right after glmark2-es2-drm, 3 idle), and the GPU renders
> after restore. With the GPU node left with arm,mali-t860 only, restore
> hangs 2 of 2, in genpd_restore_noirq() of the GPU.
> [1] fixes the same kind of hang in rkvdec, which otherwise hits first;
> this patch applies and builds without it.
> 
> [1] https://lore.kernel.org/r/20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv
> 
> Changes in v3:
> - Retitle as Steven suggested, say what GPU_PM_RT changes
> - Add Steven's Reviewed-by, given on v1 (same code)
> - Link to v2: https://lore.kernel.org/r/20261122-panfrost-rk3399-pm-rt-v2-1-40f1791aa1a8@iav.lv
> 
> Changes in v2:
> - Name the SoCs that already use default_pm_rt_data
> - Say why restore hangs
> - Rebase onto drm-misc-next
> - Link to v1: https://lore.kernel.org/r/20261030-panfrost-rk3399-pm-rt-v1-1-e94437159a9d@iav.lv
> ---
>  drivers/gpu/drm/panfrost/panfrost_drv.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/panfrost/panfrost_drv.c b/drivers/gpu/drm/panfrost/panfrost_drv.c
> index eeda113037fe..91acfa13ef42 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_drv.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_drv.c
> @@ -983,6 +983,7 @@ static const struct of_device_id dt_match[] = {
>  	  .data = &amlogic_data, },
>  	{ .compatible = "renesas,r9a08g046-mali", .data = &default_pm_rt_data },
>  	{ .compatible = "renesas,r9a09g047-mali", .data = &default_pm_rt_data },
> +	{ .compatible = "rockchip,rk3399-mali", .data = &default_pm_rt_data },
>  	{ .compatible = "arm,mali-t604", .data = &default_data, },
>  	{ .compatible = "arm,mali-t624", .data = &default_data, },
>  	{ .compatible = "arm,mali-t628", .data = &default_data, },
> 
> ---
> base-commit: c408466a4dfaee4b12587e926c5b85e68c8b3c40
> change-id: 20261030-panfrost-rk3399-pm-rt-cea3fc1790d9
> 
> Best regards,
> -- 
> Igor Velkov <iav@iav.lv>
