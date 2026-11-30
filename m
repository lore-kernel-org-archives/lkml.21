Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048740;
	b=NnpruYtTnOUx+okHzMASDqxEM789g7Dnxe520/BnWnrqJhP/lMjPGoQA09GcLlAdVZ6t
	 gtCUMYHLwHsKB4oMlvO3EjYz5RfUCfh0bAGi5AgSm2VDWAy5I9JJxVjuOgg6rI8uiUhZg
	 gw2eD1PCHQayRe0s+XQYdc15F7GFxX+cWTB2IGkw92JEUMFNthgUq65Px5rxRhSa8tdG3
	 eF+w0RWZ2l0oHJL+diBVD/kDxQgFDyzjl1CePy3JG8sWgx/kqtt88iWPVL+BpN/xZjgki
	 Ko/c2AksX/WPLOAefSmxQClU7pv4wVUiZYcYVM9lKlqN5ObekRNIC6D4q96Qf2lCI6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048740;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=MV8brVbwBJhAo8pUZ2jbUHZZIeTjMNmYFcjG+w71j+A=;
	b=GlMY1i8qOgwGdLTDYxopxB95h42dUXiPXwUnTTSYlzAr4aVindbOgkWKRjeMo6uUBz3y
	 GKsug0O737ysR68hRv2ycbRTQZaIOEhCIEcUo0N0TocTvFkI3HhHTiMRD5lJgInzEsbn9
	 x3S/lmDggcIEHtg937ihUAcvlxOqMTmC9/zm3CYpw/IGUlMqPHMA6MSGJ0dkD5in2Gux2
	 kdA0wu+iPc8F5aP8jgwPq5b2E1hs5xILpCDQYHMBkwq3z4hkjz62XYJQhFY18VQwo+LIx
	 /x38FP+BhPMIATHijShdVMwqwRnQ2wgf/PfDhP4X+ShdQ/NPdHeVsFi4qlkBZUv8Kug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 625A8606A31C;
	Mon, 30 Nov 2026 14:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 625A8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMDGDc89hw1rLWgvAA--.50738S2;
	Mon, 30 Nov 2026 22:25:01 +0800 (CST)
Received: from [100.81.40.43] (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wDHoRY0hw1rCjMzAA--.28817S2;
	Mon, 30 Nov 2026 22:24:53 +0800 (CST)
Message-ID: <b79bea5d-5c0a-4cf5-8158-3237d2b46e93@hust.edu.cn>
Date: Mon, 30 Nov 2026 22:24:52 +0800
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
Subject: Re: [PATCH v4 1/2] docs/zh_CN: remove translator-related headers
To: Weijie Yuan <wy@wyuan.org>, Alex Shi <alexs@kernel.org>,
 Yanteng Si <si.yanteng@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130092246.922704000@wyuan.org>
 <20261130092548.588799000@wyuan.org>
From: Dongliang Mu <dzm91@hust.edu.cn>
In-Reply-To: <20261130092548.588799000@wyuan.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:IAEQrMDGDc89hw1rLWgvAA--.50738S2
Authentication-Results: app1; spf=neutral smtp.mail=dzm91@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvAXoWkWF48try8WrWrtFyrAw4xZwb_yoWDAr1rWo
	Wa9a1akrsrAF15JF4DGr45Jr4UJF43CFs5tr45Gwn0gw1xtF1xG3WUtw15KwsakrW5Ga4f
	WFy8uw45XFZ8J3W5n29KB7ZKAUJUUUUx529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUYh7k0a2IF6F4UM7kC6x804xWl1xkIjI8I6I8E6xAIw20EY4v2
	0xvaj40_Wr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7
	IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	64x0Y40En7xvr7AKxVW8Jr0_Cr1UMcIj6x8ErcxFaVAv8VW8uFyUJr1UMcIj6xkF7I0En7
	xvr7AKxVW8Jr0_Cr1UMcvjeVCFs4IE7xkEbVWUJVW8JwCY1x0262kKe7AKxVWUAVWUtwCY
	02Avz4vE-syl42xK82IY6x8ErcxFaVAv8VW8uFyUJr1UMxC20s026xCaFVCjc4AY6r1j6r
	4UMxCIbckI1I0E14v26r1Y6r17MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAF
	wI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCI42IY6xIIjxv20xvE14v26r1j6r1xMI
	IF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4l
	IxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWI
	evJa73UjIFyTuYvjxUsNtxDUUUU
X-CM-SenderInfo: asqsiiirqrkko6kx23oohg3hdfq/


On 11/30/26 6:03 PM, Weijie Yuan wrote:
> The headers related to translators and proofreaders appear multiple
> times in our directory. Their information is duplicated with that in the
> commit logs, making it difficult to maintain over an extended period
> of time, as there have been multiple instances of requests to update the
> email address.
>
> Remove the translator and proofreader credit fields from the headers.
>
> Suggested-by: Jonathan Corbet <corbet@lwn.net>
> Signed-off-by: Weijie Yuan <wy@wyuan.org>
Reviewed-by: Dongliang Mu <dzm91@hust.edu.cn>
> ---
>   .../zh_CN/accounting/delay-accounting.rst          |    2 --
>   .../translations/zh_CN/accounting/index.rst        |    1 -
>   .../translations/zh_CN/accounting/psi.rst          |    1 -
>   .../translations/zh_CN/accounting/taskstats.rst    |    2 --
>   .../translations/zh_CN/admin-guide/bootconfig.rst  |    2 --
>   .../translations/zh_CN/admin-guide/bug-bisect.rst  |    4 ----
>   .../translations/zh_CN/admin-guide/bug-hunting.rst |    4 ----
>   .../translations/zh_CN/admin-guide/cputopology.rst |    4 ----
>   .../translations/zh_CN/admin-guide/index.rst       |    8 --------
>   .../translations/zh_CN/admin-guide/init.rst        |    4 ----
>   .../zh_CN/admin-guide/lockup-watchdogs.rst         |    1 -
>   .../zh_CN/admin-guide/media/omap3isp.rst           |    8 --------
>   .../zh_CN/admin-guide/mm/damon/index.rst           |    6 ------
>   .../zh_CN/admin-guide/mm/damon/lru_sort.rst        |    6 ------
>   .../zh_CN/admin-guide/mm/damon/reclaim.rst         |    6 ------
>   .../zh_CN/admin-guide/mm/damon/start.rst           |    6 ------
>   .../zh_CN/admin-guide/mm/damon/stat.rst            |    4 ----
>   .../zh_CN/admin-guide/mm/damon/usage.rst           |    6 ------
>   .../translations/zh_CN/admin-guide/mm/index.rst    |    5 -----
>   .../translations/zh_CN/admin-guide/mm/ksm.rst      |    5 -----
>   .../zh_CN/admin-guide/module-signing.rst           |    3 ---
>   .../translations/zh_CN/admin-guide/numastat.rst    |    2 --
>   .../translations/zh_CN/admin-guide/README.rst      |    5 -----
>   .../zh_CN/admin-guide/reporting-issues.rst         |    5 -----
>   .../zh_CN/admin-guide/reporting-regressions.rst    |    5 -----
>   .../translations/zh_CN/admin-guide/sysrq.rst       |    8 --------
>   .../zh_CN/admin-guide/tainted-kernels.rst          |    4 ----
>   .../translations/zh_CN/admin-guide/unicode.rst     |    4 ----
>   Documentation/translations/zh_CN/arch/arm/Booting  |    2 --
>   .../zh_CN/arch/arm/kernel_user_helpers.txt         |    3 ---
>   .../translations/zh_CN/arch/arm64/amu.rst          |    2 --
>   .../translations/zh_CN/arch/arm64/booting.txt      |    2 --
>   .../translations/zh_CN/arch/arm64/elf_hwcaps.rst   |    2 --
>   .../translations/zh_CN/arch/arm64/hugetlbpage.rst  |    2 --
>   .../translations/zh_CN/arch/arm64/index.rst        |    1 -
>   .../zh_CN/arch/arm64/legacy_instructions.txt       |    2 --
>   .../translations/zh_CN/arch/arm64/memory.txt       |    2 --
>   .../translations/zh_CN/arch/arm64/perf.rst         |    2 --
>   .../zh_CN/arch/arm64/silicon-errata.txt            |    2 --
>   .../zh_CN/arch/arm64/tagged-pointers.txt           |    2 --
>   .../translations/zh_CN/arch/loongarch/booting.rst  |    4 ----
>   .../translations/zh_CN/arch/loongarch/features.rst |    1 -
>   .../translations/zh_CN/arch/loongarch/index.rst    |    1 -
>   .../zh_CN/arch/loongarch/introduction.rst          |    1 -
>   .../zh_CN/arch/loongarch/irq-chip-model.rst        |    1 -
>   .../translations/zh_CN/arch/mips/booting.rst       |    4 ----
>   .../translations/zh_CN/arch/mips/features.rst      |    4 ----
>   .../translations/zh_CN/arch/mips/index.rst         |    4 ----
>   .../translations/zh_CN/arch/mips/ingenic-tcu.rst   |    4 ----
>   .../translations/zh_CN/arch/openrisc/index.rst     |    4 ----
>   .../zh_CN/arch/openrisc/openrisc_port.rst          |    4 ----
>   .../translations/zh_CN/arch/openrisc/todo.rst      |    4 ----
>   .../translations/zh_CN/arch/parisc/debugging.rst   |    4 ----
>   .../translations/zh_CN/arch/parisc/index.rst       |    4 ----
>   .../translations/zh_CN/arch/parisc/registers.rst   |    4 ----
>   .../zh_CN/arch/riscv/boot-image-header.rst         |    4 ----
>   .../translations/zh_CN/arch/riscv/boot.rst         |    4 ----
>   .../translations/zh_CN/arch/riscv/index.rst        |    4 ----
>   .../zh_CN/arch/riscv/patch-acceptance.rst          |    4 ----
>   .../translations/zh_CN/arch/riscv/vm-layout.rst    |    5 -----
>   Documentation/translations/zh_CN/block/blk-mq.rst  |    8 --------
>   .../translations/zh_CN/block/data-integrity.rst    |    6 ------
>   Documentation/translations/zh_CN/block/index.rst   |    6 ------
>   .../translations/zh_CN/core-api/assoc_array.rst    |    8 --------
>   .../translations/zh_CN/core-api/boot-time-mm.rst   |    8 --------
>   .../translations/zh_CN/core-api/cachetlb.rst       |    9 ---------
>   .../zh_CN/core-api/circular-buffers.rst            |   10 ----------
>   .../translations/zh_CN/core-api/cpu_hotplug.rst    |    8 --------
>   .../translations/zh_CN/core-api/errseq.rst         |    8 --------
>   .../translations/zh_CN/core-api/genalloc.rst       |    8 --------
>   .../zh_CN/core-api/generic-radix-tree.rst          |    4 ----
>   .../translations/zh_CN/core-api/genericirq.rst     |    8 --------
>   .../zh_CN/core-api/gfp_mask-from-fs-io.rst         |    8 --------
>   Documentation/translations/zh_CN/core-api/idr.rst  |   10 ----------
>   .../translations/zh_CN/core-api/index.rst          |    4 ----
>   .../translations/zh_CN/core-api/irq/concepts.rst   |    4 ----
>   .../translations/zh_CN/core-api/irq/index.rst      |    4 ----
>   .../zh_CN/core-api/irq/irq-affinity.rst            |    4 ----
>   .../translations/zh_CN/core-api/irq/irq-domain.rst |    5 -----
>   .../zh_CN/core-api/irq/irqflags-tracing.rst        |    4 ----
>   .../translations/zh_CN/core-api/kernel-api.rst     |    5 -----
>   .../translations/zh_CN/core-api/kobject.rst        |    4 ----
>   Documentation/translations/zh_CN/core-api/kref.rst |    8 --------
>   .../translations/zh_CN/core-api/local_ops.rst      |    4 ----
>   .../zh_CN/core-api/memory-allocation.rst           |    8 --------
>   .../translations/zh_CN/core-api/memory-hotplug.rst |    8 --------
>   .../translations/zh_CN/core-api/mm-api.rst         |    9 ---------
>   .../translations/zh_CN/core-api/packing.rst        |   10 ----------
>   .../translations/zh_CN/core-api/padata.rst         |    4 ----
>   .../translations/zh_CN/core-api/printk-basics.rst  |    5 -----
>   .../translations/zh_CN/core-api/printk-formats.rst |    5 -----
>   .../zh_CN/core-api/protection-keys.rst             |    8 --------
>   .../translations/zh_CN/core-api/rbtree.rst         |    4 ----
>   .../zh_CN/core-api/refcount-vs-atomic.rst          |    4 ----
>   .../zh_CN/core-api/symbol-namespaces.rst           |    4 ----
>   .../translations/zh_CN/core-api/this_cpu_ops.rst   |    8 --------
>   .../zh_CN/core-api/unaligned-memory-access.rst     |    8 --------
>   .../translations/zh_CN/core-api/watch_queue.rst    |   10 ----------
>   .../translations/zh_CN/core-api/workqueue.rst      |    6 ------
>   .../translations/zh_CN/core-api/xarray.rst         |    9 ---------
>   Documentation/translations/zh_CN/cpu-freq/core.rst |    8 --------
>   .../translations/zh_CN/cpu-freq/cpu-drivers.rst    |    8 --------
>   .../translations/zh_CN/cpu-freq/cpufreq-stats.rst  |    8 --------
>   .../translations/zh_CN/cpu-freq/index.rst          |    4 ----
>   .../translations/zh_CN/dev-tools/gcov.rst          |    1 -
>   .../translations/zh_CN/dev-tools/index.rst         |    2 --
>   .../translations/zh_CN/dev-tools/kasan.rst         |    1 -
>   .../translations/zh_CN/dev-tools/kcov.rst          |    1 -
>   .../translations/zh_CN/dev-tools/kcsan.rst         |    1 -
>   .../translations/zh_CN/dev-tools/kmemleak.rst      |    1 -
>   .../translations/zh_CN/dev-tools/kmsan.rst         |    1 -
>   .../translations/zh_CN/dev-tools/sparse.rst        |    8 --------
>   .../zh_CN/dev-tools/testing-overview.rst           |    1 -
>   .../translations/zh_CN/dev-tools/ubsan.rst         |    8 --------
>   .../translations/zh_CN/devicetree/changesets.rst   |    7 -------
>   .../zh_CN/devicetree/dynamic-resolution-notes.rst  |    6 ------
>   .../translations/zh_CN/devicetree/index.rst        |    7 -------
>   .../translations/zh_CN/devicetree/kernel-api.rst   |    7 -------
>   .../translations/zh_CN/devicetree/of_unittest.rst  |    6 ------
>   .../zh_CN/devicetree/overlay-notes.rst             |    6 ------
>   .../translations/zh_CN/devicetree/usage-model.rst  |    7 -------
>   .../zh_CN/doc-guide/checktransupdate.rst           |    2 --
>   .../translations/zh_CN/doc-guide/contributing.rst  |    2 --
>   .../translations/zh_CN/doc-guide/index.rst         |    2 --
>   .../translations/zh_CN/doc-guide/kernel-doc.rst    |    2 --
>   .../zh_CN/doc-guide/maintainer-profile.rst         |    2 --
>   .../translations/zh_CN/doc-guide/parse-headers.rst |    2 --
>   .../translations/zh_CN/doc-guide/sphinx.rst        |    4 ----
>   .../translations/zh_CN/driver-api/gpio/index.rst   |    6 ------
>   .../translations/zh_CN/driver-api/index.rst        |    6 ------
>   .../translations/zh_CN/driver-api/io_ordering.rst  |    7 -------
>   .../zh_CN/driver-api/media/v4l2-dev.rst            |    8 --------
>   .../zh_CN/driver-api/media/v4l2-device.rst         |    8 --------
>   .../zh_CN/driver-api/media/v4l2-event.rst          |    8 --------
>   .../zh_CN/driver-api/media/v4l2-fh.rst             |    8 --------
>   .../zh_CN/driver-api/media/v4l2-intro.rst          |    8 --------
>   .../zh_CN/driver-api/media/v4l2-subdev.rst         |    8 --------
>   .../translations/zh_CN/driver-api/phy/phy.rst      |    4 ----
>   .../translations/zh_CN/filesystems/debugfs.rst     |   11 -----------
>   .../translations/zh_CN/filesystems/dnotify.rst     |    4 ----
>   .../translations/zh_CN/filesystems/gfs2/glocks.rst |    8 --------
>   .../translations/zh_CN/filesystems/gfs2/index.rst  |    8 --------
>   .../zh_CN/filesystems/gfs2/uevents.rst             |    8 --------
>   .../translations/zh_CN/filesystems/index.rst       |    2 --
>   .../translations/zh_CN/filesystems/inotify.rst     |    4 ----
>   .../translations/zh_CN/filesystems/sysfs.txt       |    2 --
>   .../translations/zh_CN/filesystems/tmpfs.rst       |    2 --
>   .../zh_CN/filesystems/ubifs-authentication.rst     |    8 --------
>   .../translations/zh_CN/filesystems/ubifs.rst       |    8 --------
>   .../translations/zh_CN/filesystems/virtiofs.rst    |    7 -------
>   .../translations/zh_CN/iio/ep93xx_adc.rst          |    4 ----
>   .../translations/zh_CN/iio/iio_configfs.rst        |    4 ----
>   Documentation/translations/zh_CN/iio/index.rst     |    4 ----
>   .../translations/zh_CN/infiniband/core_locking.rst |    9 ---------
>   .../translations/zh_CN/infiniband/index.rst        |    9 ---------
>   .../translations/zh_CN/infiniband/ipoib.rst        |    9 ---------
>   .../translations/zh_CN/infiniband/sysfs.rst        |    9 ---------
>   .../translations/zh_CN/infiniband/tag_matching.rst |    9 ---------
>   .../translations/zh_CN/infiniband/user_mad.rst     |    9 ---------
>   .../translations/zh_CN/infiniband/user_verbs.rst   |    9 ---------
>   .../translations/zh_CN/kbuild/gcc-plugins.rst      |    1 -
>   .../translations/zh_CN/kbuild/headers_install.rst  |    1 -
>   Documentation/translations/zh_CN/kbuild/index.rst  |    1 -
>   Documentation/translations/zh_CN/kbuild/kbuild.rst |    1 -
>   .../translations/zh_CN/kbuild/kconfig.rst          |    1 -
>   Documentation/translations/zh_CN/kbuild/llvm.rst   |    1 -
>   .../zh_CN/kbuild/reproducible-builds.rst           |    2 --
>   .../translations/zh_CN/kernel-hacking/hacking.rst  |    4 ----
>   .../translations/zh_CN/kernel-hacking/index.rst    |    4 ----
>   Documentation/translations/zh_CN/locking/index.rst |    4 ----
>   .../translations/zh_CN/locking/mutex-design.rst    |    4 ----
>   .../translations/zh_CN/locking/spinlocks.rst       |    4 ----
>   .../zh_CN/maintainer/configure-git.rst             |    5 -----
>   .../zh_CN/maintainer/maintainer-entry-profile.rst  |    4 ----
>   .../zh_CN/maintainer/modifying-patches.rst         |    4 ----
>   .../zh_CN/maintainer/pull-requests.rst             |    5 -----
>   .../zh_CN/maintainer/rebasing-and-merging.rst      |    4 ----
>   Documentation/translations/zh_CN/mm/active_mm.rst  |    7 -------
>   Documentation/translations/zh_CN/mm/balance.rst    |    7 -------
>   Documentation/translations/zh_CN/mm/damon/api.rst  |    7 -------
>   .../translations/zh_CN/mm/damon/design.rst         |    7 -------
>   Documentation/translations/zh_CN/mm/damon/faq.rst  |    7 -------
>   .../translations/zh_CN/mm/damon/index.rst          |    7 -------
>   .../translations/zh_CN/mm/free_page_reporting.rst  |    6 ------
>   Documentation/translations/zh_CN/mm/highmem.rst    |    6 ------
>   Documentation/translations/zh_CN/mm/hmm.rst        |    6 ------
>   .../translations/zh_CN/mm/hugetlbfs_reserv.rst     |    6 ------
>   Documentation/translations/zh_CN/mm/hwpoison.rst   |    7 -------
>   Documentation/translations/zh_CN/mm/index.rst      |    6 ------
>   Documentation/translations/zh_CN/mm/ksm.rst        |    4 ----
>   .../translations/zh_CN/mm/memory-model.rst         |    7 -------
>   .../translations/zh_CN/mm/mmu_notifier.rst         |    8 --------
>   Documentation/translations/zh_CN/mm/numa.rst       |    7 -------
>   .../zh_CN/mm/overcommit-accounting.rst             |    8 --------
>   Documentation/translations/zh_CN/mm/page_frags.rst |    7 -------
>   .../translations/zh_CN/mm/page_migration.rst       |    6 ------
>   Documentation/translations/zh_CN/mm/page_owner.rst |    7 -------
>   .../translations/zh_CN/mm/page_table_check.rst     |    7 -------
>   .../translations/zh_CN/mm/page_tables.rst          |    6 ------
>   .../translations/zh_CN/mm/physical_memory.rst      |    4 ----
>   .../translations/zh_CN/mm/remap_file_pages.rst     |    7 -------
>   .../zh_CN/mm/split_page_table_lock.rst             |    7 -------
>   .../zh_CN/mm/vmalloced-kernel-stacks.rst           |    6 ------
>   Documentation/translations/zh_CN/mm/zsmalloc.rst   |    6 ------
>   .../translations/zh_CN/networking/alias.rst        |    6 ------
>   .../translations/zh_CN/networking/driver.rst       |    4 ----
>   .../translations/zh_CN/networking/generic-hdlc.rst |    4 ----
>   .../translations/zh_CN/networking/index.rst        |    6 ------
>   .../translations/zh_CN/networking/ipv6.rst         |    4 ----
>   .../translations/zh_CN/networking/mptcp-sysctl.rst |    4 ----
>   .../translations/zh_CN/networking/msg_zerocopy.rst |    9 ---------
>   .../translations/zh_CN/networking/napi.rst         |    4 ----
>   .../translations/zh_CN/networking/netif-msg.rst    |    4 ----
>   .../translations/zh_CN/networking/netmem.rst       |    4 ----
>   .../translations/zh_CN/networking/secid.rst        |    4 ----
>   .../translations/zh_CN/networking/sriov.rst        |    4 ----
>   .../translations/zh_CN/networking/team.rst         |    4 ----
>   .../translations/zh_CN/networking/timestamping.rst |    4 ----
>   .../translations/zh_CN/networking/vxlan.rst        |    9 ---------
>   .../zh_CN/networking/xfrm/xfrm_proc.rst            |    4 ----
>   Documentation/translations/zh_CN/PCI/acpi-info.rst |    7 -------
>   Documentation/translations/zh_CN/PCI/index.rst     |    7 -------
>   Documentation/translations/zh_CN/PCI/msi-howto.rst |    8 --------
>   .../translations/zh_CN/PCI/pci-iov-howto.rst       |    8 --------
>   Documentation/translations/zh_CN/PCI/pci.rst       |    8 --------
>   .../translations/zh_CN/PCI/pciebus-howto.rst       |    8 --------
>   Documentation/translations/zh_CN/PCI/sysfs-pci.rst |    8 --------
>   Documentation/translations/zh_CN/peci/index.rst    |    6 ------
>   Documentation/translations/zh_CN/peci/peci.rst     |    6 ------
>   .../translations/zh_CN/power/energy-model.rst      |    4 ----
>   Documentation/translations/zh_CN/power/index.rst   |    4 ----
>   Documentation/translations/zh_CN/power/opp.rst     |    4 ----
>   .../translations/zh_CN/process/1.Intro.rst         |    8 --------
>   .../translations/zh_CN/process/2.Process.rst       |    8 --------
>   .../translations/zh_CN/process/3.Early-stage.rst   |    8 --------
>   .../translations/zh_CN/process/4.Coding.rst        |    8 --------
>   .../translations/zh_CN/process/5.Posting.rst       |    8 --------
>   .../translations/zh_CN/process/6.Followthrough.rst |    8 --------
>   .../zh_CN/process/7.AdvancedTopics.rst             |    8 --------
>   .../translations/zh_CN/process/8.Conclusion.rst    |    7 -------
>   .../zh_CN/process/applying-patches.rst             |    4 ----
>   .../translations/zh_CN/process/changes.rst         |    2 --
>   .../process/code-of-conduct-interpretation.rst     |    1 -
>   .../translations/zh_CN/process/code-of-conduct.rst |    1 -
>   .../zh_CN/process/coding-assistants.rst            |    3 ---
>   .../translations/zh_CN/process/coding-style.rst    |   12 ------------
>   Documentation/translations/zh_CN/process/cve.rst   |    1 -
>   .../process/debugging/gdb-kernel-debugging.rst     |    2 --
>   .../zh_CN/process/development-process.rst          |    1 -
>   .../translations/zh_CN/process/email-clients.rst   |   10 ----------
>   .../zh_CN/process/embargoed-hardware-issues.rst    |    1 -
>   .../zh_CN/process/generated-content.rst            |    3 ---
>   Documentation/translations/zh_CN/process/howto.rst |   11 -----------
>   Documentation/translations/zh_CN/process/index.rst |    4 ----
>   .../zh_CN/process/kernel-driver-statement.rst      |    1 -
>   .../zh_CN/process/kernel-enforcement-statement.rst |    1 -
>   .../translations/zh_CN/process/license-rules.rst   |    1 -
>   .../zh_CN/process/maintainer-pgp-guide.rst         |    4 ----
>   .../zh_CN/process/management-style.rst             |    1 -
>   .../zh_CN/process/programming-language.rst         |    1 -
>   .../zh_CN/process/researcher-guidelines.rst        |    3 ---
>   .../translations/zh_CN/process/security-bugs.rst   |    5 -----
>   .../zh_CN/process/stable-api-nonsense.rst          |    6 ------
>   .../zh_CN/process/stable-kernel-rules.rst          |   10 ----------
>   .../zh_CN/process/submit-checklist.rst             |    3 ---
>   .../zh_CN/process/submitting-patches.rst           |   10 ----------
>   .../translations/zh_CN/process/threat-model.rst    |    3 ---
>   .../zh_CN/process/volatile-considered-harmful.rst  |   11 -----------
>   .../translations/zh_CN/rust/arch-support.rst       |    4 ----
>   .../translations/zh_CN/rust/coding-guidelines.rst  |    4 ----
>   .../zh_CN/rust/general-information.rst             |    5 -----
>   Documentation/translations/zh_CN/rust/index.rst    |    4 ----
>   .../translations/zh_CN/rust/quick-start.rst        |    5 -----
>   Documentation/translations/zh_CN/rust/testing.rst  |    4 ----
>   .../translations/zh_CN/scheduler/completion.rst    |    8 --------
>   .../translations/zh_CN/scheduler/index.rst         |    9 ---------
>   .../translations/zh_CN/scheduler/sched-arch.rst    |    8 --------
>   .../translations/zh_CN/scheduler/sched-bwc.rst     |    8 --------
>   .../zh_CN/scheduler/sched-capacity.rst             |    8 --------
>   .../translations/zh_CN/scheduler/sched-debug.rst   |    4 ----
>   .../zh_CN/scheduler/sched-design-CFS.rst           |    4 ----
>   .../translations/zh_CN/scheduler/sched-domains.rst |    8 --------
>   .../translations/zh_CN/scheduler/sched-energy.rst  |    4 ----
>   .../zh_CN/scheduler/sched-nice-design.rst          |    4 ----
>   .../translations/zh_CN/scheduler/sched-stats.rst   |    4 ----
>   .../translations/zh_CN/scheduler/schedutil.rst     |    4 ----
>   Documentation/translations/zh_CN/scsi/index.rst    |    8 --------
>   Documentation/translations/zh_CN/scsi/libsas.rst   |    6 ------
>   .../zh_CN/scsi/link_power_management_policy.rst    |    8 --------
>   Documentation/translations/zh_CN/scsi/scsi_eh.rst  |    7 -------
>   .../translations/zh_CN/scsi/scsi_mid_low_api.rst   |    8 --------
>   .../translations/zh_CN/scsi/scsi-parameters.rst    |    8 --------
>   Documentation/translations/zh_CN/scsi/scsi.rst     |    8 --------
>   .../translations/zh_CN/scsi/sd-parameters.rst      |    8 --------
>   Documentation/translations/zh_CN/scsi/wd719x.rst   |    6 ------
>   .../translations/zh_CN/security/credentials.rst    |    3 ---
>   .../translations/zh_CN/security/digsig.rst         |    3 ---
>   .../translations/zh_CN/security/IMA-templates.rst  |    3 ---
>   .../translations/zh_CN/security/index.rst          |    4 ----
>   Documentation/translations/zh_CN/security/ipe.rst  |    3 ---
>   .../translations/zh_CN/security/keys/index.rst     |    3 ---
>   .../translations/zh_CN/security/landlock.rst       |    4 ----
>   .../zh_CN/security/lsm-development.rst             |    3 ---
>   Documentation/translations/zh_CN/security/lsm.rst  |    4 ----
>   Documentation/translations/zh_CN/security/sak.rst  |    4 ----
>   Documentation/translations/zh_CN/security/SCTP.rst |    3 ---
>   .../translations/zh_CN/security/secrets/coco.rst   |    4 ----
>   .../translations/zh_CN/security/secrets/index.rst  |    2 --
>   .../zh_CN/security/self-protection.rst             |    4 ----
>   .../translations/zh_CN/security/siphash.rst        |    4 ----
>   .../zh_CN/security/snp-tdx-threat-model.rst        |    4 ----
>   .../translations/zh_CN/security/tpm/index.rst      |    3 ---
>   .../zh_CN/security/tpm/tpm_event_log.rst           |    3 ---
>   .../zh_CN/security/tpm/tpm_ftpm_tee.rst            |    3 ---
>   .../translations/zh_CN/security/tpm/tpm_tis.rst    |    3 ---
>   .../zh_CN/security/tpm/tpm_vtpm_proxy.rst          |    3 ---
>   .../zh_CN/security/tpm/tpm-security.rst            |    3 ---
>   .../zh_CN/security/tpm/xen-tpmfront.rst            |    3 ---
>   .../translations/zh_CN/sound/hd-audio/controls.rst |    2 --
>   .../translations/zh_CN/sound/hd-audio/index.rst    |    2 --
>   Documentation/translations/zh_CN/sound/index.rst   |    2 --
>   Documentation/translations/zh_CN/staging/index.rst |    4 ----
>   .../translations/zh_CN/staging/magic-number.rst    |    8 --------
>   .../translations/zh_CN/staging/speculation.rst     |    4 ----
>   Documentation/translations/zh_CN/staging/xz.rst    |    4 ----
>   .../translations/zh_CN/subsystem-apis.rst          |    4 ----
>   Documentation/translations/zh_CN/usb/acm.rst       |    7 -------
>   .../translations/zh_CN/usb/authorization.rst       |    7 -------
>   Documentation/translations/zh_CN/usb/chipidea.rst  |    7 -------
>   Documentation/translations/zh_CN/usb/CREDITS       |    7 -------
>   Documentation/translations/zh_CN/usb/dwc3.rst      |    7 -------
>   Documentation/translations/zh_CN/usb/ehci.rst      |    7 -------
>   Documentation/translations/zh_CN/usb/index.rst     |    7 -------
>   Documentation/translations/zh_CN/usb/usbmon.rst    |    7 -------
>   .../zh_CN/userspace-api/accelerators/ocxl.rst      |    4 ----
>   .../zh_CN/userspace-api/ebpf/index.rst             |    4 ----
>   .../zh_CN/userspace-api/ebpf/syscall.rst           |    4 ----
>   .../translations/zh_CN/userspace-api/futex2.rst    |    4 ----
>   .../translations/zh_CN/userspace-api/index.rst     |    4 ----
>   .../zh_CN/userspace-api/no_new_privs.rst           |    4 ----
>   .../zh_CN/userspace-api/seccomp_filter.rst         |    4 ----
>   .../zh_CN/userspace-api/sysfs-platform_profile.rst |    4 ----
>   .../translations/zh_CN/virt/acrn/cpuid.rst         |    8 --------
>   .../translations/zh_CN/virt/acrn/index.rst         |    8 --------
>   .../translations/zh_CN/virt/acrn/introduction.rst  |    8 --------
>   .../translations/zh_CN/virt/acrn/io-request.rst    |    8 --------
>   .../translations/zh_CN/virt/guest-halt-polling.rst |    8 --------
>   Documentation/translations/zh_CN/virt/index.rst    |    8 --------
>   .../translations/zh_CN/virt/ne_overview.rst        |    8 --------
>   .../translations/zh_CN/virt/paravirt_ops.rst       |    9 ---------
>   350 files changed, 1798 deletions(-)
>
> --- linux.orig/Documentation/translations/zh_CN/accounting/delay-accounting.rst
> +++ linux/Documentation/translations/zh_CN/accounting/delay-accounting.rst
> @@ -2,8 +2,6 @@
>   
>   :Original: Documentation/accounting/delay-accounting.rst
>   
> -:Translator: Yang Yang <yang.yang29@zte.com.cn>
> -
>   ========
>   延时计数
>   ========
> --- linux.orig/Documentation/translations/zh_CN/accounting/index.rst
> +++ linux/Documentation/translations/zh_CN/accounting/index.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/accounting/index.rst
> -:Translator: Yang Yang <yang.yang29@zte.com.cn>
>   
>   .. _cn_accounting_index.rst:
>   
> --- linux.orig/Documentation/translations/zh_CN/accounting/psi.rst
> +++ linux/Documentation/translations/zh_CN/accounting/psi.rst
> @@ -1,7 +1,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/accounting/psi.rst
> -:Translator: Yang Yang <yang.yang29@zte.com.cn>
>   
>   .. _cn_psi.rst:
>   
> --- linux.orig/Documentation/translations/zh_CN/accounting/taskstats.rst
> +++ linux/Documentation/translations/zh_CN/accounting/taskstats.rst
> @@ -2,8 +2,6 @@
>   
>   :Original: Documentation/accounting/taskstats.rst
>   
> -:Translator: Yang Yang <yang.yang29@zte.com.cn>
> -
>   ================
>   每任务的统计接口
>   ================
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/bootconfig.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/bootconfig.rst
> @@ -4,8 +4,6 @@
>   
>   :Original: Documentation/admin-guide/bootconfig.rst
>   
> -:译者: 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   ========
>   引导配置
>   ========
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/bug-bisect.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/bug-bisect.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: :doc:`../../../admin-guide/bug-bisect`
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   二分（bisect）缺陷
>   +++++++++++++++++++
>   
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/bug-hunting.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/bug-hunting.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: :doc:`../../../admin-guide/bug-hunting`
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   追踪缺陷
>   =========
>   
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/cputopology.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/cputopology.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/admin-guide/cputopology.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   ==========================
>   如何通过sysfs将CPU拓扑导出
>   ==========================
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/index.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/index.rst
> @@ -1,14 +1,6 @@
>   .. SPDX-License-Identifier: GPL-2.0
>   .. include:: ../disclaimer-zh_CN.rst
>   
> -
> -:翻译:
> -
> - 时奎亮 Alex Shi <alex.shi@linux.alibaba.com>
> -
> - 朱岩 Yan Zhu <zhuyan2015@qq.com>
> -
> -
>   ==========================
>   Linux 内核用户和管理员指南
>   ==========================
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/init.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/init.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: :doc:`../../../admin-guide/init`
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   解释“No working init found.”启动挂起消息
>   =========================================
>   
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/lockup-watchdogs.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/lockup-watchdogs.rst
> @@ -1,7 +1,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/admin-guide/lockup-watchdogs.rst
> -:Translator: Hailong Liu <liu.hailong6@zte.com.cn>
>   
>   .. _cn_lockup-watchdogs:
>   
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/media/omap3isp.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/media/omap3isp.rst
> @@ -3,14 +3,6 @@
>   .. include:: ../../disclaimer-zh_CN.rst
>   .. include:: <isonum.txt>
>   
> -:翻译:
> -
> - 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -
> -:校译:
> -
> - 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -
>   OMAP 3 图像信号处理器 (ISP) 驱动
>   ================================
>   
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/mm/damon/index.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/mm/damon/index.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/admin-guide/mm/damon/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ========================================
>   DAMON：数据访问监测和访问感知系统操作
>   ========================================
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/mm/damon/lru_sort.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/mm/damon/lru_sort.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/admin-guide/mm/damon/lru_sort.rst
>   
> -:翻译:
> -
> - 臧雷刚 Leigang Zang <zangleigang@hisilicon.com>
> -
> -:校译:
> -
>   ==================
>   基于DAMON的LRU排序
>   ==================
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/mm/damon/reclaim.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/mm/damon/reclaim.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/admin-guide/mm/damon/reclaim.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ===============
>   基于DAMON的回收
>   ===============
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/mm/damon/start.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/mm/damon/start.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/admin-guide/mm/damon/start.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ========
>   入门指南
>   ========
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/mm/damon/stat.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/mm/damon/stat.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/admin-guide/mm/damon/stat.rst
>   
> -:翻译:
> -
> - Doehyun Baek <doehyunbaek@gmail.com>
> -
>   ====================
>   数据访问监测结果统计
>   ====================
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/mm/damon/usage.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/mm/damon/usage.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/admin-guide/mm/damon/usage.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ========
>   详细用法
>   ========
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/mm/index.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/mm/index.rst
> @@ -2,11 +2,6 @@
>   
>   :Original:   Documentation/admin-guide/mm/index.rst
>   
> -:翻译:
> -
> -  徐鑫 xu xin <xu.xin16@zte.com.cn>
> -
> -
>   ========
>   内存管理
>   ========
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/mm/ksm.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/mm/ksm.rst
> @@ -2,11 +2,6 @@
>   
>   :Original: Documentation/admin-guide/mm/ksm.rst
>   
> -:翻译:
> -
> -  徐鑫 xu xin <xu.xin16@zte.com.cn>
> -
> -
>   ============
>   内核同页合并
>   ============
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/module-signing.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/module-signing.rst
> @@ -2,9 +2,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/admin-guide/module-signing.rst
> -:翻译:
> - 朱岩 Yan Zhu <zhuyan2015@qq.com>
> -
>   
>   ================
>   内核模块签名机制
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/numastat.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/numastat.rst
> @@ -2,8 +2,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/admin-guide/numastat.rst
> -:Translator: Tao Zou <wodemia@linux.alibaba.com>
> -
>   
>   =======================
>   Numa策略命中/未命中统计
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/README.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/README.rst
> @@ -1,10 +1,5 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
> -
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   Linux内核6.x版本 <http://kernel.org/>
>   =========================================
>   
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/reporting-issues.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/reporting-issues.rst
> @@ -6,11 +6,6 @@
>   
>   :Original: Documentation/admin-guide/reporting-issues.rst
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
> -
>   报告问题
>   +++++++++
>   
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/reporting-regressions.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/reporting-regressions.rst
> @@ -5,11 +5,6 @@
>   
>   :Original: Documentation/admin-guide/reporting-regressions.rst
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
> -
>   ============
>   报告回归问题
>   ============
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/sysrq.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/sysrq.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: Documentation/admin-guide/sysrq.rst
>   
> -:翻译:
> -
> - 黄军华 Junhua Huang <huang.junhua@zte.com.cn>
> -
> -:校译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_admin-guide_sysrq:
>   
>   Linux 魔法系统请求键骇客
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/tainted-kernels.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/tainted-kernels.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: :doc:`../../../admin-guide/tainted-kernels`
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   受污染的内核
>   -------------
>   
> --- linux.orig/Documentation/translations/zh_CN/admin-guide/unicode.rst
> +++ linux/Documentation/translations/zh_CN/admin-guide/unicode.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/admin-guide/unicode.rst
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   Unicode（统一码）支持
>   ======================
>   
> --- linux.orig/Documentation/translations/zh_CN/arch/arm/Booting
> +++ linux/Documentation/translations/zh_CN/arch/arm/Booting
> @@ -17,8 +17,6 @@
>   
>   英文版维护者： Russell King <linux@arm.linux.org.uk>
>   中文版维护者： 傅炜  Fu Wei <tekkamanninja@gmail.com>
> -中文版翻译者： 傅炜  Fu Wei <tekkamanninja@gmail.com>
> -中文版校译者： 傅炜  Fu Wei <tekkamanninja@gmail.com>
>   
>   以下为正文
>   ---------------------------------------------------------------------
> --- linux.orig/Documentation/translations/zh_CN/arch/arm/kernel_user_helpers.txt
> +++ linux/Documentation/translations/zh_CN/arch/arm/kernel_user_helpers.txt
> @@ -18,9 +18,6 @@
>   英文版维护者： Nicolas Pitre <nicolas.pitre@linaro.org>
>   		Dave Martin <dave.martin@linaro.org>
>   中文版维护者： 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -中文版翻译者： 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -中文版校译者： 宋冬生 Dongsheng Song <dongshneg.song@gmail.com>
> -		傅炜 Fu Wei <tekkamanninja@gmail.com>
>   
>   
>   以下为正文
> --- linux.orig/Documentation/translations/zh_CN/arch/arm64/amu.rst
> +++ linux/Documentation/translations/zh_CN/arch/arm64/amu.rst
> @@ -2,8 +2,6 @@
>   
>   :Original: :ref:`Documentation/arch/arm64/amu.rst <amu_index>`
>   
> -Translator: Bailu Lin <bailu.lin@vivo.com>
> -
>   ==================================
>   AArch64 Linux 中扩展的活动监控单元
>   ==================================
> --- linux.orig/Documentation/translations/zh_CN/arch/arm64/booting.txt
> +++ linux/Documentation/translations/zh_CN/arch/arm64/booting.txt
> @@ -18,8 +18,6 @@
>   
>   英文版维护者： Will Deacon <will.deacon@arm.com>
>   中文版维护者： 傅炜  Fu Wei <wefu@redhat.com>
> -中文版翻译者： 傅炜  Fu Wei <wefu@redhat.com>
> -中文版校译者： 傅炜  Fu Wei <wefu@redhat.com>
>   本文翻译提交时的 Git 检出点为： 55f058e7574c3615dea4615573a19bdb258696c6
>   
>   以下为正文
> --- linux.orig/Documentation/translations/zh_CN/arch/arm64/elf_hwcaps.rst
> +++ linux/Documentation/translations/zh_CN/arch/arm64/elf_hwcaps.rst
> @@ -2,8 +2,6 @@
>   
>   :Original: :ref:`Documentation/arch/arm64/elf_hwcaps.rst <elf_hwcaps_index>`
>   
> -Translator: Bailu Lin <bailu.lin@vivo.com>
> -
>   ================
>   ARM64 ELF hwcaps
>   ================
> --- linux.orig/Documentation/translations/zh_CN/arch/arm64/hugetlbpage.rst
> +++ linux/Documentation/translations/zh_CN/arch/arm64/hugetlbpage.rst
> @@ -2,8 +2,6 @@
>   
>   :Original: :ref:`Documentation/arch/arm64/hugetlbpage.rst <hugetlbpage_index>`
>   
> -Translator: Bailu Lin <bailu.lin@vivo.com>
> -
>   =====================
>   ARM64中的 HugeTLBpage
>   =====================
> --- linux.orig/Documentation/translations/zh_CN/arch/arm64/index.rst
> +++ linux/Documentation/translations/zh_CN/arch/arm64/index.rst
> @@ -1,7 +1,6 @@
>   .. include:: ../../disclaimer-zh_CN.rst
>   
>   :Original: :ref:`Documentation/arch/arm64/index.rst <arm64_index>`
> -:Translator: Bailu Lin <bailu.lin@vivo.com>
>   
>   .. _cn_arm64_index:
>   
> --- linux.orig/Documentation/translations/zh_CN/arch/arm64/legacy_instructions.txt
> +++ linux/Documentation/translations/zh_CN/arch/arm64/legacy_instructions.txt
> @@ -21,8 +21,6 @@
>   英文版维护者： Punit Agrawal <punit.agrawal@arm.com>
>               Suzuki K. Poulose <suzuki.poulose@arm.com>
>   中文版维护者： 傅炜  Fu Wei <wefu@redhat.com>
> -中文版翻译者： 傅炜  Fu Wei <wefu@redhat.com>
> -中文版校译者： 傅炜  Fu Wei <wefu@redhat.com>
>   
>   以下为正文
>   ---------------------------------------------------------------------
> --- linux.orig/Documentation/translations/zh_CN/arch/arm64/memory.txt
> +++ linux/Documentation/translations/zh_CN/arch/arm64/memory.txt
> @@ -19,8 +19,6 @@
>   
>   英文版维护者： Catalin Marinas <catalin.marinas@arm.com>
>   中文版维护者： 傅炜  Fu Wei <wefu@redhat.com>
> -中文版翻译者： 傅炜  Fu Wei <wefu@redhat.com>
> -中文版校译者： 傅炜  Fu Wei <wefu@redhat.com>
>   
>   以下为正文
>   ---------------------------------------------------------------------
> --- linux.orig/Documentation/translations/zh_CN/arch/arm64/perf.rst
> +++ linux/Documentation/translations/zh_CN/arch/arm64/perf.rst
> @@ -4,8 +4,6 @@
>   
>   :Original: :ref:`Documentation/arch/arm64/perf.rst <perf_index>`
>   
> -Translator: Bailu Lin <bailu.lin@vivo.com>
> -
>   =============
>   Perf 事件属性
>   =============
> --- linux.orig/Documentation/translations/zh_CN/arch/arm64/silicon-errata.txt
> +++ linux/Documentation/translations/zh_CN/arch/arm64/silicon-errata.txt
> @@ -18,8 +18,6 @@
>   
>   英文版维护者： Will Deacon <will.deacon@arm.com>
>   中文版维护者： 傅炜  Fu Wei <wefu@redhat.com>
> -中文版翻译者： 傅炜  Fu Wei <wefu@redhat.com>
> -中文版校译者： 傅炜  Fu Wei <wefu@redhat.com>
>   本文翻译提交时的 Git 检出点为： 1926e54f115725a9248d0c4c65c22acaf94de4c4
>   
>   以下为正文
> --- linux.orig/Documentation/translations/zh_CN/arch/arm64/tagged-pointers.txt
> +++ linux/Documentation/translations/zh_CN/arch/arm64/tagged-pointers.txt
> @@ -17,8 +17,6 @@
>   
>   英文版维护者： Will Deacon <will.deacon@arm.com>
>   中文版维护者： 傅炜  Fu Wei <wefu@redhat.com>
> -中文版翻译者： 傅炜  Fu Wei <wefu@redhat.com>
> -中文版校译者： 傅炜  Fu Wei <wefu@redhat.com>
>   
>   以下为正文
>   ---------------------------------------------------------------------
> --- linux.orig/Documentation/translations/zh_CN/arch/loongarch/booting.rst
> +++ linux/Documentation/translations/zh_CN/arch/loongarch/booting.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/arch/loongarch/booting.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   ====================
>   启动 Linux/LoongArch
>   ====================
> --- linux.orig/Documentation/translations/zh_CN/arch/loongarch/features.rst
> +++ linux/Documentation/translations/zh_CN/arch/loongarch/features.rst
> @@ -3,6 +3,5 @@
>   .. include:: ../../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/arch/loongarch/features.rst
> -:Translator: Huacai Chen <chenhuacai@loongson.cn>
>   
>   .. kernel-feat:: features loongarch
> --- linux.orig/Documentation/translations/zh_CN/arch/loongarch/index.rst
> +++ linux/Documentation/translations/zh_CN/arch/loongarch/index.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/arch/loongarch/index.rst
> -:Translator: Huacai Chen <chenhuacai@loongson.cn>
>   
>   =================
>   LoongArch体系结构
> --- linux.orig/Documentation/translations/zh_CN/arch/loongarch/introduction.rst
> +++ linux/Documentation/translations/zh_CN/arch/loongarch/introduction.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/arch/loongarch/introduction.rst
> -:Translator: Huacai Chen <chenhuacai@loongson.cn>
>   
>   =============
>   LoongArch介绍
> --- linux.orig/Documentation/translations/zh_CN/arch/loongarch/irq-chip-model.rst
> +++ linux/Documentation/translations/zh_CN/arch/loongarch/irq-chip-model.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/arch/loongarch/irq-chip-model.rst
> -:Translator: Huacai Chen <chenhuacai@loongson.cn>
>   
>   ==================================
>   LoongArch的IRQ芯片模型（层级关系）
> --- linux.orig/Documentation/translations/zh_CN/arch/mips/booting.rst
> +++ linux/Documentation/translations/zh_CN/arch/mips/booting.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/arch/mips/booting.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_booting:
>   
>   BMIPS设备树引导
> --- linux.orig/Documentation/translations/zh_CN/arch/mips/features.rst
> +++ linux/Documentation/translations/zh_CN/arch/mips/features.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/arch/mips/features.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_features:
>   
>   .. kernel-feat:: features mips
> --- linux.orig/Documentation/translations/zh_CN/arch/mips/index.rst
> +++ linux/Documentation/translations/zh_CN/arch/mips/index.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/arch/mips/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   ===========================
>   MIPS特性文档
>   ===========================
> --- linux.orig/Documentation/translations/zh_CN/arch/mips/ingenic-tcu.rst
> +++ linux/Documentation/translations/zh_CN/arch/mips/ingenic-tcu.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/arch/mips/ingenic-tcu.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_ingenic-tcu:
>   
>   ===============================================
> --- linux.orig/Documentation/translations/zh_CN/arch/openrisc/index.rst
> +++ linux/Documentation/translations/zh_CN/arch/openrisc/index.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/arch/openrisc/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_openrisc_index:
>   
>   =================
> --- linux.orig/Documentation/translations/zh_CN/arch/openrisc/openrisc_port.rst
> +++ linux/Documentation/translations/zh_CN/arch/openrisc/openrisc_port.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/arch/openrisc/openrisc_port.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_openrisc_port:
>   
>   ==============
> --- linux.orig/Documentation/translations/zh_CN/arch/openrisc/todo.rst
> +++ linux/Documentation/translations/zh_CN/arch/openrisc/todo.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/arch/openrisc/todo.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_openrisc_todo.rst:
>   
>   ========
> --- linux.orig/Documentation/translations/zh_CN/arch/parisc/debugging.rst
> +++ linux/Documentation/translations/zh_CN/arch/parisc/debugging.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/arch/parisc/debugging.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_parisc_debugging:
>   
>   =================
> --- linux.orig/Documentation/translations/zh_CN/arch/parisc/index.rst
> +++ linux/Documentation/translations/zh_CN/arch/parisc/index.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/arch/parisc/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_parisc_index:
>   
>   ====================
> --- linux.orig/Documentation/translations/zh_CN/arch/parisc/registers.rst
> +++ linux/Documentation/translations/zh_CN/arch/parisc/registers.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/arch/parisc/registers.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_parisc_registers:
>   
>   =========================
> --- linux.orig/Documentation/translations/zh_CN/arch/riscv/boot-image-header.rst
> +++ linux/Documentation/translations/zh_CN/arch/riscv/boot-image-header.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/arch/riscv/boot-image-header.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_boot-image-header.rst:
>   
>   ==========================
> --- linux.orig/Documentation/translations/zh_CN/arch/riscv/boot.rst
> +++ linux/Documentation/translations/zh_CN/arch/riscv/boot.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/arch/riscv/boot.rst
>   
> -:翻译:
> -
> - 龙进 Jin Long <longjin@dragonos.org>
> -
>   ========================
>   RISC-V内核启动要求和限制
>   ========================
> --- linux.orig/Documentation/translations/zh_CN/arch/riscv/index.rst
> +++ linux/Documentation/translations/zh_CN/arch/riscv/index.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/arch/riscv/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_riscv_index:
>   
>   ===============
> --- linux.orig/Documentation/translations/zh_CN/arch/riscv/patch-acceptance.rst
> +++ linux/Documentation/translations/zh_CN/arch/riscv/patch-acceptance.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/arch/riscv/patch-acceptance.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_riscv_patch-acceptance:
>   
>   arch/riscv 开发者维护指南
> --- linux.orig/Documentation/translations/zh_CN/arch/riscv/vm-layout.rst
> +++ linux/Documentation/translations/zh_CN/arch/riscv/vm-layout.rst
> @@ -3,11 +3,6 @@
>   
>   :Original: Documentation/arch/riscv/vm-layout.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -        Binbin Zhou <zhoubinbin@loongson.cn>
> -
>   ============================
>   RISC-V Linux上的虚拟内存布局
>   ============================
> --- linux.orig/Documentation/translations/zh_CN/block/blk-mq.rst
> +++ linux/Documentation/translations/zh_CN/block/blk-mq.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/block/blk-mq.rst
>   
> -:翻译:
> -
> - 柯子杰 kezijie <kezijie@leap-io-kernel.com>
> -
> -:校译:
> -
> -
> -
>   ================================================
>   多队列块设备 I/O 排队机制 (blk-mq)
>   ================================================
> --- linux.orig/Documentation/translations/zh_CN/block/data-integrity.rst
> +++ linux/Documentation/translations/zh_CN/block/data-integrity.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/block/data-integrity.rst
>   
> -:翻译:
> -
> - 柯子杰 kezijie <kezijie@leap-io-kernel.com>
> -
> -:校译:
> -
>   ==========
>   数据完整性
>   ==========
> --- linux.orig/Documentation/translations/zh_CN/block/index.rst
> +++ linux/Documentation/translations/zh_CN/block/index.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/block/index.rst
>   
> -:翻译:
> -
> - 柯子杰 ke zijie <kezijie@leap-io-kernel.com>
> -
> -:校译:
> -
>   =====
>   Block
>   =====
> --- linux.orig/Documentation/translations/zh_CN/core-api/assoc_array.rst
> +++ linux/Documentation/translations/zh_CN/core-api/assoc_array.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: Documentation/core-api/assoc_array.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
> -
>   .. _cn_core-api_assoc_array:
>   
>   ==================
> --- linux.orig/Documentation/translations/zh_CN/core-api/boot-time-mm.rst
> +++ linux/Documentation/translations/zh_CN/core-api/boot-time-mm.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: Documentation/core-api/boot-time-mm.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 时奎亮 <alexs@kernel.org>
> -
>   .. _cn_core-api_boot-time-mm:
>   
>   ================
> --- linux.orig/Documentation/translations/zh_CN/core-api/cachetlb.rst
> +++ linux/Documentation/translations/zh_CN/core-api/cachetlb.rst
> @@ -2,15 +2,6 @@
>   
>   :Original: Documentation/core-api/cachetlb.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
> -:校译:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   .. _cn_core-api_cachetlb:
>   
>   ======================
> --- linux.orig/Documentation/translations/zh_CN/core-api/circular-buffers.rst
> +++ linux/Documentation/translations/zh_CN/core-api/circular-buffers.rst
> @@ -4,16 +4,6 @@
>   
>   :Original: Documentation/core-api/circular-buffers.rst
>   
> -:翻译:
> -
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
> -:校译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> - 吴想成 Wu Xiangcheng <bobwxc@email.cn>
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   ==========
>   环形缓冲区
>   ==========
> --- linux.orig/Documentation/translations/zh_CN/core-api/cpu_hotplug.rst
> +++ linux/Documentation/translations/zh_CN/core-api/cpu_hotplug.rst
> @@ -1,14 +1,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/core-api/cpu_hotplug.rst
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
> -:校译:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
>   
>   .. _cn_core_api_cpu_hotplug:
>   
> --- linux.orig/Documentation/translations/zh_CN/core-api/errseq.rst
> +++ linux/Documentation/translations/zh_CN/core-api/errseq.rst
> @@ -4,14 +4,6 @@
>   
>   :Original: Documentation/core-api/errseq.rst
>   
> -:翻译:
> -
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
> -:校译:
> -
> - 吴想成 Wu Xiangcheng <bobwxc@email.cn>
> -
>   ================
>   errseq_t数据类型
>   ================
> --- linux.orig/Documentation/translations/zh_CN/core-api/genalloc.rst
> +++ linux/Documentation/translations/zh_CN/core-api/genalloc.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: Documentation/core-api/genalloc.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 时奎亮 <alexs@kernel.org>
> -
>   .. _cn_core-api_genalloc:
>   
>   genalloc/genpool子系统
> --- linux.orig/Documentation/translations/zh_CN/core-api/generic-radix-tree.rst
> +++ linux/Documentation/translations/zh_CN/core-api/generic-radix-tree.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/core-api/generic-radix-tree.rst
>   
> -:翻译:
> -
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
>   ===================
>   通用基数树/稀疏数组
>   ===================
> --- linux.orig/Documentation/translations/zh_CN/core-api/genericirq.rst
> +++ linux/Documentation/translations/zh_CN/core-api/genericirq.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: Documentation/core-api/genericirq.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   .. include:: <isonum.txt>
>   
>   .. _cn_core-api_genericirq:
> --- linux.orig/Documentation/translations/zh_CN/core-api/gfp_mask-from-fs-io.rst
> +++ linux/Documentation/translations/zh_CN/core-api/gfp_mask-from-fs-io.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: Documentation/core-api/gfp_mask-from-fs-io.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 时奎亮 <alexs@kernel.org>
> -
>   .. _cn_core-api_gfp_mask-from-fs-io:
>   
>   ============================
> --- linux.orig/Documentation/translations/zh_CN/core-api/idr.rst
> +++ linux/Documentation/translations/zh_CN/core-api/idr.rst
> @@ -4,16 +4,6 @@
>   
>   :Original: Documentation/core-api/idr.rst
>   
> -:翻译:
> -
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
> -:校译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> - 吴想成 Wu Xiangcheng <bobwxc@email.cn>
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   ======
>   ID分配
>   ======
> --- linux.orig/Documentation/translations/zh_CN/core-api/index.rst
> +++ linux/Documentation/translations/zh_CN/core-api/index.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/core-api/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_core-api_index.rst:
>   
>   ===========
> --- linux.orig/Documentation/translations/zh_CN/core-api/irq/concepts.rst
> +++ linux/Documentation/translations/zh_CN/core-api/irq/concepts.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/core-api/irq/concepts.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_concepts.rst:
>   
>   ===========
> --- linux.orig/Documentation/translations/zh_CN/core-api/irq/index.rst
> +++ linux/Documentation/translations/zh_CN/core-api/irq/index.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/core-api/irq/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_irq_index.rst:
>   
>   
> --- linux.orig/Documentation/translations/zh_CN/core-api/irq/irq-affinity.rst
> +++ linux/Documentation/translations/zh_CN/core-api/irq/irq-affinity.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/core-api/irq/irq-affinity.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_irq-affinity.rst:
>   
>   ==============
> --- linux.orig/Documentation/translations/zh_CN/core-api/irq/irq-domain.rst
> +++ linux/Documentation/translations/zh_CN/core-api/irq/irq-domain.rst
> @@ -2,11 +2,6 @@
>   
>   :Original: Documentation/core-api/irq/irq-domain.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
>   .. _cn_irq-domain.rst:
>   
>   =======================
> --- linux.orig/Documentation/translations/zh_CN/core-api/irq/irqflags-tracing.rst
> +++ linux/Documentation/translations/zh_CN/core-api/irq/irqflags-tracing.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/core-api/irq/irqflags-tracing.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_irqflags-tracing.rst:
>   
>   =================
> --- linux.orig/Documentation/translations/zh_CN/core-api/kernel-api.rst
> +++ linux/Documentation/translations/zh_CN/core-api/kernel-api.rst
> @@ -2,11 +2,6 @@
>   
>   :Original: Documentation/core-api/kernel-api.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
>   .. _cn_kernel-api.rst:
>   
>   ============
> --- linux.orig/Documentation/translations/zh_CN/core-api/kobject.rst
> +++ linux/Documentation/translations/zh_CN/core-api/kobject.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/core-api/kobject.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_core_api_kobject.rst:
>   
>   =======================================================
> --- linux.orig/Documentation/translations/zh_CN/core-api/kref.rst
> +++ linux/Documentation/translations/zh_CN/core-api/kref.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: Documentation/core-api/kref.rst
>   
> -翻译:
> -
> -司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -校译：
> -
> - <此处请校译员签名（自愿），我将在下一个版本添加>
> -
>   .. _cn_core_api_kref.rst:
>   
>   =================================
> --- linux.orig/Documentation/translations/zh_CN/core-api/local_ops.rst
> +++ linux/Documentation/translations/zh_CN/core-api/local_ops.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/core-api/local_ops.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_local_ops:
>   
>   ========================
> --- linux.orig/Documentation/translations/zh_CN/core-api/memory-allocation.rst
> +++ linux/Documentation/translations/zh_CN/core-api/memory-allocation.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: Documentation/core-api/memory-allocation.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 时奎亮 <alexs@kernel.org>
> -
>   .. _cn_core-api_memory-allocation:
>   
>   ============
> --- linux.orig/Documentation/translations/zh_CN/core-api/memory-hotplug.rst
> +++ linux/Documentation/translations/zh_CN/core-api/memory-hotplug.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: Documentation/core-api/memory-hotplug.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   .. _cn_core-api_memory-hotplug:
>   
>   ==========
> --- linux.orig/Documentation/translations/zh_CN/core-api/mm-api.rst
> +++ linux/Documentation/translations/zh_CN/core-api/mm-api.rst
> @@ -2,15 +2,6 @@
>   
>   :Original: Documentation/core-api/mm-api.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
> -:校译:
> -
> - 时奎亮<alexs@kernel.org>
> -
>   .. _cn_core-api_mm-api:
>   
>   ============
> --- linux.orig/Documentation/translations/zh_CN/core-api/packing.rst
> +++ linux/Documentation/translations/zh_CN/core-api/packing.rst
> @@ -4,16 +4,6 @@
>   
>   :Original: Documentation/core-api/packing.rst
>   
> -:翻译:
> -
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
> -:校译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> - 吴想成 Wu Xiangcheng <bobwxc@email.cn>
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   ========================
>   通用的位域打包和解包函数
>   ========================
> --- linux.orig/Documentation/translations/zh_CN/core-api/padata.rst
> +++ linux/Documentation/translations/zh_CN/core-api/padata.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/core-api/padata.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_core_api_padata.rst:
>   
>   ==================
> --- linux.orig/Documentation/translations/zh_CN/core-api/printk-basics.rst
> +++ linux/Documentation/translations/zh_CN/core-api/printk-basics.rst
> @@ -3,11 +3,6 @@
>   
>   :Original: Documentation/core-api/printk-basics.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
>   .. _cn_printk-basics.rst:
>   
>   ==================
> --- linux.orig/Documentation/translations/zh_CN/core-api/printk-formats.rst
> +++ linux/Documentation/translations/zh_CN/core-api/printk-formats.rst
> @@ -2,11 +2,6 @@
>   
>   :Original: Documentation/core-api/printk-formats.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
>   .. _cn_printk-formats.rst:
>   
>   ==============================
> --- linux.orig/Documentation/translations/zh_CN/core-api/protection-keys.rst
> +++ linux/Documentation/translations/zh_CN/core-api/protection-keys.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/core-api/protection-keys.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   .. _cn_core-api_protection-keys:
>   
>   ============
> --- linux.orig/Documentation/translations/zh_CN/core-api/rbtree.rst
> +++ linux/Documentation/translations/zh_CN/core-api/rbtree.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/core-api/rbtree.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   =========================
>   Linux中的红黑树（rbtree）
>   =========================
> --- linux.orig/Documentation/translations/zh_CN/core-api/refcount-vs-atomic.rst
> +++ linux/Documentation/translations/zh_CN/core-api/refcount-vs-atomic.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/core-api/refcount-vs-atomic.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_refcount-vs-atomic:
>   
>   =======================================
> --- linux.orig/Documentation/translations/zh_CN/core-api/symbol-namespaces.rst
> +++ linux/Documentation/translations/zh_CN/core-api/symbol-namespaces.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/core-api/symbol-namespaces.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_symbol-namespaces.rst:
>   
>   =================================
> --- linux.orig/Documentation/translations/zh_CN/core-api/this_cpu_ops.rst
> +++ linux/Documentation/translations/zh_CN/core-api/this_cpu_ops.rst
> @@ -4,14 +4,6 @@
>   
>   :Original: Documentation/core-api/this_cpu_ops.rst
>   
> -:翻译:
> -
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
> -:校译:
> -
> - 吴想成 Wu Xiangcheng <bobwxc@email.cn>
> -
>   ============
>   this_cpu操作
>   ============
> --- linux.orig/Documentation/translations/zh_CN/core-api/unaligned-memory-access.rst
> +++ linux/Documentation/translations/zh_CN/core-api/unaligned-memory-access.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: Documentation/core-api/unaligned-memory-access.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 时奎亮 <alexs@kernel.org>
> -
>   .. _cn_core-api_unaligned-memory-access:
>   
>   ==============
> --- linux.orig/Documentation/translations/zh_CN/core-api/watch_queue.rst
> +++ linux/Documentation/translations/zh_CN/core-api/watch_queue.rst
> @@ -4,16 +4,6 @@
>   
>   :Original: Documentation/core-api/watch_queue.rst
>   
> -:翻译:
> -
> -周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
> -:校译:
> -
> -司延腾 Yanteng Si <siyanteng@loongson.cn>
> -吴想成 Wu Xiangcheng <bobwxc@email.cn>
> -
> -
>   ============
>   通用通知机制
>   ============
> --- linux.orig/Documentation/translations/zh_CN/core-api/workqueue.rst
> +++ linux/Documentation/translations/zh_CN/core-api/workqueue.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/core-api/workqueue.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> - 陈兴友 Xingyou Chen <rockrush@rockwork.org>
> -
>   .. _cn_workqueue.rst:
>   
>   ========
> --- linux.orig/Documentation/translations/zh_CN/core-api/xarray.rst
> +++ linux/Documentation/translations/zh_CN/core-api/xarray.rst
> @@ -3,15 +3,6 @@
>   
>   :Original: Documentation/core-api/xarray.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> - 周彬彬 Binbin Zhou <zhoubinbin@loongson.cn>
> -
> -:校译:
> -
> -
> -
>   .. _cn_core-api_xarray:
>   
>   ======
> --- linux.orig/Documentation/translations/zh_CN/cpu-freq/core.rst
> +++ linux/Documentation/translations/zh_CN/cpu-freq/core.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/cpu-freq/core.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   ====================================
>   CPUFreq核心和CPUFreq通知器的通用说明
>   ====================================
> --- linux.orig/Documentation/translations/zh_CN/cpu-freq/cpu-drivers.rst
> +++ linux/Documentation/translations/zh_CN/cpu-freq/cpu-drivers.rst
> @@ -4,14 +4,6 @@
>   
>   :Original: Documentation/cpu-freq/cpu-drivers.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   =======================================
>   如何实现一个新的CPUFreq处理器驱动程序？
>   =======================================
> --- linux.orig/Documentation/translations/zh_CN/cpu-freq/cpufreq-stats.rst
> +++ linux/Documentation/translations/zh_CN/cpu-freq/cpufreq-stats.rst
> @@ -4,14 +4,6 @@
>   
>   :Original: Documentation/cpu-freq/cpufreq-stats.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   ==========================================
>   sysfs CPUFreq Stats的一般说明
>   ==========================================
> --- linux.orig/Documentation/translations/zh_CN/cpu-freq/index.rst
> +++ linux/Documentation/translations/zh_CN/cpu-freq/index.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/cpu-freq/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_index.rst:
>   
>   =======================================================
> --- linux.orig/Documentation/translations/zh_CN/dev-tools/gcov.rst
> +++ linux/Documentation/translations/zh_CN/dev-tools/gcov.rst
> @@ -1,7 +1,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/dev-tools/gcov.rst
> -:Translator: 赵军奎 Bernard Zhao <bernard@vivo.com>
>   
>   在Linux内核里使用gcov做代码覆盖率检查
>   =====================================
> --- linux.orig/Documentation/translations/zh_CN/dev-tools/index.rst
> +++ linux/Documentation/translations/zh_CN/dev-tools/index.rst
> @@ -1,7 +1,5 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
> -:Translator: 赵军奎 Bernard Zhao <bernard@vivo.com>
> -
>   ============
>   内核开发工具
>   ============
> --- linux.orig/Documentation/translations/zh_CN/dev-tools/kasan.rst
> +++ linux/Documentation/translations/zh_CN/dev-tools/kasan.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/dev-tools/kasan.rst
> -:Translator: 万家兵 Wan Jiabing <wanjiabing@vivo.com>
>   
>   内核地址消毒剂(KASAN)
>   =====================
> --- linux.orig/Documentation/translations/zh_CN/dev-tools/kcov.rst
> +++ linux/Documentation/translations/zh_CN/dev-tools/kcov.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/dev-tools/kcov.rst
> -:Translator: 刘浩阳 Haoyang Liu <tttturtleruss@hust.edu.cn>
>   
>   KCOV: 用于模糊测试的代码覆盖率
>   ==============================
> --- linux.orig/Documentation/translations/zh_CN/dev-tools/kcsan.rst
> +++ linux/Documentation/translations/zh_CN/dev-tools/kcsan.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/dev-tools/kcsan.rst
> -:Translator: 刘浩阳 Haoyang Liu <tttturtleruss@hust.edu.cn>
>   
>   内核并发消毒剂(KCSAN)
>   =====================
> --- linux.orig/Documentation/translations/zh_CN/dev-tools/kmemleak.rst
> +++ linux/Documentation/translations/zh_CN/dev-tools/kmemleak.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/dev-tools/kmemleak.rst
> -:Translator: 刘浩阳 Haoyang Liu <tttturtleruss@hust.edu.cn>
>   
>   内核内存泄露检测器
>   ==================
> --- linux.orig/Documentation/translations/zh_CN/dev-tools/kmsan.rst
> +++ linux/Documentation/translations/zh_CN/dev-tools/kmsan.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/dev-tools/kmsan.rst
> -:Translator: 刘浩阳 Haoyang Liu <tttturtleruss@hust.edu.cn>
>   
>   =======================
>   内核内存消毒剂（KMSAN）
> --- linux.orig/Documentation/translations/zh_CN/dev-tools/sparse.rst
> +++ linux/Documentation/translations/zh_CN/dev-tools/sparse.rst
> @@ -6,14 +6,6 @@
>   
>   :Original: Documentation/dev-tools/sparse.rst
>   
> -:翻译:
> -
> - Li Yang <leoyang.li@nxp.com>
> -
> -:校译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_sparse:
>   
>   Sparse
> --- linux.orig/Documentation/translations/zh_CN/dev-tools/testing-overview.rst
> +++ linux/Documentation/translations/zh_CN/dev-tools/testing-overview.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/dev-tools/testing-overview.rst
> -:Translator: 胡皓文 Hu Haowen <2023002089@link.tyut.edu.cn>
>   
>   ============
>   内核测试指南
> --- linux.orig/Documentation/translations/zh_CN/dev-tools/ubsan.rst
> +++ linux/Documentation/translations/zh_CN/dev-tools/ubsan.rst
> @@ -4,14 +4,6 @@
>   
>   :Original: Documentation/dev-tools/ubsan.rst
>   
> -:翻译:
> -
> - 慕冬亮 Dongliang Mu <dzm91@hust.edu.cn>
> -
> -:校译:
> -
> - 王昱力 WangYuli <wangyuli@uniontech.com>
> -
>   未定义行为消毒剂 - UBSAN
>   ====================================
>   
> --- linux.orig/Documentation/translations/zh_CN/devicetree/changesets.rst
> +++ linux/Documentation/translations/zh_CN/devicetree/changesets.rst
> @@ -3,13 +3,6 @@
>   
>   :Original: Documentation/devicetree/changesets.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   ============
>   设备树变更集
>   ============
> --- linux.orig/Documentation/translations/zh_CN/devicetree/dynamic-resolution-notes.rst
> +++ linux/Documentation/translations/zh_CN/devicetree/dynamic-resolution-notes.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/devicetree/dynamic-resolution-notes.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ========================
>   Devicetree动态解析器说明
>   ========================
> --- linux.orig/Documentation/translations/zh_CN/devicetree/index.rst
> +++ linux/Documentation/translations/zh_CN/devicetree/index.rst
> @@ -3,13 +3,6 @@
>   
>   :Original: Documentation/devicetree/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   =============================
>   Open Firmware 和 Devicetree
>   =============================
> --- linux.orig/Documentation/translations/zh_CN/devicetree/kernel-api.rst
> +++ linux/Documentation/translations/zh_CN/devicetree/kernel-api.rst
> @@ -3,13 +3,6 @@
>   
>   :Original: Documentation/devicetree/kernel-api.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   =================
>   内核中的设备树API
>   =================
> --- linux.orig/Documentation/translations/zh_CN/devicetree/of_unittest.rst
> +++ linux/Documentation/translations/zh_CN/devicetree/of_unittest.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/devicetree/of_unittest.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   =================================
>   Open Firmware Devicetree 单元测试
>   =================================
> --- linux.orig/Documentation/translations/zh_CN/devicetree/overlay-notes.rst
> +++ linux/Documentation/translations/zh_CN/devicetree/overlay-notes.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/devicetree/overlay-notes.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ==============
>   设备树覆盖说明
>   ==============
> --- linux.orig/Documentation/translations/zh_CN/devicetree/usage-model.rst
> +++ linux/Documentation/translations/zh_CN/devicetree/usage-model.rst
> @@ -3,13 +3,6 @@
>   
>   :Original: Documentation/devicetree/usage-model.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   ===================
>   Linux 和 Devicetree
>   ===================
> --- linux.orig/Documentation/translations/zh_CN/doc-guide/checktransupdate.rst
> +++ linux/Documentation/translations/zh_CN/doc-guide/checktransupdate.rst
> @@ -4,8 +4,6 @@
>   
>   :Original: Documentation/doc-guide/checktransupdate.rst
>   
> -:译者: 慕冬亮 Dongliang Mu <dzm91@hust.edu.cn>
> -
>   检查翻译更新
>   ============
>   
> --- linux.orig/Documentation/translations/zh_CN/doc-guide/contributing.rst
> +++ linux/Documentation/translations/zh_CN/doc-guide/contributing.rst
> @@ -4,8 +4,6 @@
>   
>   :Original: Documentation/doc-guide/contributing.rst
>   
> -:译者: 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   如何帮助改进内核文档
>   ====================
>   
> --- linux.orig/Documentation/translations/zh_CN/doc-guide/index.rst
> +++ linux/Documentation/translations/zh_CN/doc-guide/index.rst
> @@ -2,8 +2,6 @@
>   
>   :Original: Documentation/doc-guide/index.rst
>   
> -:译者: 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   .. _doc_guide_zh:
>   
>   ================
> --- linux.orig/Documentation/translations/zh_CN/doc-guide/kernel-doc.rst
> +++ linux/Documentation/translations/zh_CN/doc-guide/kernel-doc.rst
> @@ -2,8 +2,6 @@
>   
>   :Original: Documentation/doc-guide/kernel-doc.rst
>   
> -:译者: 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   编写kernel-doc注释
>   ==================
>   
> --- linux.orig/Documentation/translations/zh_CN/doc-guide/maintainer-profile.rst
> +++ linux/Documentation/translations/zh_CN/doc-guide/maintainer-profile.rst
> @@ -4,8 +4,6 @@
>   
>   :Original: Documentation/doc-guide/maintainer-profile.rst
>   
> -:译者: 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   文档子系统维护人员条目概述
>   ==========================
>   
> --- linux.orig/Documentation/translations/zh_CN/doc-guide/parse-headers.rst
> +++ linux/Documentation/translations/zh_CN/doc-guide/parse-headers.rst
> @@ -4,8 +4,6 @@
>   
>   :Original: Documentation/doc-guide/parse-headers.rst
>   
> -:译者: 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   =====================
>   包含用户空间API头文件
>   =====================
> --- linux.orig/Documentation/translations/zh_CN/doc-guide/sphinx.rst
> +++ linux/Documentation/translations/zh_CN/doc-guide/sphinx.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/doc-guide/sphinx.rst
>   
> -:译者:
> - - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> - - 裘剑东 Jiandong Qiu <qiujiandong1998@gmail.com>
> -
>   简介
>   ====
>   
> --- linux.orig/Documentation/translations/zh_CN/driver-api/gpio/index.rst
> +++ linux/Documentation/translations/zh_CN/driver-api/gpio/index.rst
> @@ -4,12 +4,6 @@
>   
>   :Original: Documentation/driver-api/gpio/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   =======================
>   通用型输入/输出（GPIO）
>   =======================
> --- linux.orig/Documentation/translations/zh_CN/driver-api/index.rst
> +++ linux/Documentation/translations/zh_CN/driver-api/index.rst
> @@ -2,12 +2,6 @@
>   
>   .. include:: ../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ========================
>   Linux驱动实现者的API指南
>   ========================
> --- linux.orig/Documentation/translations/zh_CN/driver-api/io_ordering.rst
> +++ linux/Documentation/translations/zh_CN/driver-api/io_ordering.rst
> @@ -4,13 +4,6 @@
>   
>   :Original: Documentation/driver-api/io_ordering.rst
>   
> -:翻译:
> -
> - 林永听 Lin Yongting <linyongting@gmail.com>
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ===========================
>   对内存映射地址的I/O写入排序
>   ===========================
> --- linux.orig/Documentation/translations/zh_CN/driver-api/media/v4l2-dev.rst
> +++ linux/Documentation/translations/zh_CN/driver-api/media/v4l2-dev.rst
> @@ -2,14 +2,6 @@
>   
>   .. include:: ../../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> - 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -
> -:校译:
> -
> - 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -
>   视频设备的内部表示
>   ==================
>   
> --- linux.orig/Documentation/translations/zh_CN/driver-api/media/v4l2-device.rst
> +++ linux/Documentation/translations/zh_CN/driver-api/media/v4l2-device.rst
> @@ -2,14 +2,6 @@
>   
>   .. include:: ../../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> - 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -
> -:校译:
> -
> - 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -
>   V4L2 设备实例
>   ------------------
>   
> --- linux.orig/Documentation/translations/zh_CN/driver-api/media/v4l2-event.rst
> +++ linux/Documentation/translations/zh_CN/driver-api/media/v4l2-event.rst
> @@ -2,14 +2,6 @@
>   
>   .. include:: ../../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> - 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -
> -:校译:
> -
> - 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -
>   V4L2 事件
>   -------------
>   
> --- linux.orig/Documentation/translations/zh_CN/driver-api/media/v4l2-fh.rst
> +++ linux/Documentation/translations/zh_CN/driver-api/media/v4l2-fh.rst
> @@ -2,14 +2,6 @@
>   
>   .. include:: ../../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> - 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -
> -:校译:
> -
> - 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -
>   V4L2 文件句柄
>   --------------
>   
> --- linux.orig/Documentation/translations/zh_CN/driver-api/media/v4l2-intro.rst
> +++ linux/Documentation/translations/zh_CN/driver-api/media/v4l2-intro.rst
> @@ -2,14 +2,6 @@
>   
>   .. include:: ../../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> - 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -
> -:校译:
> -
> - 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -
>   介绍
>   ----
>   
> --- linux.orig/Documentation/translations/zh_CN/driver-api/media/v4l2-subdev.rst
> +++ linux/Documentation/translations/zh_CN/driver-api/media/v4l2-subdev.rst
> @@ -2,14 +2,6 @@
>   
>   .. include:: ../../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> - 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -
> -:校译:
> -
> - 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -
>   V4L2 子设备
>   -----------------
>   
> --- linux.orig/Documentation/translations/zh_CN/driver-api/phy/phy.rst
> +++ linux/Documentation/translations/zh_CN/driver-api/phy/phy.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/driver-api/phy/phy.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   =========
>   PHY子系统
>   =========
> --- linux.orig/Documentation/translations/zh_CN/filesystems/debugfs.rst
> +++ linux/Documentation/translations/zh_CN/filesystems/debugfs.rst
> @@ -8,17 +8,6 @@
>   Debugfs
>   =======
>   
> -译者
> -::
> -
> -	中文版维护者： 罗楚成 Chucheng Luo <luochucheng@vivo.com>
> -	中文版翻译者： 罗楚成 Chucheng Luo <luochucheng@vivo.com>
> -	中文版校译者:  罗楚成 Chucheng Luo <luochucheng@vivo.com>
> -
> -
> -
> -版权所有2020 罗楚成 <luochucheng@vivo.com>
> -
>   
>   Debugfs是内核开发人员在用户空间获取信息的简单方法。与/proc不同，proc只提供进程
>   信息。也不像sysfs,具有严格的“每个文件一个值“的规则。debugfs根本没有规则,开发
> --- linux.orig/Documentation/translations/zh_CN/filesystems/dnotify.rst
> +++ linux/Documentation/translations/zh_CN/filesystems/dnotify.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/filesystems/dnotify.rst
>   
> -:翻译:
> -
> -   王龙杰 Wang Longjie <wang.longjie1@zte.com.cn>
> -
>   ==============
>   Linux 目录通知
>   ==============
> --- linux.orig/Documentation/translations/zh_CN/filesystems/gfs2/glocks.rst
> +++ linux/Documentation/translations/zh_CN/filesystems/gfs2/glocks.rst
> @@ -2,14 +2,6 @@
>   
>   .. include:: ../../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> - 邵明寅 Shao Mingyin <shao.mingyin@zte.com.cn>
> -
> -:校译:
> -
> - 杨涛 yang tao <yang.tao172@zte.com.cn>
> -
>   ==================
>   Glock 内部加锁规则
>   ==================
> --- linux.orig/Documentation/translations/zh_CN/filesystems/gfs2/index.rst
> +++ linux/Documentation/translations/zh_CN/filesystems/gfs2/index.rst
> @@ -2,14 +2,6 @@
>   
>   .. include:: ../../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> -   邵明寅 Shao Mingyin <shao.mingyin@zte.com.cn>
> -
> -:校译:
> -
> -   杨涛 yang tao <yang.tao172@zte.com.cn>
> -
>   =====================================
>   全局文件系统 2 (Global File System 2)
>   =====================================
> --- linux.orig/Documentation/translations/zh_CN/filesystems/gfs2/uevents.rst
> +++ linux/Documentation/translations/zh_CN/filesystems/gfs2/uevents.rst
> @@ -2,14 +2,6 @@
>   
>   .. include:: ../../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> -   邵明寅 Shao Mingyin <shao.mingyin@zte.com.cn>
> -
> -:校译:
> -
> -   杨涛 yang tao <yang.tao172@zte.com.cn>
> -
>   ===============
>   uevents 与 GFS2
>   ===============
> --- linux.orig/Documentation/translations/zh_CN/filesystems/index.rst
> +++ linux/Documentation/translations/zh_CN/filesystems/index.rst
> @@ -2,8 +2,6 @@
>   
>   .. include:: ../disclaimer-zh_CN.rst
>   
> -:Translator: Wang Wenhu <wenhu.wang@vivo.com>
> -
>   .. _cn_filesystems_index:
>   
>   ========================
> --- linux.orig/Documentation/translations/zh_CN/filesystems/inotify.rst
> +++ linux/Documentation/translations/zh_CN/filesystems/inotify.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/filesystems/inotify.rst
>   
> -:翻译:
> -
> -   王龙杰 Wang Longjie <wang.longjie1@zte.com.cn>
> -
>   ==========================================
>   Inotify - 一个强大且简单的文件变更通知系统
>   ==========================================
> --- linux.orig/Documentation/translations/zh_CN/filesystems/sysfs.txt
> +++ linux/Documentation/translations/zh_CN/filesystems/sysfs.txt
> @@ -18,8 +18,6 @@
>   英文版维护者： Patrick Mochel	<mochel@osdl.org>
>   		Mike Murphy <mamurph@cs.clemson.edu>
>   中文版维护者： 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -中文版翻译者： 傅炜 Fu Wei <tekkamanninja@gmail.com>
> -中文版校译者： 傅炜 Fu Wei <tekkamanninja@gmail.com>
>   
>   
>   以下为正文
> --- linux.orig/Documentation/translations/zh_CN/filesystems/tmpfs.rst
> +++ linux/Documentation/translations/zh_CN/filesystems/tmpfs.rst
> @@ -4,8 +4,6 @@
>   
>   :Original: Documentation/filesystems/tmpfs.rst
>   
> -translated by Wang Qing<wangqing@vivo.com>
> -
>   =====
>   Tmpfs
>   =====
> --- linux.orig/Documentation/translations/zh_CN/filesystems/ubifs-authentication.rst
> +++ linux/Documentation/translations/zh_CN/filesystems/ubifs-authentication.rst
> @@ -4,14 +4,6 @@
>   
>   :Original: Documentation/filesystems/ubifs-authentication.rst
>   
> -:翻译:
> -
> -   邵明寅 Shao Mingyin <shao.mingyin@zte.com.cn>
> -
> -:校译:
> -
> -   杨涛 yang tao <yang.tao172@zte.com.cn>
> -
>   =============
>   UBIFS认证支持
>   =============
> --- linux.orig/Documentation/translations/zh_CN/filesystems/ubifs.rst
> +++ linux/Documentation/translations/zh_CN/filesystems/ubifs.rst
> @@ -4,14 +4,6 @@
>   
>   :Original: Documentation/filesystems/ubifs.rst
>   
> -:翻译:
> -
> -   邵明寅 Shao Mingyin <shao.mingyin@zte.com.cn>
> -
> -:校译:
> -
> -   杨涛 yang tao <yang.tao172@zte.com.cn>
> -
>   ============
>   UBI 文件系统
>   ============
> --- linux.orig/Documentation/translations/zh_CN/filesystems/virtiofs.rst
> +++ linux/Documentation/translations/zh_CN/filesystems/virtiofs.rst
> @@ -4,13 +4,6 @@
>   
>   :Original: :ref:`Documentation/filesystems/virtiofs.rst <virtiofs_index>`
>   
> -译者
> -::
> -
> -	中文版维护者： 王文虎 Wang Wenhu <wenhu.wang@vivo.com>
> -	中文版翻译者： 王文虎 Wang Wenhu <wenhu.wang@vivo.com>
> -	中文版校译者： 王文虎 Wang Wenhu <wenhu.wang@vivo.com>
> -
>   ===========================================
>   virtiofs: virtio-fs 主机<->客机共享文件系统
>   ===========================================
> --- linux.orig/Documentation/translations/zh_CN/iio/ep93xx_adc.rst
> +++ linux/Documentation/translations/zh_CN/iio/ep93xx_adc.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/iio/ep93xx_adc.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_iio_ep93xx_adc:
>   
>   ==================================
> --- linux.orig/Documentation/translations/zh_CN/iio/iio_configfs.rst
> +++ linux/Documentation/translations/zh_CN/iio/iio_configfs.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/iio/iio_configfs.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_iio_configfs:
>   
>   =====================
> --- linux.orig/Documentation/translations/zh_CN/iio/index.rst
> +++ linux/Documentation/translations/zh_CN/iio/index.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/iio/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   .. _cn_iio_index:
>   
>   ========
> --- linux.orig/Documentation/translations/zh_CN/infiniband/core_locking.rst
> +++ linux/Documentation/translations/zh_CN/infiniband/core_locking.rst
> @@ -3,15 +3,6 @@
>   
>   :Original: Documentation/infiniband/core_locking.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 王普宇 Puyu Wang <realpuyuwang@gmail.com>
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_infiniband_core_locking:
>   
>   ==================
> --- linux.orig/Documentation/translations/zh_CN/infiniband/index.rst
> +++ linux/Documentation/translations/zh_CN/infiniband/index.rst
> @@ -4,15 +4,6 @@
>   
>   :Original: Documentation/infiniband/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 王普宇 Puyu Wang <realpuyuwang@gmail.com>
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_infiniband_index:
>   
>   ==========
> --- linux.orig/Documentation/translations/zh_CN/infiniband/ipoib.rst
> +++ linux/Documentation/translations/zh_CN/infiniband/ipoib.rst
> @@ -2,15 +2,6 @@
>   
>   :Original: Documentation/infiniband/ipoib.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 王普宇 Puyu Wang <realpuyuwang@gmail.com>
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_infiniband_ipoib:
>   
>   =========================
> --- linux.orig/Documentation/translations/zh_CN/infiniband/sysfs.rst
> +++ linux/Documentation/translations/zh_CN/infiniband/sysfs.rst
> @@ -2,15 +2,6 @@
>   
>   :Original: Documentation/infiniband/sysfs.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 王普宇 Puyu Wang <realpuyuwang@gmail.com>
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_infiniband_sysfs:
>   
>   =========
> --- linux.orig/Documentation/translations/zh_CN/infiniband/tag_matching.rst
> +++ linux/Documentation/translations/zh_CN/infiniband/tag_matching.rst
> @@ -2,15 +2,6 @@
>   
>   :Original: Documentation/infiniband/tag_matching.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 王普宇 Puyu Wang <realpuyuwang@gmail.com>
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_infiniband_tag_matching:
>   
>   ============
> --- linux.orig/Documentation/translations/zh_CN/infiniband/user_mad.rst
> +++ linux/Documentation/translations/zh_CN/infiniband/user_mad.rst
> @@ -2,15 +2,6 @@
>   
>   :Original: Documentation/infiniband/user_mad.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 王普宇 Puyu Wang <realpuyuwang@gmail.com>
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_infiniband_user_mad:
>   
>   ===============
> --- linux.orig/Documentation/translations/zh_CN/infiniband/user_verbs.rst
> +++ linux/Documentation/translations/zh_CN/infiniband/user_verbs.rst
> @@ -2,15 +2,6 @@
>   
>   :Original: Documentation/infiniband/user_verbs.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 王普宇 Puyu Wang <realpuyuwang@gmail.com>
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_infiniband_user_verbs:
>   
>   =================
> --- linux.orig/Documentation/translations/zh_CN/kbuild/gcc-plugins.rst
> +++ linux/Documentation/translations/zh_CN/kbuild/gcc-plugins.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/kbuild/gcc-plugins.rst
> -:Translator: 慕冬亮 Dongliang Mu <dzm91@hust.edu.cn>
>   
>   ================
>   GCC 插件基础设施
> --- linux.orig/Documentation/translations/zh_CN/kbuild/headers_install.rst
> +++ linux/Documentation/translations/zh_CN/kbuild/headers_install.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/kbuild/headers_install.rst
> -:Translator: 慕冬亮 Dongliang Mu <dzm91@hust.edu.cn>
>   
>   ============================
>   导出内核头文件供用户空间使用
> --- linux.orig/Documentation/translations/zh_CN/kbuild/index.rst
> +++ linux/Documentation/translations/zh_CN/kbuild/index.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/kbuild/index.rst
> -:Translator: 慕冬亮 Dongliang Mu <dzm91@hust.edu.cn>
>   
>   ============
>   内核编译系统
> --- linux.orig/Documentation/translations/zh_CN/kbuild/kbuild.rst
> +++ linux/Documentation/translations/zh_CN/kbuild/kbuild.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/kbuild/kbuild.rst
> -:Translator: 慕冬亮 Dongliang Mu <dzm91@hust.edu.cn>
>   
>   ======
>   Kbuild
> --- linux.orig/Documentation/translations/zh_CN/kbuild/kconfig.rst
> +++ linux/Documentation/translations/zh_CN/kbuild/kconfig.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/kbuild/kconfig.rst
> -:Translator: 慕冬亮 Dongliang Mu <dzm91@hust.edu.cn>
>   
>   ================
>   配置目标和编辑器
> --- linux.orig/Documentation/translations/zh_CN/kbuild/llvm.rst
> +++ linux/Documentation/translations/zh_CN/kbuild/llvm.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/kbuild/llvm.rst
> -:Translator: 慕冬亮 Dongliang Mu <dzm91@hust.edu.cn>
>   
>   ==========================
>   使用 Clang/LLVM 构建 Linux
> --- linux.orig/Documentation/translations/zh_CN/kbuild/reproducible-builds.rst
> +++ linux/Documentation/translations/zh_CN/kbuild/reproducible-builds.rst
> @@ -4,8 +4,6 @@
>   
>   :Original: Documentation/kbuild/reproducible-builds.rst
>   
> -:Translator: 慕冬亮 Dongliang Mu <dzm91@hust.edu.cn>
> -
>   ============
>   可重现的构建
>   ============
> --- linux.orig/Documentation/translations/zh_CN/kernel-hacking/hacking.rst
> +++ linux/Documentation/translations/zh_CN/kernel-hacking/hacking.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/kernel-hacking/hacking.rst
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   ==============
>   内核骇客指北
>   ==============
> --- linux.orig/Documentation/translations/zh_CN/kernel-hacking/index.rst
> +++ linux/Documentation/translations/zh_CN/kernel-hacking/index.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/kernel-hacking/index.rst
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   =============
>   内核骇客指南
>   =============
> --- linux.orig/Documentation/translations/zh_CN/locking/index.rst
> +++ linux/Documentation/translations/zh_CN/locking/index.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/locking/index.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   ==
>   锁
>   ==
> --- linux.orig/Documentation/translations/zh_CN/locking/mutex-design.rst
> +++ linux/Documentation/translations/zh_CN/locking/mutex-design.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/locking/mutex-design.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   ================
>   通用互斥锁子系统
>   ================
> --- linux.orig/Documentation/translations/zh_CN/locking/spinlocks.rst
> +++ linux/Documentation/translations/zh_CN/locking/spinlocks.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/locking/spinlocks.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   ==========
>   加锁的教训
>   ==========
> --- linux.orig/Documentation/translations/zh_CN/maintainer/configure-git.rst
> +++ linux/Documentation/translations/zh_CN/maintainer/configure-git.rst
> @@ -2,11 +2,6 @@
>   
>   :Original: Documentation/maintainer/configure-git.rst
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> - 袁维杰 Weijie Yuan <wy@wyuan.org>
> -
>   配置 Git
>   ========
>   
> --- linux.orig/Documentation/translations/zh_CN/maintainer/maintainer-entry-profile.rst
> +++ linux/Documentation/translations/zh_CN/maintainer/maintainer-entry-profile.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/maintainer/maintainer-entry-profile.rst
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   .. _maintainerentryprofile_zh:
>   
>   维护者条目概要
> --- linux.orig/Documentation/translations/zh_CN/maintainer/modifying-patches.rst
> +++ linux/Documentation/translations/zh_CN/maintainer/modifying-patches.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/maintainer/modifying-patches.rst
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   .. _modifyingpatches_zh:
>   
>   修改补丁
> --- linux.orig/Documentation/translations/zh_CN/maintainer/pull-requests.rst
> +++ linux/Documentation/translations/zh_CN/maintainer/pull-requests.rst
> @@ -2,11 +2,6 @@
>   
>   :Original: Documentation/maintainer/pull-requests.rst
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> - 袁维杰 Weijie Yuan <wy@wyuan.org>
> -
>   如何创建拉取请求
>   ================
>   
> --- linux.orig/Documentation/translations/zh_CN/maintainer/rebasing-and-merging.rst
> +++ linux/Documentation/translations/zh_CN/maintainer/rebasing-and-merging.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/maintainer/rebasing-and-merging.rst
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   ==========
>   变基与合并
>   ==========
> --- linux.orig/Documentation/translations/zh_CN/mm/active_mm.rst
> +++ linux/Documentation/translations/zh_CN/mm/active_mm.rst
> @@ -2,13 +2,6 @@
>   
>   :Original: Documentation/mm/active_mm.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   =========
>   Active MM
>   =========
> --- linux.orig/Documentation/translations/zh_CN/mm/balance.rst
> +++ linux/Documentation/translations/zh_CN/mm/balance.rst
> @@ -2,13 +2,6 @@
>   
>   :Original: Documentation/mm/balance.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   ========
>   内存平衡
>   ========
> --- linux.orig/Documentation/translations/zh_CN/mm/damon/api.rst
> +++ linux/Documentation/translations/zh_CN/mm/damon/api.rst
> @@ -2,13 +2,6 @@
>   
>   :Original: Documentation/mm/damon/api.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   =======
>   API参考
>   =======
> --- linux.orig/Documentation/translations/zh_CN/mm/damon/design.rst
> +++ linux/Documentation/translations/zh_CN/mm/damon/design.rst
> @@ -2,13 +2,6 @@
>   
>   :Original: Documentation/mm/damon/design.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   ====
>   设计
>   ====
> --- linux.orig/Documentation/translations/zh_CN/mm/damon/faq.rst
> +++ linux/Documentation/translations/zh_CN/mm/damon/faq.rst
> @@ -2,13 +2,6 @@
>   
>   :Original: Documentation/mm/damon/faq.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   ========
>   常见问题
>   ========
> --- linux.orig/Documentation/translations/zh_CN/mm/damon/index.rst
> +++ linux/Documentation/translations/zh_CN/mm/damon/index.rst
> @@ -2,13 +2,6 @@
>   
>   :Original: Documentation/mm/damon/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   ==========================
>   DAMON:数据访问监视器
>   ==========================
> --- linux.orig/Documentation/translations/zh_CN/mm/free_page_reporting.rst
> +++ linux/Documentation/translations/zh_CN/mm/free_page_reporting.rst
> @@ -2,12 +2,6 @@
>   
>   :Original: Documentation/mm/free_page_reporting.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ==========
>   空闲页报告
>   ==========
> --- linux.orig/Documentation/translations/zh_CN/mm/highmem.rst
> +++ linux/Documentation/translations/zh_CN/mm/highmem.rst
> @@ -2,12 +2,6 @@
>   
>   :Original: Documentation/mm/highmem.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ==========
>   高内存处理
>   ==========
> --- linux.orig/Documentation/translations/zh_CN/mm/hmm.rst
> +++ linux/Documentation/translations/zh_CN/mm/hmm.rst
> @@ -2,12 +2,6 @@
>   
>   :Original: Documentation/mm/hmm.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ==================
>   异构内存管理 (HMM)
>   ==================
> --- linux.orig/Documentation/translations/zh_CN/mm/hugetlbfs_reserv.rst
> +++ linux/Documentation/translations/zh_CN/mm/hugetlbfs_reserv.rst
> @@ -2,12 +2,6 @@
>   
>   :Original: Documentation/mm/hugetlbfs_reserv.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ==============
>   Hugetlbfs 预留
>   ==============
> --- linux.orig/Documentation/translations/zh_CN/mm/hwpoison.rst
> +++ linux/Documentation/translations/zh_CN/mm/hwpoison.rst
> @@ -1,13 +1,6 @@
>   
>   :Original: Documentation/mm/hwpoison.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   ========
>   hwpoison
>   ========
> --- linux.orig/Documentation/translations/zh_CN/mm/index.rst
> +++ linux/Documentation/translations/zh_CN/mm/index.rst
> @@ -2,12 +2,6 @@
>   
>   :Original: Documentation/mm/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   =================
>   Linux内存管理文档
>   =================
> --- linux.orig/Documentation/translations/zh_CN/mm/ksm.rst
> +++ linux/Documentation/translations/zh_CN/mm/ksm.rst
> @@ -2,10 +2,6 @@
>   
>   :Original: Documentation/mm/ksm.rst
>   
> -:翻译:
> -
> -   徐鑫 xu xin <xu.xin16@zte.com.cn>
> -
>   ============
>   内核同页合并
>   ============
> --- linux.orig/Documentation/translations/zh_CN/mm/memory-model.rst
> +++ linux/Documentation/translations/zh_CN/mm/memory-model.rst
> @@ -2,13 +2,6 @@
>   
>   :Original: Documentation/mm/memory-model.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   ============
>   物理内存模型
>   ============
> --- linux.orig/Documentation/translations/zh_CN/mm/mmu_notifier.rst
> +++ linux/Documentation/translations/zh_CN/mm/mmu_notifier.rst
> @@ -1,13 +1,5 @@
>   :Original: Documentation/mm/mmu_notifier.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
> -
>   什么时候需要页表锁内通知？
>   ==========================
>   
> --- linux.orig/Documentation/translations/zh_CN/mm/numa.rst
> +++ linux/Documentation/translations/zh_CN/mm/numa.rst
> @@ -1,12 +1,5 @@
>   :Original: Documentation/mm/numa.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   始于1999年11月，作者： <kanoj@sgi.com>
>   
>   ==========================
> --- linux.orig/Documentation/translations/zh_CN/mm/overcommit-accounting.rst
> +++ linux/Documentation/translations/zh_CN/mm/overcommit-accounting.rst
> @@ -1,13 +1,5 @@
>   :Original: Documentation/mm/overcommit-accounting.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
> -
>   ==============
>   超量使用审计
>   ==============
> --- linux.orig/Documentation/translations/zh_CN/mm/page_frags.rst
> +++ linux/Documentation/translations/zh_CN/mm/page_frags.rst
> @@ -1,12 +1,5 @@
>   :Original: Documentation/mm/page_frags.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   ========
>   页面片段
>   ========
> --- linux.orig/Documentation/translations/zh_CN/mm/page_migration.rst
> +++ linux/Documentation/translations/zh_CN/mm/page_migration.rst
> @@ -2,12 +2,6 @@
>   
>   :Original: Documentation/mm/page_migration.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ========
>   页面迁移
>   ========
> --- linux.orig/Documentation/translations/zh_CN/mm/page_owner.rst
> +++ linux/Documentation/translations/zh_CN/mm/page_owner.rst
> @@ -1,12 +1,5 @@
>   :Original: Documentation/mm/page_owner.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   ================================
>   page owner: 跟踪谁分配的每个页面
>   ================================
> --- linux.orig/Documentation/translations/zh_CN/mm/page_table_check.rst
> +++ linux/Documentation/translations/zh_CN/mm/page_table_check.rst
> @@ -2,13 +2,6 @@
>   
>   :Original: Documentation/mm/page_table_check.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   ========
>   页表检查
>   ========
> --- linux.orig/Documentation/translations/zh_CN/mm/page_tables.rst
> +++ linux/Documentation/translations/zh_CN/mm/page_tables.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/mm/page_tables.rst
>   
> -:翻译:
> -
> - 张鹏宇 Pengyu Zhang <zpenya1314@gmail.com>
> -
> -:校译:
> -
>   ====
>   页表
>   ====
> --- linux.orig/Documentation/translations/zh_CN/mm/physical_memory.rst
> +++ linux/Documentation/translations/zh_CN/mm/physical_memory.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/mm/physical_memory.rst
>   
> -:翻译:
> -
> -   王亚鑫 Yaxin Wang <wang.yaxin@zte.com.cn>
> -
>   ========
>   物理内存
>   ========
> --- linux.orig/Documentation/translations/zh_CN/mm/remap_file_pages.rst
> +++ linux/Documentation/translations/zh_CN/mm/remap_file_pages.rst
> @@ -1,12 +1,5 @@
>   :Original: Documentation/mm/remap_file_pages.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   ==============================
>   remap_file_pages()系统调用
>   ==============================
> --- linux.orig/Documentation/translations/zh_CN/mm/split_page_table_lock.rst
> +++ linux/Documentation/translations/zh_CN/mm/split_page_table_lock.rst
> @@ -1,12 +1,5 @@
>   :Original: Documentation/mm/split_page_table_lock.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   =================================
>   分页表锁（split page table lock）
>   =================================
> --- linux.orig/Documentation/translations/zh_CN/mm/vmalloced-kernel-stacks.rst
> +++ linux/Documentation/translations/zh_CN/mm/vmalloced-kernel-stacks.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/mm/vmalloced-kernel-stacks.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ====================
>   支持虚拟映射的内核栈
>   ====================
> --- linux.orig/Documentation/translations/zh_CN/mm/zsmalloc.rst
> +++ linux/Documentation/translations/zh_CN/mm/zsmalloc.rst
> @@ -1,11 +1,5 @@
>   :Original: Documentation/mm/zsmalloc.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ========
>   zsmalloc
>   ========
> --- linux.orig/Documentation/translations/zh_CN/networking/alias.rst
> +++ linux/Documentation/translations/zh_CN/networking/alias.rst
> @@ -4,12 +4,6 @@
>   
>   :Original: Documentation/networking/alias.rst
>   
> -:翻译:
> -
> - 邱禹潭 Qiu Yutan <qiu.yutan@zte.com.cn>
> -
> -:校译:
> -
>   ======
>   IP别名
>   ======
> --- linux.orig/Documentation/translations/zh_CN/networking/driver.rst
> +++ linux/Documentation/translations/zh_CN/networking/driver.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/networking/driver.rst
>   
> -:翻译:
> -
> -	陈思为 Siwei Chen <businiaoanka@anka1.top>
> -
>   ================
>   Softnet 驱动问题
>   ================
> --- linux.orig/Documentation/translations/zh_CN/networking/generic-hdlc.rst
> +++ linux/Documentation/translations/zh_CN/networking/generic-hdlc.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/networking/generic-hdlc.rst
>   
> -:翻译:
> -
> -   孙渔喜 Sun yuxi <sun.yuxi@zte.com.cn>
> -
>   ==========
>   通用HDLC层
>   ==========
> --- linux.orig/Documentation/translations/zh_CN/networking/index.rst
> +++ linux/Documentation/translations/zh_CN/networking/index.rst
> @@ -2,12 +2,6 @@
>   
>   .. include:: ../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> - 王亚鑫 Wang Yaxin <wang.yaxin@zte.com.cn>
> -
> -:校译:
> -
>   网络
>   ====
>   
> --- linux.orig/Documentation/translations/zh_CN/networking/ipv6.rst
> +++ linux/Documentation/translations/zh_CN/networking/ipv6.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/networking/ipv6.rst
>   
> -:翻译:
> -
> -	陈思为 Siwei Chen <businiaoanka@anka1.top>
> -
>   ====
>   IPv6
>   ====
> --- linux.orig/Documentation/translations/zh_CN/networking/mptcp-sysctl.rst
> +++ linux/Documentation/translations/zh_CN/networking/mptcp-sysctl.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/networking/mptcp-sysctl.rst
>   
> -:翻译:
> -
> -   孙渔喜 Sun yuxi <sun.yuxi@zte.com.cn>
> -
>   ================
>   MPTCP Sysfs 变量
>   ================
> --- linux.orig/Documentation/translations/zh_CN/networking/msg_zerocopy.rst
> +++ linux/Documentation/translations/zh_CN/networking/msg_zerocopy.rst
> @@ -4,15 +4,6 @@
>   
>   :Original: Documentation/networking/msg_zerocopy.rst
>   
> -:翻译:
> -
> -   王亚鑫 Wang Yaxin <wang.yaxin@zte.com.cn>
> -
> -:校译:
> -
> -   - 徐鑫 xu xin <xu.xin16@zte.com.cn>
> -   - 何配林 He Peilin <he.peilin@zte.com.cn>
> -
>   ============
>   MSG_ZEROCOPY
>   ============
> --- linux.orig/Documentation/translations/zh_CN/networking/napi.rst
> +++ linux/Documentation/translations/zh_CN/networking/napi.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/networking/napi.rst
>   
> -:翻译:
> -
> -   王亚鑫 Yaxin Wang <wang.yaxin@zte.com.cn>
> -
>   ====
>   NAPI
>   ====
> --- linux.orig/Documentation/translations/zh_CN/networking/netif-msg.rst
> +++ linux/Documentation/translations/zh_CN/networking/netif-msg.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/networking/netif-msg.rst
>   
> -:翻译:
> -
> -   王亚鑫 Wang Yaxin <wang.yaxin@zte.com.cn>
> -
>   ================
>   网络接口消息级别
>   ================
> --- linux.orig/Documentation/translations/zh_CN/networking/netmem.rst
> +++ linux/Documentation/translations/zh_CN/networking/netmem.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/networking/netmem.rst
>   
> -:翻译:
> -
> -   王亚鑫 Wang Yaxin <wang.yaxin@zte.com.cn>
> -
>   ==================
>   网络驱动支持Netmem
>   ==================
> --- linux.orig/Documentation/translations/zh_CN/networking/secid.rst
> +++ linux/Documentation/translations/zh_CN/networking/secid.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/networking/secid.rst
>   
> -:翻译:
> -
> -	陈思为 Siwei Chen <businiaoanka@anka1.top>
> -
>   =================
>   LSM/SeLinux secid
>   =================
> --- linux.orig/Documentation/translations/zh_CN/networking/sriov.rst
> +++ linux/Documentation/translations/zh_CN/networking/sriov.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/networking/sriov.rst
>   
> -:翻译:
> -
> -	陈思为 Siwei Chen <businiaoanka@anka1.top>
> -
>   ===============
>   网卡 SR-IOV API
>   ===============
> --- linux.orig/Documentation/translations/zh_CN/networking/team.rst
> +++ linux/Documentation/translations/zh_CN/networking/team.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/networking/team.rst
>   
> -:翻译:
> -
> -	陈思为 Siwei Chen <businiaoanka@anka1.top>
> -
>   ====================
>   Team（网络接口聚合）
>   ====================
> --- linux.orig/Documentation/translations/zh_CN/networking/timestamping.rst
> +++ linux/Documentation/translations/zh_CN/networking/timestamping.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/networking/timestamping.rst
>   
> -:翻译:
> -
> -   王亚鑫 Wang Yaxin <wang.yaxin@zte.com.cn>
> -
>   ======
>   时间戳
>   ======
> --- linux.orig/Documentation/translations/zh_CN/networking/vxlan.rst
> +++ linux/Documentation/translations/zh_CN/networking/vxlan.rst
> @@ -3,15 +3,6 @@
>   
>   :Original: Documentation/networking/vxlan.rst
>   
> -:翻译:
> -
> - 范雨 Fan Yu <fan.yu9@zte.com.cn>
> -
> -:校译:
> -
> - - 邱禹潭 Qiu Yutan <qiu.yutan@zte.com.cn>
> - - 徐鑫 xu xin <xu.xin16@zte.com.cn>
> -
>   ==========================
>   虚拟扩展本地局域网协议文档
>   ==========================
> --- linux.orig/Documentation/translations/zh_CN/networking/xfrm/xfrm_proc.rst
> +++ linux/Documentation/translations/zh_CN/networking/xfrm/xfrm_proc.rst
> @@ -2,10 +2,6 @@
>   
>   .. include:: ../../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> -   王亚鑫 Wang Yaxin <wang.yaxin@zte.com.cn>
> -
>   =================================
>   XFRM proc - /proc/net/xfrm_* 文件
>   =================================
> --- linux.orig/Documentation/translations/zh_CN/PCI/acpi-info.rst
> +++ linux/Documentation/translations/zh_CN/PCI/acpi-info.rst
> @@ -3,13 +3,6 @@
>   
>   :Original: Documentation/PCI/acpi-info.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   =====================
>   PCI主桥的ACPI注意事项
>   =====================
> --- linux.orig/Documentation/translations/zh_CN/PCI/index.rst
> +++ linux/Documentation/translations/zh_CN/PCI/index.rst
> @@ -3,13 +3,6 @@
>   
>   :Original: Documentation/PCI/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
>   ===================
>   Linux PCI总线子系统
>   ===================
> --- linux.orig/Documentation/translations/zh_CN/PCI/msi-howto.rst
> +++ linux/Documentation/translations/zh_CN/PCI/msi-howto.rst
> @@ -4,14 +4,6 @@
>   
>   :Original: Documentation/PCI/msi-howto.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
> -
>   ===========
>   MSI驱动指南
>   ===========
> --- linux.orig/Documentation/translations/zh_CN/PCI/pci-iov-howto.rst
> +++ linux/Documentation/translations/zh_CN/PCI/pci-iov-howto.rst
> @@ -4,14 +4,6 @@
>   
>   :Original: Documentation/PCI/pci-iov-howto.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
> -
>   .. _cn_pci-iov-howto:
>   
>   ==========================
> --- linux.orig/Documentation/translations/zh_CN/PCI/pci.rst
> +++ linux/Documentation/translations/zh_CN/PCI/pci.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/PCI/pci.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
> -
>   .. _cn_PCI_pci.rst:
>   
>   ===================
> --- linux.orig/Documentation/translations/zh_CN/PCI/pciebus-howto.rst
> +++ linux/Documentation/translations/zh_CN/PCI/pciebus-howto.rst
> @@ -4,14 +4,6 @@
>   
>   :Original: Documentation/PCI/pciebus-howto.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
> -
>   .. _cn_pciebus-howto:
>   
>   ===========================
> --- linux.orig/Documentation/translations/zh_CN/PCI/sysfs-pci.rst
> +++ linux/Documentation/translations/zh_CN/PCI/sysfs-pci.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/PCI/sysfs-pci.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
> -
>   ========================
>   通过sysfs访问PCI设备资源
>   ========================
> --- linux.orig/Documentation/translations/zh_CN/peci/index.rst
> +++ linux/Documentation/translations/zh_CN/peci/index.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/peci/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   =================
>   Linux PECI 子系统
>   =================
> --- linux.orig/Documentation/translations/zh_CN/peci/peci.rst
> +++ linux/Documentation/translations/zh_CN/peci/peci.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/peci/peci.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
>   ====
>   概述
>   ====
> --- linux.orig/Documentation/translations/zh_CN/power/energy-model.rst
> +++ linux/Documentation/translations/zh_CN/power/energy-model.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/power/energy-model.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   ============
>   设备能量模型
>   ============
> --- linux.orig/Documentation/translations/zh_CN/power/index.rst
> +++ linux/Documentation/translations/zh_CN/power/index.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/power/index.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   ========
>   电源管理
>   ========
> --- linux.orig/Documentation/translations/zh_CN/power/opp.rst
> +++ linux/Documentation/translations/zh_CN/power/opp.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/power/opp.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   ======================
>   操作性能值（OPP）库
>   ======================
> --- linux.orig/Documentation/translations/zh_CN/process/1.Intro.rst
> +++ linux/Documentation/translations/zh_CN/process/1.Intro.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: :ref:`Documentation/process/1.Intro.rst <development_process_intro>`
>   
> -:Translator:
> -
> - 时奎亮 Alex Shi <alex.shi@linux.alibaba.com>
> -
> -:校译:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   .. _cn_development_process_intro:
>   
>   引言
> --- linux.orig/Documentation/translations/zh_CN/process/2.Process.rst
> +++ linux/Documentation/translations/zh_CN/process/2.Process.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: :ref:`Documentation/process/2.Process.rst <development_process>`
>   
> -:Translator:
> -
> - 时奎亮 Alex Shi <alex.shi@linux.alibaba.com>
> -
> -:校译:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   .. _cn_development_process:
>   
>   开发流程如何进行
> --- linux.orig/Documentation/translations/zh_CN/process/3.Early-stage.rst
> +++ linux/Documentation/translations/zh_CN/process/3.Early-stage.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: :ref:`Documentation/process/3.Early-stage.rst <development_early_stage>`
>   
> -:Translator:
> -
> - 时奎亮 Alex Shi <alex.shi@linux.alibaba.com>
> -
> -:校译:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   .. _cn_development_early_stage:
>   
>   早期规划
> --- linux.orig/Documentation/translations/zh_CN/process/4.Coding.rst
> +++ linux/Documentation/translations/zh_CN/process/4.Coding.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: :ref:`Documentation/process/4.Coding.rst <development_coding>`
>   
> -:Translator:
> -
> - 时奎亮 Alex Shi <alex.shi@linux.alibaba.com>
> -
> -:校译:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   .. _cn_development_coding:
>   
>   使代码正确
> --- linux.orig/Documentation/translations/zh_CN/process/5.Posting.rst
> +++ linux/Documentation/translations/zh_CN/process/5.Posting.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: :ref:`Documentation/process/5.Posting.rst <development_posting>`
>   
> -:Translator:
> -
> - 时奎亮 Alex Shi <alex.shi@linux.alibaba.com>
> -
> -:校译:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   .. _cn_development_posting:
>   
>   发布补丁
> --- linux.orig/Documentation/translations/zh_CN/process/6.Followthrough.rst
> +++ linux/Documentation/translations/zh_CN/process/6.Followthrough.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: :ref:`Documentation/process/6.Followthrough.rst <development_followthrough>`
>   
> -:Translator:
> -
> - 时奎亮 Alex Shi <alex.shi@linux.alibaba.com>
> -
> -:校译:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   .. _cn_development_followthrough:
>   
>   跟进
> --- linux.orig/Documentation/translations/zh_CN/process/7.AdvancedTopics.rst
> +++ linux/Documentation/translations/zh_CN/process/7.AdvancedTopics.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: :ref:`Documentation/process/7.AdvancedTopics.rst <development_advancedtopics>`
>   
> -:Translator:
> -
> - 时奎亮 Alex Shi <alex.shi@linux.alibaba.com>
> -
> -:校译:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
>   .. _cn_development_advancedtopics:
>   
>   高级主题
> --- linux.orig/Documentation/translations/zh_CN/process/8.Conclusion.rst
> +++ linux/Documentation/translations/zh_CN/process/8.Conclusion.rst
> @@ -1,13 +1,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: :ref:`Documentation/process/8.Conclusion.rst <development_conclusion>`
> -:Translator:
> -
> - 时奎亮 Alex Shi <alex.shi@linux.alibaba.com>
> -
> -:校译:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
>   
>   .. _cn_development_conclusion:
>   
> --- linux.orig/Documentation/translations/zh_CN/process/applying-patches.rst
> +++ linux/Documentation/translations/zh_CN/process/applying-patches.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/process/applying-patches.rst
>   
> -:翻译:
> -
> - 袁维杰 Weijie Yuan <wy@wyuan.org>
> -
>   .. _zh_applying_patches:
>   
>   将补丁应用到 Linux 内核
> --- linux.orig/Documentation/translations/zh_CN/process/changes.rst
> +++ linux/Documentation/translations/zh_CN/process/changes.rst
> @@ -3,8 +3,6 @@
>   
>   :Original: Documentation/process/changes.rst
>   
> -:翻译: 裘剑东 Jiandong Qiu <qiujiandong1998@gmail.com>
> -
>   ==================
>   编译内核的最小需求
>   ==================
> --- linux.orig/Documentation/translations/zh_CN/process/code-of-conduct-interpretation.rst
> +++ linux/Documentation/translations/zh_CN/process/code-of-conduct-interpretation.rst
> @@ -1,7 +1,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: :ref:`Documentation/process/code-of-conduct-interpretation.rst <code_of_conduct_interpretation>`
> -:Translator: Alex Shi <alex.shi@linux.alibaba.com>
>   
>   .. _cn_code_of_conduct_interpretation:
>   
> --- linux.orig/Documentation/translations/zh_CN/process/code-of-conduct.rst
> +++ linux/Documentation/translations/zh_CN/process/code-of-conduct.rst
> @@ -1,7 +1,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: :ref:`Documentation/process/code-of-conduct.rst <code_of_conduct>`
> -:Translator: Alex Shi <alex.shi@linux.alibaba.com>
>   
>   .. _cn_code_of_conduct:
>   
> --- linux.orig/Documentation/translations/zh_CN/process/coding-assistants.rst
> +++ linux/Documentation/translations/zh_CN/process/coding-assistants.rst
> @@ -2,9 +2,6 @@
>   
>   .. include:: ../disclaimer-zh_CN.rst
>   
> -:翻译:
> - - 慕冬亮 Dongliang Mu <dzm91@hust.edu.cn>
> -
>   AI 编程助手
>   +++++++++++
>   
> --- linux.orig/Documentation/translations/zh_CN/process/coding-style.rst
> +++ linux/Documentation/translations/zh_CN/process/coding-style.rst
> @@ -4,18 +4,6 @@
>   
>   .. _cn_codingstyle:
>   
> -:译者:
> - - 张乐 Zhang Le <r0bertz@gentoo.org>
> - - Andy Deng <theandy.deng@gmail.com>
> - - 吴想成 <bobwxc@email.cn>
> -
> -:校译:
> - - 王聪 Wang Cong <xiyou.wangcong@gmail.com>
> - - wheelz <kernel.zeng@gmail.com>
> - - 管旭东 Xudong Guan <xudong.guan@gmail.com>
> - - Li Zefan <lizf@cn.fujitsu.com>
> - - Wang Chen <wangchen@cn.fujitsu.com>
> -
>   Linux 内核代码风格
>   ==================
>   
> --- linux.orig/Documentation/translations/zh_CN/process/cve.rst
> +++ linux/Documentation/translations/zh_CN/process/cve.rst
> @@ -1,7 +1,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/process/cve.rst
> -:Translator: Dongliang Mu <dzm91@hust.edu.cn>
>   
>   ====
>   CVEs
> --- linux.orig/Documentation/translations/zh_CN/process/debugging/gdb-kernel-debugging.rst
> +++ linux/Documentation/translations/zh_CN/process/debugging/gdb-kernel-debugging.rst
> @@ -2,8 +2,6 @@
>   
>   .. include:: ../../disclaimer-zh_CN.rst
>   
> -:Translator: 高超 gao chao <gaochao49@huawei.com>
> -
>   通过gdb调试内核和模块
>   =====================
>   
> --- linux.orig/Documentation/translations/zh_CN/process/development-process.rst
> +++ linux/Documentation/translations/zh_CN/process/development-process.rst
> @@ -1,7 +1,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: :ref:`Documentation/process/development-process.rst <development_process_main>`
> -:Translator: Alex Shi <alex.shi@linux.alibaba.com>
>   
>   .. _cn_development_process_main:
>   
> --- linux.orig/Documentation/translations/zh_CN/process/email-clients.rst
> +++ linux/Documentation/translations/zh_CN/process/email-clients.rst
> @@ -6,16 +6,6 @@
>   
>   :Original: Documentation/process/email-clients.rst
>   
> -:译者:
> - - 贾威威  Harry Wei <harryxiyou@gmail.com>
> - - 时奎亮  Alex Shi <alexs@kernel.org>
> - - 吴想成  Wu XiangCheng <bobwxc@email.cn>
> -
> -:校译:
> - - Yinglin Luan <synmyth@gmail.com>
> - - Xiaochen Wang <wangxiaochen0@gmail.com>
> - - yaxinsn <yaxinsn@163.com>
> -
>   Linux邮件客户端配置信息
>   =======================
>   
> --- linux.orig/Documentation/translations/zh_CN/process/embargoed-hardware-issues.rst
> +++ linux/Documentation/translations/zh_CN/process/embargoed-hardware-issues.rst
> @@ -1,7 +1,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: :ref:`Documentation/process/embargoed-hardware-issues.rst <embargoed_hardware_issues>`
> -:Translator: Alex Shi <alex.shi@linux.alibaba.com>
>   
>   被限制的硬件问题
>   ================
> --- linux.orig/Documentation/translations/zh_CN/process/generated-content.rst
> +++ linux/Documentation/translations/zh_CN/process/generated-content.rst
> @@ -2,9 +2,6 @@
>   
>   .. include:: ../disclaimer-zh_CN.rst
>   
> -:翻译:
> - - 慕冬亮 Dongliang Mu <dzm91@hust.edu.cn>
> -
>   ========================
>   工具生成内容的内核准则
>   ========================
> --- linux.orig/Documentation/translations/zh_CN/process/howto.rst
> +++ linux/Documentation/translations/zh_CN/process/howto.rst
> @@ -4,17 +4,6 @@
>   
>   :Original: :ref:`Documentation/process/howto.rst <process_howto>`
>   
> -译者::
> -
> -    英文版维护者： Greg Kroah-Hartman <greg@kroah.com>
> -    中文版维护者： 李阳  Li Yang <leoyang.li@nxp.com>
> -    中文版翻译者： 李阳  Li Yang <leoyang.li@nxp.com>
> -                   时奎亮 Alex Shi <alex.shi@linux.alibaba.com>
> -    中文版校译者:
> -                   钟宇  TripleX Chung <xxx.phy@gmail.com>
> -                   陈琦  Maggie Chen <chenqi@beyondsoft.com>
> -                   王聪  Wang Cong <xiyou.wangcong@gmail.com>
> -
>   如何参与Linux内核开发
>   =====================
>   
> --- linux.orig/Documentation/translations/zh_CN/process/index.rst
> +++ linux/Documentation/translations/zh_CN/process/index.rst
> @@ -5,10 +5,6 @@
>   
>   .. include:: ../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> - Alex Shi <alex.shi@linux.alibaba.com>
> -
>   ========================
>   与Linux 内核社区一起工作
>   ========================
> --- linux.orig/Documentation/translations/zh_CN/process/kernel-driver-statement.rst
> +++ linux/Documentation/translations/zh_CN/process/kernel-driver-statement.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: :ref:`Documentation/process/kernel-driver-statement.rst <process_statement_driver>`
> -:Translator: Alex Shi <alex.shi@linux.alibaba.com>
>   
>   内核驱动声明
>   ------------
> --- linux.orig/Documentation/translations/zh_CN/process/kernel-enforcement-statement.rst
> +++ linux/Documentation/translations/zh_CN/process/kernel-enforcement-statement.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: :ref:`Documentation/process/kernel-enforcement-statement.rst <process_statement_kernel>`
> -:Translator: Alex Shi <alex.shi@linux.alibaba.com>
>   
>   Linux 内核执行声明
>   ------------------
> --- linux.orig/Documentation/translations/zh_CN/process/license-rules.rst
> +++ linux/Documentation/translations/zh_CN/process/license-rules.rst
> @@ -3,7 +3,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: :ref:`Documentation/process/license-rules.rst <kernel_licensing>`
> -:Translator: Alex Shi <alex.shi@linux.alibaba.com>
>   
>   .. _cn_kernel_licensing:
>   
> --- linux.orig/Documentation/translations/zh_CN/process/maintainer-pgp-guide.rst
> +++ linux/Documentation/translations/zh_CN/process/maintainer-pgp-guide.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/process/maintainer-pgp-guide.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   ===================
>   内核维护者 PGP 指南
>   ===================
> --- linux.orig/Documentation/translations/zh_CN/process/management-style.rst
> +++ linux/Documentation/translations/zh_CN/process/management-style.rst
> @@ -1,7 +1,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: :ref:`Documentation/process/management-style.rst <managementstyle>`
> -:Translator: Alex Shi <alex.shi@linux.alibaba.com>
>   
>   .. _cn_managementstyle:
>   
> --- linux.orig/Documentation/translations/zh_CN/process/programming-language.rst
> +++ linux/Documentation/translations/zh_CN/process/programming-language.rst
> @@ -1,7 +1,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: :ref:`Documentation/process/programming-language.rst <programming_language>`
> -:Translator: Alex Shi <alex.shi@linux.alibaba.com>
>   
>   程序设计语言
>   ============
> --- linux.orig/Documentation/translations/zh_CN/process/researcher-guidelines.rst
> +++ linux/Documentation/translations/zh_CN/process/researcher-guidelines.rst
> @@ -6,9 +6,6 @@
>   
>   :Original: Documentation/process/researcher-guidelines.rst
>   
> -:译者:
> - - 慕冬亮 Dongliang Mu <dzm91@hust.edu.cn>
> -
>   研究人员指南
>   +++++++++++++++++++++
>   
> --- linux.orig/Documentation/translations/zh_CN/process/security-bugs.rst
> +++ linux/Documentation/translations/zh_CN/process/security-bugs.rst
> @@ -4,11 +4,6 @@
>   
>   :Original: :doc:`../../../process/security-bugs`
>   
> -:译者:
> -
> - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> - 慕冬亮 Dongliang Mu <dzm91@hust.edu.cn>
> -
>   安全缺陷
>   =========
>   
> --- linux.orig/Documentation/translations/zh_CN/process/stable-api-nonsense.rst
> +++ linux/Documentation/translations/zh_CN/process/stable-api-nonsense.rst
> @@ -5,12 +5,6 @@
>   :Original: :ref:`Documentation/process/stable-api-nonsense.rst
>              <stable_api_nonsense>`
>   
> -译者::
> -
> -        中文版维护者： 钟宇  TripleX Chung <xxx.phy@gmail.com>
> -        中文版翻译者： 钟宇  TripleX Chung <xxx.phy@gmail.com>
> -        中文版校译者： 李阳  Li Yang <leoyang.li@nxp.com>
> -
>   Linux 内核驱动接口
>   ==================
>   
> --- linux.orig/Documentation/translations/zh_CN/process/stable-kernel-rules.rst
> +++ linux/Documentation/translations/zh_CN/process/stable-kernel-rules.rst
> @@ -4,16 +4,6 @@
>   
>   :Original: :ref:`Documentation/process/stable-kernel-rules.rst <stable_kernel_rules>`
>   
> -如果想评论或更新本文的内容，请直接联系原文档的维护者。如果你使用英文
> -交流有困难的话，也可以向中文版维护者求助。如果本翻译更新不及时或者翻
> -译存在问题，请联系中文版维护者::
> -
> -        中文版维护者： 钟宇  TripleX Chung <xxx.phy@gmail.com>
> -        中文版翻译者： 钟宇  TripleX Chung <xxx.phy@gmail.com>
> -        中文版校译者：
> -            - 李阳  Li Yang <leoyang.li@nxp.com>
> -            - Kangkai Yin <e12051@motorola.com>
> -
>   所有你想知道的事情 - 关于linux稳定版发布
>   ========================================
>   
> --- linux.orig/Documentation/translations/zh_CN/process/submit-checklist.rst
> +++ linux/Documentation/translations/zh_CN/process/submit-checklist.rst
> @@ -1,9 +1,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: Documentation/process/submit-checklist.rst
> -:Translator:
> - - Alex Shi <alexs@kernel.org>
> - - Wu XiangCheng <bobwxc@email.cn>
>   
>   .. _cn_submitchecklist:
>   
> --- linux.orig/Documentation/translations/zh_CN/process/submitting-patches.rst
> +++ linux/Documentation/translations/zh_CN/process/submitting-patches.rst
> @@ -6,16 +6,6 @@
>   
>   :Original: Documentation/process/submitting-patches.rst
>   
> -:译者:
> - - 钟宇 TripleX Chung <xxx.phy@gmail.com>
> - - 时奎亮 Alex Shi <alexs@kernel.org>
> - - 吴想成 Wu XiangCheng <bobwxc@email.cn>
> -
> -:校译:
> - - 李阳 Li Yang <leoyang.li@nxp.com>
> - - 王聪 Wang Cong <xiyou.wangcong@gmail.com>
> -
> -
>   提交补丁：如何让你的改动进入内核
>   ================================
>   
> --- linux.orig/Documentation/translations/zh_CN/process/threat-model.rst
> +++ linux/Documentation/translations/zh_CN/process/threat-model.rst
> @@ -2,9 +2,6 @@
>   
>   .. include:: ../disclaimer-zh_CN.rst
>   
> -:翻译:
> - - 慕冬亮 Dongliang Mu <dzm91@hust.edu.cn>
> -
>   Linux 内核威胁模型
>   ==================
>   
> --- linux.orig/Documentation/translations/zh_CN/process/volatile-considered-harmful.rst
> +++ linux/Documentation/translations/zh_CN/process/volatile-considered-harmful.rst
> @@ -5,17 +5,6 @@
>   :Original: :ref:`Documentation/process/volatile-considered-harmful.rst
>              <volatile_considered_harmful>`
>   
> -如果想评论或更新本文的内容，请直接联系原文档的维护者。如果你使用英文
> -交流有困难的话，也可以向中文版维护者求助。如果本翻译更新不及时或者翻
> -译存在问题，请联系中文版维护者::
> -
> -        英文版维护者： Jonathan Corbet <corbet@lwn.net>
> -        中文版维护者： 伍鹏  Bryan Wu <bryan.wu@analog.com>
> -        中文版翻译者： 伍鹏  Bryan Wu <bryan.wu@analog.com>
> -        中文版校译者： 张汉辉  Eugene Teo <eugeneteo@kernel.sg>
> -                       杨瑞  Dave Young <hidave.darkstar@gmail.com>
> -                       时奎亮 Alex Shi <alex.shi@linux.alibaba.com>
> -
>   为什么不应该使用“volatile”类型
>   ==============================
>   
> --- linux.orig/Documentation/translations/zh_CN/rust/arch-support.rst
> +++ linux/Documentation/translations/zh_CN/rust/arch-support.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/rust/arch-support.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   架构支持
>   ========
>   
> --- linux.orig/Documentation/translations/zh_CN/rust/coding-guidelines.rst
> +++ linux/Documentation/translations/zh_CN/rust/coding-guidelines.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/rust/coding-guidelines.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   编码指南
>   ========
>   
> --- linux.orig/Documentation/translations/zh_CN/rust/general-information.rst
> +++ linux/Documentation/translations/zh_CN/rust/general-information.rst
> @@ -3,11 +3,6 @@
>   
>   :Original: Documentation/rust/general-information.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -
>   基本信息
>   ========
>   
> --- linux.orig/Documentation/translations/zh_CN/rust/index.rst
> +++ linux/Documentation/translations/zh_CN/rust/index.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/rust/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   Rust
>   ====
>   
> --- linux.orig/Documentation/translations/zh_CN/rust/quick-start.rst
> +++ linux/Documentation/translations/zh_CN/rust/quick-start.rst
> @@ -3,11 +3,6 @@
>   
>   :Original: Documentation/rust/quick-start.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -
>   快速入门
>   ========
>   
> --- linux.orig/Documentation/translations/zh_CN/rust/testing.rst
> +++ linux/Documentation/translations/zh_CN/rust/testing.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/rust/testing.rst
>   
> -:翻译:
> -
> - 郭杰 Ben Guo <benx.guo@gmail.com>
> -
>   测试
>   ====
>   
> --- linux.orig/Documentation/translations/zh_CN/scheduler/completion.rst
> +++ linux/Documentation/translations/zh_CN/scheduler/completion.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: Documentation/scheduler/completion.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   =======================================
>   完成 - "等待完成" 屏障应用程序接口(API)
>   =======================================
> --- linux.orig/Documentation/translations/zh_CN/scheduler/index.rst
> +++ linux/Documentation/translations/zh_CN/scheduler/index.rst
> @@ -2,15 +2,6 @@
>   
>   :Original: Documentation/scheduler/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> - 唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
> -:校译:
> -
> -
> -
>   ===============
>   Linux调度器
>   ===============
> --- linux.orig/Documentation/translations/zh_CN/scheduler/sched-arch.rst
> +++ linux/Documentation/translations/zh_CN/scheduler/sched-arch.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: Documentation/scheduler/sched-arch.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
> -
>   ===============================
>   架构特定代码的CPU调度器实现提示
>   ===============================
> --- linux.orig/Documentation/translations/zh_CN/scheduler/sched-bwc.rst
> +++ linux/Documentation/translations/zh_CN/scheduler/sched-bwc.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: Documentation/scheduler/sched-bwc.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> -
> -
>   ============
>   CFS 带宽控制
>   ============
> --- linux.orig/Documentation/translations/zh_CN/scheduler/sched-capacity.rst
> +++ linux/Documentation/translations/zh_CN/scheduler/sched-capacity.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/scheduler/sched-capacity.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
> -:校译:
> -
> -  时奎亮 Alex Shi <alexs@kernel.org>
> -
>   =============
>   算力感知调度
>   =============
> --- linux.orig/Documentation/translations/zh_CN/scheduler/sched-debug.rst
> +++ linux/Documentation/translations/zh_CN/scheduler/sched-debug.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/scheduler/sched-debug.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   =============
>   调度器debugfs
>   =============
> --- linux.orig/Documentation/translations/zh_CN/scheduler/sched-design-CFS.rst
> +++ linux/Documentation/translations/zh_CN/scheduler/sched-design-CFS.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/scheduler/sched-design-CFS.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   ===============
>   完全公平调度器
>   ===============
> --- linux.orig/Documentation/translations/zh_CN/scheduler/sched-domains.rst
> +++ linux/Documentation/translations/zh_CN/scheduler/sched-domains.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/scheduler/sched-domains.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
> -:校译:
> -
> -  司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   ======
>   调度域
>   ======
> --- linux.orig/Documentation/translations/zh_CN/scheduler/sched-energy.rst
> +++ linux/Documentation/translations/zh_CN/scheduler/sched-energy.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/scheduler/sched-energy.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   ============
>   能量感知调度
>   ============
> --- linux.orig/Documentation/translations/zh_CN/scheduler/sched-nice-design.rst
> +++ linux/Documentation/translations/zh_CN/scheduler/sched-nice-design.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/scheduler/sched-nice-design.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   =====================
>   调度器nice值设计
>   =====================
> --- linux.orig/Documentation/translations/zh_CN/scheduler/sched-stats.rst
> +++ linux/Documentation/translations/zh_CN/scheduler/sched-stats.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/scheduler/sched-stats.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   ==============
>   调度器统计数据
>   ==============
> --- linux.orig/Documentation/translations/zh_CN/scheduler/schedutil.rst
> +++ linux/Documentation/translations/zh_CN/scheduler/schedutil.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/scheduler/schedutil.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   =========
>   Schedutil
>   =========
> --- linux.orig/Documentation/translations/zh_CN/scsi/index.rst
> +++ linux/Documentation/translations/zh_CN/scsi/index.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/scsi/index.rst
>   
> -:翻译:
> -
> - 郝栋栋 doubled <doubled@leap-io-kernel.com>
> -
> -:校译:
> -
> -
> -
>   ==========
>   SCSI子系统
>   ==========
> --- linux.orig/Documentation/translations/zh_CN/scsi/libsas.rst
> +++ linux/Documentation/translations/zh_CN/scsi/libsas.rst
> @@ -3,12 +3,6 @@
>   
>   :Original: Documentation/scsi/libsas.rst
>   
> -:翻译:
> -
> - 张钰杰 Yujie Zhang <yjzhang@leap-io-kernel.com>
> -
> -:校译:
> -
>   ======
>   SAS 层
>   ======
> --- linux.orig/Documentation/translations/zh_CN/scsi/link_power_management_policy.rst
> +++ linux/Documentation/translations/zh_CN/scsi/link_power_management_policy.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/scsi/link_power_management_policy.rst
>   
> -:翻译:
> -
> - 郝栋栋 doubled <doubled@leap-io-kernel.com>
> -
> -:校译:
> -
> -
> -
>   ================
>   链路电源管理策略
>   ================
> --- linux.orig/Documentation/translations/zh_CN/scsi/scsi_eh.rst
> +++ linux/Documentation/translations/zh_CN/scsi/scsi_eh.rst
> @@ -3,13 +3,6 @@
>   
>   :Original: Documentation/scsi/scsi_eh.rst
>   
> -:翻译:
> -
> - 郝栋栋 doubled <doubled@leap-io-kernel.com>
> -
> -:校译:
> -
> -
>   ===================
>   SCSI 中间层错误处理
>   ===================
> --- linux.orig/Documentation/translations/zh_CN/scsi/scsi_mid_low_api.rst
> +++ linux/Documentation/translations/zh_CN/scsi/scsi_mid_low_api.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/scsi/scsi_mid_low_api.rst
>   
> -:翻译:
> -
> - 郝栋栋 doubled <doubled@leap-io-kernel.com>
> -
> -:校译:
> -
> -
> -
>   =========================
>   SCSI中间层 — 底层驱动接口
>   =========================
> --- linux.orig/Documentation/translations/zh_CN/scsi/scsi-parameters.rst
> +++ linux/Documentation/translations/zh_CN/scsi/scsi-parameters.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/scsi/scsi-parameters.rst
>   
> -:翻译:
> -
> - 郝栋栋 doubled <doubled@leap-io-kernel.com>
> -
> -:校译:
> -
> -
> -
>   ============
>   SCSI内核参数
>   ============
> --- linux.orig/Documentation/translations/zh_CN/scsi/scsi.rst
> +++ linux/Documentation/translations/zh_CN/scsi/scsi.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/scsi/scsi.rst
>   
> -:翻译:
> -
> - 郝栋栋 doubled <doubled@leap-io-kernel.com>
> -
> -:校译:
> -
> -
> -
>   ==============
>   SCSI子系统文档
>   ==============
> --- linux.orig/Documentation/translations/zh_CN/scsi/sd-parameters.rst
> +++ linux/Documentation/translations/zh_CN/scsi/sd-parameters.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/scsi/sd-parameters.rst
>   
> -:翻译:
> -
> - 郝栋栋 doubled <doubled@leap-io-kernel.com>
> -
> -:校译:
> -
> -
> -
>   ============================
>   Linux SCSI磁盘驱动（sd）参数
>   ============================
> --- linux.orig/Documentation/translations/zh_CN/scsi/wd719x.rst
> +++ linux/Documentation/translations/zh_CN/scsi/wd719x.rst
> @@ -1,12 +1,6 @@
>   .. SPDX-License-Identifier: GPL-2.0
>   .. include:: ../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> - 张钰杰 Yujie Zhang <yjzhang@leap-io-kernel.com>
> -
> -:校译:
> -
>   ====================================================
>   Western Digital WD7193, WD7197 和 WD7296 SCSI 卡驱动
>   ====================================================
> --- linux.orig/Documentation/translations/zh_CN/security/credentials.rst
> +++ linux/Documentation/translations/zh_CN/security/credentials.rst
> @@ -3,9 +3,6 @@
>   
>   :Original: Documentation/security/credentials.rst
>   
> -:翻译:
> - 赵硕 Shuo Zhao <zhaoshuo@cqsoftware.com.cn>
> -
>   =============
>   Linux中的凭据
>   =============
> --- linux.orig/Documentation/translations/zh_CN/security/digsig.rst
> +++ linux/Documentation/translations/zh_CN/security/digsig.rst
> @@ -3,9 +3,6 @@
>   
>   :Original: Documentation/security/digsig.rst
>   
> -:翻译:
> - 赵硕 Shuo Zhao <zhaoshuo@cqsoftware.com.cn>
> -
>   ===============
>   数字签名验证API
>   ===============
> --- linux.orig/Documentation/translations/zh_CN/security/IMA-templates.rst
> +++ linux/Documentation/translations/zh_CN/security/IMA-templates.rst
> @@ -3,9 +3,6 @@
>   
>   :Original: Documentation/security/IMA-templates.rst
>   
> -:翻译:
> - 赵硕 Shuo Zhao <zhaoshuo@cqsoftware.com.cn>
> -
>   ===============
>   IMA模板管理机制
>   ===============
> --- linux.orig/Documentation/translations/zh_CN/security/index.rst
> +++ linux/Documentation/translations/zh_CN/security/index.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/security/index.rst
>   
> -:翻译:
> -
> - 赵岳辉 Yuehui Zhao <zhaoyuehui@cqsoftware.com.cn>
> -
>   ========
>   安全文档
>   ========
> --- linux.orig/Documentation/translations/zh_CN/security/ipe.rst
> +++ linux/Documentation/translations/zh_CN/security/ipe.rst
> @@ -1,9 +1,6 @@
>   .. SPDX-License-Identifier: GPL-2.0
>   .. include:: ../disclaimer-zh_CN.rst
>   
> -:翻译:
> - 赵硕 Shuo Zhao <zhaoshuo@cqsoftware.com.cn>
> -
>   完整性策略执行（IPE）-内核文档
>   ==============================
>   
> --- linux.orig/Documentation/translations/zh_CN/security/keys/index.rst
> +++ linux/Documentation/translations/zh_CN/security/keys/index.rst
> @@ -4,9 +4,6 @@
>   
>   :Original: Documentation/security/keys/index.rst
>   
> -:翻译:
> -
> -
>   ========
>   内核密钥
>   ========
> --- linux.orig/Documentation/translations/zh_CN/security/landlock.rst
> +++ linux/Documentation/translations/zh_CN/security/landlock.rst
> @@ -5,10 +5,6 @@
>   
>   :Original: Documentation/security/landlock.rst
>   
> -:翻译:
> -
> - 毛玉贤 Yuxian Mao <maoyuxian@cqsoftware.com.cn>
> -
>   ======================
>   Landlock LSM: 内核文档
>   ======================
> --- linux.orig/Documentation/translations/zh_CN/security/lsm-development.rst
> +++ linux/Documentation/translations/zh_CN/security/lsm-development.rst
> @@ -3,9 +3,6 @@
>   
>   :Original: Documentation/security/lsm-development.rst
>   
> -:翻译:
> - 赵硕 Shuo Zhao <zhaoshuo@cqsoftware.com.cn>
> -
>   =================
>   Linux安全模块开发
>   =================
> --- linux.orig/Documentation/translations/zh_CN/security/lsm.rst
> +++ linux/Documentation/translations/zh_CN/security/lsm.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/security/lsm.rst
>   
> -:翻译:
> -
> - 赵岳辉 Yuehui Zhao <zhaoyuehui@cqsoftware.com.cn>
> -
>   ================================
>   Linux安全模块：Linux通用安全钩子
>   ================================
> --- linux.orig/Documentation/translations/zh_CN/security/sak.rst
> +++ linux/Documentation/translations/zh_CN/security/sak.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/security/sak.rst
>   
> -:翻译:
> -
> - 张巍 zhangwei <zhangwei@cqsoftware.com.cn>
> -
>   ===========================
>   Linux 安全注意键（SAK）处理
>   ===========================
> --- linux.orig/Documentation/translations/zh_CN/security/SCTP.rst
> +++ linux/Documentation/translations/zh_CN/security/SCTP.rst
> @@ -3,9 +3,6 @@
>   
>   :Original: Documentation/security/SCTP.rst
>   
> -:翻译:
> - 赵硕 Shuo Zhao <zhaoshuo@cqsoftware.com.cn>
> -
>   ====
>   SCTP
>   ====
> --- linux.orig/Documentation/translations/zh_CN/security/secrets/coco.rst
> +++ linux/Documentation/translations/zh_CN/security/secrets/coco.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/security/secrets/coco.rst
>   
> -:翻译:
> -
> - 赵硕 Shuo Zhao <zhaoshuo@cqsoftware.com.cn>
> -
>   ============
>   机密计算密钥
>   ============
> --- linux.orig/Documentation/translations/zh_CN/security/secrets/index.rst
> +++ linux/Documentation/translations/zh_CN/security/secrets/index.rst
> @@ -3,8 +3,6 @@
>   
>   :Original: Documentation/security/secrets/index.rst
>   
> -:翻译:
> -
>   ========
>   密钥文档
>   ========
> --- linux.orig/Documentation/translations/zh_CN/security/self-protection.rst
> +++ linux/Documentation/translations/zh_CN/security/self-protection.rst
> @@ -2,10 +2,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   :Original: Documentation/security/self-protection.rst
>   
> -:翻译:
> -
> - 张巍 zhangwei <zhangwei@cqsoftware.com.cn>
> -
>   ============
>   内核自我保护
>   ============
> --- linux.orig/Documentation/translations/zh_CN/security/siphash.rst
> +++ linux/Documentation/translations/zh_CN/security/siphash.rst
> @@ -2,10 +2,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   :Original: Documentation/security/siphash.rst
>   
> -:翻译:
> -
> - 张巍 zhangwei <zhangwei@cqsoftware.com.cn>
> -
>   =====================================
>   SipHash - 一种短输入伪随机函数（PRF）
>   =====================================
> --- linux.orig/Documentation/translations/zh_CN/security/snp-tdx-threat-model.rst
> +++ linux/Documentation/translations/zh_CN/security/snp-tdx-threat-model.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/security/snp-tdx-threat-model.rst
>   
> -:翻译:
> -
> - 毛玉贤 Yuxian Mao <maoyuxian@cqsoftware.com.cn>
> -
>   ==========================
>   Linux中x86虚拟化的机密计算
>   ==========================
> --- linux.orig/Documentation/translations/zh_CN/security/tpm/index.rst
> +++ linux/Documentation/translations/zh_CN/security/tpm/index.rst
> @@ -3,9 +3,6 @@
>   
>   :Original: Documentation/security/tpm/index.rst
>   
> -:翻译:
> - 赵硕 Shuo Zhao <zhaoshuo@cqsoftware.com.cn>
> -
>   ================
>   可信平台模块文档
>   ================
> --- linux.orig/Documentation/translations/zh_CN/security/tpm/tpm_event_log.rst
> +++ linux/Documentation/translations/zh_CN/security/tpm/tpm_event_log.rst
> @@ -3,9 +3,6 @@
>   
>   :Original: Documentation/security/tpm/tpm_event_log.rst
>   
> -:翻译:
> - 赵硕 Shuo Zhao <zhaoshuo@cqsoftware.com.cn>
> -
>   ===========
>   TPM事件日志
>   ===========
> --- linux.orig/Documentation/translations/zh_CN/security/tpm/tpm_ftpm_tee.rst
> +++ linux/Documentation/translations/zh_CN/security/tpm/tpm_ftpm_tee.rst
> @@ -3,9 +3,6 @@
>   
>   :Original: Documentation/security/tpm/tpm_ftpm_tee.rst
>   
> -:翻译:
> - 赵硕 Shuo Zhao <zhaoshuo@cqsoftware.com.cn>
> -
>   ===========
>   固件TPM驱动
>   ===========
> --- linux.orig/Documentation/translations/zh_CN/security/tpm/tpm_tis.rst
> +++ linux/Documentation/translations/zh_CN/security/tpm/tpm_tis.rst
> @@ -3,9 +3,6 @@
>   
>   :Original: Documentation/security/tpm/tpm_tis.rst
>   
> -:翻译:
> - 赵硕 Shuo Zhao <zhaoshuo@cqsoftware.com.cn>
> -
>   TPM FIFO接口驱动
>   ================
>   
> --- linux.orig/Documentation/translations/zh_CN/security/tpm/tpm_vtpm_proxy.rst
> +++ linux/Documentation/translations/zh_CN/security/tpm/tpm_vtpm_proxy.rst
> @@ -3,9 +3,6 @@
>   
>   :Original: Documentation/security/tpm/tpm_vtpm_proxy.rst
>   
> -:翻译:
> - 赵硕 Shuo Zhao <zhaoshuo@cqsoftware.com.cn>
> -
>   ==========================
>   Linux容器的虚拟TPM代理驱动
>   ==========================
> --- linux.orig/Documentation/translations/zh_CN/security/tpm/tpm-security.rst
> +++ linux/Documentation/translations/zh_CN/security/tpm/tpm-security.rst
> @@ -3,9 +3,6 @@
>   
>   :Original: Documentation/security/tpm/tpm-security.rst
>   
> -:翻译:
> - 赵硕 Shuo Zhao <zhaoshuo@cqsoftware.com.cn>
> -
>   TPM安全
>   =======
>   
> --- linux.orig/Documentation/translations/zh_CN/security/tpm/xen-tpmfront.rst
> +++ linux/Documentation/translations/zh_CN/security/tpm/xen-tpmfront.rst
> @@ -3,9 +3,6 @@
>   
>   :Original: Documentation/security/tpm/xen-tpmfront.rst
>   
> -:翻译:
> - 赵硕 Shuo Zhao <zhaoshuo@cqsoftware.com.cn>
> -
>   ================
>   Xen的虚拟TPM接口
>   ================
> --- linux.orig/Documentation/translations/zh_CN/sound/hd-audio/controls.rst
> +++ linux/Documentation/translations/zh_CN/sound/hd-audio/controls.rst
> @@ -1,7 +1,5 @@
>   .. SPDX-License-Identifier: GPL-2.0
>   
> -Chinese translator: Huang Jianghui <huangjianghui@uniontech.com>
> ----------------------------------------------------------------------
>   .. include:: ../../disclaimer-zh_CN.rst
>   以下为正文
>   ---------------------------------------------------------------------
> --- linux.orig/Documentation/translations/zh_CN/sound/hd-audio/index.rst
> +++ linux/Documentation/translations/zh_CN/sound/hd-audio/index.rst
> @@ -2,8 +2,6 @@
>   .. include:: ../../disclaimer-zh_CN.rst
>   
>   :Original: :doc:`../../../../sound/hd-audio/index`
> -:Translator: Huang Jianghui <huangjianghui@uniontech.com>
> -
>   
>   高清音频
>   ========
> --- linux.orig/Documentation/translations/zh_CN/sound/index.rst
> +++ linux/Documentation/translations/zh_CN/sound/index.rst
> @@ -2,8 +2,6 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
>   :Original: :doc:`../../../sound/index`
> -:Translator: Huang Jianghui <huangjianghui@uniontech.com>
> -
>   
>   ====================
>   Linux 声音子系统文档
> --- linux.orig/Documentation/translations/zh_CN/staging/index.rst
> +++ linux/Documentation/translations/zh_CN/staging/index.rst
> @@ -1,10 +1,6 @@
>   .. SPDX-License-Identifier: GPL-2.0
>   .. include:: ../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> - 李睿 Rui Li <me@lirui.org>
> -
>   未分类文档
>   ==========
>   
> --- linux.orig/Documentation/translations/zh_CN/staging/magic-number.rst
> +++ linux/Documentation/translations/zh_CN/staging/magic-number.rst
> @@ -1,13 +1,5 @@
>   .. include:: ../disclaimer-zh_CN.rst
>   
> -:翻译:
> -
> - 贾威威 Jia Wei Wei <harryxiyou@gmail.com>
> -
> -:校译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
>   Linux 魔术数
>   ============
>   
> --- linux.orig/Documentation/translations/zh_CN/staging/speculation.rst
> +++ linux/Documentation/translations/zh_CN/staging/speculation.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/staging/speculation.rst
>   
> -:翻译:
> -
> - 崔巍 Cui Wei <chris.wei.cui@gmail.com>
> -
>   ========
>   推测执行
>   ========
> --- linux.orig/Documentation/translations/zh_CN/staging/xz.rst
> +++ linux/Documentation/translations/zh_CN/staging/xz.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/staging/xz.rst
>   
> -:翻译:
> -
> - 李睿 Rui Li <me@lirui.org>
> -
>   ===================
>   Linux中的XZ数据压缩
>   ===================
> --- linux.orig/Documentation/translations/zh_CN/subsystem-apis.rst
> +++ linux/Documentation/translations/zh_CN/subsystem-apis.rst
> @@ -4,10 +4,6 @@
>   
>   :Original: Documentation/subsystem-apis.rst
>   
> -:翻译:
> -
> -  唐艺舟 Tang Yizhou <tangyeechou@gmail.com>
> -
>   ==============
>   内核子系统文档
>   ==============
> --- linux.orig/Documentation/translations/zh_CN/usb/acm.rst
> +++ linux/Documentation/translations/zh_CN/usb/acm.rst
> @@ -3,13 +3,6 @@
>   
>   :Original: Documentation/usb/acm.rst
>   
> -:翻译:
> -
> - 白钶凡 Kefan Bai <baikefan@leap-io-kernel.com>
> -
> -:校译:
> -
> -
>   ====================
>   Linux ACM 驱动 v0.16
>   ====================
> --- linux.orig/Documentation/translations/zh_CN/usb/authorization.rst
> +++ linux/Documentation/translations/zh_CN/usb/authorization.rst
> @@ -3,13 +3,6 @@
>   
>   :Original: Documentation/usb/authorization.rst
>   
> -:翻译:
> -
> - 白钶凡 Kefan Bai <baikefan@leap-io-kernel.com>
> -
> -:校译:
> -
> -
>   ===========================
>   允许或禁止 USB 设备接入系统
>   ===========================
> --- linux.orig/Documentation/translations/zh_CN/usb/chipidea.rst
> +++ linux/Documentation/translations/zh_CN/usb/chipidea.rst
> @@ -3,13 +3,6 @@
>   
>   :Original: Documentation/usb/chipidea.rst
>   
> -:翻译:
> -
> - 白钶凡 Kefan Bai <baikefan@leap-io-kernel.com>
> -
> -:校译:
> -
> -
>   =============================
>   ChipIdea 高速双角色控制器驱动
>   =============================
> --- linux.orig/Documentation/translations/zh_CN/usb/CREDITS
> +++ linux/Documentation/translations/zh_CN/usb/CREDITS
> @@ -3,13 +3,6 @@
>   
>   :Original: Documentation/usb/CREDITS
>   
> -:翻译:
> -
> - 白钶凡 Kefan Bai <baikefan@leap-io-kernel.com>
> -
> -:校译:
> -
> -
>   Simple Linux USB 驱动项目致谢名单：
>   
>   以下人员都为 Linux USB 驱动代码作出过贡献（按姓氏字母顺序排列）。这份名
> --- linux.orig/Documentation/translations/zh_CN/usb/dwc3.rst
> +++ linux/Documentation/translations/zh_CN/usb/dwc3.rst
> @@ -3,13 +3,6 @@
>   
>   :Original: Documentation/usb/dwc3.rst
>   
> -:翻译:
> -
> - 白钶凡 Kefan Bai <baikefan@leap-io-kernel.com>
> -
> -:校译:
> -
> -
>   =========
>   DWC3 驱动
>   =========
> --- linux.orig/Documentation/translations/zh_CN/usb/ehci.rst
> +++ linux/Documentation/translations/zh_CN/usb/ehci.rst
> @@ -3,13 +3,6 @@
>   
>   :Original: Documentation/usb/ehci.rst
>   
> -:翻译:
> -
> - 白钶凡 Kefan Bai <baikefan@leap-io-kernel.com>
> -
> -:校译:
> -
> -
>   =========
>   EHCI 驱动
>   =========
> --- linux.orig/Documentation/translations/zh_CN/usb/index.rst
> +++ linux/Documentation/translations/zh_CN/usb/index.rst
> @@ -13,13 +13,6 @@
>   
>   :Original: Documentation/usb/index.rst
>   
> -:翻译:
> -
> - 白钶凡 Kefan Bai <baikefan@leap-io-kernel.com>
> -
> -:校译:
> -
> -
>   ========
>   USB 支持
>   ========
> --- linux.orig/Documentation/translations/zh_CN/usb/usbmon.rst
> +++ linux/Documentation/translations/zh_CN/usb/usbmon.rst
> @@ -3,13 +3,6 @@
>   
>   :Original: Documentation/usb/usbmon.rst
>   
> -:翻译:
> -
> - 白钶凡 Kefan Bai <baikefan@leap-io-kernel.com>
> -
> -:校译:
> -
> -
>   ======
>   usbmon
>   ======
> --- linux.orig/Documentation/translations/zh_CN/userspace-api/accelerators/ocxl.rst
> +++ linux/Documentation/translations/zh_CN/userspace-api/accelerators/ocxl.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/userspace-api/accelerators/ocxl.rst
>   
> -:翻译:
> -
> - 李睿 Rui Li <me@lirui.org>
> -
>   =====================================
>   OpenCAPI （开放相干加速器处理器接口）
>   =====================================
> --- linux.orig/Documentation/translations/zh_CN/userspace-api/ebpf/index.rst
> +++ linux/Documentation/translations/zh_CN/userspace-api/ebpf/index.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/userspace-api/ebpf/index.rst
>   
> -:翻译:
> -
> - 李睿 Rui Li <me@lirui.org>
> -
>   eBPF 用户空间API
>   ================
>   
> --- linux.orig/Documentation/translations/zh_CN/userspace-api/ebpf/syscall.rst
> +++ linux/Documentation/translations/zh_CN/userspace-api/ebpf/syscall.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/userspace-api/ebpf/syscall.rst
>   
> -:翻译:
> -
> - 李睿 Rui Li <me@lirui.org>
> -
>   eBPF Syscall
>   ------------
>   
> --- linux.orig/Documentation/translations/zh_CN/userspace-api/futex2.rst
> +++ linux/Documentation/translations/zh_CN/userspace-api/futex2.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/userspace-api/futex2.rst
>   
> -:翻译:
> -
> - 李睿 Rui Li <me@lirui.org>
> -
>   ======
>   futex2
>   ======
> --- linux.orig/Documentation/translations/zh_CN/userspace-api/index.rst
> +++ linux/Documentation/translations/zh_CN/userspace-api/index.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/userspace-api/index.rst
>   
> -:翻译:
> -
> - 李睿 Rui Li <me@lirui.org>
> -
>   =========================
>   Linux 内核用户空间API指南
>   =========================
> --- linux.orig/Documentation/translations/zh_CN/userspace-api/no_new_privs.rst
> +++ linux/Documentation/translations/zh_CN/userspace-api/no_new_privs.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/userspace-api/no_new_privs.rst
>   
> -:翻译:
> -
> - 李睿 Rui Li <me@lirui.org>
> -
>   ============
>   无新权限标志
>   ============
> --- linux.orig/Documentation/translations/zh_CN/userspace-api/seccomp_filter.rst
> +++ linux/Documentation/translations/zh_CN/userspace-api/seccomp_filter.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/userspace-api/seccomp_filter.rst
>   
> -:翻译:
> -
> - 李睿 Rui Li <me@lirui.org>
> -
>   ==================================
>   Seccomp BPF (基于过滤器的安全计算)
>   ==================================
> --- linux.orig/Documentation/translations/zh_CN/userspace-api/sysfs-platform_profile.rst
> +++ linux/Documentation/translations/zh_CN/userspace-api/sysfs-platform_profile.rst
> @@ -3,10 +3,6 @@
>   
>   :Original: Documentation/userspace-api/sysfs-platform_profile.rst
>   
> -:翻译:
> -
> - 李睿 Rui Li <me@lirui.org>
> -
>   ==========================================================
>   平台配置文件选择（如 /sys/firmware/acpi/platform_profile）
>   ==========================================================
> --- linux.orig/Documentation/translations/zh_CN/virt/acrn/cpuid.rst
> +++ linux/Documentation/translations/zh_CN/virt/acrn/cpuid.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/virt/acrn/cpuid.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_virt_acrn_cpuid:
>   
>   ==============
> --- linux.orig/Documentation/translations/zh_CN/virt/acrn/index.rst
> +++ linux/Documentation/translations/zh_CN/virt/acrn/index.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/virt/acrn/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_virt_acrn_index:
>   
>   ==============
> --- linux.orig/Documentation/translations/zh_CN/virt/acrn/introduction.rst
> +++ linux/Documentation/translations/zh_CN/virt/acrn/introduction.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/virt/acrn/introduction.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_virt_acrn_introduction:
>   
>   ACRN超级管理器介绍
> --- linux.orig/Documentation/translations/zh_CN/virt/acrn/io-request.rst
> +++ linux/Documentation/translations/zh_CN/virt/acrn/io-request.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/virt/acrn/io-request.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_virt_acrn_io-request:
>   
>   I/O请求处理
> --- linux.orig/Documentation/translations/zh_CN/virt/guest-halt-polling.rst
> +++ linux/Documentation/translations/zh_CN/virt/guest-halt-polling.rst
> @@ -2,14 +2,6 @@
>   
>   :Original: Documentation/virt/guest-halt-polling.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_virt_guest-halt-polling:
>   
>   ========================================
> --- linux.orig/Documentation/translations/zh_CN/virt/index.rst
> +++ linux/Documentation/translations/zh_CN/virt/index.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/virt/index.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_virt_index:
>   
>   ===============
> --- linux.orig/Documentation/translations/zh_CN/virt/ne_overview.rst
> +++ linux/Documentation/translations/zh_CN/virt/ne_overview.rst
> @@ -3,14 +3,6 @@
>   
>   :Original: Documentation/virt/ne_overview.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_virt_ne_overview:
>   
>   ==============
> --- linux.orig/Documentation/translations/zh_CN/virt/paravirt_ops.rst
> +++ linux/Documentation/translations/zh_CN/virt/paravirt_ops.rst
> @@ -3,15 +3,6 @@
>   
>   :Original: Documentation/virt/paravirt_ops.rst
>   
> -:翻译:
> -
> - 司延腾 Yanteng Si <siyanteng@loongson.cn>
> -
> -:校译:
> -
> - 陈飞杨 Feiyang Chen <chenfeiyang@loongson.cn>
> - 时奎亮 Alex Shi <alexs@kernel.org>
> -
>   .. _cn_virt_paravirt_ops:
>   
>   ============

