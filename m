Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054139;
	b=PGIGzzATBeFuyMKPJEGd8bVF1Pcbf2Z69WGSARbW/Sy8rkaLEsbno69nIGSBLvuikX5E
	 9Ct28/+bt+dhOHsFuPN5EvofJihd9esE0B76Lqc/hDUDMXW5t/Tc+njQ/z17JPlCVsP8W
	 k9+aja2lEpa6exH8DDHWxRELyLYcKzwdUl2GU4o9XXi5Yd1ohhYQEx5ZprOfCy39l35vs
	 bNPf7aqTRdg4WGQ337uonsdiOTqTOVUqgEgdRtnSGxkYylTtM/5qlw0OgbNz8RKBRfg0H
	 BCD3/sn0ep77DQdLw85ndYTFQOp52D3gVq161EEcKikWADjxKwgNvH9gcALEUoIW9hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054139;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BhZ/T4FVSc2dTjTR8PgOsOvEjDJOcTwicbX4s1IhNFk=;
	b=dh4JUYRV+sTQm6ZEYSNVUq6k7okB+6D6wNlMdTLhtxZaaJt+9DazdLUy1uGC6nWrciB2
	 5yv4CmNwDD9zGfGH7PAPvovIqLY6w4tXBt69JSej0Jnp9+avAEEO8sItMAM4vwzNHRWCA
	 5KFBlZkvB7/63IwGxVNx0q5iKhAJczLLqiJA24rbhDHqktqvJZFbS4gqa5JwADN88PcR8
	 k0ZckTJ17sFgIWWiK2iLXUXhppt/MRgvP4XUmoP6hnCucI/OGzGMrYNXIO6jAO3EdERZH
	 sb0v7820j5jcYj0MBjcB4YKMGNjHfMVyqSiw1qTnuprxjEORHp8iNpMs9vNdjgY1/QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SMdYeR9x;
	arc=none smtp.remote-ip=91.218.175.253
Received: from out-253.mta0.migadu.com (out-253.mta0.migadu.com [91.218.175.253])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C958B606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C958B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SMdYeR9x
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=r2s5voARZ1sMLsyuNJARCA7dP+ARZD0Y9pw4n9XEpXQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798054137; v=1; x=1798658937;
 b=SMdYeR9xsBGN9od0Wq9weK3XqPWcqmaN62Ssey+CQxQJEpX1FyQKYK7k2VL5dHvqpnZ6LQj1
 A1zY10hslqXBa9iAo1Slza214HnlS/Nf0XlxsnIprXHh8GDdjpoldltJUG8mMgtgvW5Ncr4+rDA
 G9lPL388BL+nWvemisK71op8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 17afbedab8484dcf;
	Wed, 23 Dec 2026 19:28:56 +0000
X-Mizu-Trace-ID: 17afbedab8484dcf
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 19:28:52 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: bradley.morgan@linux.dev
CC: chleroy@kernel.org, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
 stable@vger.kernel.org
Subject: Re: [PATCH 0/2] powerpc/64: Fix some snafus in head_64.S
In-Reply-To: <20261120172949.3494131-1-bradley.morgan@linux.dev>
Message-ID: <E542A928-7B75-4DAF-800F-92DDCF25D82B@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 20 November 2026 17:29:47 GMT, Bradley Morgan <bradley.morgan@linux.dev>
wrote:
>While reading through head_64.S, I noticed two bugs in early
>secondary processor startup.
>
>The first patch fixes a register mismatch on Book3E where the
>secondary thread entry point was loaded into r5 instead of r4
>when thread switching is required, which jumps to data and
>traps immediately.
>
>The second patch fixes non SMP kernels where secondary processors
>jump to kexec_wait without copying their physical CPU ID into r3,
>leaving the next kernel with garbage during kexec.
>
>Tested on ppc64.
>
>Bradley Morgan (2):
>  powerpc/64e: Pass entry point in r4 to book3e_start_thread()
>  powerpc/64: Set r3 to physical CPU ID before kexec_wait on !SMP

ping on this.

>
> arch/powerpc/kernel/head_64.S | 3 ++-
> 1 file changed, 2 insertions(+), 1 deletion(-)
>
>

--- Thanks!
