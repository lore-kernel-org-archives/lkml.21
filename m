Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619754;
	b=AT4s7IRKE+bnpcD2wIlBEwi+8frUKDItGUTleOeluTjDQMHVCgUYKh1EzCSrg4Wzs4gm
	 RF5S/wMC44PLAnvumwNDR4DaUEp21N2yZk5akJONCcrsEL0E48gs58wMsoIa56Mfn5vlm
	 HoSu6cyQ7VXWWB7mw4J6ekbEGnCvP1+AH3LPqcSji4yjz9yd1vrROdWFRWXxATokkcb83
	 qkDjadJg5g6s2M5K14CeJZdSegqbxjW6ZE0ahq9k6ofquuBytazj49yTMmQVfKOsTKhjJ
	 vIuxbF9yr4SvGjOFkWgBagSWZNOYEAVvAoNx/INbz2BSLZh/9IARo9bf72KPKTeUREQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nqssLI3/q3wWCBHNd6CMW+gLk7W79BRjtsPp099MLHk=;
	b=cg/zXWGUHaH4+AiPELIyWVI2FB2V6DrowzfO4b9hvFTsZgGH1sMOXiB/UkwBXJb+NF9X
	 mDFgGpHY5xQ4Xj4m0AZCfDN4ZejeoMoHNcH0ES2YTcCJ48yuvrYS4jO0ZnoLLkO08lH51
	 NoZDA2l1ZPdK1FB1Es+6ng/T/GRMSAUcKcPIFFcc2wSnF39BeXTnhUvxtDAACA2d8BDJ0
	 XCYcH3SQSrZqzoJ1IceQnCQe80f8H98ujdH9BKF4R6ClMqNXcTxYQ/dJk1yGB20KmgoQ8
	 QwvLZQe5yac5tRLNFEJ4Xe5OAF/0PvHUImGNEROAg9ywHjQqffHlZizNPQM6p2dGwfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UgDdKL0F;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941FE606A689
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 941FE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UgDdKL0F
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8633b750a12so1340776a34.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797619752; x=1798224552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nqssLI3/q3wWCBHNd6CMW+gLk7W79BRjtsPp099MLHk=;
        b=UgDdKL0FFn3duJPKryNteIKBfvTS6e+zMIrm1uj3jmSmwywhT5MN0coMqlDl9IXOlQ
         LOXuhO4G/QAI29WQwFuHZwHx6aEBw46FuxnKp8u5mUC9rcsoO+CQRMXNSLCq7HJ1qFXh
         sa9dnCwFbG9NewR9pjuatlLT7Ho2X3jeHTXBvwvQDSDM2x701YgQuy3alPYkPOvdpbLT
         gu8MY7FS7KeUFTvyGwRD6EiO9MA0SqCWisvsqMDTem/Re9s0jcZybJQGjBgVTrlobm9s
         NUKf5zESJDXOWgApD1c88VsC05egOQ6B2Z2mpC6sJvHO/zn7qmHJSsk0891XZ6Mr0A1W
         lI/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619752; x=1798224552;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqssLI3/q3wWCBHNd6CMW+gLk7W79BRjtsPp099MLHk=;
        b=bLuaMV+CoQ8mo+RN62fqLvOtNqU5Vu4NVtJxlQ4ivi+1WShp5xzijWarfLKCK80kvR
         o8yp+OPFuEisvlZw80YYJUhs2l3eW0tmvOfDVzbWg56lugF1e2A246x3BWynTJxCAtIH
         gshf1pcqJK7TL1fzFoE19KxRpRyDvQ7aU/V090plFcZwKXZRTkSa2m4OriPzeHGAS/iN
         hw2EYsc0rG0ts1/eXDO8OtOZIZNeJ1t5ENs9VHSNrvfkX9qeD65TzLUykWPehFrs0cB/
         c4jE2LdR6k2fg3xFteTbeRu1Jos4O7QG/uxXi4FdZrhG1hLHfE8caIk1ekUwf/4h+706
         Fd8w==
X-Forwarded-Encrypted: i=1; AL+hErFN5TRjlcDrX3WG7/EYkQosd+V4e9KB79bp31FTzkBW404QGF8X8HKiddOrPxoAzIoG6oFU7f7Qwf9APp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnUQutWRE/vhowFVzzgAgyBOCC4SwFCE+TtvCc/k/ICURIlN93
	tv9G7K+G3jZzuSjCPURDDCNgcvIeBH/KJToRk0PW+EvlxoIyIJDhYTrpC160ica+hN3SRv8MLAH
	n9WR7RoA=
X-Gm-Gg: AZFdTZekzIAALgEBvbb8sNNx6kN3TfC8lEgV4Y0yCJCn/u9nDHjSDD2hjklA/C4p0qP
	late2colLJuOaJTt0iMLiOYqYp/iKSm5zQ2ymf1VfGOzc+wD+zaXHdzPVP38+2dNDTDKxNZRZdS
	LDDexppeb3BkHj1Li5P9DTlNnnngj0fOdB3YJ0FQo2lxQb6oE401wOFfDqsh7/YJibRxDnEZU75
	AOc5kz6dbi4faN1cB+un7u2BvfJrhw8785Sjq18cj8yVMdNaexw7MDNtXOwN9ndVhm2PmiE8ilX
	kM9RQ5sw7cbc0FF6ED+I+58ECB4yW869fzNycVpb8WdOz2oH7tJelfS8UpBdCki4Bc5u5xeEmyX
	IlYRWIYLfI5GosevFbfF0OQa3L9utfvM8PpGQAci0yoAWA8szy67UPNBreDRhUX/qz36rLm2QCv
	iz3CtW7zBVau6iIPqVBJ/RU7BtyVr0Vn8UHWW5bXmrDaeOwEM5vYWZsi86KF7Lh3xWojaBCcUK2
	j6nszsN7EtVMR+utQvnOrv35MF4PKAgA77Vl6dSQqAicG1l3eWXYRLCX0JP9y4bgLRLlj18zMUl
	fZhmmBmfpxXNYuTUGS5I3pgkGcL2A0WW/Cm0BnESuZy/pswM4u9K7uFjs1GC5z/Uzo0dauHd375
	izsPSGEpDz+aOyXVl5xiQV62js+4w4wPIQ7rTwNNgdO0rRa8xEtJTrgF0kSue1lphMPSz
X-Received: by 2002:a05:6830:a1cc:10b0:862:af88:e9bc with SMTP id 46e09a7af769-8663ebd422fmr1620300a34.7.1797619752537;
        Fri, 18 Dec 2026 10:49:12 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961a3932sm12013481a34.15.2026.12.18.10.49.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 10:49:11 -0800 (PST)
Message-ID: <2a3d026e-6c64-4195-a746-119306107040@kernel.dk>
Date: Fri, 18 Dec 2026 11:49:11 -0700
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
Subject: Re: [PATCH 0/2] io_uring: fix mmap offset collisions for large zcrx
 and pbuf ids
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218181023.118-1-ndokutovich@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218181023.118-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 11:10 AM, Nikolai Dokutovich wrote:
> The two patches fix mmap offset encoding and decoding for large zcrx ifq
> IDs and provided-buffer bgids.  Both ID fields start at bit 16 and
> overlap the region-type bits in IORING_OFF_MMAP_MASK: mmap() of the zcrx
> offset returned by the kernel fails with -EINVAL (and some larger IDs
> decode as another region type), while for pbuf some bgids fail mmap()
> and others alias a lower ring.
> 
> Patch 1 preserves the existing zcrx offsets for IDs 0..2047 and moves
> the upper bits above bit 31, leaving bit 31 free for PBUF_RING.  For
> kernel-allocated refill regions on native 32-bit kernels, IDs are capped
> to the legacy range because the mmap_offset handoff is unsigned long on
> 32-bit; compat rings on 64-bit kernels are capped at 0x7fffff, the
> largest ID whose encoded byte offset fits a 32-bit page offset in
> mmap2(); user regions and imports keep the full ID range.  Patch 2
> depends on patch 1 and decodes PBUF_RING directly from bit 31 plus 15
> bgid bits, rejecting IOU_PBUF_RING_MMAP bgids that cannot be represented.
> 
> Compatibility:
> - zcrx IDs 0..2047 keep their existing mmap offsets.
> - pbuf bgids 2048..32767 now map instead of failing or aliasing a lower
>   ring; IOU_PBUF_RING_MMAP registrations with bgid > 32767 now fail with
>   -EINVAL instead of aliasing, while userspace-backed rings are not
>   restricted.
> - On native 32-bit kernels, kernel-allocated zcrx refill-region IDs stop
>   at 2047; on compat rings on 64-bit kernels they stop at 0x7fffff.
>   Registration beyond those limits fails cleanly instead of handing out
>   a truncated offset.  User regions and imports keep the full ID range.
> 
> Tested on x86-64 under KASAN on the final series build with raw io_uring
> probes; native 32-bit and compat ID caps were not runtime-tested and
> follow from the unsigned long mmap_offset handoff and the 32-bit mmap2
> page-offset bound:
> - zcrx IDs 2048/2049 failed mmap() before the fix and map at
>   0x130000000/0x130010000 after it.
> - pbuf bgid 2048/32767 failed mmap() and bgid 32768 aliased bgid 0
>   before the fix; after it 2048/32767 map and bgid 32768 registration is
>   rejected.
> 
> The series applies cleanly on the stated base and checkpatch --strict is
> clean on both patches.

This to me seems like some LLM finding, because who on earth has > 2048
queues? IOW, why not just do something ala the below rather than try and
"architect" around it?


diff --git a/io_uring/memmap.h b/io_uring/memmap.h
index 0714bb5a9616..afa3dd8f8e68 100644
--- a/io_uring/memmap.h
+++ b/io_uring/memmap.h
@@ -6,6 +6,9 @@
 #define IORING_MAP_OFF_ZCRX_REGION		0x30000000ULL
 
 #define IORING_OFF_ZCRX_SHIFT		16
+/* the id sits between IORING_OFF_ZCRX_SHIFT and IORING_OFF_MMAP_MASK */
+#define IORING_ZCRX_MMAP_MAX_ID		\
+	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_ZCRX_SHIFT)
 
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
 
diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 6b83a0c5e1a8..f539a0d1af70 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -1041,8 +1041,14 @@ int io_register_zcrx(struct io_ring_ctx *ctx,
 	ifq->rq.nr_entries = reg.rq_entries;
 
 	scoped_guard(mutex, &ctx->mmap_lock) {
+		struct xa_limit limit = xa_limit_31b;
+
+		/* the id of a kernel allocated region must fit the mmap offset */
+		if (!(rd.flags & IORING_MEM_REGION_TYPE_USER))
+			limit.max = IORING_ZCRX_MMAP_MAX_ID;
+
 		/* preallocate id */
-		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
+		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, limit, GFP_KERNEL);
 		if (ret)
 			goto ifq_free;
 	}

-- 
Jens Axboe
