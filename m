Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405697;
	b=5nRmPJSrLEndbax3lfgDdN1+mxIR1jrR/9M77wb7U2IS726u+kqNfhz/VnJEkPwzJCqB
	 i5khp0dSasrvnEQO1aDjUNd7lfWe6hGHEj69ivRpsNbtjsUHqUqGfgYvkdimDt9mv145S
	 R9BWBeY8cm8ae2KbTedJdWWso5Sx/HSLIxeGQWE2EIRqhPSzQhR5BAnBynHhclWwOAZk/
	 3EWpreq+4wh387LRm2ObI0uI3CIdXtOogTP7YGE1iwh/31Ey78wjy5L7Plp1l6wWymwq9
	 YTLYl86WbG3zr/ml611cLeTHvYL/6bmLKzDxfV10VXn7dIZMLeVz5nODMHmWgJsyGiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405697;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bG8C7Da0lH6zHb5kZH5JOFNbeUmR0qjuxiMTjiXK3Ok=;
	b=5UlINT6XUCtk19b0OnZp+Cglq/DVq3eKwkhwv1OldzjSrOpAFeHCmYYGAqMGZITeLjwI
	 r6/sYGSaHp5KAVyTGL9O9QSYD4qyXGODLTeVK++tycICUB1ZSbHDFIeDgkrJL2XPCxtpC
	 seVaF8GE5ZGa3QbGVlfAuucPm/ao3zKo4CIKrNNcJhkzjNb165mpLuJh0hMla4T36QV6v
	 TC5K6qwFn5U27qDydHx/A8WhVIK8PfPVtsfKEZhR8AOdyAlomBW7Xa6u2igcd9MIdjXTE
	 ukhDC//ma+2j3GlZi6q7mA8XNXy42vJDd5J6p24uoXnrGzcnExDBe4jBlfKmBiO5fhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YQzb0IJL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="nG12I/Io";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF6E606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF6E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YQzb0IJL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nG12I/Io
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796405696;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bG8C7Da0lH6zHb5kZH5JOFNbeUmR0qjuxiMTjiXK3Ok=;
	b=YQzb0IJLmQKx7gHBPC/E2iBpGj7s1c/8cRLbwI8XV2UkDsneVdEMvAf+sDnhvpDaFY/EY5
	FHuFhcpRkc8PLLQThbhnFPaT55gwSJ4T8xWUvKQLLz9xuvU4mcHzAGorTeL3Ae+lLQ/LIs
	vJOwcDlJ1+tNkFmUPYr5L/iCqKjNpms=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-619-CiB6QujGOhCsLV4AqiHhzg-1; Fri, 4 Dec 2026 17:34:54 +0000
X-MC-Unique: CiB6QujGOhCsLV4AqiHhzg-1
X-Mimecast-MFC-AGG-ID: CiB6QujGOhCsLV4AqiHhzg_1796405693
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4ba01393800so7901245e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796405693; x=1797010493; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bG8C7Da0lH6zHb5kZH5JOFNbeUmR0qjuxiMTjiXK3Ok=;
        b=nG12I/IoVcxIroWsEYF6/bprIVXB7YK/CmlKAd+UNuIk0ZbpOWsSFbrtOse2aiYNRV
         /4ADkyYui+VsYBG62fGFxMtU7JIAq1CsyxUHHVJHl8wBxkZTqMkkjp7ZOEd8CH96/Nx6
         XeM6CTf6Ak2cY0owKhrvRI1f5ZLLO5T9iYdGst2t+p2Kga162bSD4kgiERS8Q4zSJsv8
         j10bguB6PJGRwcSO2ljh5FNGeM1Q9QNnpc2RGIpjhodzLYqBVelD9KoewT3TZSo3inoT
         QpQvdk5lmlN9qWelUyNlqcMDmBskl7gJNXJWYNhU85hCTJ96zSa4SWjyyUyPgBy7DfuX
         HxtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405693; x=1797010493;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bG8C7Da0lH6zHb5kZH5JOFNbeUmR0qjuxiMTjiXK3Ok=;
        b=F+fi1tvYTSAeshg4YAfOeeTPQAuQMnOF5666eNaSFba3WzDxvMKbucspTQGSh7eqIy
         B8iaG6dm18UeWo+nZE+/1UJsHzOHLK/x5xgOrX5sRbhUaD/oK/9Y2SvtvkGpRrJlcGjR
         g0aMvTiR9ojyfkJngGjwSm9kNPMQM6AjODxu8kYFY6zJEYhl3IxgebbB5DXrcK4dtAiF
         KKp0w2268WX7pODESauyC4wJIKGOD6j+psvLOxBsfu8LuFVjPw3+7sFydZUuPzZWgjBo
         VBvz4Cq2tdNG12XveV5j1HIqKhiUlz9tuyUgYiAthdaJ+/vjAP33i+vYAfgLweOeFYHD
         Eqpw==
X-Forwarded-Encrypted: i=1; AL+hErFFlt123oPcz7xu3MRzLmlzMU8xIknHOOCPny3YPWL1xiEQQ2fUmTMQCyb1ZqcVpbcmqecGvdz9bKrzGWQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/s+8tqZG6GuGppjdF2LWq7p5sLCkU/T5IG/UdmLPdQ3XaXn3ab
	EF+SG5aotwwRNWC5GYK75SlpTL2A3xVh6X4H4hip/W6Suf/2MDfRVTHNABOaiNqhka+mkHuifVE
	x//eXceTyHSq1o9judLEVh33We4FloxisLHixXZ0HmeN/JvDxDjGdJp1ngwP20evOaA==
X-Gm-Gg: AZFdTZeRzTwIgyKWIuonQ3DTPY+gJ3Tx3KeQ+2mUwlvcINJyL7zk5PVsqf7A/llt1Qn
	gba2EatSsosV/qb5N9Nrezk6CSx5Ha02DwDeBWihQovBMRVGjXCxuYVNEwKIcf72L4ZNXpWRAAx
	Qezs8F3EcVb2TRzm6EqHBGFkF3qML+BoS1JDw3YL3V/Z3UwRCTqu40wyqZCom3QxZIUcaJr6hs4
	G8EuF2wnRp2j4iK3xi5m/c3/ARSM0iquuegBNRIc863aHeA8YiGFckPpLHrV0hPXO1zkoLLMSx6
	t6VlfNm0dntNeaSGQ0fx/hlw/jOpfSM5yw2VQNb5hSnF6jsQ2pTXzfbV7TEI3WPwn4w0P3mOocn
	1VbSOOw11Z9uQchGul93hZcGew/6v2/bqs2IbaGwHXoq6Qs3rdrKaltsA2hrHFaGjVoUgH9bLOn
	jb+tLl8ADjq7Fv+rg3o/2cHlwRLi8L0BTnW75lLnK76Fc=
X-Received: by 2002:a05:600c:4712:b0:4bb:e561:ddb6 with SMTP id 5b1f17b1804b1-4bbeb8bcf78mr59659125e9.6.1796405693151;
        Fri, 04 Dec 2026 09:34:53 -0800 (PST)
X-Received: by 2002:a05:600c:4712:b0:4bb:e561:ddb6 with SMTP id 5b1f17b1804b1-4bbeb8bcf78mr59658175e9.6.1796405692659;
        Fri, 04 Dec 2026 09:34:52 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm183092195e9.13.2026.12.04.09.34.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:34:52 -0800 (PST)
Message-ID: <a468f149-fa46-48a1-9d90-07533793d9a5@redhat.com>
Date: Fri, 4 Dec 2026 18:34:48 +0100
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
Subject: Re: linux-next: manual merge of the drm tree with the drm-fixes tree
To: Mark Brown <broonie@kernel.org>, Dave Airlie <airlied@redhat.com>,
 DRI <dri-devel@lists.freedesktop.org>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 Alexey Minnekhanov <alexeymin@minlexx.ru>,
 Alistair Popple <apopple@nvidia.com>, Aric Cyr <Aric.Cyr@amd.com>,
 Arnd Bergmann <arnd@arndb.de>, Badal Nilawar <badal.nilawar@intel.com>,
 Bob Zhou <Bob.Zhou@amd.com>, Bommu Krishnaiah <krishnaiah.bommu@intel.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Christoph Berliner <caberliner@gmail.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Daniel Charles <daniel.charles@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Davey Hughes <davidralphhughes@gmail.com>, David Rosca
 <david.rosca@amd.com>, Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>,
 Hugo Sales <hugo@hsal.es>, Ivan Lipski <ivan.lipski@amd.com>,
 James Lin <pinglei.lin@amd.com>, Jason Gunthorpe <jgg@nvidia.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Jia Wang <wangjia@ultrarisc.com>,
 Jing Zhou <Jing.Zhou@amd.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 =?UTF-8?Q?Jouni_H=C3=B6gander?= <jouni.hogander@intel.com>,
 Karthik Poosa <karthik.poosa@intel.com>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <dev@lankhorst.se>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 "Michael J. Ruhl" <michael.j.ruhl@intel.com>,
 Michal Wajdeczko <michal.wajdeczko@intel.com>,
 Mika Kahola <mika.kahola@intel.com>, Mina Almasry <almasrymina@google.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Osama Abdelkader <osama.abdelkader@gmail.com>,
 =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Raag Jadav <raag.jadav@intel.com>, Ray Wu <ray.wu@amd.com>,
 Riana Tauro <riana.tauro@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 Stefan Ghetu <stefan.ghetu@nxp.com>,
 Stuart Summers <stuart.summers@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 Vinay Belgaumkar <vinay.belgaumkar@intel.com>, Wayne Lin
 <Wayne.Lin@amd.com>, Zongyao Bai <zongyao.bai@intel.com>
References: <axLeo2bwFDarD6Wd@sirena.org.uk>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <axLeo2bwFDarD6Wd@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 16:39, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the drm tree got conflicts in:
> 
>    drivers/gpu/drm/xe/xe_amc.c
>    drivers/gpu/drm/xe/xe_bb.c
>    drivers/gpu/drm/xe/xe_bb.h
>    drivers/gpu/drm/xe/xe_configfs.c
>    drivers/gpu/drm/xe/xe_configfs.h
>    drivers/gpu/drm/xe/xe_device.c
>    drivers/gpu/drm/xe/xe_hwmon.c
>    drivers/gpu/drm/xe/xe_hwmon.h
>    drivers/gpu/drm/xe/xe_migrate.c
>    drivers/gpu/drm/xe/xe_oa.c
>    drivers/gpu/drm/xe/xe_pagefault.c
>    drivers/gpu/drm/xe/xe_pci_sriov.c
>    drivers/gpu/drm/xe/xe_sa.c
>    drivers/gpu/drm/xe/xe_sa.h
>    drivers/gpu/drm/xe/xe_vm.c
>    drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
>    drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
> 
> between commits:
> 
>    6b3ea5a07eac0 ("drm/i915/psr: Flush on cursor update also when not using Selective Fetch")
>    4247f4e2c10ea ("drm/i915/psr: Re-arm PSR after flush")
>    9bf9ced37e60a ("drm/i915/psr: Clear CFF state on flip flush")
>    87a841d8c0b71 ("drm/amdgpu: Fix VCE buffer size check for DPB and input surface")
>    d5900171cd258 ("drm/xe: Drop RCU list handling for VRAM bad-page tracking, use mgr->lock")
>    55d37e0c61553 ("drm/xe/ras: Fix sysctrl and drm-ras discrepancy")
>    7539edbca32d6 ("drm/xe/pat: Return error from xe_pat_init_early() on unknown platform")
>    c9d8ef7f6835d ("drm/xe/hwmon: Decode mailbox temperature as sign-magnitude")
>    d37dcdaa99b18 ("drm/xe/hwmon: Fix thermal sensor data handling")
>    f2a144e9891b3 ("drm/xe/hwmon: Add helpers to validate thermal sensor readings")
>    dbd199c775cbe ("drm/xe/hwmon: Handle unavailable memory controller sensors")
>    f8795bced27bb ("drm/xe/gsc: Fix NVL-S GSC compatibility number")
>    da475c094342b ("drm/xe: Fix build with DRM_XE=y and CONFIGFS_FS=m")
>    8801081e5991e ("drm/xe/gt: Use GT ordered workqueue for wedging")
>    402567ac0875b ("drm/xe: Drop xe_device_set_wedged_method()")
>    a890a885b982f ("drm/xe/hw_error: Guard csc_hw_error_work() with runtime PM")
>    031cc955b33b0 ("drm/xe: Move xe_device_wedged_fini() registration to xe_device_probe_early()")
>    b828d2b7326b5 ("drm/xe: Make xe_device_declare_wedged() IRQ safe")
>    1eb526467c96d ("drm/xe/pci_error: Flush GT wedge worker before bus reset")
>    c948839c2e81a ("drm/xe/amc: Guard xe_amc_work() with runtime PM")
>    fc0ba46fd8278 ("drm/xe: Access GT MMIO after pcode init")
>    74f1a6f03f2d4 ("drm/xe/xe_late_bind_fw: Fix firmware leak on missing manifest entry")
>    a17c5ed0dc715 ("drm/xe/pm: Apply tile workarounds after PCODE initialization")
>    3654a4d734df9 ("drm/xe/pf: Program LMTT directory pointer from each GT's init path")
>    c1234293de147 ("drm: xe: select configfs")
>    eaf4ff850d97e ("drm/amd/display: Seed boot clocks to avoid lowering pre-OS display clocks")
>    1ff6e3264ea63 ("drm/amdgpu: fix cleared PDE/PTE flag generation")
>    fff46a322847a ("drm/amd/display: Keep FreeSync flip timing across plane resets")
>    988ab04d773ac ("drm/amd/display: Add the AUX backlight minimum once on the custom curve")
>    808951ee16738 ("drm/xe/hwmon: Report errors using structured xe_log API")
>    72296e02b46a3 ("drm/xe/hwmon: Unregister hwmon before the device is unplugged")
>    825c746a7b35c ("drm/amdgpu: move tmz init into early_init()")
>    8836bd1f3e72d ("drm/amdgpu: keep the address of cleared PDEs with translate further")
>    6aa8bc0cd6f3d ("drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs")
>    9380796af998e ("drm/xe: Hold a fence reference while waiting for migration")
>    46addf0c61ca3 ("drm/xe/pf: Restore default PF scheduling on failed VF enable")
>    f892fb26089ef ("drm/xe/vf: Free preempt fences on rebind worker retry")
>    4051da01a5331 ("drm/xe: Unplug the drm device on probe failure")
>    3f6c98658ae92 ("drm/xe: Bump the LRU on a successful page fault")
>    a2b96a739d0d1 ("drm/xe/oa: Use the drm device address_space for the OA stream fd")
>    e825028ae19d6 ("drm/xe/sa: allow callers to specify interruptible suballocator waits")
>    d271007c14df6 ("drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()")
>    69623df21da0b ("drm/panel: raydium-rm68200: Set prepare_prev_first")
>    f61b65abc9f41 ("dt-bindings: vendor-prefixes: Add shenrongda")
>    c4466d2c3e776 ("net: devmem: unmap dma_buf synchronously on queue uninstall")
>    ede1618064a9b ("net: devmem: detach TX bindings on NETDEV_UNREGISTER")

I'm likely missing something relevant, but I don't understand
how the 'net' commits fit in the conflict?!? they don't touch
any of the conflicting paths.

/P
