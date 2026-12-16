Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407098;
	b=aYz5b7yFg2gq+mm3++OTQOUCSzZpDR7Mk06pXtozl0gFYr3vWLp9pLlRFLgGMMkkIx1T
	 ym4sCLhgwlhm+qm0gmOdOHrhfh2/vanXhmkE2KhCm/YoH9MgCCMIzt3YT0M09Mg2Egwfx
	 yz4L4hoKmNQqSGKGLgsfSE/bFLajpZdnF5nOjwpvdlNe0jF3X6B4/wXzXwJW4EFBtVMkZ
	 m3FYuNJZlVqozy2wo8b4NjQ+0YJ7TVirX7PsS88kJb+ZnnrvIaADt97veC8p5xzNkaclj
	 2UvmMsUmycbdQMwrtZrT55n7FwtunguJsZ1jWKBTAU/R7XQRvOufpeEDSmm/ppDdWHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407098;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Vx8Wx0ELTLewps65MRqpUqrB7ZLYZb9myGb7gmPCskU=;
	b=mE2M3mzvWy13Px9JoXEd9neMDqqd3ESOHPU5FcnxJc1wIErszC22O1ISuUAQ/T3TUu8v
	 fy4lFQVodAy0vNtueRDk3JYCI0gPIEltW2ej/7mCxcDRk+7thNS5VKDkZshhk87kGSyAe
	 rFEUcCd4qAIMDBc+K86Nl9s61cHE0EikHThyH/cUrcDWcd9fV4oIwLOw59raTThhoDq8L
	 ZyLX2bunctssCl5z5z/xZIoBZTXpNJkfgzikXPP9KrPh0CVCRYY4oMq8mGztKZtCHdVcN
	 8cEHxbdQbholOBVQrorRLFAquIffqzJiPzANyZs2rnjeXkbxShXYdTpctgg4u7xYn2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4U9JSFL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF954606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4U9JSFL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D0FF1F00936;
	Wed, 16 Dec 2026 07:44:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797407097;
	bh=Vx8Wx0ELTLewps65MRqpUqrB7ZLYZb9myGb7gmPCskU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=R4U9JSFLGvqcyOw50Nv2w+otoKh1L4sq7aX4EUuecfeEfl+AanH0fMrU8g2fqPUIF
	 sVA/ZQ/jPihcbG75ifl4M7QNhBQZDmgCqoe69QI69tVq2XitXD8XsLomfy+UtR3lTs
	 o1PZodLp8kfXtPQfDtUyas5SoXL5p2/f4wwChEqDyrj51AS3A6xXoK/kAw3HcGIE2c
	 1YfDEF/9KVzGPQaPiUabznYmOTfapiGWRUxwbBwA/7F2apUMJYYGkKkVbE6b5Pd3fi
	 uNQpCSH8QKUlB5EoRNf3IrcTpSOJqGAp9iS+WeDKZbkc7xL97AAJl0EcOKO1pgmvCo
	 zUgw+Z9G8Fylg==
Message-ID: <7e53a5d9-a383-484e-9706-d074a711de59@kernel.org>
Date: Wed, 16 Dec 2026 08:44:53 +0100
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
Subject: Re: [PATCH 1/2] powerpc/vdso: Add support for vDSO installation
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20260710-powerpc-vdso-install-v1-0-3015af1aa354@linutronix.de>
 <20260710-powerpc-vdso-install-v1-1-3015af1aa354@linutronix.de>
 <9bc010cf-5160-4c20-b34f-93ca40d044e2@kernel.org>
 <400691d2-a96a-4b40-92ce-c997bf825396@message-id.t-8ch.de>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <400691d2-a96a-4b40-92ce-c997bf825396@message-id.t-8ch.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 16/12/2026 à 08:18, Thomas Weißschuh a écrit :
> On 2026-12-16 07:28:41+0100, Christophe Leroy (CS GROUP) wrote:
>> Le 10/07/2026 à 08:14, Thomas Weißschuh a écrit :
>>> From: Thomas Weißschuh <linux@weissschuh.net>
>>>
>>> 'make vdso_install' can install the unstripped vDSO files,
>>> so that they can be shipped to the target system for debugging purposes.
>>>
>>> Add the necessary variables so this also works on PowerPC.
>>>
>>> Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
>>> ---
>>>    arch/powerpc/Makefile | 3 +++
>>>    1 file changed, 3 insertions(+)
>>>
>>> diff --git a/arch/powerpc/Makefile b/arch/powerpc/Makefile
>>> index a58b1029592c..78112e032c50 100644
>>> --- a/arch/powerpc/Makefile
>>> +++ b/arch/powerpc/Makefile
>>> @@ -391,6 +391,9 @@ vdso_prepare: prepare0
>>>    		$(build)=arch/powerpc/kernel/vdso include/generated/vdso64-offsets.h)
>>>    endif
>>> +vdso-install-$(CONFIG_VDSO32)	+= arch/powerpc/kernel/vdso/vdso32.so.dbg
>>> +vdso-install-$(CONFIG_PPC64)	+= arch/powerpc/kernel/vdso/vdso64.so.dbg
>>
>> In the previous version [1] you also had a line for CONFIG_COMPAT.
>> Any reason for this difference ?
> 
> It matches the kconfig symbols used in arch/powerpc/kernel/Makefile.
> CONFIG_COMPAT already selects CONFIG_VDSO32, so this is shorter.

Ah, right, I missed that in first patch it was CONFIG_PPC32 and now it 
is CONFIG_VDSO32


Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

Christophe
