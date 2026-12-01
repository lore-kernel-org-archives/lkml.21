Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143572;
	b=kc3aQev3zqEkVG/2QT61htkPUK6mG+XwjnDnCRRm+PQB0DhJ83HkQVmFKoEwEH+04Va5
	 BY4iqKyDDEoUFf6sktA1cx2G6OVxFgnLSJJ9nB9v4TZHOC6pgk0zYNefRSjyrwbsD2Hk8
	 me9IH4qWsFnFM4Whg+cB0a76tpv1iD6x/W7FIajJFALov+rbGpcolG6ux2AxDsW1l+Ujs
	 qnsPfx8QuUGaLBs6QKTePoVhW7SK1PSfn+gyMYBwNfJkrIT8mWu+ZFciOT0nQ0IBea6V9
	 N563dRwfRFGWhNbw136s05cHjBJTap1eY39HiTsEJXBw7QrZwDk5IuLgAHmp8OwiFaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C8c9etWK8gTDnxe2PTSA4M0r1IWjteUc4Pwt6/Yj2Ow=;
	b=QS84aOfkZaSc75EjpDElU8m5Fj7XXRXjGmkXjNNfb511+E9arVegrKNT5haAtot8zuVj
	 1Tii6rWw4DJIaUi2PNW4XHjqqzAYm3Y/qeLRH9a2AJ5SNIa36RMt33J3EnBx3s9B8QQ+U
	 txz0f5eKy2RXXARTh/nRcvrnSsspOfXFH3Y+ZIEjo/SVfeOj/0S8p2zgKFQ/zQ07tQNFB
	 HVz/QfcRzJywX4zlMN4puhNb7eI8x8AIUtONHwqJsBFn++00K6pU7q7A+Od+H5oIkabr7
	 T8DzK21zwM4xrq/UH1AtVQRbH0iqam9KRAF94oMfo4qXTON2S3owhyZbyCmqq31Kh2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkGHwAhg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738A3606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738A3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkGHwAhg
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1933581f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:46:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143571; cv=none;
        d=google.com; s=arc-20260327;
        b=NUHjDMJeeEP6wgPBOI3FnMcgHmZniAcPQvppqggy0Ka16uKge0K7Dm4r02RtiKmCC7
         FSYkEPvkuTyRJmnT26PVabBh4l9t8X74bsia7vhTyvI6PiJ1tdf4P2q+lslgJYeUvhUm
         pn4y/9JyIOMkdU+XJN6er819Wend47/yxWVsuDlsgkWe3F5D1Kh/BEOxal9l6rBb7N+/
         DGuHdc1tpK+vVxEF+AwIOBw6YoTaEwjSqStg6li/jRtQQYmbCGQ2nD6cXTLjvuiWS1VS
         Ik3qdkEPy1+5mUG5jFBLT4QHwwEo2KAIKdJB+IBoI7ku7BmJZC6TWMm1pYzo1rDm0ak7
         qPYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C8c9etWK8gTDnxe2PTSA4M0r1IWjteUc4Pwt6/Yj2Ow=;
        fh=OI6WRZEA4V6zp2i6V+vAvp+kklKV5RwCBK0jUPkJGu8=;
        b=mjCi69TUnxfYCDdtRvhd8HIq6jpa/X7SkN9CkPJUN70FtTuUSKt5pJnlv2qYg97dfO
         84GE9vTr3qaj2zYxnzM26M4fBGoPahL92KTp/596QJqvMebUbhQb0HYrh2ths4Cg3M5J
         pSk1/K8NgfXHXGIhAjckN1NJ6rjRZWpjtvIcIBXF6qC1O/d6vExs/yWaQRPR4i3ubBAk
         SPnw/uhZc8HfrA9b0CXs5TjKEyQsDnjX47h+JfD8HGNJAmGLOq9PtGWiAdHqrz+u3ft4
         Qyugm+TJhWuoW/Qya3Vq8Pu4dWqRnvVp+hXYwrqZYsubWEd293LO+93VihrOPAYPr1hn
         zz6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143571; x=1796748371; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C8c9etWK8gTDnxe2PTSA4M0r1IWjteUc4Pwt6/Yj2Ow=;
        b=DkGHwAhglpaBZQj7Ml19Gdt/Z0a1uw8zhtHTe5V9AQNL6m1DxrU0nf+IWFxyixltd2
         zGNihZyWjC0doPcBNFOmaQJW59Sr0yhc+2Mu6bdTijdsAu/a1CLMfRyqawJkflNXXOSy
         1O9k4mAtnbb0EI3sgk29BN2PbT1HMJXtx4LHc5OZhhBju3axp/SHBlpG/sVS/5VFgJXQ
         NAJBxmQ+By0mCyzNCXeaG/+56VwRkGpKL/1savCtk/5BPhyQiIZ+nIZ5XgS2UhHr/byV
         O5ExtSjNMyVZy+0XCpHfBanjOkulwbL371nc21BMzlinV+43vL4vr4Qw3WlZKPWtuyfg
         SpFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143571; x=1796748371;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C8c9etWK8gTDnxe2PTSA4M0r1IWjteUc4Pwt6/Yj2Ow=;
        b=vneNenftetqhlSpCELuZ77UT+MWs8fT6KkZXMFrUoFg9xLku7WRBMPPuHDet4mAEa2
         GxopMScn+obf25xP2JupokgRaFPsMZ1ywJ8YQBYE8JRD0IgbaUQQM4lwlKYtWnotuxe0
         4dkSUTu00wz643UUg5GzmW8yUK+TNH/d6fLFO6nqNdYB8HHpSWFWheOPmIyTPiz9lUYA
         x2yTskfSRYOHuAtUIOC/MbPBRF81xVcnnu2CYM7pHb+EFbQ9eYn1PD/8sjFYyUbd7p6i
         cWEgEft3Bdxa5spBedwORlcAeHRLS927mwLdRX2JQ0vafc6SlkvRTNFkzE9AuXC0yrhM
         IjBQ==
X-Forwarded-Encrypted: i=1; AL+hErH3N9pnlqATcEhOyxyt8ZfpRYtM+a2iXoTH5aqSdu0sE9TGGAxOG7bh9ggQD5Vm99vm4ey3/cBvp0v5fTk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/G36g9cx4z63+4E9L2zFlTPvJmeF/TRXIzF2+VXpwtIudV2NK9
	zgMv/t3why225Hwc+Y/nBPHZ6M60ydh9wdLZHosloGc9N95bBotzc5SU1BIb8/G+9WDnqgK+uEk
	5V5vbiN2P259b8/J+n41CmYpUzgh94Dk=
X-Gm-Gg: AZFdTZdMZdstGkcuJi9zeN6rMht96tJAwud7wpLymjKrBc7tKboerYsVYHAPriVXY9J
	VAzgBaZvOohk438tgq1oxyyjhPxBsbRfU+TZF2z24G4qpAnc/QzDJcmAkbPSltRYPlGealBXgC6
	QBKFjvpMPknf5rpyHsTVaKY9N4Ku/mCZKTMR04R1ttIfSeKLlw6oePqu80AClE8DxeKMbYXKRmP
	zaFFdlOWnWWWDcR9zeby5V7mFgHwIDOw/Rbt5Ugh3/PDUzFp0W447kzKx3LDdG5YIyez52Zx7K3
	HwSLl1CGuydFUP+bo+cbb5hUC0Eeb2RlEg8h0rmqP1OtJg4bqpnFgBGn70WMCbntC9UymhQUbVE
	tW2n7uuiEz1ICmOTmWGQi5PHpgIsQxTAZXILt3YxA9N5unk/7sjEArGeHv5Av/NmRhiISgIIrU2
	BBDTtCHJBtsw6uFz53Vlk9bA0pV/rtShiD/OW2P3X9nG2fVQSIVPcS
X-Received: by 2002:a05:6000:26ca:b0:4a6:4687:2ce9 with SMTP id
 ffacd0b85a97d-4abad5ac73dmr73076425f8f.4.1796143570633; Tue, 01 Dec 2026
 08:46:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
In-Reply-To: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 1 Dec 2026 09:45:58 -0700
X-Gm-Features: Aa3M54rK_AwPF-VYsQX9wyuGgkAXI1psee46i57sVOWNVEHlikiG1SU78Agu8AA
Message-ID: <CAKEwX=O=foL1i1Pc+m0c0sReYs6JzsbvAYsA9FZcyE8hzALjJg@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Chris Wiseman <chriswiseman@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:02=E2=80=AFAM Chris Wiseman <chriswiseman@google.c=
om> wrote:
>
> zsmalloc registers a shrinker to run automatic pool compaction under
> memory pressure.  Because zs_shrinker_scan() calls zs_compact(), it
> ignores sc->nr_to_scan and compacts every size class, taking
> write_lock(&pool->lock) and per-class locks (dropping them only when a
> destination zspage fills or pool->lock is contended).  During active
> memory pressure, swap-out allocates concurrently from the same size
> classes, so physical pages freed by mid-swap compaction are immediately
> reallocated.  Incoming swap-out refills free slots on its own, while
> shrinker compaction contends with page faults and swap-out.
>
> In the RFC discussion, Xueyuan Chen reported compaction stalls up to
> 269.68 ms (p95 38.86 ms) on a 12 GB Android device.  Testing on ARM64
> QEMU shows that removing the shrinker eliminates mid-swap compaction
> churn without increasing active pool memory usage for either zram or
> zswap, and cuts zswap page-fault latency under active swap-out:
>
> ARM64 QEMU (Linux 7.3.0+, zram0, 16 boots per config, ~240 MB swap-out):
>
>                                        Before      After
>   Pages compacted mid-swap              2,218          0
>   zram mem_used_total (mid-swap)     121.0 MB   120.9 MB
>   zram mem_used_total (post-compact) 111.2 MB   110.9 MB
>
> ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):
>
>                                        Before      After
>   Active swap-out pool size           95.9 MB    95.1 MB
>   Active swap-out p50 fault          3,262 us   2,414 us (-26%)
>   After swap-out stops (holes held)   44.2 MB    65.1 MB (+20.9 MB)
>
> For zram, userspace can still trigger compaction explicitly via
> /sys/block/zram<id>/compact (zs_compact()), and mm_stat's
> pages_compacted now reflects manual compaction only.  For zswap, the
> shrinker only reduced pool size after new swap-outs stopped; as
> discussed on the RFC thread, reclaim-time compaction hurts active fault
> latency without reducing active pool size, and any proactive compaction
> interface for zswap can be evaluated separately.
>
> Remove the zsmalloc shrinker callbacks, registration, and header
> include.  Because zs_register_shrinker() was the only remaining reader
> of pool->name (zs_pool_stat_create() passes the name parameter directly
> to debugfs), also remove pool->name and its kstrdup()/kfree()
> allocation.
>
> On arm64 defconfig (4K pages, Clang), this shrinks struct zs_pool from
> 2128 bytes (34 cachelines) to 2112 bytes (33 cachelines) via pahole and
> reduces mm/zsmalloc.o object size (scripts/bloat-o-meter):
>
>   arm64 defconfig (Clang):   30684 -> 30127 bytes (-557 bytes, -1.82%)
>   x86_64 minimal (GCC):      12584 -> 12169 bytes (-415 bytes, -3.30%)
>
> Link: https://lore.kernel.org/cover.1786003779.git.xueyuan.chen@vivo.com
> Suggested-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Signed-off-by: Chris Wiseman <chriswiseman@google.com>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>
