Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471658;
	b=EDxfxAaUx3ebmAeoeswYnRE/wyA2ooqGC+sVqIB2VQBA2oEj1cvpyz2bFiJrVm/9PoKv
	 Td5omU3N4aAxAUdEVBGuQEvQHRyB5tmr2zl/8R8bJCaXXZMYIct8JdVbl/QWolcTBrs1j
	 EKYyIWcv4mvB7emI8vJCXf8oZRVCeZ5/OZCoOxAtKK5hKJqpb5ZZI3Avmwl5hSe/u9PjH
	 JBVFFXm5Ki6xK8rPUIKgqHHqhhkbFQVMxIG6OVZLpp0VHqLMBaEQlrP2Z5Ag9oKnY4r0x
	 cAh2vSk86WsJQyG76FFzq6AKplHb1GqtT8Eo04aQjZWFQL3kKxn0maMUs49LLsyHMsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=izTetQDxOB95agwZseoN0osKXxoddsjy94mIynoMXGo=;
	b=13AXH1XoP5FKYTm+3pZYw3Tzexl2MB9guRD1bGZmoLhQvoZbr9OjEtEd6knktaxRuI9p
	 uSLCX1Ab56gPniFFKgPHo4UicPev8c7CO2yobG/feR6QGqvrmVFqvKQbmFdhSj+vzWR6M
	 7ZHmlfljTeXNc94dJMokgM9yZH9pf0TpvtNMtXetywE418I6zRmHCHbtzEF0dDShgalWW
	 9VFxtxhkNl5EZhliv9+hw2BnpEntAPfmuNLzCuqYMKQx2BTwhVICTUhlJHyeKTwTAqxKy
	 jqmSL3eW7ZurSW6/UkLqZXgj95Idj2cnxKjlN1O/JI7R0ritm82CLHONeOWjLlAquRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NvTmGK3s;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADC3606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DADC3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NvTmGK3s
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7a47e4595so2217117b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797471656; x=1798076456; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:date:cc:to:from:subject:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=izTetQDxOB95agwZseoN0osKXxoddsjy94mIynoMXGo=;
        b=NvTmGK3sG9bczcYSbcqQ86L9Hum7kb7+icyGxWKghwnelIoFBZFzCqlg1ZSLFr9N8T
         w2DqUlleqTBkqmeWFa5NXkiewZfcXDqNv5GctJhM+0oByVoQRpA3PTI/LGaG/wgya83C
         QGou62n121gw3SZUAfk1YLGPy/aAu3lSK2KVQmtN0OyndOOFXLckgdDRwDhtuQv9Ezbu
         x2ayhs556+2v+eciAn7v9IXXCIDReS03ouNlWp2iKu1KUZUBcKXnTOBC0TAtz1UtMRDE
         3V2qNNl1hfSNUsUOtNou0sSV5cUAI47rFAFM4GmGivBa4ruZb1/a3guNcpdu33VqFKSE
         Dvdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471656; x=1798076456;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izTetQDxOB95agwZseoN0osKXxoddsjy94mIynoMXGo=;
        b=o/JX4CyfpyhiJsZiYavkiTvigLgwWtmzN5LnUS8wFpnfqb/qNrePIWNzie1grw0Vwk
         zXtYCnFawaGp2KlCrPZT3f7KvYeVluH777OggZ+knm4XC16wz+qpNr6rGSul1dOMSxII
         /pEGxm/ien/YTv6WP/+zYfmzOjKmEfxT2t+lSsvipASlkAXPMmcneKRxybcEA0y412dv
         IPZbkpn+6srGHJd8UlMzOcWjaCK9v20pgGxMqHLcP8mIFtuQXwFPtQ9ZvftlaGCicyY6
         DMg8y8RvKDe3LrWL4Xnx5dIRF82IXil+DFJ4Dq5fy5QqerIH30+qXhVJXCwtBDxZgLoi
         C/7Q==
X-Forwarded-Encrypted: i=1; AL+hErG0EH4mU4Au0ZLUvztwhZDPnMAQY09G1fflitDa+5G+456Q60ZVKcKNWy5ljqUrV8UCprfQs3uxG0JqTSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMq8cArpYhWP2NXx/jw/hrLk+1iNNv5Y42t+an165jn1UaDxrQ
	4q1+tycFSuM1lN9h6XMnQEbgf+yEtxGONs86sJ/gUsIESQsozrZEdcKvZ34lRUIKoc8=
X-Gm-Gg: AZFdTZcvHrfEKCnNlJL8LTGCkKe54i8Yt49fFm4oyqmzUrNdluoiKQixmyiAXhtc3uv
	+aonPATXl05ZKMwqg3/7gpnoL3UNhmbt2mCAlyz8uWxF12gYxiKpkptfBIVJ8zuxvRnTVa3KYq8
	ukBHBt5yeJLnjPLNGS0GcTJjaGkcwTEhXDkhMQQ8d0q0NRxnoWqNg3j57haplq0anqYkPtvMIly
	Kj4ItCT6TFQFezSrPlI89CjTw4juQ3UVTUQ0Blr1T6C4OCnAEq8MfTTi9qt1cs1rwBH4d93pzt7
	VO8C6kb6y2pUdJ9U07uqv631UlbnHuo25JdD407x3SBorqUy0PWm1ulP4CbVCEkOjif2ZP9Fj4G
	px0ZDrvZLO2IbzId8pzN3fHKtZcNClHu8Nsqo9LFGwjkSa5i+jeAG4Eiv6qB+9t7kTKCuyeeT+O
	yOJsTLAejtyuQxugXk16pvHNyj3SN8lvfaahbwZZxm0r1tb5c/IuzbMa7do9CNbfMxesakDsZ4Z
	0458W7xJxJFSEgWmsm6Fg//3prBNUg8fSD0mlUm/GdwXniAI+3I2MdgHlAOQG5nZuqaqkwFfoXC
	syA+VJywL9M1AsIHvy2se39LT92ikNHbsDYofbYN1OyPNk/r/oSC3fCNmYGIADnvwbGLKotrix7
	YrEa6Ik8Ff15ZDTDoM5KjF7BhMlhNQ/jmNaoFXhcjVPyzsagv7QQ6vL4SmeYojrVRhBv2Dy2abm
	OkLag7q7Tcb+4FRFyZysnJw/gmpWihR18vaMVd6m1Z
X-Received: by 2002:a05:690c:698b:b0:8b5:6dba:d1db with SMTP id 00721157ae682-8b7d89a7eb6mr493647b3.15.1797471655724;
        Wed, 16 Dec 2026 17:40:55 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:bb6a:76a6:480f:5b93? ([2600:1700:6476:1430:bb6a:76a6:480f:5b93])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7cc5acdf2sm10538157b3.32.2026.12.16.17.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:40:55 -0800 (PST)
Message-ID: <3031a4676f6ef13206da8130763b0783ec44bf37.camel@dubeyko.com>
Subject: [GIT PULL] nilfs2 changes for 7.5-rc1
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: torvalds@linux-foundation.org
Cc: linux-nilfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, konishi.ryusuke@gmail.com,
 vdubeyko@coreweave.com, 	akpm@linux-foundation.org, hengyul@cs.unc.edu,
 kyuwon.cho@skku.edu, 	evanfengff@gmail.com, x-professor@outlook.com,
 wangjianjian3@huawei.com
Date: Wed, 16 Dec 2026 17:40:53 -0800
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=mQINBGgaTLYBEADaJc/WqWTeunGetXyyGJ5Za7b23M/ozuDCWCp+yWUa2GqQKH40dxRIR
 zshgOmAue7t9RQJU9lxZ4ZHWbi1Hzz85+0omefEdAKFmxTO6+CYV0g/sapU0wPJws3sC2Pbda9/eJ
 ZcvScAX2n/PlhpTnzJKf3JkHh3nM1ACO3jzSe2/muSQJvqMLG2D71ccekr1RyUh8V+OZdrPtfkDam
 V6GOT6IvyE+d+55fzmo20nJKecvbyvdikWwZvjjCENsG9qOf3TcCJ9DDYwjyYe1To8b+mQM9nHcxp
 jUsUuH074BhISFwt99/htZdSgp4csiGeXr8f9BEotRB6+kjMBHaiJ6B7BIlDmlffyR4f3oR/5hxgy
 dvIxMocqyc03xVyM6tA4ZrshKkwDgZIFEKkx37ec22ZJczNwGywKQW2TGXUTZVbdooiG4tXbRBLxe
 ga/NTZ52ZdEkSxAUGw/l0y0InTtdDIWvfUT+WXtQcEPRBE6HHhoeFehLzWL/o7w5Hog+0hXhNjqte
 fzKpI2fWmYzoIb6ueNmE/8sP9fWXo6Av9m8B5hRvF/hVWfEysr/2LSqN+xjt9NEbg8WNRMLy/Y0MS
 p5fgf9pmGF78waFiBvgZIQNuQnHrM+0BmYOhR0JKoHjt7r5wLyNiKFc8b7xXndyCDYfniO3ljbr0j
 tXWRGxx4to6FwARAQABtCpWaWFjaGVzbGF2IER1YmV5a28gPFNsYXZhLkR1YmV5a29AaWJtLmNvbT
 6JAlQEEwEKAD4WIQRVwwtrZ87KC0La2wQ5XNnC34RAdQUCaBpd7AIbAQUJA8JnAAULCQgHAgYVCgk
 ICwIEFgIDAQIeAQIXgAAKCRA5XNnC34RAdYjFEACiWBEybMt1xjRbEgaZ3UP5i2bSwayDwYDvgWW5
 EbRP7JcqOcZ2vkJwrK3gsqC3FKpjOPh7ecE0I4vrabH1Qobe2N8B2Y396z24mGnkTBbb16Uz3PC93
 nFN1BA0wuOjlr1/oOTy5gBY563vybhnXPfSEUcXRd28jI7z8tRyzXh2tL8ZLdv1u4vQ8E0O7lVJ55
 p9yGxbwgb5vXU4T2irqRKLxRvU80rZIXoEM7zLf5r7RaRxgwjTKdu6rYMUOfoyEQQZTD4Xg9YE/X8
 pZzcbYFs4IlscyK6cXU0pjwr2ssjearOLLDJ7ygvfOiOuCZL+6zHRunLwq2JH/RmwuLVmWWSbgosZ
 D6c5+wu6DxV15y7zZaR3NFPOR5ErpCFUorKzBO1nA4dwOAbNym9OGkhRgLAyxwpea0V0ZlStfp0kf
 VaSZYo7PXd8Bbtyjali0niBjPpEVZdgtVUpBlPr97jBYZ+L5GF3hd6WJFbEYgj+5Af7CUjbX9DHwe
 GQ/tdXWRnJHRzorxzjOS3003ddRnPtQDDN3Z/XzdAZwQAs0RqqXrTeeJrLppFUbAP+HZTyOLVJcAA
 lVQROoq8PbM3ZKIaOygjj6Yw0emJi1D9OsN2UKjoe4W185vamFWX4Ba41jmCPrYJWAWHfAMjjkInI
 Pg7RLGs8FiwxfcpkILP0YbVWHiNAabQmVmlhY2hlc2xhdiBEdWJleWtvIDxzbGF2YUBkdWJleWtvL
 mNvbT6JAlcEEwEKAEECGwEFCQPCZwAFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AWIQRVwwtrZ87KC0
 La2wQ5XNnC34RAdQUCaBpeTwIZAQAKCRA5XNnC34RAdew7D/48vw8dfTLcVjp4j6qUH9rOuXp5A2b
 jCEPeI0oOwRdqkyiGzUfUprHM48owvvye5u1mUZnKp8BWDDsjX4ddmhdloY0+6ecRAG73xlWMFKVK
 4P5XGnHU9A2JOtRhnOWQfPTgFhy69BSYyOeG3e5J+xPyUUBeHajbMVPKnD10NMCx8Ux1D2bv8OWbv
 3DvpUNx9D46UhBmkwIfrQWBkr0OGD2AXFfPqo08c3jcJMOAEc2vBI08Fij9o1gHwP2suFaG0X6jUN
 sy6KPOKg7TVMXtMzxNsKGyFxC1pG7lv+oaEBT6TJSVs/pm71ZrOezQANRzvBeXNUixWienTdAEG8a
 x4uOf3EF5WvYUhDiY8XBJyRv2ZnKJmBxZ3jPStadSuh3Bmo4mNgRVpFXrfb7h8oJC1l1WGdJa9aWi
 xUedku0/nH+nZMTqrtWYkXoLxaMswVM5S4f3pYKd7VlHxtlZiQ95RqQd5uWYcEN6xaSvAO3Cs4Co8
 D6etTHtKPcx1+d0x6BvkBvqNJ5yCiuzPPnKE6E0ss52KKvQt3injPyfe8ffofbW4s2nlEL1s0DoBv
 JslCebuQ6+Orb/Sl6zictIsv3XMq3jGFeZcDg2hXzngOC255+b0Z/To7jINTxYQot8jCOJQOLplxc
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

Hello Linus,

Andrew Morton has fixed the issue of reporting mapping errors from
fsync(). nilfs_sync_file() never looked at the error state of the
file's mapping, so an error recorded by mapping_set_error() was
never reported to the application.

Hengyu Liang has fixed the issue of counting dirty blocks after
a short copy.

Kyuwon Cho has fixed the validation of segment summary sizes before
recovery. A corrupted ss_bytes value larger than the block size
reached the BUG_ON() in nilfs_read_summary_info(), and ss_sumbytes
could place the recovered data beyond the logical segment. Now, both
sizes are validated before roll-forward recovery.

Yifan Feng has fixed the issue of losing mount options on remount.
After the conversion to the new mount API, nilfs_reconfigure()
installed the default options, so a remount that did not repeat
nobarrier, errors=3D, order=3Dstrict and discard reset them. Now,
a remount starts from the options in use.

Yingjie Wang has fixed the slab-use-after-free on unmount.

Ryusuke Konishi, Wang Jianjian and Viacheslav Dubeyko have introduced
persistent atime support.

Ryusuke Konishi and Wang Jianjian have reworked the error handling
of garbage collection.

Ryusuke Konishi has also fixed two other issues:
- Zero-fill post-EOF data on mmap write and size extension.
- Prevent stale B-tree node pages from lingering in page cache.

The following changes since commit
6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/vdubeyko/nilfs2.git
tags/nilfs2-v7.5-tag1

for you to fetch changes up to
124a4904ee3a18a6e98b386d711fa55ecc12c597:

  nilfs2: wait for sysfs kobject release before freeing containers
(2026-12-07 12:18:13 -0800)

----------------------------------------------------------------
nilfs2 updates for v7.5

- nilfs2: wait for sysfs kobject release before freeing containers
- nilfs2: validate segment summary sizes before recovery
- nilfs2: keep the current mount options on remount
- nilfs2: prevent stale B-tree node pages from lingering in page cache
- nilfs2: report mapping errors from fsync()
- nilfs2: count new blocks that a short copy leaves dirty
- nilfs2: avoid infinite retry loop on GC failure
- nilfs2: free virtual block numbers just before collecting DAT changes
- nilfs2: restore removed DAT entries when aborting GC
- nilfs2: save DAT entry blocks to shadow mapping before freeing
- nilfs2: drop redirected buffer flag from DAT when clearing shadow map
- nilfs2: restore segment usage from the save buffer when aborting GC
- nilfs2: cancel the relocation of GC-targeted blocks if log writing
fails
- nilfs2: fix leak of gc inodes on error
- nilfs2: introduce atime support
- nilfs2: add atime compat_ro feature
- nilfs2: zero-fill post-EOF data on mmap write and size extension

----------------------------------------------------------------
Andrew Morton (1):
      nilfs2: report mapping errors from fsync()

Hengyu Liang (1):
      nilfs2: count new blocks that a short copy leaves dirty

Kyuwon Cho (1):
      nilfs2: validate segment summary sizes before recovery

Ryusuke Konishi (9):
      nilfs2: zero-fill post-EOF data on mmap write and size extension
      nilfs2: cancel the relocation of GC-targeted blocks if log
writing fails
      nilfs2: restore segment usage from the save buffer when aborting
GC
      nilfs2: drop redirected buffer flag from DAT when clearing shadow
map
      nilfs2: save DAT entry blocks to shadow mapping before freeing
      nilfs2: restore removed DAT entries when aborting GC
      nilfs2: free virtual block numbers just before collecting DAT
changes
      nilfs2: avoid infinite retry loop on GC failure
      nilfs2: prevent stale B-tree node pages from lingering in page
cache

Viacheslav Dubeyko (1):
      nilfs2: introduce atime support

Wang Jianjian (2):
      nilfs2: add atime compat_ro feature
      nilfs2: fix leak of gc inodes on error

Yifan Feng (1):
      nilfs2: keep the current mount options on remount

Yingjie Wang (1):
      nilfs2: wait for sysfs kobject release before freeing containers

 fs/nilfs2/Kconfig                  |   2 +-
 fs/nilfs2/alloc.c                  |  14 ++-
 fs/nilfs2/alloc.h                  |   3 +-
 fs/nilfs2/bmap.c                   |  19 ++--
 fs/nilfs2/bmap.h                   |  29 +++++-
 fs/nilfs2/btree.c                  |  62 +++++++++----
 fs/nilfs2/dat.c                    | 181
++++++++++++++++++++++++++++++++++++-
 fs/nilfs2/dat.h                    |   5 +-
 fs/nilfs2/direct.c                 |  22 +++--
 fs/nilfs2/file.c                   |  11 ++-
 fs/nilfs2/inode.c                  |  92 +++++++++++++++----
 fs/nilfs2/ioctl.c                  |  36 +-------
 fs/nilfs2/mdt.c                    |  41 +++++++--
 fs/nilfs2/nilfs.h                  |   5 -
 fs/nilfs2/page.c                   |  41 +++++++++
 fs/nilfs2/page.h                   |   4 +
 fs/nilfs2/recovery.c               |  16 +++-
 fs/nilfs2/segment.c                | 139 ++++++++++++++++++++++++----
 fs/nilfs2/segment.h                |   7 ++
 fs/nilfs2/sufile.c                 |  27 ++++--
 fs/nilfs2/sufile.h                 |  37 ++++----
 fs/nilfs2/super.c                  |  19 ++--
 fs/nilfs2/sysfs.c                  |   8 +-
 fs/nilfs2/the_nilfs.h              |   6 ++
 include/uapi/linux/nilfs2_ondisk.h |  12 ++-
 25 files changed, 670 insertions(+), 168 deletions(-)
