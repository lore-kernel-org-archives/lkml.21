Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815215;
	b=NAxLhXBzPYBiy4kFe7OewSkNVbrscWM/j5nUIyV+yMBo+zTFYhJGYUS8i7Cx3JxQoFpO
	 Vq8yrHr6gAfNmtqMl9A6/+pAJ/QmMuoYeHg3Tw+sUhB2FzkI2NyWTAbmvb3yRFXSwNM41
	 90CdC6rWK49xy9Oti/SlUgyWNMkB7oRPbJ33AnBsZHsgc+bWMAi0Rn1nfFingvigkgIR6
	 ad9sHW6ITu5a5UvxnnEgQ+NN3AxzAtIOCnAQC4scC+qnAsMuUc0X1zlg6pU3huCtLezh8
	 iIr7atHyHl5cE1O12jQTjVRg4ahjCQ1hKAMht8VvTfebk2XN779oG97fvm+idk9yhrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NZrIMilvt/LFgMunzNAEnrE9h2S8JU1e300uLuWFBNk=;
	b=l2jlJrPcw+fOHDhN7OCFLmjQhLNnG0QzdJaQdCHauDOVyNRp2AZPUk5S/P5EM/t8KqVq
	 JYL0yhHomM6Pn38dHByGKToMY4p5Jy1m4e4OWjpsxbTigcuVeyDpFs+cD1h60RcpdTeSD
	 isASx9TFzHErOkBbNRSzTxFuZzeJqqc80cgJzbAzSzdFDH+Gitd2SaVSAnopep/JyccRl
	 2O0EdRnmEBZtnz2W8ckQmLlN8mdvy1RXTKGwUxEY7Ox2NMPNQpQ+jp4xgSrUohcmPTU8K
	 t9ykJAHiOgzXAd2CVMJ4iKxvEpqvlsR5Lc0JJn9MYCZB7FrJ9gNecdyt5urDd1swuFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=m4OD1vpi;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4082606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4082606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=m4OD1vpi
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55995a9ca3so495882166b.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797815213; x=1798420013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NZrIMilvt/LFgMunzNAEnrE9h2S8JU1e300uLuWFBNk=;
        b=m4OD1vpi6reAeLktpg+BW6ViiCyV/qzkpMHHLQOUR5JFhvYtjCkaY00Hk2SGVHRm1e
         F/M2kYhAJFvMlZhW++b4/gA7bZ7cpq8+5RfDm4mgVcxvMLi4ulLsxRd58IPYBRRFpWDr
         SEFH/v7DErdlO3I4XkSzBW8mYIipj4iuTYSL9vJgTP4u8dKIjEzthfT+i6YNZ5PP+EoZ
         yXK/oO6giTkEPNIKa71z3ulHZ98M7f/aDbdvQGiOUx4pfSAERRxQyrZpmzInxNLgLOvw
         W6lzuRQyhqssU7ouCXrCOmn+GmjX3jO7dtPHqi6RiGYL7jiBlKwRQ5XoxZrFPJKGBQHd
         gFWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815213; x=1798420013;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZrIMilvt/LFgMunzNAEnrE9h2S8JU1e300uLuWFBNk=;
        b=M0EMff/nKLp5ycnZeHrikoexVZtm+uhkYvY0MBVEBLBSn83pGMCjYC2r1XLXPgDmL+
         D/Sr+AItsqvB0VqbZ6QJH7OxZ5KkB+Jx1wDv/r0DMPEumWTDAQudVL7KTWGShEgrj26X
         RroM0sDqtL9zrTVEjRghhFa91+uNvu2tPexOubeIa8Aw4GmqUaGQclQ7pnNhV1vTNsro
         X5PaNlvuiIjHPv4JELffOTJIswgnLeZX7Tlsrso6meSq6bI7N8AT9CoUl1iX5tzCvOLD
         acTimosKo2qQEgWrmaPQ3rulkinAdEPL9k5HrkNtVaZZnAVx8WNU3FnvESAeABn3VRrp
         G13w==
X-Forwarded-Encrypted: i=1; AL+hErFwT0HyrQTIx3rwdyWwjiIfL2IrohgV7tkqjx5ss2u8NVqbW7fQopGPUflBYvuOqGi/T7KrdqmJsdiQaLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGUhFwtKE+yOHgKZuo/BfnFi6/sMDcKVIt3C9bhHFBYB3sRxyt
	MViuxfbQZvdzRbAuiYEnd3Lax9oRkpzB1wuyCwdTkoPjq/F9ltViMTuy7A1JE1aY4ng=
X-Gm-Gg: AZFdTZe39p2z9lnXM489Z4RuXdaiwTTB7G4dLRCS/4feylfwhLnVAd7ifcSbpkI/Yux
	HWHYlLT1K8udFv2OAwloLluG/EKpQ6quArUj0LUzwgBqkSPh/cP+iFgIIgo2M06bDPEDwyiy7Vb
	hmMXPONjhCUvrbvmQd6mrqunQZrrPaUsLj1+/W3I+f45kw1PIl87iS/veU2vVs1NvXOUCkWa2iJ
	2VEiddPk5+EDVk/lOS1UpA4IMetMTrsNeErFyG4LU2SgU4ZFBqCaRbr9K2rudsQYm84lze4M36S
	4UfXY6+r4rmceaIpPKA9+WJlAhMtkCwfUemXWa4R0u6KAaGWiNLg9nL45vIDYx8KeT28fHe+qgS
	lYfaYQjHYR6ZvNUJEPqcpz67qjUWH1+HFtMxX6QLWl5Hj1FX8kT3H+pkcWXZReZg8EuQAE9rRZM
	fcoQFdiDBrTAig+NGrkIzM0A5e8sKQW/vE7NJAlHGtFRqurOkHUlTOPNJokakTMmUlBO5A1X0yI
	AOuB3nknIcQNTqnoKghdh+GYAbh5bD+O8skSzFjt8JLybf9eYHJ7fRj9nvNV4qlkH1sMl0mLnzf
	89N8+m0HNJWySmAEoY64bxxmxfI6JG6f8BtO7+8FHMRR+rvBX/EJo42IH//ZZCexlAkdjVdidEq
	0gu5dKeUMf2w8D9ness3zIel7JEz6PkzI/zFQEvfaCi+VJ9yYFP/dR9RNOMwdGCJkJkCtwL3FBH
	eAUGz7vng=
X-Received: by 2002:a17:907:6093:b0:c56:c70a:7fc3 with SMTP id a640c23a62f3a-c599c65525dmr306416566b.15.1797815212615;
        Sun, 20 Dec 2026 17:06:52 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264330sm3892888b3a.32.2026.12.20.17.06.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 17:06:51 -0800 (PST)
Message-ID: <e246ff43-7c70-47f3-8a4c-d3a8fe7eb02a@clyso.com>
Date: Mon, 21 Dec 2026 02:06:47 +0100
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
Subject: Re: [PATCH] libceph: allocate osd_primary_affinity before updating
 osdmap
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261219213053.21970-1-davemadmaxxx@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261219213053.21970-1-davemadmaxxx@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Sat, Dec 19, 2026 at 09:30:53PM +0000, David Maximiliano Hermitte wrote:
 > In osdmap_set_max_osd(), if map->osd_primary_affinity is non-NULL and the
 > kvmalloc() for the resized affinity array fails, the function returns
 > -ENOMEM after having already freed and replaced map->osd_state,
 > map->osd_weight, and map->osd_addr with arrays of size max, without
 > updating map->max_osd.
[...]
 > Found by static analysis; compile-tested only.

Hi David,

Thanks, the analysis is right and the fix works.  I reproduced the
problem and tested the patch on top of ceph-client testing
(52117d176e39; it applies with a 13 line offset), with a KASAN kernel and
a vstart cluster (2 OSDs, kernel CephFS mount).  A test-only module
parameter failed the osd_primary_affinity kvmalloc() in
osdmap_set_max_osd() once:

- Shrink: osd.1 primary-affinity 0.5, "ceph osd setmaxosd 16", then
   "ceph osd setmaxosd 2" with the failure injected.  Without the patch
   the incremental fails with -ENOMEM ("corrupt inc osdmap (-12)") and the
   live map keeps max_osd 16 with 2-entry state/weight/addr arrays.
   Reading the osdmap debugfs file then prints garbage for osd2..osd15 and
   KASAN reports slab-out-of-bounds (and some slab-use-after-free) reads:

     BUG: KASAN: slab-out-of-bounds in osdmap_show+0xfc2/0x1180 [libceph]
     Read of size 4 at addr ffff8881079b0748 by task head/52450
     ...
     Allocated by task 48468:
      __kvmalloc_node_noprof+0x31e/0xa30
      osdmap_set_max_osd+0x115/0x644 [libceph]
      osdmap_apply_incremental.cold+0x3ea/0x560 [libceph]
      handle_one_map+0x235/0x8f0 [libceph]

   With the patch the same failure leaves the map untouched (max_osd 16,
   all arrays of 16 entries, affinity values kept), no KASAN report, and
   the client applies the epoch on the next map it receives.
- Grow (2 -> 16) with the failure injected, and grow/shrink without any
   failure, with and without an affinity array in the map: the map is
   consistent, existing affinity values are kept, new slots get the
   default affinity, I/O works, no KASAN report.  Without an affinity
   array the new allocation is never attempted.

The early return goes back to 2cfa34f2d67a ("libceph: primary_affinity
infrastructure"), but there the arrays were resized with krealloc(),
which hands back the same buffer when shrinking, so the old entries
stayed valid.  The arrays really became smaller, and readers bounded by
the old max_osd started to run past them, when they were switched to
allocate + copy + free, so I think this wants:

Fixes: cf73d882cc51 ("libceph: use ceph_kvmalloc() for osdmap arrays")

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
