Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.252.110.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041978;
	b=JqJpcnM+s2PH9Z3mItxixGuhTeitIHJMZySX/fSseRQkrx9stkBxC6+RZzYJ03GRVmbg
	 vhI9RJ5hxdvp2yYF829yMSwMd7sm3Qe87hUNUwS8MHHX+Zar1B5rbhp7Yx5Z1r+L7K35b
	 vcnVEM+XPsTBVCZZFWpL0zv4qDg5xnRNDyKhHWOT3TpoBaz1unVgXWK4Lq3eoBEKrkBh2
	 l7ExWqV1j6ek4N6wSMLbrBBU9NSZnDLB2GBT6jmwt+qWZQrk9fhhpGPt2rdWmq+PZGuit
	 1eXbRMUCudCSwSvs1Fn2mAoMlxA+BkRuALICYJCYnYma6u5E6etMYIpWAXw6kZ75QWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041978;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=I/jrPt/ulirgh5plMZszaFcDbpEU3C/PRaiNZWQz/BY=;
	b=DWuPQbFzfUcRbQGOQRSXX8Groy1a8y03CS7zR01xB+A+9/vBxSRzQCkz8/4nUiZKF/NP
	 QYmNVZF3SWXcU1EjSf+3uhVgeOte0MAt6iCgRoRruImFO2U0Ck8y79U8Dc8yaJ/CWNLDU
	 bHHdncBHRTisf5BiFfLHtmjRjGn34NWM4DZSKbAV2dJcMquSW/D5VXtbCfdFDdnf475u0
	 z8lDIsPNs+43xI4X/4wFcMP7oTZWHcow8aMK7r5tZ2sXzGf05CKeAX0QqZCvlBTrpXvv0
	 3yu7v2muAJkVrZ+zV9CmhzCxaoNlRrHOv42FU1pPD325PwAzeisY3j/jtRRxJa1QLyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skyboo.net;
	spf=fail smtp.mailfrom=skyboo.net;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=wfL0VVjz;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=GwZaErul;
	arc=none smtp.remote-ip=5.252.110.31
Received: from mail.skyboo.net (mail.skyboo.net [5.252.110.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE72606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=skyboo.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=skyboo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=wfL0VVjz;
	dkim=pass (2048-bit key, unprotected) header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=GwZaErul
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798041968; bh=I/jrPt/ulirgh5plMZszaFc
	DbpEU3C/PRaiNZWQz/BY=; b=wfL0VVjzXaOnroQqQ5ZJU7doW+LlCY+/GTJN/O7r/n563FbLeE
	fJRVaCdqFOvV8iakBf1yNgzn3gcA8cInbjDA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798041968; bh=I/jrPt/ulirgh5plMZszaFc
	DbpEU3C/PRaiNZWQz/BY=; b=GwZaErul2VUvEiyLWVy/LpiDutowWnsmKc9tkHx2inHey5rsYr
	+11IlEXuhOP92l4lianmfb6s/kfuYKG6SRcqi+VAaVfPzXAf2t/FOUMRj4CJNdCvCiyFNnuKLxp
	4y2ayhoH9QQRlWk/u8kUgvN1dG/6Fxgfd3GqMbFB+d/UkjPjPVsRHvn5nSzxfu/a1Z6pcXG2XTY
	bqElofmpjMc7+L6wbR0s45T7TgOetV+GFNNUN5hSLsjVTx0cH6dz9NCskWo4f7/VtBscWphLTFh
	xacCHHzo433tHV/NTcIJo/LzguNMR53D6GqTpBKP3g7Jq8slnjmENcUVb8IkRnNxWbw==;
From: =?UTF-8?q?Mariusz=20Bia=C5=82o=C5=84czyk?= <manio@skyboo.net>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-kernel@vger.kernel.org,
	Josef Bacik <josef@bacik.io>,
	Akira Shimahara <akira215corp@gmail.com>
Subject: Re: [PATCH 2/3] w1: w1_therm: create therm_bulk_read on every bus master with sensors
Date: Wed, 23 Dec 2026 17:06:07 +0100
Message-ID: <20261223160608.584847-2-manio@skyboo.net>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cb77d912-9804-4f7d-83b0-ec8f2363c6a3@gmx.net>
References: <20261223113848.371527-1-manio@skyboo.net> <20261223113848.371527-3-manio@skyboo.net> <cb77d912-9804-4f7d-83b0-ec8f2363c6a3@gmx.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Stefan,

On Wed, Dec 23, 2026 at 14:44, Stefan Wahren <wahrenst@gmx.net> wrote:
> this patch contains a lot changes and looks more like a improvement,
> which also avoid the crash.
> Could you please reproduce it on a more recent vanilla kernel and
> provide a stacktrace of the crash?

Reproduced on vanilla mainline, 204d9a62039b ("Merge tag
'liveupdate-v7.5-rc1' ..."), x86_64 with KASAN and lockdep, in QEMU with a
test module emulating a DS2482-800. Two buses with DS18B20 are enough.
therm_bulk_read is created only on w1_bus_master1, where the first sensor
was found. With the search disabled:

  cd /sys/bus/w1/devices
  echo <id> > w1_bus_master1/w1_master_remove   # each sensor of master 1
  rmmod w1_therm                    # the last sensor is on another master
  cat w1_bus_master1/therm_bulk_read

The file is still there after rmmod. Opening it warns, and reading it
oopses, because the attribute and its lockdep map lived in the module:

WARNING: fs/kernfs/file.c:127 at kernfs_fop_open+0x528/0x9b0, CPU#1: cat/135
Modules linked in: ds2482 fake_ds2482(O) w1_ds2433 w1_ds2413 wire [last unloaded: w1_therm]
Call Trace:
 <TASK>
 do_dentry_open+0x202/0x7f0
 path_openat+0xc82/0xe70
 do_file_open+0x177/0x260
 do_sys_openat2+0xf4/0x130
 __x64_sys_openat+0xb2/0x110
 do_syscall_64+0x99/0x480
 entry_SYSCALL_64_after_hwframe+0x4b/0x53
 </TASK>
---[ end trace 0000000000000000 ]---

=====================================
WARNING: bad unlock balance detected!
cat/135 is trying to release lock (kn->active) at:
[<ffffffff8142c815>] kernfs_fop_open+0x755/0x9b0
but there are no more locks to release!

BUG: unable to handle page fault for address: fffffbfff40470b9
#PF: supervisor read access in kernel mode
#PF: error_code(0x0000) - not-present page
Oops: Oops: 0000 [#1] SMP KASAN
CPU: 1 UID: 0 PID: 135 Comm: cat Tainted: G        W  O         7.4.0+ #1 PREEMPTLAZY
RIP: 0010:__asan_load8+0x48/0x90
Call Trace:
 <TASK>
 dev_attr_show+0x1b/0x60
 sysfs_kf_seq_show+0x109/0x190
 seq_read_iter+0x182/0x730
 copy_splice_read+0x2f5/0x570
 splice_direct_to_actor+0x17a/0x430
 do_splice_direct+0xca/0x120
 do_sendfile+0x411/0x490
 __x64_sys_sendfile64+0x118/0x130
 do_syscall_64+0x99/0x480
 entry_SYSCALL_64_after_hwframe+0x4b/0x53
 </TASK>
Modules linked in: ds2482 fake_ds2482(O) w1_ds2433 w1_ds2413 wire [last unloaded: w1_therm]

The fault is the read of dev_attr_therm_bulk_read.show, in the memory of
the unloaded module. I can send the full log if it helps.

> The most preferred solution at the end would be a patch, which modifies
> only a few lines.

Fair enough. The crash and the file existing on one bus only have the
same cause: a counter for the whole module, for a file of each master.
v2 drops the counter and looks at the slaves of the master instead. The
first sensor of a bus creates the file, the last one removes it:

 drivers/w1/slaves/w1_therm.c | 46 ++++++++++++++++++-----------
 1 file changed, 29 insertions(+), 17 deletions(-)

No list, no allocation, no new lock. With it, the steps above leave no
file behind and nothing crashes, and the file is on every bus with
sensors, as Documentation/w1/slaves/w1_therm.rst describes it ("all
devices on the bus"). I'll send v2 of the series with it.

-- 
regards,
Mariusz Białończyk
https://skyboo.net | https://github.com/manio
