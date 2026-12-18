Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632744;
	b=Vy4rccbi1t2u4v3heByEmjnFo1W93myHqSFTsfBpaeat3PJpPl80n1zHrnmqvDGDtDPQ
	 E4uX1G0VtshtVaz21uIfSHFik9ARS9CEx0vqme/nTahyVtPL8TjzBUEMfoS/N9GqKR7Nb
	 Hp4StUuJcntXCfV+bDYNcM9LyI2et0Wj8skC478lHnU4GX8+WkUUZAW6bHH/0Eb9o5X0k
	 ea8lHtTWcUYhpWQbNz769QKWXx3XWGLjyWpjXEaGfoNBE0l6ZlYf6h7NphQvO12FRPnn7
	 o0KQihL1YY6KJrDTGz5gJoICfcpdz8bZo37bF2R7TQh44aagwIKEDw9Q8N0c43w4cyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+KvZZa4GbYRc7k5ONTG7gIIQTMYS5HDizeYypqid8bU=;
	b=Va32KqhFommmWLxxKO/c6mPIPK4WNpDWD7wH5ydDO+yjInoIiplERP/REAIO6yGRGrWK
	 c71j5QnldHp01truTCqaK3f4YRe/Y9iOObaXEsObs8ipnXlB/a5dgarwqFlUQ3vjJn4x8
	 F4VgnHgGvde7pVRXcPTWMWbCV9lnlwE60KkMVwhAqV80oCFnR5Ih8XBMYLQVrZsSvjzrl
	 FNHd/+kKWYCDntBwv0Yz/yKZXOfIXnhBcaIjjPB0xVDtpAL8fZ5IvAcfbhB9SWXD4J/qt
	 usSaAW/Fyzd7xzgExR/ulsab7syP865dUnyXDmQ2jaMHBlYOi6txDaxDErn9VxlZ+mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NN8bpmWO;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5434606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5434606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NN8bpmWO
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7bec38038so22712657b3.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797632743; x=1798237543; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+KvZZa4GbYRc7k5ONTG7gIIQTMYS5HDizeYypqid8bU=;
        b=NN8bpmWOsVQzbHIZT5zlIsYuC9spXBV3z2JdrDeeeHWdgQU7GNxHNI4Q8uv/MO/Xar
         wYwNYeitwXZ/OXN84DFiq58AJAKWwpwyorSn+eCuMWSFTtBhsvOXEyswRdaBji41kxZk
         ze3o1zq9KIsUA18AcBCgrpO/1wyiBrsNs2R180WlC3EYrAMbRimijZfueFfTyGTYohcP
         WB2RjYK3JI8nHcg0c/4jS4Ygz3Sdk/vaVmvkbiYWVn4w6LdUcpobnxisjcPTOEjZ5bNb
         bERPk9Uo5f2J7mXyaQXfAgTgmWtBnCHi5Y59MJRJeWaIcy9x40sJbQYUDYN9nXu295FS
         Onaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632743; x=1798237543;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+KvZZa4GbYRc7k5ONTG7gIIQTMYS5HDizeYypqid8bU=;
        b=PebsXtmlLSkEkWyPpz31UjCxZNHBTyXYYCUa7T1toCSx6MVScZTMqDcCnbL+WEgjE9
         yOXFlCUbtHFcwIbSWLVivjonfOyzjMxm2u4FwTPCOygGnPrqhkNWQNDnj4PMCw9PkbNE
         z5+GE1J30FnuyDtYo3SM0Pq6gHsVZmXBaPHR3iILQQWSLPnxONA7fw24S5+u4iihYv9K
         W6rUNL7vtUUR7wVOQ1An4bYknKoNbjqL1EEs/xiA+GmVM0uP/1DRCuxF5lMwUNaJOj1v
         nOHFt3e6raa9OyKiO3b5BFTjklIQMMdKBBUhCsbzgbSOqo3+egIdFZA7ClsvOKtgRbls
         BHQQ==
X-Forwarded-Encrypted: i=1; AL+hErE7504EBvMjI0L5iua6oDiUx/5YxnZ1AxZJRrQ9HxpYMCRuNU6m/vdN4LCR+WzhouwX2zc3T7Bv9vrwH+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs1PwsWXwkFTp95JQCSQo+nAIrcEMmzHlHIxgD52EF0+G3qiRJ
	F5nk8tk7GWdNO8bsGiRiMvr5YvaEkCoOv9r959HhsHYOgTNiShNyVMluAKajhruw+Ie2iGt7cJh
	yN80j
X-Gm-Gg: AZFdTZfsW+XvQgZufii/0Kk3jXIwTvlr7f3xOhoU6cv0QvCvvfCO3XueB2a77RzIrRG
	q15VR/Llt/kpAvrkomxoYLtIbrXXAbmW7+l3ra32kwT8tzRh57Wvm1MQVb9q9ltiDwnIhgc+BAd
	JVUUM/mQ3mDVRmybPrWaqL70ymnoOTKBdpDfuHXRDxD6Z4weH81nC+Cr11kgFY6PAc4iV3l5f5g
	KkYmousJktVIkfwmaTNaEcFIjwCkUEE33m5+qk5Mb7VDjQ6RcJTRiVVVWNHHGe9X6lTx6ULVI1D
	JAe4BYx4yJe/ujrKy3MZuq6qb/KHMcquOYnQIwRN9am6rp8FinvfN6YC9T6uknVUbWXBl75qMno
	QJ50RSoSwpEflKh3D8Aw8NBYPxcGhAd55d8gDlHg6pdjNSd4w02aCrvHcR1jvos2+T529HjIRnH
	4DfjldIMVODtyz2Dkpvv87q41alY2wMzG3Cf6qwuH2BD+Q2FBSYSg5LpRghQ+uxt+6OD4KIFIqx
	Rq3aa5PtFQD5c/q/YVmu7CxqCWTFxKJ/7l9DvNEurWOApoLm6ZCOPRV5TafAeuu9o13JtVq+HxO
	TU7340nd/u1gi/OmfOh1mX7bdIs82dkodEMTzAbxyVUcfSIRQyDSjYEa2QLmUgc6MjejM/5tGh8
	yM+sUYPRZVLhFhio8GpRidTCWO6sYeztcbboqWI6uwOKrVYWXrnaAp47HEUAYw14maTQqVzjeup
	6ee33kXvafuFOFEAJ9LS/ZhOm8qaGXaYaG+uGx9G0COA9eWA6PSqGQRa7b
X-Received: by 2002:a05:690c:e682:20b0:8b4:e12c:2f50 with SMTP id 00721157ae682-8b8e33ce1dfmr218907b3.54.1797632742479;
        Fri, 18 Dec 2026 14:25:42 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4b80:f3c:6853:59f? ([2600:1700:6476:1430:4b80:f3c:6853:59f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed99d1sm646367b3.32.2026.12.18.14.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:25:42 -0800 (PST)
Message-ID: <cb8aa2d85d6d0df06ba0679681663b8185d0bc4a.camel@dubeyko.com>
Subject: Re: [BUG] nilfs2: slab-use-after-free of nilfs_root in
 nilfs_permission()
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: =?UTF-8?Q?=E8=83=A1=E7=84=9C?= <huk23@m.fudan.edu.cn>, Ryusuke Konishi
	 <konishi.ryusuke@gmail.com>
Cc: linux-nilfs@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 14:25:41 -0800
In-Reply-To: <2F6D1D4E-9229-46C8-A1A3-75982002E6EA@m.fudan.edu.cn>
References: <2F6D1D4E-9229-46C8-A1A3-75982002E6EA@m.fudan.edu.cn>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-19 at 01:27 +0800, =E8=83=A1=E7=84=9C wrote:
> Hi Ryusuke and Viacheslav,
>=20
> I hit a slab-use-after-free of struct nilfs_root in
> nilfs_permission()
> on next-20261217 (4ec6bc80cce1).

Thank you for the report. Would you like to fix the issue?

Thanks,
Slava.

>=20
> In the reproducer, a nilfs_root allocated via
> nilfs_find_or_create_root()
> on mount gets freed when drop_caches triggers inode eviction
> (nilfs_evict_inode -> nilfs_clear_inode -> nilfs_put_root at
> fs/nilfs2/the_nilfs.c:951). A subsequent linkat() call still reaches
> nilfs_permission() (fs/nilfs2/inode.c:926) on an inode holding that
> dangling i_root pointer and performs an 8-byte read of root->cno from
> the freed 192-byte object.
>=20
> Tested on:
> =C2=A0 linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7=
)
> =C2=A0 x86_64 QEMU, gcc 11.5.0
>=20
> Config & reproducer:
> =C2=A0
> https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-2026=
1217.config
> =C2=A0
> https://raw.githubusercontent.com/pghk13/poc/main/nilfs2-nilfs_permission=
/repro.c
>=20
> =C2=A0 gcc -O2 -pthread repro.c -o repro && ./repro
>=20
> KASAN report:
>=20
> BUG: KASAN: slab-use-after-free in nilfs_permission
> (fs/nilfs2/inode.c:926)
> Read of size 8 at addr ffff88800ffa3100 by task poc/247
>=20
> CPU: 0 UID: 0 PID: 247 Comm: poc Not tainted 7.4.0-rc7-next-20261217
> #1 PREEMPT(lazy)
> Call Trace:
> <TASK>
> dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> print_address_description.constprop.0 (mm/kasan/report.c:378)
> print_report (mm/kasan/report.c:482)
> kasan_report (mm/kasan/report.c:595)
> __asan_report_load8_noabort (mm/kasan/report_generic.c:381)
> nilfs_permission (fs/nilfs2/inode.c:926)
> inode_permission (fs/namei.c:583 fs/namei.c:654)
> may_linkat (fs/namei.c:1347 fs/namei.c:1387)
> filename_linkat (fs/namei.c:6107)
> __x64_sys_linkat (fs/namei.c:6139 fs/namei.c:6134 fs/namei.c:6134)
> </TASK>
>=20
> Allocated by task 247:
> =C2=A0__kasan_kmalloc (mm/kasan/common.c:412 mm/kasan/common.c:429)
> =C2=A0__kmalloc_cache_noprof (include/linux/kasan.h:268 mm/slub.c:5750)
> =C2=A0nilfs_find_or_create_root (include/linux/slab.h:984 (discriminator
> 2) include/linux/slab.h:1305 (discriminator 2)
> fs/nilfs2/the_nilfs.c:886 (discriminator 2))
> =C2=A0nilfs_attach_checkpoint (fs/nilfs2/super.c:560)
> =C2=A0nilfs_get_tree (fs/nilfs2/super.c:975 fs/nilfs2/super.c:1269)
> =C2=A0vfs_get_tree (fs/super.c:2171)
> =C2=A0fc_mount (fs/namespace.c:1295)
> =C2=A0do_new_mount (fs/namespace.c:4081 fs/namespace.c:4157)
> =C2=A0path_mount (fs/namespace.c:4508)
> =C2=A0__x64_sys_mount (fs/namespace.c:4521 fs/namespace.c:4748
> fs/namespace.c:4725 fs/namespace.c:4725)
>=20
> Freed by task 247:
> =C2=A0__kasan_slab_free (mm/kasan/common.c:267 mm/kasan/common.c:299)
> =C2=A0kfree (include/linux/kasan.h:240 mm/slub.c:2807 mm/slub.c:6704
> mm/slub.c:7014)
> =C2=A0nilfs_put_root (fs/nilfs2/the_nilfs.c:951)
> =C2=A0nilfs_clear_inode (fs/nilfs2/inode.c:829)
> =C2=A0nilfs_evict_inode (fs/nilfs2/inode.c:843)
> =C2=A0evict (fs/inode.c:832)
> =C2=A0prune_icache_sb (fs/inode.c:874 fs/inode.c:1035)
> =C2=A0super_cache_scan (fs/super.c:312)
> =C2=A0do_shrink_slab (mm/shrinker.c:452 (discriminator 12))
> =C2=A0shrink_slab_memcg (mm/shrinker.c:569)
> =C2=A0shrink_slab (mm/shrinker.c:647)
> =C2=A0drop_slab (mm/vmscan.c:374 mm/vmscan.c:392)
> =C2=A0drop_caches_sysctl_handler (fs/drop_caches.c:68 fs/drop_caches.c:51=
)
> =C2=A0proc_sys_call_handler (fs/proc/proc_sysctl.c:717)
> =C2=A0proc_sys_write (fs/proc/proc_sysctl.c:743)
> =C2=A0vfs_write (fs/read_write.c:580 fs/read_write.c:672)
> =C2=A0ksys_write (fs/read_write.c:724)
> =C2=A0__x64_sys_write (fs/read_write.c:735 fs/read_write.c:732
> fs/read_write.c:732)
>=20
> The buggy address belongs to the object at ffff88800ffa3100
> which belongs to the cache kmalloc-part-01-192 of size 192
> The buggy address is located 0 bytes inside of
> freed 192-byte region [ffff88800ffa3100, ffff88800ffa31c0)
>=20
> The buggy address belongs to the physical page:
> page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0
> pfn:0xffa3
>=20
> Memory state around the buggy address:
> =C2=A0ffff88800ffa3000: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> =C2=A0ffff88800ffa3080: 00 00 00 00 00 fc fc fc fc fc fc fc fc fc fc fc
> > ffff88800ffa3100: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ^
> =C2=A0ffff88800ffa3180: fb fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc
> =C2=A0ffff88800ffa3200: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
>=20
> Note: this was found using automated testing with LLM assistance=20
> and manually verified on next-20261217.
>=20
> Regards,
> Kun Hu
