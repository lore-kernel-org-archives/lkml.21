Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025044;
	b=THFk0ntmCk2gCeGhFwslb1yPNRVf+PHj9Ck3zcgBW6EJOrfRBM/Dlc/rDNK5rvHlWQ/a
	 qTk6g4RZ8A8HC28wSFJa4fWo7JOXzOeWi6jS7kiuwh30KhKXGW2DYsHN9dQLR0hs4ROiv
	 W6d/paHIB8mnADutF13bd/GxgyefIxFCTMlwuPLioT0NtOAMUGS8oP98RPdJkBsXuQG6T
	 TFqwVgmcLdgjey+00Qy0GSnE3cqTxTmVj3zkKRcIEr9z9PAp7cvrIGWgwQgvdVyBiXIE+
	 dY2EMgpOgIzfze3eO3jlA9ZSv0guGPPJ6DTpR1H98JfQxWMZk2dmjD6DG1ib8jHujGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025044;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=5mZkvjFeLdClfBHdJ24N0NcQZt9oJ0eVxG5gHUZd6L4=;
	b=mKqjzGn9uPBsODJ1FODsi0AhCuOvGFtNs44I88AQQtJovMedAllwOrEdbDsJhnuQiLJX
	 n5GesBDQiTCvJm34OzvCZYibpV8AZjSzaoKY+LNkXstmOK7i3tZMbT5rULXPPPBVreES8
	 yuQJLirX7QyCsHCLsqpzS5y5J8Od6ro9cZNZ5qe4vq/+Y7pFv+1i0OcKGxUyVjkJy89fx
	 r0m9kJxuQkGp0wif5AXvrK8Rb3gLTklozCrJSoIYAbVlun/deQHH/3beyKH3UnVlrG59B
	 8LSOSsfewDxcFddxRbIF1zXcZXWQs1Ap1VE/fhjzvLWBGgrtwTVQ0YE4i2R9YOE8Rsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RBXLBUeS;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7BE606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD7BE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RBXLBUeS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=5m
	ZkvjFeLdClfBHdJ24N0NcQZt9oJ0eVxG5gHUZd6L4=; b=RBXLBUeSEdsoIpFSug
	UKv5y7Yo7WuSnT5rppce7zTsjMzKjrPHhb64uL1+IM/KPtXYYrFPVEZwI19Fvrb/
	4o9VQF2GRLRjzqvV7QEzlfCQI3J5beWZ7ck13R8Vsf4lCQZMA6Mb2BpBgUh0dzkj
	h1OkHzgXkfnlyOnerORJ/+Xks=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3b0MLbRxr4ZkxNw--.47654S2;
	Sat, 12 Dec 2026 05:37:15 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: hirofumi@mail.parknet.co.jp
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] fat: zero the unwritten EOF tail once
Date: Fri, 11 Dec 2026 21:37:15 +0000
Message-Id: <20261211213715.1869459-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <874icjwpt0.fsf@mail.parknet.co.jp>
References: <20261210151312.577309-1-shawnq1@163.com> <87v750mnhh.fsf@mail.parknet.co.jp> <20261211160914.1801645-1-shawnq1@163.com> <874icjwpt0.fsf@mail.parknet.co.jp>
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
X-CM-TRANSID:_____wD3b0MLbRxr4ZkxNw--.47654S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFW8uF13Jw17AF4UCry3urg_yoW8GFW7pF
	Z8Krn8trZ3Kw42v3ZxZF47Z343K3s7GFy7Ca1jkrn8u398Aw10gayFg342gFy2y3s7GFn0
	9FZYvrZ7A34UCFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEmiiDUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QxATmscbQwTogAA3U

Hi Hirofumi,

`fat_write_begin()` does not clear the tail in this case. It calls
`cont_write_begin()`, which calls `cont_expand_zero()` to clear a gap from
`mmu_private` to the write position. The old `i_size` and `mmu_private` are
both 200, while the write starts at offset 196. Since both positions are in
the same page and the write starts before `mmu_private`,
`cont_expand_zero()` returns without clearing data.

The write ends at 212, inside the already allocated 512-byte block.
`cont_write_begin()` rounds `mmu_private` from 200 to 512 for allocation
bookkeeping; that does not zero the rest of the block. `block_write_begin()`
reads the partially covered block, and the write changes `[196, 212)` while
leaving `[212, 512)` unchanged. `generic_write_end()` then publishes the new
size of 212.

To reproduce, the image builder creates a FAT16 image whose directory entry
has size 200 and whose allocated data block contains `0xa5` after EOF. As
uid/gid 1000, write 16 bytes at offset 196, call `ftruncate(fd, 512)`, then
remount and read `[212, 512)`. The unpatched QEMU/KVM run returns 300/300
stale `0xa5` bytes. With v2, the same run returns 0/300 nonzero bytes.

The image builder, trigger, verifier, kernel configuration, and baseline and
patched logs are in the reproduction Gist:
https://gist.github.com/shaos26/312557b21afd56473b5fa6a020407d76

Thanks,
Shawn

