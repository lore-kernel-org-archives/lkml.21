Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559190;
	b=CvvR00PZJMnLiNvEoNKRBT0NiVLmsvna3eMZ55HdRXRTnTVdytwTs6NduC4ZSNWAizT8
	 ohvj5OFBflEtaPAQymZFsSBA7wPQrLhn6mFK1Hzmsid7NKeVv1JAIhF+dT3oL4pywwAPu
	 JAc0QAaRJRCARIZd8LbEiRPciBLiDHx/4suHL2nMJnb+czWmCdl7KIZkJ6enJrrSBREqx
	 zsN5cVY8HxInCzjJMakhTwq/u7X4zq10SaHvSm3deJ1W0WR5b4i521gdmKkyvV6cuxjo8
	 k2LiGab+UmPLNuCnj5qULEw7O62Kr/YNtwup0wxjfTxWtU9OfpnFm+u8g9i9qW+1kFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sjhnov1ow/3FTtMD2fJ+paf5mbxiKwSMTySQfxwlrNA=;
	b=H9cuknpSEKcNto3rodKhuOe2FHvGzn1YHuEKWT6d6jKy/+UgY6O1KGhvhCZiuD0SFJ0p
	 JZHNooPLn+Q1qtibjlcEa6FcPTbMPV8Ygs5Ytu5KdCHpclblZ6juZyp2CAr0W8nVsfT0/
	 KP1WDFi9ixFzWI7h4a8mWtkf+pwc3016+1GmsYcLgTYLIjKQK5aeHIZQn+/WalnlAO4cx
	 Ip9vtL7TyryL4gRoObJUlT8OOF0BRe9pBT1z4dMzL43zmSCSYVgNSltP3cSmbbf6wU6nU
	 udoO0HzdT3VsGD0XgfTmb4mlgDx6fXnTvhBAdDnG8kmVOqSiNEYhUi2xytS9AM09+/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OFbCumci;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0A1606A6B5
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A0A1606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OFbCumci
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so12154215e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797559186; x=1798163986; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sjhnov1ow/3FTtMD2fJ+paf5mbxiKwSMTySQfxwlrNA=;
        b=OFbCumciafo7lGZfLm7L6UCgXxFX5HGDfaMJyqnKQsRNkRRNMqXe5y+UmZH885j41p
         wh2wFGYYmJvQuRNa1iQi/ucAmcLk2XKuUTc+hBnSGn+kkJIcFUJXNIXH9Bl/VPdkPMZj
         eMs1p1M8wtGPh9KFeB+d4rdLIFykUMFMhX2rY3itYGX/p/AS/k8ogKv8USs7cZNQ6MHS
         /DGhbevk/jVOYf6eFEGFWfstXNr2PHLUuexSx9gUXibWL/lYwsK3MiGTBos4tDZ5JOJq
         pl3QFCOjndDK8VpwL64imdqoBcruIVS+5RNV2adMtg4+AuAzsvWSh23Dz2uUTsHn6VvK
         kITg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559186; x=1798163986;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sjhnov1ow/3FTtMD2fJ+paf5mbxiKwSMTySQfxwlrNA=;
        b=daHoBPBrv1I5T591U2pBYNtD9QXZR3WeplrOkIRZ5zXmxy1HtHBbvyoCm+3KimDMrP
         47ndX2mo5Xu5ImOqWgph3q9+q/nhLYGRG8r4Avd4bK3cISe50dwJmJJRUKhBNVbD6suX
         UzGtjYe2ndJRTMR/95gWcO8Cs+fafCqIJCf4mEHSPXOJkMBHVdtWnEg03TgwrzBCoYUS
         YheRRKOayC5eKLVL2IcEmdISFoocqKDwp59D9IneVJ2ehWAMZxXx68PP89VrnpR1kLIj
         mCOlf0yZCOhIVAVM1dsGDWAIqo4FBTtZHmY6ykASkQn1oNSRSsQui7IPJy/YhBitdhGS
         GYfw==
X-Forwarded-Encrypted: i=1; AL+hErF0BEVJe9kXokLu6xPqSC1LOSh/jqa4H3d6SVc0f/JwnD4dzhJX1jUVivesg7qYfb1E4nGhAqi3gvzn3xE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFskFi9iY/YbmiYOl62boKPKCJpXeuLS/3u9GXrBimQjec7eCei
	tbnTTa49lH/vOscj5VCIdULOEaZtQelxGR1pYCKA5ImxrR12BOaHrdQSjk5CSiNCRkw=
X-Gm-Gg: AZFdTZdjC/9Du87AobjDWHl5YXZ0MCqC4FVFiSVUrGvL7Uj4wVbtH8SvlGWkeOWiYC7
	RfZ5HuV8KBDe54z0p1loAUqb5+ehH12VcRTWxIUgfGbsSBJCTR5ZT+2V2jYILXMXZhmzJJe5DJT
	x5LFSi/E5r4gGnGCKR1J9bBo4akFmqJkPHhRK+zaAc+Eg/Klpu1nN9uLpeWXVcmrdPpLy6XkyBl
	GX8WwRsbbjw7UXuKj9gBZA8PF2HwJ3Ed2RjwbA9UTbh17vbbLZOKYgkf2lUklH/5GhkN90R85jm
	CQQD3opt79CbNXgAWtE3nDfITGy2kGtHVC/WIiNSPh07PJ3xmlO5UBg9QEdHpdZ1HoT7RbNoMJG
	se2c8fwHIuZHC738zOzEKAjHZj5qr4EBQA+SCnBRnX8HI5JM1C9JpU8t2pydhCIFfeVmyLtUBYv
	OINbgckIyUVUHJJz/t0olXLJRoWYAzg7OZGFHrMaowCsbKMtZ93VJlIWCgVGkJOye4J2iLesxVw
	9C4dEHx9JLEqhj7FUWBEK8PvcV+fjKFANHzw7vaYvS2dcNm1dvX3s6HOHBC+ktYgkwRCL1AAbXU
	PNgY58kN1CaQ102zLkY/MxO4gwhfUpFRKXj4nR4bGxP15eiU3F1+mkS/1KClUQs903qIKvO9OCE
	q2GwC0CjEv0zxvvnB+YHYpjjPdJOyWkykXEYaBsyIccsdxEa7xRRzmyK4FvvgCvWYFlodiVcI6n
	6JkCLDLvM=
X-Received: by 2002:a05:600c:4e12:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bd9e0aedd3mr64930635e9.5.1797559186343;
        Thu, 17 Dec 2026 17:59:46 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm18900617a91.13.2026.12.17.17.59.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 17:59:45 -0800 (PST)
Message-ID: <f85c30c4-db73-4f30-83fa-ee8548035f57@clyso.com>
Date: Fri, 18 Dec 2026 02:59:40 +0100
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
Subject: Re: [PATCH 21/25] libceph: split EC direct reads across shards
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
 <20261209-libceph-ec-direct-reads-pool-migration-v1-21-855629aab191@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-21-855629aab191@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Wed, Dec 09, 2026 at 01:41:04PM +0000, Alex Ainscow wrote:
 > +		/*
 > +		 * The shard says where it has data, in the object's
 > +		 * offsets, and sends just that data.  The buffer holds
 > +		 * the shard's part of the range and no more, so the data
 > +		 * is taken back to back as it comes.  Room for an extent
 > +		 * per chunk, so that the reply seldom has to make more.
 > +		 */
 > +		cnt = max_t(u64, div_u64(sub->len, sub->split->chunk) + 2,
 > +			    CEPH_SPARSE_EXT_ARRAY_INITIAL);
 > +		sop->extent.sparse_ext =
 > +			kzalloc_objs(*sop->extent.sparse_ext, cnt, EC_SPLIT_GFP);
 > +		if (!sop->extent.sparse_ext)
 > +			return -ENOMEM;
 > +		sop->extent.sparse_ext_cnt = cnt;
 > +		sop->extent.sparse_packed = true;

Hi Alex,

On the current ceph-client testing branch every split sparse read
fails here.  testing now has d9a0be48209e ("libceph: fail a sparse
read whose receive buffer is too small"), which is newer than this
series.  Its sparse_read_overflows() compares extent.length of each
SPARSE_READ op with the size of the op's data buffer.  A packed
sub-read keeps the whole range in extent.length but, as the comment
above says, gets a buffer for the shard's part only, so every one of
them is rejected before it is sent:

   sparse_read_overflows: 10000000001.00000000 op 0 sparse read 
0~4194304 > buffer 2097152
   WARNING: net/ceph/osd_client.c:2872 at __submit_request
    __submit_request <- submit_ec_split_read <- ceph_osdc_start_request
    <- ceph_netfs_issue_read

The sub-read fails with -EIO and the read falls back to the primary,
so the data is still correct, but no split read ever completes.  CephFS
reads (buffered, O_DIRECT, 4K) on EC 2+1 and 4+2 pools with
ec_optimizations and split_reads, against ceph main 0689d850668: 416
split reads, 416 fallbacks to the primary and the WARN.

Skipping packed ops in that check:

	for (i = 0; i < req->r_num_ops; i++) {
		struct ceph_osd_req_op *op = &req->r_ops[i];
		u64 data_len;

-		if (op->op != CEPH_OSD_OP_SPARSE_READ)
+		/*
+		 * A packed sub-read of an EC split read takes the
+		 * extents' data back to back: its buffer holds the
+		 * shard's part of the range only.
+		 */
+		if (op->op != CEPH_OSD_OP_SPARSE_READ ||
+		    op->extent.sparse_packed)
			continue;

gives 416 split reads, 0 fallbacks, no WARN, and the same data checks
pass.  Please fold it (or an equivalent) into this patch when you
rebase onto testing.

Thanks,
Xiubo
