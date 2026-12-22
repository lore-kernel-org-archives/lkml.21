Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957709;
	b=om1yoH7lXzzQm+QJ6G/Vj6GkQUTLCjF3v3Qr8fvNL2NsXwN6Tr5oVGGoJ5OQbBn8N7pb
	 9mGgNXUrKEC1crk2H29zy6dOCrq1GCVEkCGbCjqzIx+nDInrzOnLpHABG0nKWyT1IAFU4
	 xmkZMu83XEUGj6EBbzRKaFAi/q6Byi5qSi1OHJoddzvokxuJy3Eir1nCDyngAB8JUBOFn
	 SU7USYYR1FLYDsSGW5HOI5J7GdQ/Sp5terZz1juUqU9FE7Zz+qlHEolfoq4YqWgjvNhWJ
	 fRQsVdSKH576hHLKxM689ZTJCS5AAEAjRtPH2ANYJkrNUFJusNiBM958R/kScwSqGnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vhsCDuedLe4kpY/djW39CsOrH7himUNHbeXc3BGbjIc=;
	b=tItvqtpWuD1KsudEcZQ+HSN9rpZJWL30ay6iJARmt0o1yJrcoqQkKBagRAdVQ+CA1rhc
	 6gdy5AoaF8NAMX6rFM2W14SHlq3A37anBkmn/TnfiI7SrQcEbCZFuK6Cm5b2pPt9XvZdh
	 FZ/oI3VZB5KeNsgRbLx2nHUw9Z5eu37zkTY2PwFTmuHgLW6oyiTWI0pEuPuXRAm6FFi71
	 lAsB/I0cA1JDjx/RP6z2wDj1uCo5nsLTFP+1ThZzyolipad/qZTj2pgncOKUGo1H77aj8
	 11MCfx+QiTRLV82b4jVrOUhqMd7/0Yv4V/D2KZCU6IZDd5qWLN7ooey/JnhOlf7U+6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fwoWn/hp";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F598606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F598606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwoWn/hp
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38acbc73b74so1305091eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797957708; x=1798562508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhsCDuedLe4kpY/djW39CsOrH7himUNHbeXc3BGbjIc=;
        b=fwoWn/hpdtIrBpkKfutWTIcc5O2ecVKG+WnDb3W9v1fu+WmsaZmpHrUiyFGDtYZGjC
         J9NYkQ77T3YHzRVODDAgC9cFh11xjuxjpH/s2vej3NNjg+FvBTF/5yXpmrS1NLfYZugp
         fk33aNHpqo/HXXoI0jDCVoO/wyFUpUXViS/Rz/HU/x/kbyE0UmTeTfGLbGYmi6gRVl40
         5uvcBvzX2k8p+9YzQ2n445BitjQyY4Qd5QAgjFKmOAp6doNysS9nS4gHFCwi6Z5JxQcx
         SSgk3LAQhM2rdZUTd6RWw2kOqNBpqLnh0uOLJSmewqlACvgVI59kJLXYDCktY1ERWfXI
         itpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957708; x=1798562508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhsCDuedLe4kpY/djW39CsOrH7himUNHbeXc3BGbjIc=;
        b=OOKTovpU0rYzayQXsg7Oti4iLUhAMsf0oJycJGRIgStSgFZuxMMMVsdLwymK1rL88I
         V7xhA7Q/bu3RHg4AdPLUfuBGgH8rrZ6+d84AZRc6QC+GBBxZ1ip+HAvBwq+RuIP0Nj6j
         sA4zpWdB/b/OzRbmdOJDq2hOAQrtvflDccossmH3PIVHtiGmeWCMAy92XfVsbb0CS+YC
         RShj96XuuJRjql4X8J/GZu+M9JCXFphP+0BRLKZHZtilgNj6ibWbXR+R+l3NWxMkyVgH
         O0dqOBWGr14JIRNXfiq+SO+2w9PZGbGY4PyQay/o4g4PLW51cnOerXocb7uBkOezYTKQ
         ssKw==
X-Forwarded-Encrypted: i=1; AL+hErEcLBJXBZUj0mfLMCwpkHBUIiJ3gs0cgN4bekMrjQX4UBHFDe6ls9MVmKZo8dOMOAW92OlmDd1sUEsnRTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKQXFn2UkC0jKRClMakkRa1U5LTSZ/oPJNldZnblwoyRU+2aNL
	eY41Cn2Dg9FdEQ3KF/IvWccWuESqSFvQUmHkrcTMCBAdkvLfskBQbR0x
X-Gm-Gg: AZFdTZfxkfADsN0K7aQUGhto7UXCz6qiSt9ZmKsCzkH15G/KRvawy9e3BVDN2mgOb2m
	4l/ObrVmTatfHvK0zPL9nvR9ZogWI0pdmFveIyRGjnYZ3Cn5j4VcedZQV6bgMZeDmBK06r2BWdM
	eeHcpl7SfMJTmeGGO0XhZ1QhtVPXICbNE8RDl5ALI1f2bDM6Aby4bbiSa4GAhHrePd/xOITDlNo
	QxDj565smIYwG+dqzDJ5ybkbW6XVsGK9h/i3RQRr/7iGTlabjHHG4pT6oHY6tXKEd8N4gZRtPqd
	3Bwm715GBbZahlcwJaNEKRmJrjc48RR4fZe3yrdmM1i14MThS4lzkWIh7TcQgNMGXEON+FsmsSi
	UOPpyDm5d+vWlXSa3nF+u/OCwNLQdo5dZDHnXjt3HKxW96/yvc8J7gEgbDgtx7FvORVLOG4uTz5
	8sCvI33/3aYmwEC3/TuPZiyytXUJr+2JbR84if2HSO/SJ6oPHynvCIm+GOmJ7zx31DYTgknXQ9S
	oWFp0Z6db53FNels/HFMtkUx1LcsxCYhxqFNg+00UAKHqSguK8IMBRqTBbF1KRknhJKEwVHg55O
	ocq7RWkF3HcRK5UYdhPBM/aGgDUy4etH7/YXQIFr4IouOM54kdZ+woIoOypwTnAiRuxaMnWFpn9
	sn6gaB0HEfAHUlvnH2j5/
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38ad4a6ed1dmr4366202eec.6.1797957708437;
        Tue, 22 Dec 2026 08:41:48 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm36323651eec.19.2026.12.22.08.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:41:47 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>
Subject: Re: [PATCH v13 00/08] RK3568 NPU support for the rocket accelerator (driver series)
Date: Tue, 22 Dec 2026 16:41:25 +0000
Message-ID: <20261222164127.127623-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 22, 2026 at 02:44:25PM +0100, Midgy BALON wrote:
> v13 of the RK3568 NPU support for the mainline rocket accelerator.
>
> This series contains ONLY driver code (drivers/accel/rocket +
> drivers/iommu); drivers do not depend on DTS.

Hi Midgy,

I tried 01-07 on RK3588 (YourLand CodeBook), as for v8 and v9: rocket.ko
built from v7.4-rc6's drivers/accel/rocket with the patches applied, as
a module for my CodeBook kernel (rc6 plus board patches). The whole set
applies cleanly and builds with W=1 without warnings. Two problems:

1. Bisect: as sashiko noted on 03, 03 doesn't build on its own; its
   rocket_postclose() hunk takes rdev->reset_lock, which comes with 04:

   rocket_drv.c:140:34: error: 'struct rocket_device' has no member named 'reset_lock'

   With 01-04, modpost stops on rocket_core_detach_vm(), defined in 05:

   ERROR: modpost: rocket.ko: symbol 'rocket_core_detach_vm' undefined!

2. With 01-07 the NPU interrupts get disabled 2-4 s after the module
   is loaded, at the first jobs:

   irq 106: nobody cared (try booting with the "irqpoll" option)
   ...
   handlers:
   [<...>] rk_iommu_irq
   [<...>] rocket_job_irq_handler [rocket] threaded [<...>] rocket_job_irq_handler_thread [rocket]
   Disabling IRQ #106

   and the same for 107 (core 1) about 5 s later. After that jobs
   complete very slowly, with the odd "NPU job timed out":
   mobilenet_v1_1.0_224_quant with Mesa 26.3.2 Teflon takes 4.47 s per
   inference instead of 13.4 ms (results still right), and four of six
   tests from rknpu2_matmul_open (a userspace matmul library on the
   rocket UAPI) fail. It happened on both loads of the module. On the
   second, about 15 minutes later, jobs timed out back to back, then:

   rk_iommu fdab9000.iommu: FORCE_RESET command timed out
   WARNING: drivers/iommu/iommu.c:157 at __iommu_group_set_core_domain+0x34/0x44
    iommu_detach_group+0x24/0x40
    rocket_core_detach_vm+0x78/0xec [rocket]
    rocket_reset.part.0+0xf4/0x148 [rocket]
    rocket_job_timedout+0xac/0xb0 [rocket]

   (the WARN 04's message describes), the nputop domain failed to go
   idle, and the kernel panicked on an SError (in drm_sched_run_job_work
   on the fdac0000.npu workqueue). rc6's rocket.ko, loaded before and
   between the two, ran the same tests cleanly on the same boot.

   Here each NPU interrupt is level-triggered and shared with the NPU's
   IOMMU, and the IRQ is requested IRQF_SHARED without IRQF_ONESHOT.
   04 moves the mask write out of the hard handler into the thread
   (rocket_job_handle_irq()) and adds two early returns:

   > +	if (atomic_read(&core->reset.pending))
   > +		return IRQ_NONE;
   > +
   > +	if (!pm_runtime_active(core->dev))
   > +		return IRQ_NONE;
   ...
   > -	rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
   > -
   >  	return IRQ_WAKE_THREAD;

   This looks like what sashiko's Critical on 04 describes (an IRQ storm
   with the mask moved to the thread). I haven't narrowed it down
   further.

Sidong's runtime PM fix in 05 works here: no core stayed active after
any of the tests, including the ones that failed.

Please drop my Tested-by from 05 for now: it was given on v8, and v13
as a whole doesn't survive these tests. I'll run the next version.

Thanks,
Weihong
