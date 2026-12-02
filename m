Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191623;
	b=ptOmpRSvNjXaqlg0EFmfp8fuNS/XZ9jpTaeEHkPh734iUKZuXcR7/tmYN/8hDEsDYOqo
	 ZdrK/Ts4DMVl3uUQ/g4CGC5fS3siCI8lMqoCwCu4TRoJ9/5q07v2w11IFfaTKSVuVbz2r
	 eaIRL5lG+Gs6+6qgG1TUsPxfTG9PMqEqV88jOBvfA0CLWurb9cfzTTMN+nBcqYoW2+cS6
	 FAb9lGdVzA62LFFitRce4jGOOh/81+K/0Ak+S1ceLW1/ABSY4ZkdTcMkeMmf9kcj23oOe
	 Wt8RQx9gL4XW/Fdb2IcrPEj4DtOzojGln0XjNRPPeWTYE0GbiDo0JT4+Ya76AJuhKrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bQt0VAep183rvNFyOIMILbV4nARwBAql9nHmAR0gqVs=;
	b=0yiSDDiQLrIqC317AXzf5OUbBbGDUG1MFSblgQuNww9c/wdGn4FJSTBhM7b5rQMchTC4
	 R7clMSo0U0CXhzUAZeOt6iZubRMPUyBJ26pJx1MxAxn+YI7eLEfchLY6l1MPeEaBqcjwe
	 nGdXm1uc2c7W9gIugnMog6sw2wmNqF5cDLMjOg3MQdq+cXiXzakA+YRLkGrDTS9zrDjya
	 UFZn665PNQVC4PKsL38eUx5kNBFtg0lZC0BOuhbNOWOkijHcDPFrJkXZixYDNDko6+T32
	 HpTTjvCk0zraov1dzCojFw7Bksz4gbd45tdF1FSV0qbq/aYYj3cguNa0VGdv3kyfwwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCfGDQKl;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3E2606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F3E2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCfGDQKl
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so6327372b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:07:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191623; x=1796796423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQt0VAep183rvNFyOIMILbV4nARwBAql9nHmAR0gqVs=;
        b=xCfGDQKlUwLO2wc9aIDkq/n1CovHVqA2aJFX21dK2UQ8q1IO3MOdojuE5zzzvgiuSY
         hdxidp9zYrJyWO/1q7RbjgnuF7PFtIfR752vcAec79gBINrVQnJEYPTfLFyFSMPwk9G4
         2hm8884gqgtH7sG8bexe6Q/MpauonqAzc4QdN34fJ17PuuRWBTaSFNR0GqZrHBq1PyiF
         SPfNnsZwgzfRBpPM7q+kSEJ4fKyf6Ykys4Y/nGaEgFIq+rYjE7U//WvjVGrCFw5r7u93
         Vj2ND7x7jLrQtpwJ/2u+kIW8GPc49j4wBQZG1olFIBgt6yj3PPS4m5/0XUH777utwLqR
         xXOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191623; x=1796796423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bQt0VAep183rvNFyOIMILbV4nARwBAql9nHmAR0gqVs=;
        b=dTUVWLXTKk0WN7hGTy1c0Ozc9rufFkt7Dyn7zyXTOSG4me5E02ZnZcrIlFKErsFtRk
         78MjoRfpwltKFkothgW1rB50ZI2FGMDrFLZJ1GKPl4OgTu4P+j4HFWPYk3M/5/HwPdti
         f90yaH7mvK+D3Pe3jRFoyOvPrlLVvTnECCc0cR8F2K6wmiRJHVIwhWroA2KMhlB6w/mW
         Uz5ZFeBtXsr4uMg5BaK8vKKnRfsgWNew+AtazeOoz8QeWhaWGv8zCRZYrjscKLHuOA5o
         FrXzokNftvmbtL5ax0TzVqnsy/TjH5Bb4mOwLYOiX3N7f1exG1Y5hqOOY5BxKodQRLds
         6jzA==
X-Forwarded-Encrypted: i=1; AL+hErFYyYf67emPEtLH02mmsMg/V0EQoZTYfGkZ4ZUK/ovQ57bTp28Ma7PPi2GQ5w/BgeySj3FeYQaXrXIewr0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/swTf60ytH49mL8DCm411kzomRg8s58aHqU3vDvuEca46S0DUu
	G9OJRIHUJg746KTh2ycbq94DZkFgJ1e2Gd11q7YGvZoMdSpw1zHU8Ekd
X-Gm-Gg: AZFdTZf1J40aYUEYyhZNFfDZBl03ohyNlxC+yUT7w9LLK38tu5HoO7p85EiRDsOS2DJ
	apgSYQHMA3aCQjTiFp4cduCJivEgxL6wgc2s1pzrj2CySpydkyhZZ7Ea/tAiEurxYMBzcs1RoUY
	CxVJhAOVe5uW6O8lw+42v/JvqgJ36Xy9a+/Y+gJ6w20wsUHgrmLeGldUvmLpaoUCrLndRLp/9VW
	fOUg2GlQhwmqzXoSwifvFpTj80QyNskDBFqb8oQJ9WGn8hFdWz7nJy1KFAAwpTvcvhsocIOeXfz
	cHWYpGe1EWJp2144r8KPDCpDVX3+gfTjlMBiCyNAK4RdRQf/8RJg9II/rJxGOHi634PBXW822o3
	RoqJ+HlxJPZlKVso0hCd7ZPG+2BuRdxbzb1htfoviAEWFZstaPaMbmUhCM/VnDZgy3ZbTQxnb20
	prgKWhIwWFb/x+aHwOzXHsXsnCbwAZJn3TRc3F8iCYaW7mFr08YsvF8aFHy23XIm2TLmM0hKSTE
	T7iKmgNBZgYX83foIf14gUeFElY5PwJ+XGQ4QnNteRE5EH6nQBZKRvDGVfR2L68FudfBKpDV/P6
	km4KQOEsKy7ckuu818peeml3B0tgOuqIuFK9Hp+GcC5rDCacmVYd4TUDXb8PgRpn3ZWn9cKcP7d
	vAOVRkT+Zkg0W8MhGU/nq2oCAt4AASOzEvnKHOH0sksTZokidhZnTCrgj4hEj/gmfNMPaPEPbLm
	cWMqfHxzxGyXXRaDXgMsOiYA==
X-Received: by 2002:a05:6a00:39a3:b0:8a0:59d2:7d41 with SMTP id d2e1a72fcca58-8c87dcdf45cmr40309577b3a.56.1796191622569;
        Tue, 01 Dec 2026 22:07:02 -0800 (PST)
Received: from LAPTOP-3B99V33A ([240c:c983:10:3f3:204f:902a:c2ed:bb15])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm17592371b3a.16.2026.12.01.22.07.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:07:02 -0800 (PST)
From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
To: stf_xl@wp.pl,
	johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: rt2x00: prevent txstatus_timer rearm during USB uninitialize
Date: Wed,  2 Dec 2026 14:06:52 +0800
Message-ID: <20261202060652.976-1-luob87709@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261126065132.971-1-luob87709@gmail.com>
References: <20261126065132.971-1-luob87709@gmail.com>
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

(Resending in plain text so it reaches the mailing lists.)

Hi Stanislaw,

On Wed, Dec 2, 2026 at 12:39 AM, Stanislaw Gruszka wrote:
> On Thu, Nov 26, 2026 at 02:51:32PM +0800, Bin Luo (University of Electronic Science and Technology of China) wrote:
> > rt2x00usb_uninitialize() cancels rt2x00dev->txstatus_timer before
> > calling cancel_work_sync(&rt2x00dev->txdone_work). Because
> > rt2800usb_work_txdone() calls rt2800usb_async_read_tx_status() and
>
> This is under condition:
>
>   if (rt2800_txstatus_pending(rt2x00dev))
>
> which should be false at this point, or I missed something?

Thanks for the review!

I tested this on an unmodified v7.4-rc4 kernel in QEMU using dummy_hcd +
raw_gadget emulating an RT2872 USB device (with kprobe tracing), and
rt2800_txstatus_pending(rt2x00dev) does indeed remain true when
rt2x00usb_uninitialize() runs.

Here is why it stays true on both sysfs unbind and physical USB disconnect:

1. rt2x00lib_remove_dev() clears DEVICE_STATE_PRESENT and calls
   rt2x00lib_disable_radio() -> rt2x00queue_flush_queues(rt2x00dev, true) ->
   rt2x00usb_flush_queue(queue, true).
2. Unlike rt2x00mac_flush(), rt2x00lib_disable_radio() does not set
   DEVICE_STATE_FLUSHING (and rt2x00mac_flush() returns early once
   DEVICE_STATE_PRESENT is cleared).
3. Without DEVICE_STATE_FLUSHING, rt2800_entry_txstatus_timeout() uses the
   2000 ms timeout, whereas rt2x00usb_flush_queue() only loops
   10 * msleep(50) = 500 ms before returning with "Queue 0 failed to flush".
4. Any TX entry whose bulk-OUT URB already completed within ~1.5 s without
   a TX_STA_FIFO report (or even a bulk-OUT URB cancelled by
   rt2x00usb_flush_entry() with ENTRY_DATA_IO_FAILED set, since
   rt2800_txstatus_timeout() does not check ENTRY_DATA_IO_FAILED) is not
   drained during the 500 ms flush, leaving Q_INDEX_DMA_DONE != Q_INDEX_DONE
   (rt2800_txstatus_pending() == true) when rt2x00usb_uninitialize() runs.

Here is the observed trace on unmodified v7.4-rc4 during sysfs unbind right
after a TX bulk-OUT URB completes without a TX_STA_FIFO entry:

  [   31.778597] ieee80211 phy0: rt2x00queue_flush_queue: Warning - Queue 0 failed to flush
  [   31.780458] ieee80211 phy0: rt2800usb_tx_sta_fifo_read_completed: Warning - TX status read failed -2

  rt2800usb_repro-84 [003] ... 31.778300: rt_flush_out:     (rt2x00queue_flush_queue <- rt2x00usb_flush_queue)
         pr/ttyS0-42 [000] ... 31.779332: rt_timer_cb:      (rt2800usb_tx_sta_fifo_timeout)
         pr/ttyS0-42 [000] ... 31.779341: rt_read_async:    (rt2x00usb_register_read_async)
  rt2800usb_repro-84 [003] ... 31.779845: rt_uninit_in:     (rt2x00usb_uninitialize)
  rt2800usb_repro-84 [003] ... 31.779913: rt_kill_urbs:     (usb_kill_anchored_urbs)
  rt2800usb_repro-85 [000] ... 31.780198: rt_fifo_cb_in:    (rt2800usb_tx_sta_fifo_read_completed) urb_status=-2
  rt2800usb_repro-85 [000] ... 31.780531: rt_pending_ret:   (rt2800usb_tx_sta_fifo_read_completed+0x171 <- rt2800_txstatus_pending) ret=0x1
  rt2800usb_repro-85 [000] ... 31.780567: rt_fifo_cb_out:   (rt2x00usb_register_read_async_cb <- rt2800usb_tx_sta_fifo_read_completed) ret=0x1
  rt2800usb_repro-84 [003] ... 31.781440: rt_kill_urbs_out: (rt2x00usb_uninitialize <- usb_kill_anchored_urbs)

Runtime testing also highlighted two additional details worth addressing in v2:
- At stop_reading: in rt2800usb_tx_sta_fifo_read_completed(), when
  usb_kill_anchored_urbs() cancels the URB with -ENOENT, stop_reading: sees
  rt2800_txstatus_pending() == true, re-sets TX_STATUS_READING, and returns
  true to resubmit the killed URB (which fails with -EPERM and leaves
  TX_STATUS_READING stuck set, e.g. across suspend/resume).
- In rt2x00usb_uninitialize(), usb_kill_anchored_urbs() runs before
  hrtimer_cancel(&rt2x00dev->txstatus_timer), so a timer firing in between
  can submit a fresh async TX_STA_FIFO URB after usb_kill_anchored_urbs()
  has returned.

Would you prefer that I send a v2 that also guards stop_reading: with
DEVICE_STATE_INITIALIZED and kills anchored URBs after stopping
txdone_work/txstatus_timer, or would you also like rt2x00lib_disable_radio() /
rt2800_txstatus_timeout() adjusted to flush pending TX entries faster?

Best regards,
Bin Luo
