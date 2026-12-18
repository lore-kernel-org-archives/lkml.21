Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559334;
	b=R5Ix+uNMjXV1yjFtd7bnv5jq730yJheCmEB9e+OtvmwyfjgQy5HwqYgb+4+jUBlBZCg6
	 +rMMj6MePgkj82cEVkax/H1T0W2UvMim2ZY7UVzNLEwVZP2nsQkOXCqf0Nq3E4kGf+Mam
	 a6seZMVrXjsrb/na02RfpdWSVxxod0gUZ5fhIN+/dk6IHoBlEu+ZQcWveN62nq9/ai169
	 i00qWb0ImZO/t4+TwzQYVIERmF66QrUnWOq8OfStLnR0KGWJc5XzZ58pVfsFsHKAkFs2O
	 i4zfzxB3h+EAFloL2gR55qwY83iDQHzvC1n8zHcFCi2Sck/p3gJvZCMspKNtN/iTIuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uLpA85/b4skX/ta4kQrWHArk7kRTSCYHRMUMDBcPLBM=;
	b=k9HnBVZpHBdQ94gVzMpQHatKWkXsmUQLgHHIUvHL56zTeZXvM+xALO1UJNdqQCcpL/nf
	 bcVfNAN1rKRiaMZBhRPYBOvUwnPvwXk3XAFmhNSioixkiiFEj/G91vW+9VdNGf1fF3YxN
	 vWH0fqY4fyJlybBIP+LX9ya3yAT0oBTjNKkn9s2qdJQpYQx+7RWJBpRyZ6JVTOt1DSJ3k
	 +YZGR9qeD4sYbSZLLN9BfywrqZ4BHbdPrRBHZgfEf32AhM6epX51uGMc4VCxQE5T8d6nB
	 gN18Bvb/0uMClSVS8VC2rsfSEXT2t6j78Atru/If5wrU6s5n9gcqYK8fqK0ovaaW1RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OU5BKAfb;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC458606A6A5
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC458606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OU5BKAfb
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so913312f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797559332; x=1798164132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uLpA85/b4skX/ta4kQrWHArk7kRTSCYHRMUMDBcPLBM=;
        b=OU5BKAfbODYFu8TTVi4i4pQ/gyuOOVaP4euMSpDU8a0sRKQ0LeFHYaW94hy/VuHiN2
         f5HurHKVzd2atfAUFreXXii/zqR2ccFVzBfX/ZQeD+24il0MMPxSrPc9KLJZEff9082V
         65UzjKB6zWZAPaLtNiWV7lxnsnPC3lRtlacFr4a0ph6kW9WKV9iESFLm2q90axmKL4kM
         T6T1lyXqczu4RCeLrGsJbVSQDQICrfOwLQQMCqpYqkPfy+aPfsFtpNBmGIG+NC9roPN+
         2mDz4PQM7MD0lCyYpjpwC0CV0KHpKnWcy23LcvJk88L6J1jgpztIKjFOjrZNpOQW6Dg6
         oxig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559332; x=1798164132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uLpA85/b4skX/ta4kQrWHArk7kRTSCYHRMUMDBcPLBM=;
        b=SxRP7DewYlPFP/ugArjBGW5lDT5T8chLaWxSOMVzn9imm09ALVSawExDTWK6lAYt7W
         7BNIYIlVqGHf98ZNSI0njbEOxNyXSiWGOtd8tjMt/eSa6jJzeXBkS6oXBYwdPaJ57/q3
         Qdd15aL21op4ldhJPiNFjbaALvGsNQnfCtyvrvkmJUWopLxBjLFR+GKjzRTu4V2XMo8p
         JLeWho65sU8tSk89s/QKODGdr2+9AQqGQKleOUaf45GJk7aW+4w9hmKVjYq5O8d5cglE
         +uHKQiiLPdS4lKPvInx9AzCDsQLhxJH4TatSCQKtXkbNQG9JX/Ilco22kUXLVAPhCfQJ
         AiqQ==
X-Forwarded-Encrypted: i=1; AL+hErFXKLiW1NF3Rs4QbtKfuuJziGKKmg7+mNWCWOfjERDTgDejfekkbr+NtO9+/w4hvYoct8Rr+nYBFKCTiyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR/ySYLVJXcMgOONb7VYQXxdYTSLOa0ia5EUJ5CeIf5wIvYvb+
	EyOQpziIfn1tkiPoWBuinEi4JqEZIYF5SE8Ci1Ug3jR2nkIloy9lC/u1kCmjtZ3j6gc=
X-Gm-Gg: AZFdTZd8D3bMb8i40TH4XN5HjZrBkI1JAN/wqCTX8slBI8cF1vfVoSaDqxZOKpyTaON
	sZC2VYdccmDMePJRHMyOf41WarEtdQROd9VAuOfDgZyg4LSExTUwMVcLgk5G8xqy1htIK0fl2e7
	I88UdgF6Ty9zrqcpi0EzoQhK3jiKjy5w7sBCvilN9Y48MGALlPhkMX1wjtvFdC3nH23SBTQYQfs
	4tEjEaxbyYFoz+/bVUXfHXDVizPErWWZF231KFyNtGynlOAON20eauBpLWMFUQjBJgw7Swrd8O7
	K2ZcIhFY6LZHhfnumYFWONEw6a/hR4GMuIw2P0YiXAF3y62gN3JaodKHr7wEsDmYXTxJxJJFusN
	6WuVm6HS4lJhXCrkV4/oBCDu7/A1a28ZjudSBqmaJYhUdt9scF7ploeCgzpfbOZiUSP2bMV1hKn
	6FlMZePWp49AQz27luGqvriQQMOWWQmjCGCUgaP3+skLAB2/TC3BS2bwfEWZ29FGTLwq8wCBSxe
	vQFq7wOIi7HXRs0gXR1ff02xz8SGCJGExNpHKCM5fWITd6asp9aF9nbXfB23ExgW+ElgQHYwGO0
	brDOLWDIaqmRRFLbOwb10vZ0EvWlCCAdl5evXBDOxgvNZ1ZTS7KdqbUzbu5iRmEUG0loBYpGctk
	UA1JDJXPZr2NII/hZFH+l7Ox9wuAJuEhqxL5ghU8OvEuoM2Ii4OiIDkk8DenKIb22z5uzMlaYrz
	9bosYjrNE=
X-Received: by 2002:a05:600c:3ba7:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bd9e0b0e2dmr60719995e9.9.1797559332088;
        Thu, 17 Dec 2026 18:02:12 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28d98sm83603645ad.19.2026.12.17.18.02.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:02:11 -0800 (PST)
Message-ID: <47161558-3330-43fd-ba43-a41c57db507c@clyso.com>
Date: Fri, 18 Dec 2026 03:02:07 +0100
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
Subject: Re: [PATCH 00/25] libceph: EC direct reads, pool migration and EC
 pools over zones
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

Thanks for the series.  I rebased it onto the current ceph-client
testing branch (52117d176e39) and tested it against a vstart cluster
built from ceph main (0689d850668, which has the pool migration
series): 6 OSDs, EC 2+1 and 4+2 pools with ec_optimizations and
split_reads, a replicated pool, CephFS and krbd, on a KASAN kernel.
One problem, in 21/25 (split sparse reads all fail on current
testing, with a fix), and two rebase conflicts, in 12/25 and 20/25: I
replied to those patches.  What I tested, all on the series plus the
change suggested in my reply to 21/25:

- Data checks on CephFS (EC 2+1, EC 4+2, replicated; buffered,
   O_DIRECT, 4K reads; read_from_replica=balance): no bad data; direct
   and split reads both taken (442 direct, 432 split in one run).
- krbd image with an EC 2+1 data pool (read_from_replica=balance):
   fio crc32c verify and O_DIRECT reads of 4K to 4M; 20482 direct and
   3641 split reads, the image reads the same with 1M O_DIRECT and 4K
   buffered reads.
- krbd on an EC 2+1 pool: 64K O_DIRECT readers against full-stripe
   writers for 30s, 3251 reads, no torn read; split reads that saw a
   version mismatch went to the primary.
- Killing readers (SIGKILL) while their split sub-reads wait on a
   stopped OSD: the cancel path of the split ran 20 times (one
   sub-read cancelled, one already completed each time), the split was
   released, no hung task, no KASAN report.
- osd_request_timeout with a stopped OSD: reads fail with ETIMEDOUT,
   later reads are fine.  umount -f while split sub-reads wait on a
   stopped OSD: the readers get errors, no KASAN report.
- OSDs killed and restarted under readers: 21011 split reads, 915
   sub-reads got EAGAIN and their reads went to the primary, no bad
   data.
- 9/25: with one OSD down (noout) the 2+1 pool gets primary-first
   pg_temps ([NONE,x,y] with the primary not on shard 0).  Writes and
   reads of objects in those PGs work with the series; with
   is_primaryfirst_pg_temp() made to return false, a write to such a PG
   stays stuck until the OSD comes back (more than 10 minutes here).
- Pool migration of a replicated rbd pool to an EC 2+1 pool with
   ec_optimizations, with a krbd image mapped (read_from_replica=balance)
   and a writer (write + read back) and a reader running through the
   migration: 423 writes, 82609 reads, no bad data; 24 migration
   redirects, each resent; the watch moved to the new pool, a resize
   after the migration reached the mapping, and the whole image matches
   the expected content afterwards.  A client without the series is
   refused by the monitors while require_min_compat_client is vampire.
- A client without the series (testing as is) still works against a
   cluster with the stretch_zones osdmap flag and EC pools with
   ec_optimizations and split_reads: the same CephFS and krbd data
   checks pass.
- rmmod of rbd/ceph/libceph after the runs: no KASAN report, no
   "objects remaining" from the libceph slab caches.

Thanks,
Xiubo
