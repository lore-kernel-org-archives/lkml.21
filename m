Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239275;
	b=1sgEjmJ9w/tUgLkoYHxhiT5EGnNpM5I2j+mPunJEzUqS8AqAWh24Wlt+8n45rwhFI6Xx
	 WBnsa7aX+00ix0ptG37XO6e//8xKReG2PYLOsSlUG4rByIEhWCcvZUAUDgAMrOxye//AG
	 AodB3vS7c0i+YL1VWn16Ai+jz6rZ2kcqD26K9KvKGWZEeehaDZOR8TQOP2bKI/VcfVlcU
	 mG4rCUALHDL0UDPr0DXSDQhSZ7BhcO6owcoX6Ox88TF3kF+a7QxhCnqQrFLO7YoT9u7Nh
	 GSdLtw5tM70ohsaATndhE8pKslKCZsIVIFMqxvjxHLYPY79HDCpLQQ7su/kDvLJIPVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nLxaIMbljIVXL45eez+NGqDwOipElabaub+cgDqvDYQ=;
	b=zu/Appj89a6qGb+II+0UZId8WcueAZt73d6qtOxeuT6cRSXVPCcJvev/HwcT8/UdFQBh
	 zpbGQ2jjXKEfIpaH0RJGBAQtoLrZBqJvW6XXrFVCkAYmG++CnfTTJ9Htx/K1PkffjfhSC
	 l4PO5DOpGgq4Unlxlny2Gj2FRcCSZ3VF2LERKgm+QAnUOptcQ3pd9PpCKzoNlj8whngVY
	 E3OSWVXKJfdnJAHOYzXni23uHVr7qYh7T8KOBc6JGJfSI7H3WhsDj2m8Qc2za4j0CEpx3
	 VrX6jR6ag+TJjZHYyfCtWwbWo+TFCj7MHtT02/UL/fYtYknhNEexRUt7UnTiRIQt8uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMsXlSEM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FECD606AF2B;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMsXlSEM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDEF71F01825;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239275;
	bh=nLxaIMbljIVXL45eez+NGqDwOipElabaub+cgDqvDYQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QMsXlSEMYj3WXsSDEFjHMtTPabGQ9VqKf25GSw3XypWjQNvGRZE+5pAa+xCGaJq6H
	 re4aAw0XMEWdOoaVU2NZ+o/wHGNAQpP/h6A6e+SOdKqXOTavklnoHB/HkFl54V+zy9
	 Uiad/9a2PXY2r+5uoVZwSnYOt/C+Ri86yAcsTKLJy6bInXuqkw5Eyf2MHpgHqozl0K
	 4IJM9Ug5JqHd8paC5R3d48l1q4sAXlySSP188f/9PSacfl2I6R7CJrORA5gZB8J1/f
	 FbomwKelQyj9R3A7vFhmt+1/zbtGKepDPfAmeMcDb+cv3+of2bzhDzHaDV524lnbfd
	 z8ll+0k77XJ/g==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Abel Vesa <abelvesa@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH] soc: qcom: smsm: disable per-entry IRQ before domain
 removal
Message-ID: <20261214-comical-meerkat-from-uranus-edadca@quoll>
References: <20261212092845.2753155-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092845.2753155-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:28:45 +0800, Hao Jiang wrote:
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
> Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_QCOM_SMEM=y, CONFIG_QCOM_SMSM=m) with a fake DT/irq_sim
> environment and the unmodified driver: the report reproduces in 3/3
> runs on the unpatched kernel, and does not appear in 1/1 run with this
> patch applied, while the remove() window is still widened and
> interrupts are still injected into it.  The patch builds without new
> warnings and passes checkpatch.  A reproducer is available privately on
> request.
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
> 
>  drivers/soc/qcom/smsm.c |   25 +++++++++++++++++++------
>  1 file changed, 19 insertions(+), 6 deletions(-)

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




