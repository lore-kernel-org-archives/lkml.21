Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870778;
	b=fHOLlfb10oFAbvfuyKn4lU6sbIy9GuZk0fxqH2gEVs/PAO9eIy4IkvFmkYXmoiDkZki9
	 V5OAItncWm3pZg5r+sTOJRoG1DXbkoLCyeoVOhu6TklxWZwcVpfwZr42dtlcZogGryl/U
	 4cYKTSOsg32gTdNT7Y9pA1CNu2ekHy5zJwTX4xDaAfJOuRFLNcE4X4sgYLeDgLNLNz5M+
	 z4XEIYXVlxFZkjSbptF5f+ugd5P44wbOrM41tANw3f2EGXq7OCsuwGX2iJEf8AGzXE9Uw
	 oYUn2Q4yqX4nBwPrHwr0vUi64B8PXYZPO+c3ibrCwmP0+8oKGB1DsUulHe/JvL4TlQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870778;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=TywTenPDN3J1W0PFE6/Yd7R4NZR5RY2GKmZH3CqICBA=;
	b=UWkOeJoIrDv3tiEnr3PiWpm/3YVT1D6pHxRX8RjKanKCpf2s5Os8B5iEd6OFzm9Y5zd7
	 +RNWOzTb4u6CNfZgMC6OikZtvvJu3zAIPdg81DahkEc+bA8Vxnw/gb+3eKkbD5cAwaG5H
	 Vd+LYq/PzrLU2S23JVucmRn61HhviXAJqoBP9bOqY4TOjhsp1TYVaYGuum/fFkBoKeOj+
	 bI+N0IqoZ80EMMZbJ26fQTMS2HaFM07nQOubbpko6tkITJp8+pnAqhn+JvYccqIjjms5y
	 B0kUuB91Z+ONG3pLAADzdqqdgfc+5kAP1bIoUs2b8KgQqqXWzzSR/sYhezmyUhMU9Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JQCEXThG;
	arc=none smtp.remote-ip=95.215.58.91
Received: from mta1.migadu.com (out-91.mta1.migadu.com [95.215.58.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DB1606A698
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08DB1606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JQCEXThG
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TywTenPDN3J1W0PFE6/Yd7R4NZR5RY2GKmZH3CqICBA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796870775; v=1; x=1797475575;
 b=JQCEXThGeVsLkJC3RwGJa8jiiSAWPBVahC761URPAPs/ED6BN/FbYxP1/uN0B27Zr/sRP2QG
 x8wffjexXCOWaYpoMo+y+PqT8f2cs5HlUYBAz/cyIasmrTsLdxuDWpHUafGtxIFgr1yGqZtXGlD
 1+KP7rKZNx5MGZPhhjf9rghE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0c7e93e6afb7a318;
	Thu, 10 Dec 2026 02:46:14 +0000
X-Mizu-Trace-ID: 0c7e93e6afb7a318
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
Subject: Re: [PATCH 4/4] selftests: cgroup: don't report success when socket()
 fails in tcp_client()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210-for-selftests-cgroup-v1-4-b433dc24dcbe@kylinos.cn>
Date: Thu, 10 Dec 2026 10:45:28 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@linux.vnet.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Haifeng Xu <haifeng.xu@shopee.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Hongfu Li <lihongfu@kylinos.cn>
Content-Transfer-Encoding: quoted-printable
Message-Id: <65F09175-3AE9-46F0-A8F9-CD05043402E8@linux.dev>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
 <20261210-for-selftests-cgroup-v1-4-b433dc24dcbe@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 09:25, Hongfu Li <hongfu.li@linux.dev> wrote:
>=20
> From: Hongfu Li <lihongfu@kylinos.cn>
>=20
> getaddrinfo() returns 0 on success, so ret is still 0 (KSFT_PASS) when
> tcp_client() continues with socket(). If socket() then fails, the
> function jumps to free_ainfo and returns that value, so a failed
> connection attempt is reported as KSFT_PASS. test_memcg_sock() then
> trusts the result and calls waitpid() on a server that is still =
blocked
> in accept(), which hangs the test indefinitely.
>=20
> Reset ret to KSFT_FAIL right after getaddrinfo() returns 0, so a
> socket() failure is no longer reported as success.
>=20
> Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for =
socket accounting")
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

