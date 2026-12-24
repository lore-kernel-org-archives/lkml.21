Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118168;
	b=VpcnqcDPGw6dW8LVjXCwRMplLTf3aXPdrnuzkNfPg64g5Mo1r5zs4zqFag66mxoKAbrl
	 MMpwtMYDkolzTMQdEz05iN6mpRLIhxpcHtpOSkDnGhz+2fMsR4XtJ7gsQYB8BESdrsCtx
	 DvUV/j4+VR+4xiCfIO6W3+447h1U3Xfn7aKYqF1USbD6tcOGlKpR0VceMgXc/jawGpLsA
	 UhRl1WWuQ4+PHr2zoFQzNyIkKt3m7Cr0azq9NPZT2/AuJde/GDK0foiX4VHbrIFCn4T1C
	 uYcDc2aEQWOK9MnGHUwwOpUwylJy9LmQJm1gnZveF3zC63KZco99IHjE3HSmGbbAitw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+sP5+94ZItM32tyktEnE9BaYcJs5NuuV8xxvA0yDc5A=;
	b=QkfT2555A17uBw6dnYOqwpuMfoR96feCEWAR6RBqO/FyojBBEMt4GhYRMS4eb8LeRVjx
	 QHJ/AQGRk8W1ZwVEe9UgLx1MfHNzRpW1zEXKjOKu9II+Y7aymJK3bRFUP/22LYfbyKJUh
	 jbNGeYNswoA2YvRHos7VHYBmhLD9MXQ5ipQiWKhJnM/cp4IcLFbWDlTmftd4LMR+wwVm6
	 kPhctrAPuJIH+t+QKh+v1gblJ2L7sXuRJvhPT4LLedway7yWL5AVAmYUPrRWBRVS7WIeQ
	 1S5IE9/USMMTqq26AiTkRNnfHGygaGZrVRf+Tzx4+OA2QQ+4yLUNKznnenjaGkYNpUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nvpgD1AY;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B847606A324
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B847606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nvpgD1AY
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so20615485e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798118166; x=1798722966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+sP5+94ZItM32tyktEnE9BaYcJs5NuuV8xxvA0yDc5A=;
        b=nvpgD1AYIbyrnRkDZ+25Q5TN5vp12VJYxrpx4K2OR5ulaLCVZ8mZHgVnQWQ96MMjSg
         CqQa3FVxXo5nYWCDb5Ckh7XAgUTqa8UWTi36XEd3jTbgSzwTnJeIzkVPropLeIsoJi4G
         dwA9I4YD1+8L2KQZoHqatBz1KM4zJ2hAJgBWG4ugBQ2chOEcEEn78uoT61sAqMDQ8EG9
         LzGsnFP5q7PEKEDBEwkG7ARUBoXMSA0Wj+OQ1nXlZNVAieQHQTaswpVWSCO/b37AKMFS
         HnxgSV6E1rhQAOIe/uCxu1lOjfGE9+LWfYJP/7erOrx1QMZzrTiuW5d645WWA1+YXZ/L
         KwlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118166; x=1798722966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+sP5+94ZItM32tyktEnE9BaYcJs5NuuV8xxvA0yDc5A=;
        b=zjtmnTtI1E/jUaXt9viF2VxjNt0tGRH2llRjKMK25D9/8DsYw3u4ihL9J81xkmR+2m
         ZwQdVDoQ3toF9T3prtno141Y/mcysCIOIOBpRlspmb0D9JAYspfyfzlKuyeUvrc/0TY9
         lirz0KsjyCarPcHOsgGg5suNOQUhhXZCnXGRwFbtFedkkf2JyZq4MU5S3J+x4+sjU9d5
         B/v1si0YLMID8LJeq2YSRgLDpvj8TLI+3kSLaqVWUizafOclNyp5g70oYaHSUgXOcctI
         wPdEYPGKheg+C5d61wgg2Ogi8C3ATYXA1TitqA0rihbmPEH42wvxhcAjIsJcd/Ey6bpJ
         +WzA==
X-Forwarded-Encrypted: i=1; AL+hErFJ25k1qWsKqSA7B6pXyWQk8+opjzHiN5FFT+UHgRNNbt1lhF1hsQS5kX0mYoe8yJm8e+mbNZPADH3Ml4Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uE02RMd38bedEH0f+Oe8JkPltjtiiIo03qu+642OTwNQeMSkWi9
	b6kZIu5j6wOu6g5SIJnqPtsmJSpGiEC/zEmRnR1YqrECB7ecG3Vt8T7GDoJTZC6Yjpdl3LV77ji
	zPrMSKZM=
X-Gm-Gg: AZFdTZdPU2Kf4Q2WUqUv0Dbr1w6l09/9anvWZNkCBftRiC0nbg/+tBEw+F3bobiN57C
	DzgAEHaBLjHW1Ojv/66v4lJTWkp9Zrt3ldN8UCfq6H8xocM0tyItoDeLZ5NcxC4VoroIZALS4XP
	mTnKjUIHDaJCiX9QPipFibbmQYH0+miErxxg0cb5hkY1DNjf5C12yVCOrLy/QIDsFQF5YDfE2I5
	duspUx8x41XEN73XUoxVmwnNfWbDguGS1cdQ36aULWTCzJ9lmmUcJ5RERf7gtEh3NvDLo0VOc1Q
	MoWwexevayIdsY3Y4Qo6Vw69miPla2bvsUyoIHYAqViGdzYkV73DkjGpilGHm4WKEkDce5FVsYR
	Nb5OBiID/+GayLhN3ffvcNQr4hkK6AK4k0V4yA10OMhuUKDbqbsFaHlBuAv6JNskO26UjRkZ8Ws
	zvzK6ESshHAF/5axM7+1QJgi2PG+KpuMmIqIwyap/+0L9UzEeZL8PQEXoWe8ZTVGAJOCbGTPik+
	JC+myNmesy7aqucKdZE8vb49iJhmv5Kuglayf40e4tYINvwYtfluzavwToPEFaZ9FGePEP849b9
	3vZVXvjcUyO2qJbg2jEdecyArVssH7BgQtm9+yP4Ih82ErR5UObBL5M7d3tyghRXsW4Ub/yNVvQ
	qYucF4Gecppf72d3WihDmwvi+VdFpsXoO5qsXZODiM+rkTUx3LKYE/KU7hrtII9cQgoDL/08w6T
	TlqyqX8lJNMq0c0GYGhtBk+8tQjjFC
X-Received: by 2002:a05:600c:a47:b0:4bd:c30a:8d4b with SMTP id 5b1f17b1804b1-4bdcf8e4c44mr160724335e9.33.1798118166585;
        Thu, 24 Dec 2026 05:16:06 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm28601054a91.12.2026.12.24.05.16.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:16:05 -0800 (PST)
Message-ID: <3ae31da2-8007-4699-a6ce-1b7456a87790@clyso.com>
Date: Thu, 24 Dec 2026 14:16:01 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ceph: skip alias lookup when trimming non-directory
 caps
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221125736.768025-1-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221125736.768025-1-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/21/26 1:57 PM, Max Kellermann wrote:
> drop_negative_children() only does anything for directories; for
> other inodes it returns true unconditionally.  The d_find_any_alias()
> and dput() pair around it is therefore pure overhead for regular
> files: an extra `i_lock`, a dget()/dput(), and a ceph_d_delete()
> check for zero-refcount dentries.
> 
> Only look up aliases for directories and prune other inodes
> directly.  d_prune_aliases() kills the same dentries either way.
> 
Hi Max,

Looks good to me.  I tested it on top of testing (52117d176e39) in a VM
with a vstart cluster (2 active MDS), base against patched, with the
trims driven by real MDS recalls ("ceph tell mds.X cache drop"):

- Per-inode comparison on a KASAN + lockdep kernel: regular files,
   symlink, fifo, socket, device node, and directories that are empty,
   have a negative child or have a positive child; with a valid dentry
   lease, without any alias, with hard links, with cached pages, and
   pinned by an open fd, O_PATH or inotify, plus an unlinked file.  All
   33 inodes that reached this branch gave the same result on both sides:
   pruned or not, CEPH_I_EVICT_ON_FINAL_IPUT_BIT, the reference count,
   the change of *remaining, and whether the cap was still held after
   the recall.
- 40s of create/read/mmap/link/rename/unlink/mkdir/rmdir from 10
   processes, with recalls and dentry/inode cache drops running all the
   time and sleeps injected around the pruning: file contents and
   directory listings correct, clean umount, no KASAN, lockdep or WARN
   report.
- Cost on a release kernel, trimming 40000 empty files, 20 rounds per
   side, alternating (median [min..max]):

                        base               patched
     alias pruning      1034 [819..1510]   838 [696..1367]     ns/inode
     whole trim         2546 [2304..3724]  2343 [2139..3254]   ns/cap

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo

