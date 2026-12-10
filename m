Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893394;
	b=sC9p0IdyghGOK57D8TuSacND1ppAzxQ82O4cYrafKjckGhXAcgkHZH2ryGbmQztPkK7i
	 k5KuqOpbmPjeT7NfQGOqdo4HycByRhKmEx59wLgj7Xuvm7iQ6jQEoTzxPYLICNAwgDNGQ
	 by92OkWQrxm/7BcG78a65PxLAaOxfGb8G6Ii3RcWSomQTCao4oH6CdI5De/ywKSf7zsGb
	 B5TMJB1hjVaEJ3SoUQFcVALLVKOxIK+E9RMlhqRocdvmSLnfXXQMCWkLFoKmZol2fltIT
	 D3Ni+/p16StsOnLim4oqN+Xt99Pok1ekKsQCpfu9GQTellABqDyBVNfXW15tDzgk4mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893394;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=skENtwr8728C816gJdrFjSdVd8kFU8fMiOIXjUD5V3w=;
	b=OZKERMD3nZAZlZxBjNIZgqMFMOfbfeZMx2HZWASIiuIRQzJDubG96UMdnoJUPL2gI4Qo
	 BAQHE8qgCt0CdcGgPZtLsmIoJoHMNeoX27zdKW3n91Kweg9TOLjOfLhvFDweVl4U5bD3L
	 gvrf9gwwB/EKGMN/XOoN4hPleJXAwLe41bU1kb4oMRcnk9slJFm8ps0SacYxipL+kpdHf
	 3nt9Jx+B3vNmXccGe4GcJNwTl5pC04wYgJVTE7cD7winNTQCN+Zla8Il8T+wSSz71gXmL
	 Vujqg/hLezNkDtkSiR6n27kya+h2936Kd2qtEp3iml9s3KlMKLzHFTdhxb4JA2VFONw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAN3EWG7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94233606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAN3EWG7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 338351F00A11;
	Thu, 10 Dec 2026 09:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893394;
	bh=skENtwr8728C816gJdrFjSdVd8kFU8fMiOIXjUD5V3w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jAN3EWG7EchloOPB8EPmpVHJONHlKu/EcIJ+LZXdY41uC5eZKy9Y2CtY+B8RuaqYD
	 DzZMHXoM8n27eDtLLzhOdV+IKSzdFXLOB4Cz/hHTGoSygHs1rTqP90dkHO4WeFJmIZ
	 DGthD0zWA4LWje/Dh7ZYhL0VFgAui1uTbfiogtjyYiqjG6fKl01X3ttrirwp4T5kxn
	 F8tCFXo4iV1DMApeQ0d2YQWY4//omL3uGRieVEysP+T7tY5ZPPI9bGr40EtOapNGN4
	 95sEmcPo/tUWDFBG6cLe9wVM6vWC+gtJ57C698tXE6I8TccugC4oOAZ3G8UGwEmc1+
	 T9sNxojQrtCow==
Message-ID: <d9c6e399-1ab8-47cd-9a43-c7894b1b490c@kernel.org>
Date: Thu, 10 Dec 2026 10:03:11 +0100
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
Subject: Re: [PATCH] mm/slub: cap the number of sheaves in each barn
Content-Language: en-US
To: Hao Li <hao.li@linux.dev>, Junseo Lim <zirajs7@gmail.com>
Cc: Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261208140254.6380-1-zirajs7@gmail.com>
 <axggXZKGbHx-nUXi@thinkstation> <axjpX7iENU4Dx_6K@srsys-zirajs>
 <axoo1mM5wfP4HA31@fedora>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <axoo1mM5wfP4HA31@fedora>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 05:36, Hao Li wrote:
> On Wed, Dec 09, 2026 at 02:40:18PM +0900, Junseo Lim wrote:
>> On Tue, Dec 08, 2026 at 04:00:16PM +0000, Harry Yoo wrote:
> 
> [...]
>> 
>> > IMHO it's enough for barn_put_full/empty_sheaf() to handle this by
>> > racily reading nr_empty/nr_full to solve the problem (just like what
>> > rcu_free_sheaf() does now) or am I missing something?
>> > 
>> 
>> The problem is that the task can be preempted/migrated after the check,
>> and other CPUs can pass the same check concurrently.
> 
> Maybe we could add a MAX_FULL_SHEAVES check inside the critical section of
> barn_put_full_sheaf to keep the full sheaves within the limit. That seems like
> a simple way to limit the full sheaves.

I'd try some approach where we allow full/empty sheaves go over its limit
due to a rare race, but check and enforce if they are over twice that limit,
so that we prevent the adversary workloads, but not pessimize everything
unnecessarily in advance.

> (There is still a corner case though. For example, if the barn happens to be
> empty, one CPU might end up adding a full sheaf via
> __pcs_replace_empty_main->barn_put_full_sheaf due to contention, and another
> CPU could immediately replace the full sheaf with a empty sheaf via
> barn_replace_empty_sheaf. That would increase the empty sheaf count by one and
> leave the full list empty again. If a lot of these sequences happen in
> parallel, the empty sheaves could go over the limit with no hard upper bound,
> even though the number of full sheaves stays within the limit.)
> 
> I feel like empty sheaves have very little memory overhead, so maybe letting
> them go over the limit would be more flexible?

Maybe we could wait if somebody manages to reproduce this scenario.
