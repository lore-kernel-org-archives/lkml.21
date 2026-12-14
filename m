Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251518;
	b=WYGBTzF0wCrGN3JJIqo4OTynNwwezkhRwpAfmdxjgFZBxJlFe+5bSzI/1n03pAGJ0xmw
	 /qlwK8VfqM8y1rUvC0fIih4hgZKs2kRwQIjCpR/xib3rcWKaSZAjU3VDUlX/re9dk62zY
	 2PB7oQUFF8UHNR6sXwDVf6BQkXzS9qVtLhcXYkaFL4cA05/hfd4lgLqcyvQfFqSa+dssW
	 YdcHXPMznR9wj5m9ztuU0sCM1gMfYEKBmUqujx04K9X+6MW12tRa1hV+i2r9Lxh0czr04
	 Amsv+2wrky715ySNMUEyIMhEezUNbRmpGqnIYWsTlAdP7/HJbyNitXq9Z1rJJS2eoXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZYLDCZ/AEzSzHNfuXD6WcGTpsci6O0yCQNzkmT+dIJ0=;
	b=w21VhuO9p78ycJmVlgHKFrezXOYsJ+NtCHuH6JRa38UHFU+2oAsx+jStRR+TcFTGAgg8
	 M4/B6y8Z7qwrObR1xRsC+tBFz0EbUHqzWzvnrOgRr1XbzyZ8X/AOvehBDneLidnL4b0+D
	 aTre1B6AdWuQFBYSyf8C/R8TCnJiNEM60ns7B5dR//Px4LWg9Bl/x5Be4JvDJfhD6v6Lr
	 C/YZ6EA/GGMNV9ViZCHNEsxqKgbsVU6pMGui5csc3+6lKkLwIRBOYhOlkuOLz/SGpfUn9
	 P2+vcrANAOxmP25EylpUG8MNwWVh6adocBIi9HBnTuSatXivWIIJMWUBfg16nbJUfAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkNwUaS5;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A05D606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A05D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkNwUaS5
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf36e63so5066990eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251517; x=1797856317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYLDCZ/AEzSzHNfuXD6WcGTpsci6O0yCQNzkmT+dIJ0=;
        b=LkNwUaS5+trF8Zpq9OoGhZb4dq3PjAoUMo9opR1NW/2CaTs2W+rjthwY2sufCtYA/z
         1RAVoX0PFxXVpcRrmSPbsWUBwUbNM13sZyo4UMZNj+e5Hv3NVnwvC1OR6iubEw/NHId7
         mNsLZMHa4Gxg32TnQcdJ3ylAZAwYmBI5OYC1lIhOgRKr5wkMx54qMssvrvD3pNiFCJCu
         I3eX4vKVOBFYhQ3SHNha0YhwEHFzQhhnaC0qNME9MCFdQXRXpyHjpkW9pW4SeuMvqi1m
         RpoLiNHNzgPWZ9VQmhhLTdW3q2Fh1MIT6zmGlCg0wJYRFYe8sva8+tbKQEeQSgaRifbY
         yr1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251517; x=1797856317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZYLDCZ/AEzSzHNfuXD6WcGTpsci6O0yCQNzkmT+dIJ0=;
        b=iRbA2LIJHvqYvTS25mc9IFEOGjISpVNbl7zdBhe5xSgl3nHI6DAborhoLBO2lHUNyb
         eO1/uQeewlbyaG9+a+p5VFE9MgKirsXxQ3fpRKkCAXIEU30tDHpLViDYgNBKx6B9W0on
         wqvmo9/o7SZ7kY0Y2svVNet5ZxpOFyVilIIQp2/K38vJDsUjohoPHDeco6IYHkFJHdE5
         PlwSsV+m1E45JO9rIeg3blEZyDOBXXISq2zzI9jxp9keQ/LqPW1QG5+jvBF9floqRcef
         v20v5ZblNFkD4P47BUzmCjnMd3B8ns8LWgEDomHjMgxUe7Oyc6kMikr7xOydYRP8eX66
         9GxQ==
X-Forwarded-Encrypted: i=1; AL+hErH+tyXg92GRw0SP60u1jASUV7buiyoNCtvvvbjK6bQr+tkjLcR9S46tq61AiJGtyCxvKdy91SVqHd8D9dQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CrMKgQs7Yd6IFCjmzF2sxWL3q/Z2VHldEFw9rz6y0bQRFt5aW
	5AegAmcveD1UEhdv9IvUwyV1wos5XJCHI4QHNXJwdDwbG5XcEtXxZyvh
X-Gm-Gg: AZFdTZczakohIdbyv7ooY0fgiuNuIeWF4s0h803LrqhDc0QnpXpAaot8UfKlBSprvLf
	kVVJNQ6ZuByi4dSc4C/xcFMFl/KezUq6giUAtR9JNDDtHOEVel4qNzPfGmdNTrfdvflgKAmwCAg
	ZxBGphxH1I4A4aa7QeJP6qYLNv7SVv/thEZArOwx8uQtb/PRfWyGdIPBtGNXzlUDY9ojjnlJULP
	gNzG/4Nlgn8vu0SXhYctnaLyFkI8n6QTLEw6oVxFf1JC89nhefeyOwAQDyg0Y4asIaiqLKvuxTY
	gLIPW35/8OPHeKoq4g/pFUeqiHemhkBEvbkc0N1qlWpD5TvMGnZuGKd89o0+bqinQSiC7cRS4th
	zmL3NZjA0GVmyxh8CXABkSGuru25ZeqAVoTEAgl7EwzfNY8FcWqe1b3MV1Ewtm3RWPsuoSIhYdq
	GXCPWY3XbINOJJL9YH6h8RBTfTSwh1vkCKPriKVhvdnAxrefrZrSUQnO0kyS7JOV+tnilCFsyth
	aAz8h0J3QdatS7rWR8mlGtJ7b4epeQUN8Ft2XTinK0GURqj6fDETIGmn0eDriA23Mz7Ay7quY/d
	oYUfGp1JLqgXGvKQoKbUE+FOfvOljVqCpXz/6DzjVhURENqu/jVkz+a5IUJa0JbM4/XUdNEedRm
	MUtPmw0eulv2eQAYLDlr+
X-Received: by 2002:a05:7300:5b83:b0:386:fbc1:95ca with SMTP id 5a478bee46e88-389fc97a7c4mr7794722eec.33.1797251517345;
        Mon, 14 Dec 2026 04:31:57 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:31:56 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 0/7] accel/rocket: Fix teardown with a job on the NPU
Date: Mon, 14 Dec 2026 12:31:21 +0000
Message-ID: <20261214123125.1896111-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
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

Hi Arun,

I ran v4 on an RK3588 laptop (YourLand CodeBook), v7.4-rc6 with all
seven patches, rocket as a module, NPU at 200 MHz, MobileNetV1 through
Teflon. Patch 7 needed one line by hand: 7.4-rc6 allocates rdev->cores
with devm_kzalloc_objs(), which I replaced with your drmm_kcalloc().
No KASAN. Each client alternates two pictures and checks every output,
so a job that never ran shows up.

SIGKILL during inference, counts from dmesg:

                 kills  job timeouts  IOMMU stall/paging  iommu.c:157
  v7.4-rc6        10        8             25 / 16              7
  with v4         40        0              0 / 0               0

Clean too: unbinding core 1 mid-inference with one client, and clients
opening while core 1 binds.

Unbinding core 1 while three clients have jobs queued is not safe yet:

- Wrong results with nothing in dmesg: one inference returned the other
  picture's output after 3.2 ms (a job that never ran; 11.7 ms is the
  floor at 200 MHz), another returned class 802 instead of 653.
- After that round's rebind, brcmfmac started reporting SDIO errors
  (-110). At the next unbind the SoC wedged:

    rockchip-pm-domain fd8d8000.power-management:power-controller: failed to set idle on domain 'npu1', val=0
    mmc0: cqhci: timeout for tag 0, qcnt 27
    mmc0: Reset 0x4 never completed.
    mmc0: cache flush error -110

  and the eMMC never came back.
- On an earlier boot (NPU rail at 700 mV, left there by another
  driver), the same case panicked:

    rk_iommu fdaca000.iommu: FORCE_RESET command timed out
    WARNING: drivers/iommu/iommu.c:157 at __iommu_group_set_core_domain+0x34/0x44
    Workqueue: rocket-reset-1 rocket_reset_work [rocket]
     iommu_detach_group+0x24/0x40
     rocket_reset.part.0+0xb0/0xf0 [rocket]
    rockchip-pm-domain fd8d8000.power-management:power-controller: failed to set idle on domain 'npu1', val=0
    SError Interrupt on CPU4, code 0x00000000be000011 -- SError
    pc : readl+0xc/0x20 [rocket]
    lr : rocket_core_init+0x1e0/0x360 [rocket]
     rocket_probe+0xf8/0x1e8 [rocket]
     bind_store+0x7c/0xd0
    Kernel panic - not syncing: Asynchronous SError Interrupt

Both times npu1 failed to idle as it powered off, and the rebind (or
another bus) paid for it; in the panic, the reset at unbind had first
failed to reset core 1's IOMMU.
I stopped there, as it takes the board's root disk with it; I didn't
run the same case without the series, or narrow it to 5 or 7.

Tested-by tags for 1 and 2 in replies to them.

Thanks,
Weihong
