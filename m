Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008449;
	b=BI0GaR74Oq3O2DBAc/na3jaMELOW5qVTAnThWBVgx0m0FXCtck5HxWHT/kK7jRhNU/hc
	 teKwGj2Fesg+n9w0aS7uZBjc5XGhWaNLGl6PGMEC/peFHAOZdPV+mYKWPsnWybl7SOuDX
	 Em6azpixEcE5riEIX8TkBTC7l4R8Ge35U6+Ekl+89eOf4R9KoJwfMdxpW9uBXNoEwlVkS
	 4B9QJwjVFBcS8fYxc3MvWTMsiosZFY+juUsbMxAVypPngHSbRVS868lapoca27J6VpG3Q
	 yc64XEBEOjQrKvRPeBRggenipN/CZIyGn/iweFH0U32b6IfH7HduoCMMLoCxIuuBWsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008449;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=fjkHZS3QbxDGpqDL293KjZ2L6oAnDOohYvQG1ehy/pU=;
	b=BFL0p/NcVMUBfw+sKmA4c/Bl5Ad0P8hGilBaakkny8KT5n0ohPiezJGfr6UC4pS/lNPg
	 8eaN+vuM8kkGD7PskBkVjwvuIFfTjpBUYrKFOJdrHC5fjWCi4atMXbRAyzFSfEG5IJnVJ
	 yumzBVz13q9INbWB5DE+D5Z3sP6eFPWzNr2SKNmvkyggOG1MmzOJAuwqwxrcg9TuMJKUX
	 8n53Xj3oP3pWSUvk44zvEhRJthCxEWvapAP2CqQwTj99D2qQW3ieMgDdjfESkZSnNAR2T
	 BmgEyle57xi3oHcgB2B/zBfi7qvTub3vTfiGk4AVZwdlJjqjbclf3bHPLBHMJ2wGwVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6z+Y4qS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815C9606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6z+Y4qS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DFE51F000D9;
	Wed, 23 Dec 2026 06:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798008449;
	bh=fjkHZS3QbxDGpqDL293KjZ2L6oAnDOohYvQG1ehy/pU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=h6z+Y4qSgyajlNqxXBcDprKE0PFlx4Jr6czvnBK3CAG7jYJKb7rFidxksC+F9D+lh
	 PofvtjtE9RHUJyu+GNMHhbVzyrFTu7rx0YbS4/C2isi7iUWriLkU+C7oUPiAVoGMxp
	 4J0NRNf0k11SfYmk4XJwmyDN4LR6io6Fi6mbLQRGV8uFzAyOsgixnCIETtzdhT+z40
	 Zun91fdIJSfNjJHBD+zXjm1AevIosTXIrRBDijeG+LtgkkRK2KcUiRpPAW28i8ahQA
	 ENtusUSjJ29uSmZPmNeclumDSSx68C0jup1dhY3I5wYft80HP8D3UFsy3q/HN2RZDI
	 u2SCiLpVAl3Cg==
Message-ID: <7e140d61-0931-4332-bfd2-4e6aac83a12f@kernel.org>
Date: Wed, 23 Dec 2026 07:47:21 +0100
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
Subject: Re: [PATCH 1/2] powerpc/io: Use machine word accesses in the I/O
 block operations
To: =?UTF-8?B?VHJ1bmcgTMOq?= <8@tle.id.au>, Arnd Bergmann <arnd@arndb.de>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 Ritesh Harjani <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Segher Boessenkool <segher@kernel.crashing.org>,
 Julian Vetter <julian@outer-limits.org>,
 Madalin Bucur <madalin.bucur@nxp.com>,
 Sean Anderson <sean.anderson@linux.dev>,
 Andrew Donnellan <andrew+kernel@donnellan.id.au>
References: <f32dbfd8-f1f2-4f79-96c8-c68cb56f3420@app.fastmail.com>
 <20261222221417.35206-1-8@tle.id.au>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261222221417.35206-1-8@tle.id.au>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 22/12/2026 à 23:14, Trung Lê a écrit :
> On Tue, Dec 22, 2026, Arnd Bergmann wrote:
>> On Tue, Dec 22, 2026, at 20:44, Christophe Leroy (CS GROUP) wrote:
>>> According to kernel documentation, memcpy_fromio() are guarantied to
>>> copy data in order, see
>>> https://www.kernel.org/doc/html/latest/driver-api/device-io.html
>>>
>>> So, unless we can make sure that this function is only used with guarded
>>> memory, the eieio is needed to ensure ordering, no ?
>>
>> - using ioremap() and memcpy_{from,to}io(), you get guarded (powerpc)
>>    or device (arm) memory and the accesses are strictly ordered
>>    internally and no write-combining or prefetching.
>> - using ioremap_wc(), you get a non-guarded (powerpc) or normal
>>    uncached (arm) mapping, and you get the write-combining you
>>    asked for.
> 
> Thanks both. If I put the two together, what is left open is one
> question about the architecture, which I cannot answer: on powerpc, are
> accesses to a guarded mapping made in program order without an eieio
> between them?

MPC885 reference manual, §5.2.5.2.1
eieio Behavior:

   The purpose of eieio is to prevent loads and stores from executing 
speculatively when appropriate. This might be desirable for a FIFO, 
where performing a read or write changes the FIFO's data. This should 
not be done unless it is certain that the instruction will be completed 
and not cancelled.
   The same function as eieio can be accomplished by defining a memory 
space as having the guarded attribute in the MMU, in which case, the 
eieio instruction is redundant.
   However, eieio could be useful in the rare event that a region where 
speculative accesses are not allowed lies in the middle of a non-guarded 
page.

> 
> If they are, the eieio in _memcpy_fromio() is not needed for ioremap().

So the above anwers your question, accesses to a guarded mapping don't 
need eieio


> For ioremap_wc() the order is not promised, and as I read the
> description of eieio it would not give one there anyway, since it
> orders loads and stores to storage that is caching inhibited and
> guarded. Then patch 2 is right.

Don't understand your reasoning. Above it is said:

   eieio could be useful in the rare event that a region where 
speculative accesses are not allowed lies in the middle of a non-guarded 
page

> 
> If they are not, patch 2 is wrong, and _memcpy_toio() and _memset_io()
> have the same problem today: they have no eieio between their stores,
> only the mb() at each end.

Which is correct I think, because you want ordered access only when 
writing to a guarded mapping not when writing to a write-combine mapping.

The question is, do we want ordered reads when reading a write-combine 
mapping. If yes, then eieio is needed for reads.

Best solution in that case would probably be to have two versions of 
_memcpy_fromio(), one without the eieio for guarded mappings and one 
with eieio for non-guarded mappings.

> 
> One data point, for what it is worth: the eieio after each read costs
> the same on an ioremap() and an ioremap_wc() mapping of the same BAR.

That makes sense.

> 
> So that patch 1 does not wait for this, I will send it alone as v2. It
> keeps every barrier the code has now, the eieio after each read
> included, and only changes the access width. v2 also fixes a problem I
> found in v1: a block that starts or ends half way through a 64-bit word
> was accessed in single bytes there, where the current code uses a
> 4-byte access. I will send patch 2 again, on its own, if the answer to
> the question above is that the eieio can go.
> 
> Christophe, about twi/isync: understood, thanks. It is the sync in
> front of the access that I meant.

DEF_MMIO_IN_X() and DEF_MMIO_IN_D() have the same sync so I would keep 
it until further analysis.

Christophe
