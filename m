Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489214;
	b=U8nSzbkN8vRHjjPhpyA721h926jvpiunOncPJUYwcl0KDW0zOFZJR6nQB8wxQdr9M5ob
	 /Nz1kC6Qbe4upydUJIbUzYvVH5sFAHrXdZdCzLi3tXMvrTQGhbmRjc4pd0BsxKdsMrSRl
	 aPnACzFu7a65z7zgysgsO5dePckfWMmK/A+/kUmZQLc6apN1VaahC5Cj1ly4mdojXDxbo
	 CbR0W4Lul71oxr90EfGwcKrNjlxwsVeirx5a2bSyry2qQr+Iwg7lkXc1yAyyaICB4VE6N
	 YGnayjH8OjieP5Q5INduZ0lf/uVUEy5iQBO5d2enRRahknkA2MSxabTV2yxO3Tfc/hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489214;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=hYPRkA8HLvbRkOAlUX/vqca7vhTMEs+r5YzNfiiLrX4=;
	b=MrWzRZIbeHVvIv0ewF1jJasdZBfuJ1LH8gyslkP9o1ITc7lkTS35fgmpaH/m07zkuJtZ
	 gIhXtE2nAL74j2HOLR2V0fwsp4yZBeouBnJUzSvAPQuHf08Y5Y4YtDj4bu+S80XzR0ArS
	 W3ByVo9Ce7bqoYPZayY5vhJWKUsJ17emUdg4immcVCj76DIfc38Ddtmw+m6De9jsZMU46
	 l1mk8hc84GLTVS382NKLDyNtemzqVh5oxUC9YQI5J8KYq6aPaU1JAnbzhbpaEvCCqiUEX
	 pimSMOpZF+KZLVjt/An5vNRacfPC41xZR+AYT/xe1ElQavPDtIQFLpurSn+1BlQspCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wwHhvNgk;
	arc=none smtp.remote-ip=91.218.175.39
Received: from mta0.migadu.com (out-39.mta0.migadu.com [91.218.175.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F544606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F544606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wwHhvNgk
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hYPRkA8HLvbRkOAlUX/vqca7vhTMEs+r5YzNfiiLrX4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797489212; v=1; x=1798094012;
 b=wwHhvNgktwvawlERPhkOogtlhDMiO8FYWII+DSQfDzsvwigLh1gjbdHAzHp7hcM19v4CTm4G
 uedQZUb+eNPuwS4ffXegeYcXewg7j2CO/AC8tQraO4Vhu79q9vDTfaBusHDk5urjShHfGghcstc
 jSRPCpWffLczLnxLhX9wGtV8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d4f48469634382fa;
	Thu, 17 Dec 2026 06:33:30 +0000
X-Mizu-Trace-ID: d4f48469634382fa
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/3] dax/bus: Fix dev_dax range leak when device_add fails
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <fddbf8459a1a0fe30522b478c008cbebad979624.1797170921.git.ritesh.list@gmail.com>
Date: Thu, 17 Dec 2026 14:33:16 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 nvdimm@lists.linux.dev,
 linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 linuxppc-dev@lists.ozlabs.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <52BF283D-AA5E-4AF0-BAB8-6D73F3BBDC39@linux.dev>
References: <cover.1797170921.git.ritesh.list@gmail.com>
 <fddbf8459a1a0fe30522b478c008cbebad979624.1797170921.git.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 13, 2026, at 23:07, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> When device_add fails, we never release the ranges which are allocated
> by alloc_dev_dax_range(). dev_dax_release() frees the id, the pgmap =
and
> dev_dax, but not the ranges.
>=20
> So let's explicitly call free_dev_dax_ranges() when device_add() =
fails.
>=20
> Fixes: 6268d7da4d19 ("device-dax: Fix range release")
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

