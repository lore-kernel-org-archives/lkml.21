Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796012372;
	b=DEIdDVnn4FwUQKp72MdzhBqV1DL+zPNnCDAs/aR+kbjVdDMAKI6TpJhBg/34nKOc5j26
	 ncH/Ya6Ts+1hkizjdtA4XGPYbvhqToe34mBfvZAF2W0BGeDxSARcZw36ri/531WTnBKwt
	 YU5lQrfBcvBUKb2JATdzrovR+w5UaL2kqNlfRXdP7Okyxg0BEZLF11f0qJiS3Pf4Jf+4B
	 rjTYGvbcGNOlz2ZxA5GSIeQqDSGelF7fDRnsKhMY0LjD/W9SWvJZW+W7ZWwsE62pauyAF
	 HtknFSeRHfo4xlmT+mZQhanQfSdgY0xhoNtK/ahMSFN3SWCOnrnlDkeWpUvLLDkShcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=oH+n4oNzQCoXCabZPzPTgo2oqxd+7c8xquc017bAMVM=;
	b=FPXufVg2XyjczKjViJeUof+coyO3x4yOODEGM6H8bbMBZMo7uGl4baIXhmhv3enOnT3J
	 CudvEbTUZ7hCbgmJBkTFreAY4b688gGrtETLYexLWnH0e/JCJap3IwtTgVA2BNhJ991/n
	 OPkLAIs2Vmvjm+ngVwVag4X8LW5aYvY5j8R0QQyhRa+9CYY7yEvFlvCPI4IVFj2zOX7+0
	 A95bocSaNHMorzScYRK73bl3wZPHC45bekJxOy4xyWa3otlR20Hi5scF91tiLuEvM1JhB
	 5r1SBlit7x2NtZoV916ENLyyt93RTFHX1GhocpemZOL0aZl3lx/0nd9ddc/8uWq8URA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZtoV8zwY;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0116C606A333
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0116C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZtoV8zwY
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b502b9b702so114159357b3.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796012371; x=1796617171; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oH+n4oNzQCoXCabZPzPTgo2oqxd+7c8xquc017bAMVM=;
        b=ZtoV8zwYFm+0kQfJoWu9KRF4tLLDfpfE8cIlilPfRPvSKTArh/kwOfSWqtildAtxU0
         F7h32Tys4DxPqNr1Xoft9wkBCJRr6HtdVpnMbxqUwwJTd0bDDIwVcLqnHX9T2QgOOq0k
         dEUGQZtbDB+Xln9NhCSU9mQkxZyR6YkRTSnXk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012371; x=1796617171;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oH+n4oNzQCoXCabZPzPTgo2oqxd+7c8xquc017bAMVM=;
        b=gGdHDkU1AEpIk8A1vkN56Y22V4D2ekjbXvuCj/nk8pqsb8FJuwYSmpt0IoTFoQA1Ar
         my9Am64xi174wsulcwoYXIYSpD2Aw3onK01oxpBFSnmLG1ItmwJZlAuMkdRk/De6T5N+
         QwwHD48WGnWNV2Yo2vRmHVpqfHiSSqwXifhseMcbZ3+c8JH0d3NNJX1ml3b62o9R+5AQ
         1hlFNLihV1Zrstl7TXiMf6PoMfVt02X2wV4WKRhH6dEJ10Yujn2OaLt+98Iz5vQ4S634
         O90Svz+smVdnwzR5EJ2oiuYn40bOcprhD38QLGhp/28FtXpJiWW0rrWoljGNKrdSqJQf
         i1Nw==
X-Forwarded-Encrypted: i=1; AL+hErGjkt/+pQ1Ad5vkJd2dp3G2e7mTunx+2VLAjsNQfdT1J/8Nc5/mt/K4DcgdCO8fryV4l0IlV2t6yE5585A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SU2gJkV1VDkMowwzV4RmAPVRXnrVihF09eAeWfJVk2Lq+HdA6
	Yc5Wvriwmwx6V+KFPnp/yREr0AkMRoYWuiCjngJVlI6BmrPfx7mStD0S7DF1qY0Pwx4WcMBXVyi
	ZUH9AMmpkO11SpCY=
X-Gm-Gg: AZFdTZciTnGPpWm+skig2FSJOR7IXSH8PwABh/+dUlcJwvq2m3Vz4xZeYDydZ/+W4CY
	LXX9PLWd4200Evt3HeLyvrNSJmSp9wRDzTYX6RZDctIaplkFqyVOmQIiiTrhOsA95KmeTziLwgT
	iLLyCgA9IxRqqxN9iGteyMJit0tTbU8qHvtcEAKu4Ie52qwva3swQMwAX5dy2ydrU5Ip5nBCdKG
	aw7jOlI05kp7iqUo/KQRJjWjOZ7wknc1lnKhme+gCj7CXXDkvZZ7NoIMmyL8d427ZK+utP/eLsE
	hAoqmtg/c7OXtYI6RzTMpsWC8j79fAtj/8ypKghI58IgYVxuhfhVjaHx3k0HSStsPJsdH0oOfaD
	G/dTVyUTAws3/m5GZj4Lwqrla3Reij3lqA86f/aJDL/jR1AMjm4hqSpttfkzuoOASmth6p6+7ey
	JDSnkXB9zz5bFQ+3ggKHiBMPkKx21UQ0bhdkCr95sRHJfUTfZCHyEjwNNcSEk+/yHNylFRHRauI
	AsxIVtY7sElTkVsLeJneZzn+4WqtSrXA3uSIjlLpf970PAb+u2ZMqKBsndBnZCtpr4iJK/Co8og
	8I9VVSTDD/xa/wi4bscRkqdrMizkPPR9GwT+yXJkpzPLPoStbQKPk45OJ6AtQ2zbgA3LuxD6hjJ
	NRA7kyk5QQaDhe3I7ZZZxQws0BZ9/uAcNF/GTmBrSyr96s8EGRoi1JWdFmObQCpcf+p4EtghM6e
	uczuQMrZHUb09Y9ez+HmC8zoBF97t66tBiQIFHYKfYkUEVndujv7bdI6r93FzmjFydNVt2UDuIh
	vIC9JSRnsLeChLwL4pQjIo=
X-Received: by 2002:a53:ac90:0:b0:67b:f57b:e83f with SMTP id 956f58d0204a3-67df447f272mr11691302d50.84.1796012370912;
        Sun, 29 Nov 2026 20:19:30 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e7c416511sm2788116d50.6.2026.11.29.20.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:19:29 -0800 (PST)
Date: Sun, 29 Nov 2026 20:19:27 -0800
Message-ID: <938471ed890adef632dba597bbbfb22f070b85e2.1796006500.git.chris@chrisdown.name>
In-Reply-To: <cover.1796006500.git.chris@chrisdown.name>
References: <cover.1796006500.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] kho: count bootmem in CmaTotal
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

/proc/meminfo shows totalcma_pages as CmaTotal, but cma_new_area(),
cma_drop_area() and cma_activate_area() only update it for their own
areas. As such, bootmem is never in CmaTotal. Bootmem pageblocks are
MIGRATE_CMA though, so their free pages are in CmaFree, and without any
other CMA areas CmaFree ends up larger than CmaTotal. For example, with
4 GiB over two nodes and kho_bootmem=32M,512M,256M, which is 1056 MiB of
bootmem:

                 cold boot   after KHO kexec
    CmaTotal          0 kB              0 kB
    CmaFree     1070844 kB         998984 kB

Let's add bootmem to totalcma_pages wherever kho_init() adds it to
zone->cma_pages, that is, after init_cma_reserved_pageblock() on a cold
boot, and in kho_account_incoming_bootmem() on a KHO boot. This happens
long after mem_init_print_info(), so the "Memory:" boot line doesn't
change.

With this applied, CmaTotal has bootmem accounted correctly after both
boots:

                 cold boot   after KHO kexec
    CmaTotal    1081344 kB        1081344 kB
    CmaFree     1063116 kB         983884 kB

Fixes: 3dc92c311498 ("kexec: add Kexec HandOver (KHO) generation helpers")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index ac9f101b00b8..15fb892a4412 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1890,6 +1890,7 @@ static void __init kho_account_incoming_bootmem(void)
 				continue;
 
 			page_zone(page)->cma_pages += pageblock_nr_pages;
+			totalcma_pages += pageblock_nr_pages;
 		}
 	}
 }
@@ -1949,6 +1950,7 @@ static __init int kho_init(void)
 		for (pfn = base_pfn; pfn < base_pfn + count;
 		     pfn += pageblock_nr_pages)
 			init_cma_reserved_pageblock(pfn_to_page(pfn));
+		totalcma_pages += count;
 	}
 
 	WARN_ON_ONCE(kho_debugfs_blob_add(&kho_out.dbg, "fdt",
-- 
2.56.1

