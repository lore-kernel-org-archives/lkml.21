Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239275;
	b=g0EbA+kHaW1dhEGwynhIm7eWHxkk5cVBfcl23UkYsuUgfbN9O15MtcQYc1y/1Mxai26G
	 ClnAR+VEdG1NBLicyO2Oi2+J4f7blhpf7eFCEWVILsEh7gLv0xcMkgd9/SFSGcCf8AHhz
	 GhfzPkdwAFS0gZAvOyK2xoPDp0wi1Jpn/zWijcPfbw0svT+ijzcAzaXyzjTGEmezoRHyq
	 HVLFsAvgpyJ9Vrd+yUH+1WMUhiGjCGIK7TiuLpv3hESO3ar39n0sOOmusVf1vOGYelONs
	 UjTapgnokJYhYsS0viw6cxYvpaxcieZ9Mj3P/fASl/8uHkoUKfItJLOTxIIZwKIOWQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XXtOVNKRW1oN7RikUD8Rn9biw7GDfqt6putnZ968ygo=;
	b=hR1hMwsSoVovYX/ND6coN1XuAidV49YGuRXozBD5XyI0+XcUadR93EwCb3BWD1ZRvNT1
	 7Uo3wUrY0Hqj2QQjCdW4GBFSfomsX+YXUY2NG2Dd4IdlCoqBos7Q5GFrlfqtE0Iwj2PJb
	 s7y+HtWKFjNv2jVXDSWAnjMYjSYJ+CjrsEPQ0/iw/xlWhDBI4skW1OB+qp3eDKvozXTwJ
	 /yMbQMuyfR8GNlDkAeRIb3jxbr2hx2YbAgJ62a/kZiEHqJ3EoylwH5KvJgH6q9frziCPq
	 04kN6tfEz2Gj1K1Yk88YKn7ZIKmRTP0Sz+rT0HEJzIrpAMfTQdMOg65DMt9E+Amo/pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ywix59hT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E729606AF36;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ywix59hT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCA761F01D5D;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239275;
	bh=XXtOVNKRW1oN7RikUD8Rn9biw7GDfqt6putnZ968ygo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ywix59hTlIKS5LMuuR58WcabmUpj/B3sftNQsn+94BBNT/szuIUa5TmrKKTU4gDNj
	 hvlzmlkj+3rEz5IgUwzvOCLORaCi+QtKMuos9q8czO50nZNvafIVdrq8YH5yjKH9gJ
	 k6y9/yScM7E9pTbbYylJNuVT6xLa478flJdZMPh4wZHKcJYb/1HV0OCzcjvPEao7xx
	 V99WpUkvZARdy/uNf7/X4foMtTh0LdPvVfY/Pf9+czty1KxXz6wBk1/2+s+232IHK8
	 +enuZiGgeEiy6A5YsO9tObY5Ht/7UVNoYtGD08bmR+eebzdFUh7uTwlB4SmQrHH/i6
	 xTZ9WCsKUFNIA==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] soc: qcom: smsm: disable per-entry IRQ before domain
 removal
Message-ID: <20261214-seagull-of-perfect-upgrade-d7c1c7@quoll>
References: <20261212092845.2753155-1-haojiang@stu.pku.edu.cn>
 <20261213085542.3343923-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261213085542.3343923-1-haojiang@stu.pku.edu.cn>


On Sun, 13 Dec 2026 16:55:42 +0800, Hao Jiang wrote:
> qcom_smsm_remove() tears down each entry's irq_domain with
> irq_domain_remove() and lets the driver core release the devres-managed
> threaded IRQ only afterwards. smsm_intr() resolves the cascaded child
> interrupts through entry->domain in irq_find_mapping(), so a
> remote-system interrupt that is delivered between the domain teardown
> and free_irq() makes the threaded handler read the freed struct
> irq_domain: a slab-use-after-free in __irq_resolve_mapping(). The same
> ordering exists in the probe error path (unwind_interfaces), and every
> interrupt-controller entry registers its own IRQ from its child DT
> node, so freeing one IRQ would not close the window for the others.
> 
> The report below was captured in QEMU on a 7.4-rc6 kernel built with
> CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y, with the unmodified smsm
> driver. qcom_smsm_remove() frees the domain, and the threaded handler
> for IRQ 26 reads it while remove() is still running.
> 
> Fix this by caching the Linux IRQ number of each entry when its
> threaded handler is set up, and by disabling that IRQ before
> irq_domain_remove() runs, in both qcom_smsm_remove() and the probe
> unwind path.  The IRQ remains devres-managed: it stays requested by
> devm_request_threaded_irq() and is released by devres_release_all()
> later.  disable_irq() keeps smsm_intr() from being invoked and also
> waits for a threaded handler that is already running, so smsm_intr()
> cannot resolve a child interrupt through a domain after it has been
> freed; no explicit free_irq() is needed.
> 
> Fixes: c97c4090ff72 ("soc: qcom: smsm: Add driver for Qualcomm SMSM")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Changes in v2:
> - Add the missing @irq kernel-doc entry for struct smsm_entry, fixing the
>   W=1 warning reported by kernel test robot:
> 
>     drivers/soc/qcom/smsm.c:120 struct member 'irq' not described in 'smsm_entry'
> 
>   No functional change.
> 
> Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_QCOM_SMEM=y, CONFIG_QCOM_SMSM=m) with a fake DT/irq_sim
> environment and the unmodified driver: the report reproduces in 3/3
> runs on the unpatched kernel, and does not appear in 1/1 run with the
> fix applied, while the remove() window is still widened and interrupts
> are still injected into it.  v2 only adds a kernel-doc comment, so the
> compiled code is unchanged and the same result applies; a W=1 build of
> drivers/soc/qcom/smsm.o and scripts/kernel-doc -none report no
> kernel-doc warnings, and checkpatch.pl --strict is clean.  A reproducer
> is available privately on request.
> 
> Frames marked [test_env] in the report below are from the test helper
> module that models the fake platform device and irqchip, and that
> triggers remove(); they are not part of the driver under test.
> 
> [    8.730365] BUG: KASAN: slab-use-after-free in __irq_resolve_mapping+0x5f/0x210
> [    8.730390] Read of size 4 at addr ffff88800cc95908 by task irq/26-smsm/81
> [    8.730579]  __irq_resolve_mapping+0x5f/0x210
> [    8.730598]  smsm_intr+0x1a0/0x1c0 [smsm]
> [    8.730682]  irq_thread_fn+0x40/0xb0
> [    8.730709]  irq_thread+0x28a/0x4b0
> [    8.730794]  kthread+0x1d7/0x220
> [    8.730930] Allocated by task 80:
> [    8.730985]  __irq_domain_instantiate+0xb0/0x8a0
> [    8.730996]  irq_domain_create_linear.constprop.0+0x9f/0xe0 [smsm]
> [    8.731009]  qcom_smsm_probe+0x72c/0xaa0 [smsm]
> [    8.731246] Freed by task 83:
> [    8.731307]  kfree+0x31f/0x500
> [    8.731318]  qcom_smsm_remove+0x66/0xf0 [smsm]
> [    8.731424]  rm_threadfn+0x26/0x50 [test_env]
> 
>  drivers/soc/qcom/smsm.c |   26 ++++++++++++++++++++------
>  1 file changed, 20 insertions(+), 6 deletions(-)

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




