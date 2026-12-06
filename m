Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541026;
	b=kn8gqPDU4DP3qk3YgzhWIReHfJ4qvTKdQ19MWnJxxxZUAsJL4ootcVhTVSSlnIpDrVty
	 hKas2Yr06W8IYPv+7ny++Vqvj2VN5RftELf+om7iwn1kQIP3JOOHhyD4nAch8wD/jjQll
	 jOf2/sZQ9W81cbNAdR7vXygYsN05GpNcJC9sfR+Ii/ObBgs8JuJSVwAFjGsjDmVazXvpH
	 c8y83xrwmYuvAZXa7CsojvRZ8o9eDQEc3POCPOxTGjWHL794FQIUasDHlNkpd8hHEIjZS
	 ZLu8XVATNcVbl1qYW6Racj+VxtZka+J3YkS9+KPdYKcQwxxScC9YZrh/mP23ICFE3Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hPLQE/LSS5QDynvUNKCXWviQ8HVaZ4RuaTSPpPAKc0I=;
	b=vYkreLmJZLqM11UE9bxlQ5kY57K/ffy5+ZP+z3+88ojeUOHZzQuzTnn0OBqUcyLmIRoX
	 e7zCcxpYnZr0ikKdBevBWQ3TFDWuJ2kEUFM5bPFQYIHq3otOQBAve5ayKHP8QDOd9SZoF
	 ZPMzpDRswRgouAkrRH669awKEXFYBRGv2tIPSUunYZAVRp7OMidFn+ycsvbGJmV5eiMPb
	 T9wHwwHjRMz4Ov/RaEboLVnNLk19oW+yMpaXKWNsggiOklMMKzAlNAzTA2A1OQ2QvbZgv
	 zBbzPnIUsSEf44hePRl6dtKNWxxahyWhsje/fQigzHoY0AqCx0IfjLXFGV9ZKQppoUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DbgdBBk4;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AF4606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AF4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DbgdBBk4
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so17438425e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541025; x=1797145825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hPLQE/LSS5QDynvUNKCXWviQ8HVaZ4RuaTSPpPAKc0I=;
        b=DbgdBBk4GDcbHXoVNi6lV7ed+sTqcKU9CVEi/3L2SGvcCZ8jVbrmB1PHBmqZhl6wAb
         8HxSepC4mV3VH0UKnZolyr25CGZdStIL6wvuCRUNlUK4T/YGsrDBZzLZ/SMzhs+X6jsF
         MtT9vreJ2PQtHJsx6tsoGiyktTXmKUA9cgTEcziNhUCSBnmWz4xsAEOpClOvtFvWdt0C
         WEUHon2nhbfHeOd1hPZ86XH2SLWCKl7tu3GVWhtyVRQObXhPn1rGSgIDGlK14S9bGft8
         t07PDE35cnQ39+i+0Y3Cj+Un3/xsgeg/pWQaysBziPtlkN4/4+3EcBKK7dHwQG49gqsW
         kBRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541025; x=1797145825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hPLQE/LSS5QDynvUNKCXWviQ8HVaZ4RuaTSPpPAKc0I=;
        b=sb0ctKnnaaKG0QoUxBNwHUXl84af/k4TgbSBjaZE8pHtcKcbCS55wjGYwvwi0oG+9n
         W3EnWdUlAjP5mfutcbqOX3bhUXjgqQFmvrKxpPqNTEsBPSkXP3f0iXqlwiPIO9w9Ypzc
         154eD8nW4YMBjRzjw+f4SOgiWBg9ouq9bD3IHIraWafbf/Iup+Aw8hcyoexV9xv29QXa
         ZcSLdSFNQrA3IEoK897u5sjWeYAuIJKrTnC+7gAtZanUqn+F84PjGquTNsh18BDu+UAC
         2vwX7jSs71BcZpWWOrZuI1DCbetoWNY2USF2wWJaNqkvt+SMd/LKmDKmW4CTE1Vlh8Yo
         vxYw==
X-Forwarded-Encrypted: i=1; AL+hErHHsA2rzHlbUZgk59RM0j/oFU/QoVdZl7PeBgQyGnkWTIOjG6ddp4oEfDgazLeWQEezooXt5iMTcf06CAs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+379r/ULcjuxK+xvqco1b4LagYTo6AFlvGU2Tz/vtyjtIqB/9
	6KqIfbr4eVHU+l6Blhu8lXon5U085RG8X5fcEO/6Mmn3MYdu2GBdduLD
X-Gm-Gg: AZFdTZeoOyLjFQVW0QOlbh79TQRMplXgClVXyQSrZdbAidCwTaH74Nt5407AMCE05Af
	xTzck1idT6DhTBqS6gyMPg/DzneVsvyUaSIamHTupClXtBkkf9L/ICDQ1MEvJlkk0BxbhspOROj
	Gq7d7ukZCCgS0PuGrzvKziAD83pfV3HqLM47BK2faBs0T7gneoU8m7O00ZTGoc/gf97cFpdUX4Q
	nhROtHQO9EFc2+hDQrNFcI/PFC9M90m0/pLM8hXt1Rz8qRd+LD7PqesTaNMoZDUyKXit4GeWyKv
	UhqB9rgGKl4HKdgI83Pm22ikrhtwkld1jWYPfX4/mMjZwnq/iqNw1VNXL/FbM4J56GXMu8eaN39
	CigKoU2yFiq0jRtW0JM+hFLzjbVa71B5gDBClAnvKQpS5mfGF3NKDyjkS01IKH6lzyJgLa5USo7
	Fwhralax7nuLGQPEdYuZ2Ldg71FCZGRJdeioXxERhkoBbFvpj6faKvOvosXALN/EAKvWHkDLcNe
	wGSVOULlIuL9zJPPiRvC81/UidB92yYiE3+NDWZLt0gQgew8U0Q4/Ppk/waIpyrIgk7LG6/HPn9
	0C4eG4JAazVMHRSzPgSXVWzqltNAA8fC3RQaUHKjbyphZ6lY0VqszRyIkIuMd6e7oxmOgYrgHOK
	CDILuavdr/LY/KeWskSfbB18QPxY0KGDzzqLV66xNpiiDX9lNYzM3yb1rIKpvVCtp1ch4iTk8+G
	Pl5YEi5/nk0LOT
X-Received: by 2002:a05:600c:354f:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bbeb8cafc3mr143397755e9.12.1796541024597;
        Sat, 05 Dec 2026 23:10:24 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17160desm93147895e9.2.2026.12.05.23.10.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:24 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Subject: [RFC PATCH 0/3] NTB: ntb_transport: Lost link-up after a late link cleanup
Date: Sun,  6 Dec 2026 10:09:56 +0300
Message-Id: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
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

ntb_transport can stay link-down after both sides have loaded it. The
event at probe time sees the link down and queues link_cleanup; the
peer's link-up queues link_work; if the cleanup runs after that, it
either cancels link_work, or tears the new link down, or clears the
scratchpads while the peer writes them. In each case nothing sets the
link up again until the next link event.

1/3 orders the two works: link_work does nothing while a link-down's
cleanup is pending, and the cleanup queues link_work when it is done.
2/3 retries link setup on a zero peer MW size instead of giving up.
3/3 keeps the scratchpads (except QP_LINKS) in a cleanup before the
first link-up, so it does not clear what the peer is already writing
for this link.

What this does not cover, and why it is an RFC: after the link has been
up, a cleanup still clears all scratchpads and can do so while the peer
rewrites them on a real bounce. The peer keeps retrying until it reads
ours, so with 1/3 and 2/3 it normally writes them again, but a clear
between its last write and its read would leave us with an incomplete
set; and a clear between the high and low halves of an MW size gives a
wrong non-zero size for windows of 4 GiB or more, which 2/3 does not
catch. I did not see either in testing. Also, 3/3 assumes the
scratchpads hold nothing from an earlier link at probe time, normally
true after our ntb_transport_free() or a device reset but not after a
crash or kexec. A clear at probe while the link is still down would
cover that, unless the peer can write them then. Closing all of this
seems to need a change to the handshake (a generation number, or
clearing on the link-down event itself); I would like to hear which
direction you prefer.

This applies on top of Koichiro Den's "[PATCH v4 00/15] NTB:
ntb_transport: Miscellaneous fixes" [1], which reworks the same
functions; the race is older than that series. Not for stable as is.

Tested on two KVM guests joined by an emulated NTB device (qemu-ntb
[2]), not on NTB hardware: guest A loads ntb_transport, guest B 0-30
ms later; the link must come up within 10 s. A test-only change [3]
delays the cleanup work by 200 ms to force the order; kprobe traces
(ktrace=1 in [3]) tell the rounds in which the cleanup ran after the
link-up event on A:

                     rounds   cleanup after   link came up in
                              link-up         those rounds
  v4 series              30   10              0
  + this series         100   100             100

With the v4 series the 10 window rounds were the only failures; with
this series all 100 rounds came up. Without the delay, with four
busy-loop processes on A while it loads, the link did not come up in 4
of 560 rounds with the v4 series and in 3 of 115 rounds without it
(short runs: without the v4 series the guests stop at the removal-time
bugs it fixes). With this series 200 such rounds all came up; such runs
hit the window only once or twice in 200 rounds, so the forced runs are
the real test. With this series the unbind-under-load test (use_dma=1)
and the load/unload test (use_dma=1 and 0) in [3] pass, 100 rounds
each.

AI (Claude) was used to write and run the tests and to write the
reports; I ran the tests and confirmed the results.

[1] https://lore.kernel.org/r/20261127020533.2481725-1-den@valinux.co.jp/
[2] https://github.com/oguzhankynk/qemu-ntb
[3] https://github.com/oguzhankynk/qemu-ntb/blob/ntb-transport-teardown/docs/transport-teardown.md

Oguzhan KAYNAK (3):
  NTB: ntb_transport: Run a pending link cleanup before the next link
    setup
  NTB: ntb_transport: Retry link setup on a zero peer MW size
  NTB: ntb_transport: Keep scratchpads in a cleanup before first link-up

 drivers/ntb/ntb_transport.c | 60 +++++++++++++++++++++++++++++++++----
 1 file changed, 54 insertions(+), 6 deletions(-)


base-commit: 0aa2e6bc39f17e1199345aaf21278e3ea25e6036
prerequisite-patch-id: b954941a7a66ae77636ddc401305db31689138c9
prerequisite-patch-id: e6ed5be0fbead6a3c00bbc42153eabcaf42d11fb
prerequisite-patch-id: 3f510b83fbf9240c64ea6115de25ac8ef8642529
prerequisite-patch-id: 8a4e919a25055c8f3bbed01def07b5bfbbcc25fb
prerequisite-patch-id: 4145d6956e9f03f3c425f093b68f6b617290302b
prerequisite-patch-id: a83d11a915d2edd5ee5ffb82f7656cda47161545
prerequisite-patch-id: 06ff83ea4246b902816f01268849e6f5edc7cf64
prerequisite-patch-id: 1add4889fcfc25e4e111c0103ca947ad301e2e4c
prerequisite-patch-id: cdfac2a4b47b92c9b5c454dbd047577284190c94
prerequisite-patch-id: 1bafe7eb5b5db9a3fe355162d6ac30d3cc77507e
prerequisite-patch-id: 050f5390a0004e80e56187512162195e657dda36
prerequisite-patch-id: 369b25058434db698967792ac21df54d0f6a4dd3
prerequisite-patch-id: 91c68f035371cd778436877a73afba71e07ae881
prerequisite-patch-id: 8e043b113b4d5538a30c4df4babc1d70ba227474
prerequisite-patch-id: bd22304fa63b345a852032f369fa98bc19e7b2ab
-- 
2.34.1

