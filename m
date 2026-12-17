Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797543593;
	b=HU1udpEUxYHHH8kJjM5bjlInZAm/5AW8wD6E8sRmPq5h/vv3syk+Ab2XtoPtH1p8bTfm
	 oi8oYno1XkEMnOf0nw0dcw7aBqa5Gk2vkJ4RcCX8sub6v5pJTbGtXiHHtIZfsulJ06lnt
	 qvVexBY7wazxn08ObBbWPYRNQ3/LLxDnBaqyPDEHYmO/35X6yjRqKD+1Gl7LfxJYwzOlB
	 BRfh8s2jK3sx771kEnn+7WjAL4L1TVE8PMQNX3eutGsyCvVrdAgbHeKSAe0MWMxWD2fE5
	 EO9gf7Ru+T8wD24ZBAEJw8tk2EbhydUiArRgt5+YOdEfOz4vZu97ixuHgwjKBxpG+Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rmGzE9KcFIm6hi4L62yKQH4PlftmHfnZDTb+Giv0Gfc=;
	b=ufbqqr+GgR13xYmj9uOeePcioGPicmELGMbCIJX/+qzNjM5RYL6UiAC2ApYBEoEspRjk
	 zXf7NdJ2Sium4KVIu1fMXr09Dfr5kOssEgR4uo0WwYS+T49gSl899q/+476ZVAzpK/iYl
	 LeKn3SHbrxVg89eS5ub8yiaxCmVX4kKaEH1qkr4Z7jZ71Vzm/9iuxuFdbno6dxbcvrLt6
	 b3MebrWd9cCUVSrcDHmfSu8uG6qHgY9w5cF5CaHJfzOqfDmP1oP6dQnjsz8mIhejGxKKC
	 b8u5gpS5aiixbvB2eRFBGJMeSzuuFWFnwJ+Wgud+XG3ZIeAgsan5tS/g2sYr5T0gaUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dklNs9Mi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA9A606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA9A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dklNs9Mi
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so932718f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:39:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797543591; cv=none;
        d=google.com; s=arc-20260327;
        b=JHgSpXiVoLCRXArVQh5uLlydhbNdl6ZbH3SDBOXlGUi/dqwyd6I5cf/BUgWyikBWNV
         0CqfMydLdANqU9sbHmkdpY7u5LTEGqmgU1FHQy28MNthGhIKQupjJMETY16if5N3XoEk
         H+5tXSfajAtxoUaHfAnNP8JYEBtjxXcWRSr51mIwYsrFPIBr6VmzkjFPhPpnQwVEaCLN
         01lN+iWWUT1G8XosyJOrJ6cpZEL3zS/UMFm9zbvYIpij1MyctQzHvEwTqnzuEqq+ZPra
         X49CsrbCT1FQYJr58fxtAq2JH5q9EAdtkYbMppMvgPHzgMF/dFQq9xG8NHU4IIrdDjcC
         bzNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rmGzE9KcFIm6hi4L62yKQH4PlftmHfnZDTb+Giv0Gfc=;
        fh=QUft2ljcpjW3jdx5SJnDhxWuczOxt++yrbEm9UC9VjU=;
        b=sA4bVi8zgNWPXH8m024MjhQF0ItmFc4arHsNUgpcQSvzWz+I4+Y0YWeOXWcQ7bCBU0
         G1V8ROs1b5T2Cu/vE2+HcnJZ/qWI2BwHsjUu19ThyrcqhdfHDUZ+tf46pY4mgfvpxw1+
         DnPemRmkgpJsbVWteZFvDeBkSG1Mie1ADzNNMljb1Vzel3z5Gx9D7a+lnyu7MN5t6V2g
         1Xj6ZrTmGYrte0o3lvSqtFqgYRuqHwbWZPekHHfLMyYJre3Jz0tjXMspMXoPIB1HPI8D
         MqsFS/xAVuoj5YGaDGXmIfAQMdcfznIDRQz32zmj6rUX+2+qGsl8BaBxf0ueSF6sSOeP
         +zKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797543591; x=1798148391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rmGzE9KcFIm6hi4L62yKQH4PlftmHfnZDTb+Giv0Gfc=;
        b=dklNs9MiK74gehnz9rvegpxdVNhWTvhYx98rDbubZ7qeINKUYTxAudz7UFrvgGUES0
         NpF4DgDrqDex1Zl+5aVqxZy+TPVhTYTIB1z6KHKI85okqV8g/+t7F1jX1zYZGfbDkpz/
         E9IXyDYHYBquX6/75G4H0qNDZuye86usSecLuBmOI/aELSpZo0l4B85a1xw1mavE311m
         kETFumDO/0OxX1J1Ntxp8IpAS3+7taHR4OOirtg1xkdm1H5yW4mLQhep3Rd6xFK8XJE/
         Ts5VIQgwUFSp15ypnUj/8SQD+va9AtPqCKwUdj5BWDirWnwQbRiiAH25pvKB9dJnV+TW
         B1mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543591; x=1798148391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rmGzE9KcFIm6hi4L62yKQH4PlftmHfnZDTb+Giv0Gfc=;
        b=lUTpN8+EIPJHnrf+r6jLakwDFqBKRmJOJibqqHYUvodUA0TpN0UCAv/hahxNDVHifU
         osLB9mt5128ienFzoNgxw3C0E/g5MnC5m538TYsEUSkOKezp1+7ItIWedLzsRGdfggcQ
         uuQwJ8n6/aESzJ4I8zwvk9j+yi4hSwgl7djaXDo2q40Bs1qCh44L6MPKMt2s8Ae3/Fve
         JNprJdlyy1bLAKYnClJeU0W1HkuJRQUrwYxZi08H93lhGVmG+fgRpiP0Z3S0FfXWOLgh
         UyJCVhJR6rw9Ieee9o8ZTwpxpXuoMlgbXnhTsjararczca25uebHBmdCyjI7i8iWSnO7
         trug==
X-Forwarded-Encrypted: i=1; AL+hErGDPUQWVmSZWNlIxAZvhx17/JUe0cIOPdC0obNNgnb328pUdGlIOOm98ynP7VaUDiptttPoMECEOSBjsIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlppUVK+kDy0m0U4w9GctmOIalnFiRzjuChL4hLeOobtjZnltN
	mi+ZqQBZVEHrEsbeRZrdORJjhYIjGXcF4CP7J99ct9+Qy6H++xR0bH+igSKnxNnaECStsxQQvt1
	Yl716RcEvS4cg8CEDQx6JpZq+hkYu4DzGBQsmS9n8
X-Gm-Gg: AZFdTZdM9BnkEYh2l1kM2xzUATc2JUR+oauCXVKmOVby3VgsPwY47PIuIVUg+cLR60d
	+cva3bNyiFQjo08sBEW/s7pOkY2Nv3d3jYLfHH0UxViH4LHNcz706TUL5PSv+kaJZGf6EleMGF8
	tL+8bVbpSVQPUqWBfIEiHGEZNChzDt+R1YGQ6dBP4K3YKRKNxuO/yLB9wiBt4bS6Ie58UQlZNOx
	8he6z/uXGdGkhjJo5UTKOC6bi35G/umBV+/bt5ji56jZELCaSdHAvBgSA2tu3ath7POK8LyWV2j
	swcL0XymYNqefww/JvkrsSdDvq0NwrpkpEw0xdnpxZzsIVqMztMdLU0BVbTYpTr94qL/NnnZoRc
	1dgDWOzhnDrnhrSb/QebrrQuUgWMgFnOw6RCFZYj/7dcpArI9FxcH7iVg4dKa+wjE50gp61OPP/
	+U1eexUTSvoXyP5235uOyzgkdbrNQQMC3G1Nb9g9eJDcUOVhFRhkr7NUFMjhWLvZw1m+tBQg==
X-Received: by 2002:a05:6000:2dc9:b0:4ec:6361:e484 with SMTP id
 ffacd0b85a97d-4ec6361e530mr4896809f8f.25.1797543590833; Thu, 17 Dec 2026
 13:39:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215015244.962018-1-weihsu@google.com> <CAGsJ_4y6Ts=1RqQRWroiGrBnnk037bPJn3Fz0hbq=1Xnoq-PJg@mail.gmail.com>
In-Reply-To: <CAGsJ_4y6Ts=1RqQRWroiGrBnnk037bPJn3Fz0hbq=1Xnoq-PJg@mail.gmail.com>
From: Wei-chung Hsu <weihsu@google.com>
Date: Thu, 17 Dec 2026 13:39:38 -0800
X-Gm-Features: Aa3M54oxuucNhTq7Uo4Zu_ekl76K7PTZEadRMqwmDhjDAS4zBrjnKbDrfsU_oZY
Message-ID: <CAAaw+0UBA_4WxTEFTm1b0QEX7Svzyj7Zq_T_tnByGs6W82Cyug@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: set PG_referenced when restoring refs in lru_gen_refault()
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kensuke Miyagi <kemiyagi@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:55=E2=80=AFAM Barry Song <baohua@kernel.org> wro=
te:
>
> On Tue, Dec 15, 2026 at 9:52=E2=80=AFAM Wei-chung Hsu <weihsu@google.com>=
 wrote:
...
>
> Hi Wei-chung,
>
> Thanks for the patch!
>
> Have you observed any measurable performance improvements with this fix?
> Do you have any performance data from real-world workloads?
>
> Thanks,
> Barry

Hi Barry,

No isolated performance numbers for this patch alone yet.

The issue was found by code inspection while investigating premature
file-cache eviction on low-RAM (1-1.5 GB) 32-bit ARM Android devices
(running with MGLRU enabled=3D0x0001). So far, on real 6.12 hardware,
this change has only been booted and run bundled alongside other MGLRU
changes (including initial read() placement) and compared against
MGLRU disabled rather than unpatched MGLRU enabled, and broader
MGLRU-vs-classic-LRU tuning is still ongoing. In isolation on Linux
7.3, I have only run a build/boot and heavy unmapped read()/reclaim
refault stability check on 32-bit ARM QEMU (1 GB RAM, zram swap,
enabled=3D0x0001; no warnings or OOM kills), which I wouldn't cite as
performance data.

I submitted it primarily as a minimal correctness fix for the
folio_lru_refs() invariant introduced by commit 4d5d14a01e2c, where
restoring LRU_REFS_MASK without PG_referenced leaves the restored refs
count unreadable (and cleared on the next folio_mark_accessed(), which
is also hit via folio_add_lru() after commit 6cbdd9726fb5).

We can follow up with an isolated MGLRU-enabled A/B on hardware (with
vs. without this patch) -- or a small synthetic read()/refault
reproducer -- if you or Andrew would prefer measured numbers before
taking it for v7.4/stable.

Thanks,
Wei-chung
