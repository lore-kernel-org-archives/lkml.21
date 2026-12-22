Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968665;
	b=aIKT68/ue4ydjpN8QCog21wFziH6G/7AGRs+g3VeLKpA7BGlRbCRSI63Gj/chznJb5B9
	 Y/B/Vgd2KdLgHyqD66ov8uk3dFmclpqRVS0dsENoWH0DPMMUyQ7XcwIAYA6w73fE1C+H/
	 XX6M+IvML9Ult171cisHRXovXgeB7APrz78CQsgGG7rrec848/YbN8huJV5RV123UgfzY
	 cWTk5wVyNe0suqSxfTrlAxdG0Xu7V7QySdyJ5NYoyYpgx4ezm0o0tK/nys23gliLhj+kr
	 4ZskehJM18V6rg4IlNPPtgZ74qVPXT/Vl085RV7RBEiKYFretbSbl/soOomWrMtet5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968665;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=F2O4udRsxgfnaOk4vWxn5mg5dp60kXN/ZXr+q9e5Y7k=;
	b=OfM/CjQcoqAzfbO7T7c9xw+166mgaGY5ijweS8YXjH3hDgRqBNhZik8bF5orWndtAdDu
	 A4Ki/w1sdfQyCRvcGCsl0wvh6Yr93wQ+ZXQeekqV7dAUsAKAZXGDbSQBWkNPmb28XEQe/
	 QruhJjOsAzuN/afBN+vxav1C/PdmRn5cqGtRDIwEBn7jhXCbl8x+Hzwe61diV+pWe55Tl
	 X2whxcSkCeFbt2poisRhX731gM3QRsa+Fq4BXNypsvogaxnq2qWsp/vQflMr6D0skBj1v
	 zb8sqAF9gJAJIoA6c9vYGrCBfDnk4NHZuTsKVhxB3EbDltTYqI9T5yWwT3WPQq+6zMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6u5FkBT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3128606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6u5FkBT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFA191F000D9;
	Tue, 22 Dec 2026 19:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968665;
	bh=F2O4udRsxgfnaOk4vWxn5mg5dp60kXN/ZXr+q9e5Y7k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=E6u5FkBTP46XuTzAtPO54vSiw/43OzHEZmzAM7mGOwMQqVsxYpkjBwaLVpn/DFPXu
	 USONNUnvXCrpaeQaLtbUP7qvDxaa26Cv+RiyTAniMtisS2eKjkf/sZGps23nVegU/p
	 xBwvWmzquDJD2sGUNnKQlF11TW7vO8cnJt7mj/EReHU/RqXi7Pv5s5cNF1MpsLTR7Z
	 s2VtovpCLzRt5fBh4pcwCN2nfUh/soSF+NBkO9vRJoj8LFQ43y3iqDV5iorAz0d96X
	 xNAn00i4GdBztXD4ecPuaMMyc1Hotxr/I5iDRTIwtOxFA6Gv4nKtufsOte+Vri5wro
	 6qcx7oLVQqdgA==
Message-ID: <47c28667-09f9-457e-83cc-9ab53d863e4f@kernel.org>
Date: Tue, 22 Dec 2026 20:44:17 +0100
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
References: <aeec8edc-bff3-4d0c-8b9b-0e7b49852cf6@app.fastmail.com>
 <20261222142045.21101-1-8@tle.id.au>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261222142045.21101-1-8@tle.id.au>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 22/12/2026 à 15:20, Trung Lê a écrit :
> On Tue, Dec 22, 2026, Arnd Bergmann wrote:
>> The changes look good to me
> 
> Thanks for looking at this.
> 
>> Not sure about the reasoning here: EEH is only used on memcpy_fromio()
>> but not the two write-only functions,
> 
> You're right, that sentence is wrong as written. Only memcpy_fromio()
> goes through eeh_memcpy_fromio(), which looks at the last four bytes
> read for all-ones. That check could wrap a generic copy as well, so EEH
> is not a reason. I'll fix the message.
> 
>> and I'm don't see why powerpc would need an ieieo() here when the
>> other architectures do not need any serialization.
> 
> Patch 2 removes the eieio between the reads for that reason. What this
> series keeps is the mb() at each end of the block, and I kept it
> because I could not convince myself that it can go, not because I know
> that it is needed.

According to kernel documentation, memcpy_fromio() are guarantied to 
copy data in order, see 
https://www.kernel.org/doc/html/latest/driver-api/device-io.html

So, unless we can make sure that this function is only used with guarded 
memory, the eieio is needed to ensure ordering, no ?


> 
> readl() and writel() here are "sync; load; twi; isync" and "sync;
> store", so each accessor orders itself against what came before. With
> the leading mb() gone, a writel() that tells a device to fill a buffer,
> followed by memcpy_fromio() of that buffer, has nothing between the
> store and the first load. I don't know whether that matters in
> practice; someone who knows the architecture better than I do would
> have to say. The trailing mb() looks redundant to me, since whatever
> accessor comes next starts with a sync.

As far as I know, the twi/isync sequence is an historical debuging 
remainder from the past, it is there because otherwise you may not know 
exactly which instruction triggered a fault, see check_io_access()

Christophe

> 
>> The way these are defined they are only meant for memory behind MMIO
>> windows, not for registers,
> 
> That is the other thing I was wary of. lite5200_pm.c and fsl_lbc.c call
> _memcpy_fromio()/_memcpy_toio() directly to save and restore blocks of
> registers. fman clears registers with memset_io(), and ocxl reads an
> AFU's global MMIO area with memcpy_fromio().
> 
> If the powerpc maintainers think the mb() can go, I'm happy to move
> powerpc to lib/iomem_copy.c, keeping the EEH check on reads and
> converting those two callers. I would rather do that as a follow-up
> than in this patch, which only changes the access width. Or would you
> prefer the conversion instead of this?
> 
> Trung

