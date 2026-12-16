Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386669;
	b=zGQsKxSVfLg9Tc6Pd6Vy3c8lWberoAoOn/cCf6g5J5XM3hZWtoQgZ9NHG1X55KvvwBrp
	 9xqnmxwgyTqER+xxUIPi8H2qji0z45fnVj23JJVFhxm+sxHZwXQ15m7ZfOi8iiC0vaYw/
	 lDUZMuoNS79Gt0AYOfjzhnbOLqS/CTWaUiGxL/F3nwPHZOXvoxN6eV3YrPkNQz4uV+pSY
	 wKutB8FUZNXtE95hofbKHsTTT0K5YYp41PQvppCtfRLBPK7lTwoZCf/CIkqGJr1+W7kxg
	 FuX9vBCRyQKHAEmA+cH5fWcitShwE2NESc4zrL5vfICY4YasQOXSzs5HvnuE2lktoJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386669;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=DZyp+eF025i+3LrFsBIP9TRzcxul+lhcruZdeWCv+t0=;
	b=nN/vZ8eBUXzKjO2vlMccpzbzj388UntMtRKlGsn/k1+K9MOkq1loetgnUWNSkW+Q+GdE
	 iEj/1Ln8xmZcB7/aWMgYAVzXns3WiHKKF1BnXRuVmAeazAYLnBix83UmAPj+ltK/eU8aY
	 VpyzvY9CpNp8rA5wBkFFw/SbL0V5nqskIZg01RWzrLQfJ5GRgDdIPrVHwf/Aj9Ml3Btwn
	 2WXrSpPWUU7L0dbtZP7L9mOUbaZ+e9Xzc9XSTUwAGOPEAJX+8I3eH5mWrP6HGx7N3DyWd
	 evhuVohO4gTCzlLkBiZso1tdsrnS+HpgWps4ig/+3eXv002q+nb6aESqeYeUDVNFK4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=M3QCVOk+;
	arc=none smtp.remote-ip=160.236.53.153
Received: from mail-m16023653153.xmail.ntesmail.com (mail-m16023653153.xmail.ntesmail.com [160.236.53.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B549606A31D;
	Wed, 16 Dec 2026 02:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B549606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=M3QCVOk+
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 711368943;
	Wed, 16 Dec 2026 10:04:15 +0800 (GMT+08:00)
Message-ID: <f1ebcf51-8b76-473d-8a75-16c5bbad7079@rock-chips.com>
Date: Wed, 16 Dec 2026 10:04:13 +0800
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
Subject: Re: [PATCH 00/15] RK3568 NPU support for the rocket accelerator (RFC
 v5)
To: MidG971 <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, tomeu@tomeuvizoso.net, heiko@sntech.de,
 ogabbay@kernel.org, joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org
References: <20261215104332.1959585-1-midgy971@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa27c97d67603a7kunm9941a2ed8c2c6b
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSx1IVh8fSB8aTBpDGkMaTVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=M3QCVOk+NMLZu2WZ2w17dR3QfgnGS+++mrhCuL7e9FMzFKQ9W7xRUmGMPqn3o3CuMY8sISvfeA42RVVaCRKK1xlaKgNE++3IOwKfQW/wpjQ/V31Stxj/JPRqQNBUuHRODqU9ePUIlRT9dCyyZXzBH8rGqlokJEKNXYwiejPj32I=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=DZyp+eF025i+3LrFsBIP9TRzcxul+lhcruZdeWCv+t0=;
	h=date:mime-version:subject:message-id:from;

Hi,

On 12/15/2026 6:43 PM, MidG971 wrote:
> From: Midgy BALON <midgy971@gmail.com>
> 
> RFC v5: RK3568 support for the mainline rocket accel driver, on top of
> v7.4-rc4. Tested on a Radxa ROCK 3B (RK3568, 8 GiB) with Mesa Teflon
> (gahingwoo's rk356x-teflon branch): conv2d-cal int8 matches CPU with
> maxdiff=1 (stable across runs) and MobileNetV1 int8 classifies cat.bmp
> with top1 match, maxdiff=1, exact=99.2%.
> 
> Patches 1-5 are the generic teardown fixes (also posted separately as
> Arun Iyengar's accel/rocket v4 series). 6-8 add the DT nodes, 9-10 are
> Jiaxing Hu's two fixes (command-stream scale=1, no probe-time 1 GHz
> clock kick) with his Co-developed-by. 11-12 fix the NPU MMU compatible
> and power the NPU power domain on ROCK 3B. 13-14 are the 8 GiB fixes
> found while testing on the 8 GiB ROCK 3B: the RK3568 NPU AXI master and
> MMU page walker are 32-bit, so both GEM pages and IOMMU page tables
> must stay below 4 GiB. Patch 15 is Jiaxing Hu's submit error
> propagation (from Armbian build PR #11860), kept with him as author;
> his rate-change quiesce patch from the same PR targets rocket_devfreq,
> which does not exist in the v7.4-rc4 base, so it is not included.
> 
> Known issue: a WARN_ON in rk_iommu_domain_free fires from
> rocket_postclose when the last file closes with the domain still
> attached (harmless, output unaffected).
> 
> Tooling disclosure (per Documentation/process/generated-content.rst):
> portions of this series authored by the submitter (notably the code and
> changelogs of patches 1-8 and 11-14) were drafted with AI assistance
> (Mistral Vibe), then reviewed, modified and verified by the author
> on a ROCK 3B board as described above; patches 9, 10 and 15
> are Jiaxing Hu's own work. All Signed-off-by tags are the human
> authors'. Testing: conv2d-cal int8 maxdiff=1 (3/3 runs) and
> MobileNetV1 int8 top1 match on the board; series builds clean on
> v7.4-rc4 (aarch64).
> 
> Jiaxing Hu (1):
>   accel: rocket: Return the error when a job of a submit fails
> 
> Midgy BALON (14):
>   accel: rocket: Introduce per-SoC rocket_soc_data
>   accel: rocket: Derive DMA width and core count
>   accel: rocket: Add RK3568 SoC support
>   accel: rocket: Reset the NPU before detaching
>   accel: rocket: Keep the IOMMU domain attached across jobs
>   dt-bindings: npu: rockchip,rk3588-rknn-core: Add
>   arm64: dts: rockchip: rk356x: Add the NPU and
>   arm64: dts: rockchip: rk3568-rock-3b: Enable the
>   accel: rocket: Count the RK3568 command stream in single entries
>   accel: rocket: Do not kick the RK3568 NPU clock to 1 GHz at probe
>   arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the
>     NPU MMU
>   arm64: dts: rockchip: rk3568-rock-3b: power the NPU power domain
>   accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
>   iommu: rockchip: Use a 32-bit DMA mask for RK3568 v2 IOMMUs

It appears that these titles are corrupted...

Additionally, please consider ordering and splitting your patches
appropriately so that people from multiple subsystems can review them.

> 
>  .../npu/rockchip,rk3588-rknn-core.yaml        | 27 +++++++++-
>  .../boot/dts/rockchip/rk3568-rock-3b.dts      | 24 ++++++++-
>  arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 38 +++++++++++++
>  drivers/accel/rocket/rocket_core.c            | 20 ++++++-
>  drivers/accel/rocket/rocket_core.h            | 20 +++++++
>  drivers/accel/rocket/rocket_device.c          | 16 ++----
>  drivers/accel/rocket/rocket_device.h          |  3 +-
>  drivers/accel/rocket/rocket_drv.c             | 28 +++++++++-
>  drivers/accel/rocket/rocket_gem.c             | 17 ++++++
>  drivers/accel/rocket/rocket_job.c             | 53 +++++++++++++++----
>  drivers/iommu/rockchip-iommu.c                | 25 +++++++++
>  11 files changed, 242 insertions(+), 29 deletions(-)
> 

-- 
Best, 
Chaoyi
