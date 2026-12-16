Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412364;
	b=I0cAuun1c+tOyiMZ6CKfB3DflZ1izlJeBQiDiAJ9dEdWbp5SBMmbO2mY9oHtkhBz6lO9
	 huyIKy6C3ss9fkhPlIh9R6/8Eqcbk34TzZ8M/yxN2mrEPZkMtaa2V54OxLxxcXi1wjpLY
	 DuU/z6WOFuarYmtXe9qrHp+AnTzSfali925eWj3FU3H3TKGGIqPqiakb5g2lB1QDQnvNw
	 gV/yAxl4a4+AqgRaE1ZexLybc9hx9QfTk8ethtdWM+1m5Soqg4AsoKeGK4tVfX5gaXCJu
	 OZafr0NT6zn47VJMUFmDZZTL6wO9j8/fRK3m4d48ISXLMwzYz3qPqSk//YRDDIu8zwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=73IoH5lJ53RrtR6ondoqiuS9mjxnRuUJPj5z7tvjLV8=;
	b=Fc16jGjvhVloyoSV+/wwI7WSbdahW+UGPARCXRTmym4VfZEsg1k5GNVdZl98ByqKcaJG
	 ZLGVtmicEKSDaX8Aw01aBwCBnHsvfokbiqQ9TbA8UuaiPXfyRZH/wdwyNpAKrIeNyq4Wl
	 aQ3Ep0/3NeSDh3UIo/v025TgZ7CrK6PoV0sxZIOpY7clu/CrFOAqldF2MJ90my42FzL9d
	 hecZ42oENYjZ4St9ahc6xotTygUAL2HDp31svkp7O4XXbhtGZPLEFiZVsmj0izmnPs3au
	 MIyRMqWCIitQObC1gKvFhbqlm5JHuQwlJe5VssYTKOo6M3lukxUaOE3iqlIbSqGJhfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mToU6h6I;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C51606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C51606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mToU6h6I
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so767125a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412363; x=1798017163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73IoH5lJ53RrtR6ondoqiuS9mjxnRuUJPj5z7tvjLV8=;
        b=mToU6h6IWD1yhwKz4B4Ux6R+iaeTAC5ZP+e51UkYSS0kS9C+5l5E67AwDydZdhrkP1
         WVQH2ULlTFJgwC1ph91Y9Q2rwughEn2xtxUf7Hl3YD1/hM+8V+7BrQx4c/e/+wi1/sH8
         CBr13J22j5wqOb0sMAwhcVKr8g/zTryTZRzBeE/tsUFxBRftKidpiB/Jb3SxuwaEDCrA
         wQFWMcDC7UgyY4HM34AR6WlVs+Ce2LiiSUSTleY8ldwKm1YvWeKbwjuC8yQuoG8SvHGs
         aXGlR5xLls/cJP9qUPNsTgxseW/jcERkn34142/+mmufESq5kINxWGaEksZD0X8N+dMB
         QROw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412363; x=1798017163;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=73IoH5lJ53RrtR6ondoqiuS9mjxnRuUJPj5z7tvjLV8=;
        b=EVtoBAUze5FJkvNk5ADsNZCiOJQiDxidGk0iQjCBp9WDue6xIol60Y3zzZz/zrbvZ7
         fUcttmgOon6lhzHUQa9+MM0awPr0W7ler9wVck/Hcjg+nI33yi35N47cXbUbWYLaitXY
         mVv5Rm6T3IYqHrgq+ANJC9ftIcbNyEzx8SzsS0IMat9Fa8la95hJ/tzC9buzyAT19DIz
         Hru0uyGSDTC+xxARDfd+DoPzWDXwao5BA4ihYs7gsX40dQgbJFD2rJ6+/q/gWx4UOxJ2
         EqO9kZFmjr1k1WGB700fEivyFtYOgOEF3uy3DVQYguAPk3Cqyjs0mBjfLAx8XsyuVY6O
         +Zdw==
X-Forwarded-Encrypted: i=1; AL+hErHsDmD6sXRPOPve2hUTvUCZTy3/VJ6MHCtQtyIdKV9bV+SN5P2tbCGvdxztwNTzKe1TC2TrFzXyqJJYLYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHamlJylXVP0pEXUNbYsA/yvI3qxntJ8Wf8/SUalf34/88medBS
	uzwdmNxMR+SCrwh19EZ9uriFDJLrYVOBF0pRkrDiffP3kMvDjUaF84aS
X-Gm-Gg: AZFdTZd26WPDzOzFki83L2qposjHeWNFkxYqECWRnOrldjwIu8zKbdl6s6/LNzPw3Jg
	853+B5i/SyEWGxFamhBlDVuMXmq6pCxX+xlAN6LUdcnJHm4XTRvFdeNWq9LVvBrb6OJGXO/oWZo
	9W42zBcQo7TKmE3r0bTkdVjYsMSrFkFrQeKSd/DXTN46RVc0SHQzfD7Z5Pth75c7B792hMHScLl
	7JpoB4PQj0RLtpkOSCzbgVnvIP3rIxbPnkjh6xOpoXmbtUzGRwIQcxS0vMkNxcVL0q7SfGAmupu
	P01XNLFIU8Gcnvqp84m9HZqhDF8gwmF9Si1NY//8U/dp7aE1MrcmU1kiM4JS5OsQ6VqY3EbV5iu
	djZo+GXASePd2FNvURSk+nKZPE61+J8K2kBqHSL0Xrk9sG0ziq+hEh/m5I2gEU+aGoJfOXBcinh
	lBL1OTkzN8PrBMVci3Q9CweiBbeEZbn4xaHut+1QH/xsO/H2RBGxpM5pVuJGso2Qp9jf8L1nL5f
	yq7jMcuwHueMDO8/Pq3Fux0tcOgRLyS86kyvqmMH2xZ1LVtTfktf/XUNzRY+Lo3h1BOV2cjFjst
	Vj3TL+vTO8TwPthDcaH+VO2j5gAHqVrePDiXIQdl8tv9d1G9ER//lyfOF9gk/U3ERHAHOINHJQA
	bKeMedSr0+9nU5wJuOkY2BCAK+5TITfDCYYA=
X-Received: by 2002:a05:6a21:2c03:b0:3f2:acd9:132e with SMTP id adf61e73a8af0-42830ae6b61mr1923845637.61.1797412363117;
        Wed, 16 Dec 2026 01:12:43 -0800 (PST)
Received: from ?IPV6:2401:4900:1c43:f5c1:8363:4f75:2783:cf92? ([2401:4900:1c43:f5c1:8363:4f75:2783:cf92])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf69568sm1875937a12.14.2026.12.16.01.12.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:12:42 -0800 (PST)
Message-ID: <d9c27ede-d045-4e27-967b-aea5b68a0e80@gmail.com>
Date: Wed, 16 Dec 2026 14:42:36 +0530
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
Subject: Re: [PATCH v3 2/4] openrisc: Add KProbes
To: Stafford Horne <shorne@gmail.com>
Cc: jonas@southpole.se, stefan.kristiansson@saunalahti.fi, naveen@kernel.org,
 davem@davemloft.net, mhiramat@kernel.org, pjw@kernel.org,
 wangruikang@iscas.ac.cn, namcao@linutronix.de, kees@kernel.org,
 linux-openrisc@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20260930202744.50489-1-sahilcdq0@gmail.com>
 <20261026201240.107462-3-sahilcdq0@gmail.com> <avAo140Wc1CerVwf@antec>
 <33becbe3-867a-4e54-8471-7f0101af8623@gmail.com> <avkOmdojYYJkeer4@antec>
 <af1d4e40-9d2f-4a7a-bd0c-3661b07a4599@gmail.com> <awqFRDdsH3S47XgT@antec>
Content-Language: en-US
From: Sahil <sahilcdq0@gmail.com>
In-Reply-To: <awqFRDdsH3S47XgT@antec>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Stafford,

Apologies for the delay in my response.

On 11/28/26 1:09 PM, Stafford Horne wrote:
> On Wed, Nov 18, 2026 at 11:21:43AM +0530, Sahil wrote:
>> On 11/15/26 7:14 AM, Stafford Horne wrote:
>>> On Fri, Nov 13, 2026 at 10:43:55PM +0530, Sahil wrote:
>>>> On 11/8/26 1:16 PM, Stafford Horne wrote:
[...]>>>
>>> Right, I think for C functions this is fine.  But for OpenRISC assembly I think
>>> we do not provide enough info for this to work correctly.
>>>
>>> For example above _sys_call_handler, is just a label.
>>>
>>> In other architectures they do something like this:
>>>
>>>       SYM_CODE_START(handle_syscall)
>>> 	    UNWIND_HINT_UNDEFINED
>>> 	    csrrd           t0, PERCPU_BASE_KS
>>> ...
>>> 	    bl              do_syscall
>>>
>>> 	    STACKLEAK_ERASE
>>> 	    RESTORE_ALL_AND_RET
>>>       SYM_CODE_END(handle_syscall)
>>>       _ASM_NOKPROBE(handle_syscall)
>>>
>>> The SYM_CODE_START/SYM_CODE_END macros or similar are not used in OpenRISC, I
>>> think we need something to define the beginning and end of our asm macros
>>> in order for this to work.
>>
>> Sorry, I am still not very clear here. My understanding from the implementation
>> of kprobe_lookup_name [1] is that the kernel determines which function's/symbol's
>> range an address belongs to by fetching the symbol that appears before and after
>> this address in its sequence of symbols (kallsyms_seqs_of_names [2]). Since the
>> kernel is treating the labels of asm functions also as symbols, it already has
>> the symbol's offset.
>>
>> In OpenRISC, some symbols like _sys_call_handler are wrapped in ENTRY() which is
>> identical to SYM_FUNC_START() [3], while other labels don't have this wrapper.
>> Labels without the wrapper are being treated as local symbols while those with
>> ENTRY() are being treated as global symbols.
>>
>> I agree that none of the non-C functions are suffixed with SYM_*_END() which is
>> where the symbol's size/range is being set [4]. But I don't think this is required
>> when the kernel performs a lookup on the address to get the corresponding symbol.
>> Please let me know what your thoughts are.
> 
> Right, I am talking about within_kprobe_blacklist [1].  This is used when
> checking if an address is OK to add a kprobe.  I think this is the main reason
> for adding _ASM_NOKPROBE.
> 
> This uses a list kprobe_blacklist which is initialized in init_kprobes [2] >
> populate_kprobe_blacklist [3] > kprobe_add_ksym_blacklist [4].  It starts like
> this:
> 
> 	err = populate_kprobe_blacklist(__start_kprobe_blacklist,
> 					__stop_kprobe_blacklist);
> 
> If symbols are not registered with a size attribute the registration will not
> work correctly.  Blacklist checking will not work.
> 
> If we look at our kernel binary we can see that memset, _syscall_call, etc
> are registed in this blacklist.  However, _syscall_call and memset have a size
> of 0. Registering it with kprobe_add_ksym_blacklist will likely not work.
> 
> This is why we need SYM_CODE_START/SYM_CODE_END or something similar.
> 
>      $ readelf -sW vmlinux | grep kprobe_blacklist
>        1912: c0c16dd8     8 OBJECT  LOCAL  DEFAULT    8 kprobe_blacklist
>       43341: c0132154    88 FUNC    WEAK   DEFAULT    1 arch_within_kprobe_blacklist
>       43752: c0cdf6f0     0 NOTYPE  GLOBAL DEFAULT   11 __stop_kprobe_blacklist
>       48130: c01321ac   400 FUNC    GLOBAL DEFAULT    1 within_kprobe_blacklist
>       55159: c0cdf5f0     0 NOTYPE  GLOBAL DEFAULT   11 __start_kprobe_blacklist
>       56666: c0cb00a0    36 FUNC    WEAK   DEFAULT   10 arch_populate_kprobe_blacklist
> 
>      ## Dump the list contents of __start_kprobe_blacklist
>      $ readelf -x .init.data vmlinux | grep -A5 c0cdf5 | tail
>        0xc0cdf5b4 c0cdadd0 c0cdaddc c0cdade8 c0cdadf4 ................
>        0xc0cdf5c4 c0cdae00 c0cdae0c c0cdae18 c0cdae24 ...............$
>        0xc0cdf5d4 c0cdae30 c0cdae3c c0cdae48 c0cdae54 ...0...<...H...T
>        0xc0cdf5e4 c0cdae60 c0cdae6c 00000000 c0014ac0 ...`...l......J. <-- start
>        0xc0cdf5f4 c0014b70 c0017000 c0017180 c0017f7c ..Kp..p...q....|
>        0xc0cdf604 c0a38668 c0a3869c c0a386bc c0a386c8 ...h............
>        0xc0cdf614 c0a386e4 c0a386e8 c0a386f4 c0a38744 ...............D
>        0xc0cdf624 c0a3879c c0a387c4 c0a387d4 c0a38868 ...............h
>        0xc0cdf634 c0a3932c c0a3932c c0a39348 c001b130 ...,...,...H...0
>        0xc0cdf644 c001ac5c c001afb0 c001aeac c001ad00 ...\............
> 
>      ## Check a few symbols
>      $ readelf -sW vmlinux | grep c0a386c8
>       10568: c0a386c8     0 NOTYPE  LOCAL  DEFAULT    1 _syscall_call
>      $ readelf -sW vmlinux | grep c0014ac0
>       52728: c0014ac0     0 FUNC    GLOBAL DEFAULT    1 memset
>      $ readelf -sW vmlinux | grep c0017000
>       39750: c0017000   384 FUNC    GLOBAL DEFAULT    1 simulate_branch

Thank you for the detailed answer. I went through the implementation of how
symbol info is added to the blacklist and I understand the issue now. I'll
wrap the asm functions in SYM_CODE_(START|END) (or similar) where relevant in
the following revision.

> -Stafford
> 
> [1] https://elixir.bootlin.com/linux/v7.3.1/source/kernel/kprobes.c#L1472-L1490
> [2] https://elixir.bootlin.com/linux/v7.3.1/source/kernel/kprobes.c#L2770-L2771
> [3] https://elixir.bootlin.com/linux/v7.3.1/source/kernel/kprobes.c#L2582-L2609
> [4] https://elixir.bootlin.com/linux/v7.3.1/source/kernel/kprobes.c#L2511-L2529

Thanks,
Sahil

