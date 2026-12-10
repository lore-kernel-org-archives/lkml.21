Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878223;
	b=2YXzpjoVRWfEqtfPU+E2L//XOxD8SN43CDRcGdkuEBOPT2nuUG+UHyEViZaSNeTv/u1b
	 4lcWATXFZSRmPWcny8tIzb9iR15gyJ3H6JxsiHNTiOTInr3RaW4HsW7H7kPuVENVB+X7U
	 IL8Z3YCqUokqzT/1odcawB7bCMFYdPHtMIkmFFgdpoVwwiI+y6Q3VLBbi5UniD7tqShfX
	 m9c8Z90P4jVhNzdQ8lgSrySE6bSJjUVeeFUuKf3H7VP0q792IzfuhEJ/sECfhyX3sq+U6
	 x7ZKVPFrT8BT8ZFR1X0sNa1XZ5XNRNID/359PKdG2OUM1Tyb1cDDp8nJBv70wHCKioA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=w7qKkrbNmZleU+vVwsa8CMxK/6lLaFDc3NeqiqRAdQgsvRLDTRz82HE2qMx9VbBn8df1
	 0rDOE++V0OaRGXNHysV7+G3ciKEhs3w7myqTkc3a9TJw3i4mU3XaEgpw/mCHU8CTxbK/7
	 D/R/CP9ecnNdcjlikF7dY0UjXNJWJiqLGfm9IpeI9cWJEwfIiJPvGEth2uB480oNcjgUn
	 EbzWYe+A/M15MsbkYAOAWVGYG8Tyla+4rilCRkt5Uopg5VhIJU7Vm0qMptHIq5RGioeYV
	 Vf16Gs7Nm8bEJLxSPYoHbTfVfapy+kId0fs1zqoXjODhcfI64jhGUvpm/JyQ/1iYGlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AQzXnGc6;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3F5606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E3F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AQzXnGc6
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-679a2b5fe87so1548095d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878222; x=1797483022; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=AQzXnGc6qHM/vIdmvHy4rIbhtnBVPu+QxaGbKFsN9If3+qy1KgYN32IRNLxVqrVKCd
         /dvX58vMa3d0sU+5Xd/92ECrcG27VJTII64QXRpJhMrsUFTT36ID3YKC86HGD3sA6tw0
         qk61lkLrpif6dfljogwe/NyRgc8TKZeONt2ss=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878222; x=1797483022;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=0oJ42YfzKeYcbAKr5/si/XjkJOKFO1+Nx8W/NfzXgYDRzJjGXmmuuQgdfdcivIYWBr
         lH2VtIPeV0wZW+xFFpFo3Z4JA2CoGzeKby5q02+8ggEOkPG7F4H8BpLeeBkT+OZjDZ4C
         9PFB491mbM+dcCbZfmC2a+bgP0mvsFAoQgBAX+Pcq05AySjuyXbtZbGMvZeQk5Fq2syC
         OBrBcV3vpeZ/xGObldBcy5terNtItpvLx8BMUmlslVx+VRx5T/duGELkdOJZyOr3PpsK
         GlH6qnZrfEqnj4zsmkctZ8Bs/cj2WNYob3wGGNsZ/VdoyAM7d6GGaiP5jqrjKpZxTyTx
         KQww==
X-Forwarded-Encrypted: i=1; AL+hErHdf8IuRG8wiTOiXBSvKNaJLzvFXkffBwvgM6YOb0V70+WIRQoWNYQOTfr1Poc3Tn36DsB4318gSj0NPlU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uJKjJOiRsCKv/+XfTw1M+bis4qmhRUOirEC2zmbcD09LVx0cC
	i5eUGFqB2CqdDH82czHb9qo3IZxEms2qC7Iwmdp2bRnFWj+JSHde7Iae2zz9oY1a9/Y=
X-Gm-Gg: AZFdTZfZKF5GyQ+ClS4n+MhOB+06MQSapkhjZ5ekGDbhUhPbPp8QWrIYRTUz2+edj4C
	GOalrkbH9UX5kUBbY9B0Zp9NRpv7rH8Gdgx1pl3EDIbW7h6qpnFdawAEKhz6jv1LwFpLSte/TLW
	bLIsfpSzb9G+4/dPyzD2DrbfLTLZAEWwuMmVeu/kyl4aynWkX19+yMGa2+S06Ky1aflLdUFL0kd
	KtaPyLNdmQdBC4hkUPXR8vEZz047aFc5h2t0+hlxdXKtTBEd8jMQclb10e1rK7nM+0LdI6xal3p
	fG2X32ZgGMeHaUH2+B8tAib8FclVUGFhDkL1qFyYz3YgPthOjmlX02/MzMnDOeRDUYM6R90s+GW
	LSSr2Na9l7jpbEz0/tkujxzLGRN2J3lF/LKiJ1DDbGfqNuxOK5vDu13Z2nACrtjLAvq7QMbyDo4
	iVI50ZtONKHQOD4b0EobLaB6KB164irh7vaUv5KLvUDliK8tbJurIywaDb9jgLeU5auVka/0MTH
	YqdZgsWDAOk7QvW49z1oaMKE7gUZOdQtBl8Jo5lc0tDH1PGHdxHx/bT0xQixDLSUO/AqvEH9KQx
	Z2JuFVtO2Yyc2stcr48p3syRPdmhY+WYsmSv7XTyq6qyLn89NjRASqUS4Ct3G8QWT9uj056xkJq
	lHy0lltnGgWj5b3olsVqGJuX4xf6FWFAW08ckdndlyolIkAiaWVkUW5reaVTYJMS8lvct9hxFU0
	te/L1xp/zSo/cESpQdfrzBkY70JQ6F+3LoQRt0SJtu2xn1EA9AFRPFUy9RonixOj7sCv2RoqPmL
	O/MUgmwXzZDGsAJ4nA=
X-Received: by 2002:a05:690e:1209:b0:674:981:a937 with SMTP id 956f58d0204a3-6802db0ff70mr1816662d50.121.1796878221711;
        Wed, 09 Dec 2026 20:50:21 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6e3esm2377471d50.6.2026.12.09.20.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:20 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:17 -0500
From: Chris Down <chris@chrisdown.name>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org,
 joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
 ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org,
 yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com
Subject: Re: [PATCH v6 7/8] mm: use BIT() for change_protection() flags
In-Reply-To: <20261210022805.3519876-8-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-8-gourry@gourry.net>
Message-ID: <axoviVXt7sRPfeEk@chrisdown.name>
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

Reviewed-by: Chris Down <chris@chrisdown.name>
