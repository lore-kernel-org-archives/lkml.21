Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=XgbrKR8Y+t8jHjPXUcfx4+cWnp/AlbR2uopuSblugDPs9nmecvuGG2UQ1wrA+ijDgzZb
	 QWqA12RGAQT+Phf52e5+ZHDGAWVam1tnd130FbR6QSM+SXNC0Y2CGo7mC9z1yF7o6mSDk
	 X74eJwFt39bkrQJmbXus1bUJHxUNU3hlwOK6INfMNzmSh0+nYxCjgvsHVEU9Hu/rKKjiB
	 76hNN4uhuzInS0uqHQzVZd97uhqQTPiLeCag57cZHpx5jPwyE4XrRn3ZY9GxYWeplU6jH
	 Is3hCqMszvNnHwJ0wBNsC7LZypZrriQcYP6UZTgcZ/szaCcPll+fL+lFgr7JzE/mgPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aJfR+08CoJ4rEa9jliPbyZyxwGsk2w+mht3UsvLsD1w=;
	b=hn6oNehz/GZWjpUMtnVJONj6E8wTdjKuch4L48Cackxwzbm35s1zSMzx3DoNBfZjYK88
	 uGQu1HBC2zAUzwtpMCDfU+Xgov5xUdoPJ8C6k/9vROYEd/LNQT6ofBZDueDi1BGfBdF5M
	 Qg1PCbDxbabKYidstUxcqw7NMR/H+p6m29tswfn6JWYSCcBxyPUAZ/q9IOEbwopZS8e0Y
	 vxweleN0msobq6sAU1AGoDKReIxsntRkeUmmdQ3slGD9ffEs0iqeG4mpH4VRjV/GFj4Bv
	 nbHy8hFylMUP0veC6huWLs/pwxNJHhEETtKMH5/l7clhz3GI2H5BUQhBVyVWKyZSmbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWtX1Wt6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31FA606FA32;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWtX1Wt6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD1DF1F02820;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239280;
	bh=aJfR+08CoJ4rEa9jliPbyZyxwGsk2w+mht3UsvLsD1w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mWtX1Wt6rYXf3MNTB9jrn/03JArOnsWLeLtpSWYhfdU27meheePPnwfSWTOIsopL1
	 rnAF8kG0gbB5a8C8dKQrQ/z/EYv+ASi2N1HYTMVFyCy7J/HUdeBpO8i+pE5EiQsqdC
	 nV/Mb9UqgfJWo6W2CWEBQTfb35f8zlfN7MxHfd0W03sS/Gj1R9zCPs9D+NxDwxQhGT
	 YtDExsG/Ur9tKUsfGAwIfcQmhQy0O2BJL1RT/fUxEC3CmwQksoZA6dCVW1gmH8IZFJ
	 3Bb0+h7fultGNOQQ/POlrLd+mHl6+UywgpOuNbgtGfJysOg8xfbCMTgZmqkqqSWioL
	 zpUdjzQqPLbdg==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>, linux-kernel@vger.kernel.org, 
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Konrad Dybcio <konradybcio@kernel.org>
Subject: Re: [PATCH] soc: qcom: pdr: stop the workers before freeing the
 lookups
Message-ID: <20261214-icy-observant-agouti-4d0f29@quoll>
References: <20261212093152.2754830-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212093152.2754830-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:31:52 +0800, Hao Jiang wrote:
> pdr_handle_release() frees every struct pdr_service hanging off
> pdr->lookups before it cancels pdr->indack_work.  pdr_indack_work()
> walks pdr->indack_list without taking list_lock and stores into the
> pdr_service it reaches through ind->pds, so an indication that was
> queued before the teardown can still be processed after its lookup has
> been freed.  A KASAN report for the write of pds->state in a freed
> object is included below.
> 
> The failure reproduces on Linux 7.4-rc6 (292ac9b693fa) with the
> unmodified pdr_interface module, using a minimal PDR client and a stub
> ADSP provider that sends SERVREG_STATE_UPDATED_IND indications.  The
> same report is produced on current mainline (07aa4b02beee).
> 
> Fix the order of the teardown: release the two QMI handles first, so no
> indication callback can queue pdr_indack_work any more; cancel the
> three works next, which waits for a running pdr_indack_work to finish
> its status callback; then free the lookups; destroy the workqueues and
> free the handle last.  The lookup free loop and the two
> qmi_handle_release() calls swap places, so the change is a 7-line move
> and the existing ordering that keeps queue_work() away from a destroyed
> workqueue is kept.
> 
> Fixes: fbe639b44a82 ("soc: qcom: Introduce Protection Domain Restart helpers")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee), with CONFIG_KASAN=y.  Without the patch the unmodified
> module reports the KASAN use-after-free below in 3 of 3 runs on
> 7.4-rc6 and in 2 of 2 runs on mainline; with the patch applied the same
> trigger produces no KASAN report and no kernel warning in 2 of 2 runs,
> and the teardown completes.
> A reproducer is available privately on request.
> 
> [   12.485936] ==================================================================
> [   12.485940] BUG: KASAN: slab-use-after-free in pdr_indack_work+0xbf/0x200 [pdr_interface]
> [   12.485954] Write of size 4 at addr ffff88800b7386a0 by task kworker/u9:0/87
> [   12.485985] Workqueue: pdr_indack_wq pdr_indack_work [pdr_interface]
> [   12.486070]  pdr_indack_work+0xbf/0x200 [pdr_interface]
> [   12.486082]  process_one_work+0x5a2/0xcf0
> [   12.486140]  worker_thread+0x30a/0x5a0
> [   12.486156]  kthread+0x1d7/0x220
> [   12.486227] Allocated by task 85:
> [   12.486255]  pdr_add_lookup+0x90/0x230 [pdr_interface]
> [   12.486289] Freed by task 88:
> [   12.486320]  pdr_handle_release+0x1bb/0x200 [pdr_interface]
> [   12.486365] The buggy address is located 160 bytes inside of
> [   12.486365]  freed 192-byte region [ffff88800b738600, ffff88800b7386c0)
> 
>  drivers/soc/qcom/pdr_interface.c |   14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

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




