Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792864;
	b=ioPJn2wS8t7lvURYeFy0sDbgO/OHBy6EG0AtYLVYNXnKGXIs0pDwq88QOQNRHm33K5qH
	 6LFzOFwKnBoTAvOKrXfqRHORC8fyqqSAUVoBccNBfbqGdfpL66L4nu+xeFgYWfrQwnXnG
	 0Ky6KbAjEHMrM+wbd+UN26FEwE/nK7aGwgU3PGf11wJttng55cfoJm8L1Uj//l12UJlIN
	 R2Z126TEOB6PwYHIMh+ExSJ065g8nyke+va2SvV3ANNpPircpIxNlnQIt288qQC97PxkL
	 KxrhxlupRyLEFrl+RPdPBIkSxTju7bdDCOwQVhB9vle1h6hLC2N39QVIOqU+gj7luOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1SBQgqVjDgc3JF1VfsIGsBsM37/AvV3VKls60n+M38E=;
	b=wQx5G92bv9tJpY8tYms+SzUVVlLTUH5y9jAIQ+QkIEWSykbJNFoDGfmglHCoA41yuwNs
	 NF4sPcJv2z4mGKjrlrZMnuieYduGVGnqUjlrxSyinxz/ZTBjVjPBkID26OEi1aoWl10Us
	 6WUBAuq+qyGjbwnSkT2pBPlDWuL4eFYH/2qc1Hxv/bEt5fS6keNwRg9dS1MY/Ac6W/6Xy
	 v9KR2F2XQfeDNhmG8+wl+bBn1lHE0U4LXrgruVQ/eTzsA7XqGyXCduhffuHK3CWi2ixnk
	 mZxMi7CGWt6oGoQcwku0qH707L6Q46yPlCgXhMgbTDNX/+Bjrww9LXNKEl3J5SlAgoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hL6/OxeA";
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DD2606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38DD2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hL6/OxeA
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8643d4fae53so1351008a34.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797792863; x=1798397663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1SBQgqVjDgc3JF1VfsIGsBsM37/AvV3VKls60n+M38E=;
        b=hL6/OxeAUUWUeNAz7HwmuosSZOJPhwGc5TFscTCH8RbUURkBVGZS1z2wH5VP6Pzxni
         A02C7+u3FZqeDbV6UsTjcFk2dIj1nfvHI1qj6B8CafNX/CZ+Pj9jk7ZOzd7496B82Am2
         N/D3lqJKTOryL2fdoXubJML8gtLBUEn9spNhV3Tmf7WIe7AQ8gHbw2pmxPU7uXBFMpqs
         GbXBDptWEJfuDeyftfBgupAe6dS7PRWXToYhOdS6PJhKCkrYz5XtbvXUw6iSZkmAWVwC
         EvSKQ2Tb3BeGeB9m7S5mV1JAvO01iQnN2vIO75bI1qKs3Q2WtehFFm1MahfWl7Zs7UxT
         K/+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797792863; x=1798397663;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1SBQgqVjDgc3JF1VfsIGsBsM37/AvV3VKls60n+M38E=;
        b=NhEgs4zWtutKo+nVaruHPaaqXEd4ISbSgXuv6tmfOzUNjeo7Ue6p6DxQWl5JEkdngM
         eb53fNugC16JkPlVu88JSWhhKIntO+eZ1wa4QbBWv8IEPGm5K2ekOAvIxmi81/fiOarS
         M5eLVFcVi4rdtSkIrbWodlJ0ANPN0v4H18mj1CTVwcqpnuVK4xp9gVlntcoxbL8zPOLL
         trNIbHT3St8CcDrS265maQ37Y42lTv2Qt2KLijJhzjbLWVxEqkrTu3Ougb5zsv6p89nW
         KrIOGnHOPztnKngoTE5GqdXUnlwi7B0snHmI0VuyVGifyz0OP6txMOUuszPd4CF0TwAb
         Wcww==
X-Forwarded-Encrypted: i=1; AL+hErHCrs2tAfQFCmShuYtk4gwta3pc/TQ8/nlDScV2TZJRC4Y/pP46AwAc7A+bNM3s/qpvKEuigy9VqXlgRy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTxH51oo7wlVbT+Xe2gN5D8SrkNF1gZ5/6R9msy0g9AXMNascJ
	ve4k4tOhNY11JBK3bVNrvKpGOD2zgyM3aCRBaQbtwxRly1XIbOrT8qdZt2WsZCtp
X-Gm-Gg: AZFdTZe+SKfBhxRA/3jzQlO3H5xo1Nr9sOezPvOZXXtfmIk0gkULimDNJEHwFV4rg97
	CmBQ9yWx9bm2W7CotQacHkY+RRgbs571bU8w1rzD4vq64gYpj9a2/kO+qypapBq/09PZ1eHSEiD
	997hwDBbtw5kIk5DyL//ab7pPWJ3AfbcEouVpyBtoSBVHbzcqUPmOZGMSr0SVWmR8HB4GuI8+qM
	UWIhG+7eqnPyusPcxZWUpGpuiPhRGHgYf/TLTBVfjzVfFppDzcBYG2krivMLnv52DukB+c7ChhX
	50aCCh3WOIuz3gnHw9etaQA/b3PhXFexTaxvkUlidgPbPZ9EO8LdUJoAwc6QWD1+l71lWjddbRF
	9Sfxz8Dr3GajrOs9vefwyg5g8lXcyj+ugk4FQFGfuJ4AsDMPUr1jbWsyA+IODr3hE9PFSICj+XR
	31A2LkjcKIyEif7rlik0U/65b1i+PoiMu/t2lAljgEEzVpe2R1IPIoHwt/KjH/7U0bKdfGoAVkC
	qZBiuJm7sVJOxVLpn9STuNLsyuIrMLvOjK9mzrl8t0HRX3pgUfKzrgq6Gc+VOCNMawt1CxdyQlT
	+1CkALkM7Cv/W8Ygv/yKnEJJHXj9UDZSzCoFG3zWjPSaVfgZQ1RJNUwtsP6M/1FsuSa89qj1Ba3
	Y6ac1HlzWyBkPzfhTFBYwR7ilJTOshDnJkbfQSXc=
X-Received: by 2002:a05:6830:82ee:b0:7fa:ab72:9e04 with SMTP id 46e09a7af769-8664e8cc05fmr3271897a34.28.1797792863118;
        Sun, 20 Dec 2026 10:54:23 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86659ba63fbsm3165158a34.15.2026.12.20.10.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:54:22 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: David Sterba <dsterba@suse.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Marco Crivellari <marco.crivellari@suse.com>,
	Eric Sandeen <sandeen@sandeen.net>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] affs: reject a reserved block count above INT_MAX
Date: Sun, 20 Dec 2026 18:54:19 +0000
Message-ID: <20261220185419.3912574-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The "reserved" mount option is parsed as a u32 but stored in the signed
int sbi->s_reserved. A value of 2^31 or more becomes negative there.

affs_validblock() then accepts every block below the partition size,
so a root block given with root= is still accepted, and in
affs_init_bitmap() the subtraction s_partition_size - s_reserved wraps.
On a device of close to 2^31 blocks, s_bmap_count comes out as 0.
kzalloc(0) returns ZERO_SIZE_PTR, the bitmap loop is skipped, bh stays
NULL, and the code after the loop reads and writes through bh->b_data:
a NULL pointer dereference on a read-write mount or a remount to
read-write.

With 0 <= reserved < partition size, which a valid root block
guarantees, s_bmap_count is at least 1. Reject reserved values that do
not fit in an int when the option is parsed, the same way an invalid
"bs" value is rejected.

This was found with an experimental script that looks for a pointer that
is only set inside a loop and is used after the loop without a check. We
wrote it for a research project that turns review feedback on earlier
kernel patches into search rules. The hit was then checked by an AI code
review agent, and I confirmed it by reading the code.

Reproduced in a QEMU guest on v7.4-rc7-58-gdb76e4b3b62c, on a virtio
disk of 2^31 - 1 sectors (a sparse file) with a hand-written boot block
and a root block at block 880:

  mount -t affs -o reserved=2147483648,root=880 /dev/vda /mnt

  BUG: kernel NULL pointer dereference, address: 0000000000000028
  RIP: 0010:affs_init_bitmap+0x28a/0x370 [affs]
  Call Trace:
   affs_fill_super+0x45f/0x6c0 [affs]

With this patch the same mount fails with -EINVAL and "affs: Invalid
number of reserved blocks". A read-only mount without the option and a
mount with reserved=2147483647 behave the same with and without the
patch: the first one mounts, the second one finds no valid root block.
The remount case was not tested.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: de25e36d83fc ("affs: convert affs to use the new mount api")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 fs/affs/super.c | 4 ++++
 1 file changed, 4 insertions(+)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test program used for the reproduction above is not part of this
patch; I can send it if that is useful.

The Fixes tag names the mount API conversion because the u32 parsing
comes from there. Before it, the option went through match_int(), which
accepts negative numbers, so a negative reserved= value gave the same
negative s_reserved; this patch does not apply to those kernels.

diff --git a/fs/affs/super.c b/fs/affs/super.c
index ed8225b3c93d..7bde1809731a 100644
--- a/fs/affs/super.c
+++ b/fs/affs/super.c
@@ -237,6 +237,10 @@ static int affs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		affs_set_opt(ctx->mount_flags, SF_IMMUTABLE);
 		break;
 	case Opt_reserved:
+		if (result.uint_32 > INT_MAX) {
+			pr_warn("Invalid number of reserved blocks\n");
+			return -EINVAL;
+		}
 		ctx->reserved = result.uint_32;
 		break;
 	case Opt_root:

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

