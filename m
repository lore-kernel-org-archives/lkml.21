Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787313;
	b=CKrCkGfGMqocx1Sx4x1Y5/qFS1vYxBUeYoHurgW3Fl8XLIXcz1J7hBo7zUkOpVMzAXK0
	 PHXVZHc+OozDZ0QReQc9KcF/GbO65n3GuFzmcmgciC0PwXXSkOEYED0r51of3qmG//0kz
	 ad5ryE/kjyBjsz5SNh2pJ1igpnH25PQ7L/MFd4Kt7U7Zfhi+jO2ZGs7ILLfwTHFdnpHcA
	 gXb2timCKpUx5j0ebezINE//+jxBBJa6OoAOc2qKRQ3LBh+eowboo0kdh2McoKvwuLMs3
	 v4tnlH9DGgRmV3XU1UK0TtVVOUCBKglFCnKW4ayusUEFhPwBmmYTStAHPOG9CjPUQmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787313;
	h=Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/AkiTtHAQDIwOF4LLjuR4DgQJ9rkeyIigaNfZVTb9Zk=;
	b=TxoeuoqEZGUlPfhGhVZygyebPQtqISA+rjoAn2LDra6k6fQBfqUVaHg6wKPg/py4YMk9
	 +qV1FtsUCUWJb73H7H1VlXhwZL+SE1R1RkkEw2GuGG5bOXSr6+D0SeJOkz7t/nXS4kyTE
	 ZpRJmswniL1RaLE5HefOGsULywjjo+ElgJgbbh0nw1RnztonVuKO0QcWxFdAk0hkN8+RV
	 zZt7OcLv0QgzOIOXME2mtWt2gMp1FbPSRRbqwFl/ULETxq2mVqLgM1Umo/fWHChtJu3fS
	 ZUmG5FgsmdfTnXv3xJHI545FT4URVzhJWuNO1alyPzEF0K8Qadpg2hIshVzBEsFG7Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67764606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:35:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535231F00936;
	Wed,  9 Dec 2026 03:35:10 +0000 (UTC)
Message-ID: <73e07e84-9ec3-4881-8e78-bf85f6bc228c@linux-m68k.org>
Date: Wed, 9 Dec 2026 13:34:55 +1000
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
Subject: Re: [PATCH 1/4] m68k: Add and use wrapper for FPU inline asm
To: Geert Uytterhoeven <geert@linux-m68k.org>, Daniel Palmer <daniel@0x0f.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
References: <20261119123558.2108296-1-daniel@0x0f.com>
 <20261119123558.2108296-2-daniel@0x0f.com>
 <CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
Content-Language: en-US
From: Greg Ungerer <gerg@linux-m68k.org>
In-Reply-To: <CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Geert, Daniel,

On 12/7/26 05:57, Geert Uytterhoeven wrote:
> Hi Daniel,
> 
> On Thu, 19 Nov 2026 at 13:39, Daniel Palmer <daniel@0x0f.com> wrote:
>> The assembler will refuse to assemble instructions that aren't
>> supported on the current "chip". This includes the FPU instructions.
>>
>> For inline asm blocks that need to use chip specific instructions
>> we manually set chip to the one needed to get the assembler to take
>> the instructions and since chip propagates to all of the following
>> inline asm blocks in the same source file we set it to generic "68k"
>> after the instructions.
>>
>> The problem with this is that in a kernel built for only the 68040 or
>> 68060 "68k" doesn't allow for the FPU instructions. Currently if the
>> above pattern happens earlier in the same file (maybe via an include)
>> chip will be set to 68k and FPU instructions will fail to assemble.
>>
>> FPU instructions are a bit of pain because we also need to consider
>> coldfire. Coldfire doesn't want the same chip as classic m68k.
>>
>> Add FPU_ASM() to wrap FPU instruction inline asm and do the right
>> chip dance for classic m68k and coldfire, and use it in signal.c
>> where the fsave/frestore were duplicated for coldfire.
>>
>> Signed-off-by: Daniel Palmer <daniel@0x0f.com>
> 
> Thanks for your patch!
> 
>> --- a/arch/m68k/include/asm/fpu.h
>> +++ b/arch/m68k/include/asm/fpu.h
>> @@ -21,4 +21,10 @@
>>   #define FPSTATESIZE (0)
>>   #endif
>>
>> +#ifdef CONFIG_COLDFIRE
>> +#define FPU_ASM(insns) insns
>> +#else
>> +#define FPU_ASM(insns) ".chip 68k/68881\n\t" insns "\n\t.chip 68k"
>> +#endif
> 
> Yeah, an alternative would be to provide static inline functions.
> Easy for fsave() and frestore(), but much harder for fmovem*...
> 
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Greg: are you happy with this?

Looks ok to me. I have not had a chance to test it yet, but sure
looks like the right thing to do. So:

Reviewed-by: Greg Ungerer <gerg@linux-m68k.org>

Regards
Greg



> Gr{oetje,eeting}s,
> 
>                          Geert
> 

