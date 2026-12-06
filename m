Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572065;
	b=ZP7jD0FmpkPQTuu0BOitWyn3hUe+ElgJJuCAF7AalezJ10HHoPTWVG10Akf8bwB4a9yW
	 zUSnoyoySK72PrdBugXGNtxzq/RrCxKtvhmni3LelQkvi/NUIRE90OJp2d0LI+a1O7uu+
	 vQz4JpD2WKKhrTiMcbTKnIqlEO6dPKgFHu6JTA6UB3qZ8pbBgEwOAGnKDkF4vS8Q+sKTI
	 xv82OM6j0mLFqlMmbt+5DAQO0r/GZCsVJLGOYzslHKURf74Sga7PCG/qO9THk5JHAQJYW
	 DT2Ssbefmpi3L01owgr0yRFIPMfLuy/ethgAMmVwXgGSZEf+J1xJ5KYsh2KMa0bS5zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+E4qfcPAS2QbUdLo5ZHEXPcBZcpw+nVAS8/Y4B+Balo=;
	b=0876qJOKD4PVWIyzw6VTFsSXLo+Y5arbA6CCC5hnbnJYPpV7IJWEh508F4oTxeUvXZ6n
	 nFaXsMgySqr301dcVdidviK8nCzVrBRRRyDMA+D5Gc2RR1rURHFucyZtGvSNwFCdgON0z
	 9iXAffaB/jyap3zQa2fH05QRZErWsiT1k6dzh7QPYpxth8tSD+ZV6RD6pwHy2LTOa2Z7n
	 8yU+sdcgLsW0EeChLjfw7091QTqF2WJKCCRHjmxdqpytkJAC1zQAL7G8jyV15qqcRYFpF
	 puhy9r2B+RaPn+1TmOFPDrDyjvNJwTfzChR8H5wC55p1Uig4Sor76awQzN1pT1AdTdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHEIHQ1d;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CDD606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CDD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHEIHQ1d
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1591686f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572063; x=1797176863; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+E4qfcPAS2QbUdLo5ZHEXPcBZcpw+nVAS8/Y4B+Balo=;
        b=KHEIHQ1dx5hqFTzTxtW7bcjJGD2QjsqUnga91EBbvoGHW5xue1szT/O+7UA/XSMQY1
         eVSmHfU7Gb2xDiLgRtz+gJpW2heUg+CfJwhMs5EdTGG3jfahjolWPBzdFdPRBVQUsLjw
         R1iau9kIvaBlNR11zVOI06EQVokCdNBZKtb+bwEFfJ5h27Kfw6w3aKxnWV4BKXA6XrN4
         QdpSF/PTIVkEViVMTiEZpeXNiSjNkNeLeyuuHS2O8hsJD2oryLD7UTFLB0KpXUw1rQIy
         dk5pw1QynNXDj7zfqcN1pWsOhERRUkPjb5PJywuougWa7GvqoBKmRDac4id17zG61LuI
         1KSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572063; x=1797176863;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+E4qfcPAS2QbUdLo5ZHEXPcBZcpw+nVAS8/Y4B+Balo=;
        b=br94UjrFC6yjJKqzZvzBE7nXtrfsw2Z/zqxYFtAQe8Rt30DCOFmNbSH2C2SG3IcKi/
         48pV5AX1SYpGT25KvFqMVmNegjvDY7t+c1VqqkdgHMd37A5cBTj6SPNmdMzwQNPuYn0q
         VVA6PYWrFvb+hPbwJ0U9JVP9XqPMenbR6so5nCKx8S71U+PGP0sp94VmGqdo31HChxVm
         0XMq01hoXYbvg5Mq8VUrHbLiRvUmKT9yq2N5teNggveSmqXJVGFjESagmFCIKHP1kILj
         PurCFl/WP+uyBa+XnfOdChfmSyzyG/ZRq2jQeBfuOLvDWl5WK6M8g5MC/wLNz5jQaL8g
         pdVg==
X-Gm-Message-State: AB4q+uG4TOd4o+n2xU/stvihaLOFTkxpatOquioy18j9ka28U1PMh3zI
	CIUeDj15eN9T90pestXWIjRekMI9AA24bnDZD6zkjg3lC00bT2bVWFR4
X-Gm-Gg: AZFdTZclBPJ6YSiHQHi7hi1iVsFYpe1Pv928HcAAQMviud0RfkuMx3aSBTIiY3J5Qcb
	59mbZ4VSyL6XMDh9R56/YRVyPQbRV2sZXnWyXBj5DGGMpthXkQYtrjowj+31fHsr4zDsWSiWpW/
	pThsL9aCyUQkSdb3v8HmI3SMM6Gzhq9inoCFlzoOk1W9LhStewmWxiKukHLCxYKR27ew9X8ZSl6
	qBUROCHp1fN0aqXssLgVAZj6eyWulTQA5Pl8+bS9XB4L1CwX9wRA+l6wwp5p3icq47wBI7GKHo4
	VvP7u9V5EtEkYaDhSGaxCgucqA6QOHg0oxR4bXZZCrAc7+HcjEQTU1CPd3NWFBVqvlWU0ZQ3kTQ
	nPQmT0htKj0m3mYrWitB88RlItlMZfLlL3QgqHaICJmf80WuzMnynPOmWkbPdnTcOE2rnkHT3j+
	KmLCa73lhH02MaJZ7ey4PDnb7d8kUvx35+fJyJAP61N+L5HF8hCn6I1erNk/TUx+nwfb0HcmNAJ
	j0HlSRQauoZAVqtb3nAu8frp3DIAcjFHIG6/FnP8VVLeGll14ORcPhGF2KOYeMlsowsBnFFgz2t
	+DHg7oYvIgIY0ACRzQsZlfxxBTcncwSA/RD1jidzDBlthbmvZg1CeCpjnkXjwfSQURl2WV0BjLA
	=
X-Received: by 2002:a05:6000:2401:b0:4b8:6c3e:95e9 with SMTP id ffacd0b85a97d-4d1e86123c5mr15529616f8f.28.1796572062827;
        Sun, 06 Dec 2026 07:47:42 -0800 (PST)
Received: from ?IPV6:2a0d:e487:419d:c934:db1f:58a0:980:8f76? ([2a0d:e487:419d:c934:db1f:58a0:980:8f76])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm18455880f8f.35.2026.12.06.07.47.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 07:47:42 -0800 (PST)
Message-ID: <5289de37-6e07-428d-8303-acf3f7c813b1@gmail.com>
Date: Sun, 6 Dec 2026 16:47:40 +0100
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
Subject: Re: [libc-coord] [PATCH v9 08/14] futex: Create syscall
 set_robust_list2()
To: libc-coord@lists.openwall.com, =?UTF-8?Q?Andr=C3=A9_Almeida?=
 <andrealmeid@igalia.com>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Darren Hart <dvhart@infradead.org>,
 Davidlohr Bueso <dave@stgolabs.net>, Arnd Bergmann <arnd@arndb.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>,
 Florian Weimer <fweimer@redhat.com>, Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-dev@igalia.com
References: <20261204-tonyk-robust_futex-v9-0-743d68d488b5@igalia.com>
 <20261204-tonyk-robust_futex-v9-8-743d68d488b5@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261204-tonyk-robust_futex-v9-8-743d68d488b5@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/4/26 5:15 PM, André Almeida wrote:
> Emulators (like FEX-Emu, to run x86 apps on top of Aarch64) have two
> special needs about robust lists: to be able to register more than one
> robust list, one of the app being emulated and one list for the emulator
> itself; and to be able to walk 32-bit robust lists on a 64-bit
> platform without compat entry points.
> 
> The current syscall allows one robust list per task (on x86-64, it
> can have two if compat is enabled) and on Aarch64 there's no way to
> parse a 32-bit robust list. The current syscall cannot be expanded to
> solve both needs due to the lack of `flags` argument, so create a new
> syscall, set_robust_list2() with the following signature:
> 
>    sys_set_robust_list2(struct robust_list_head __user *head,
> 		       unsigned int index, unsigned int flags)
> 
> The new syscall allows setting multiple lists per task, of 64-bit or
> 32-bit types. These are the arguments:
> 
>   - `*head` is the same structure used in the current syscall.
>   - `index` is used to set which index of task array of heads to be changed.
>   It should be between zero and the number of elements in the robust list
>   array, [0, robust_list2_list_limit).
>   - `flags` can be used for special operations:
>     - `FUTEX_ROBUST_LIST2_FLAG_NEW_ENTRY`: to avoid conflicts between the
>     app logic and libc, the kernel provides this special flag to get an
>     unused index. `index` must be zero and `head` must point to a valid
>     address. The kernel looks for an empty index, sets `head` there and
>     returns such index.
>     - `FUTEX_ROBUST_LIST2_FLAG_32BIT_ENTRY`: to specify that a given `head`
>     is a 32-bit pointer. The kernel will later call the appropriate
>     function to walk the list in 64-bit kernels. `head` should point to
>     a `struct robust_list_head32`, defined in the uAPI header. Using this
>     flag from a compat app is a no-op, given that the kernel will flag
>     every entry as a 32-bit struct anyway.
>     - Both flags can be combined and used together.
> 
> Kernel is responsible for always providing valid indexes, but userspace is
> responsible for managing such indexes afterwards. Userspace can rewrite any
> index at any given time. Using `head` as `NULL` to a given index makes it
> free to be later returned by the kernel. However, it's invalid to ask for a
> new entry while setting `head` as `NULL`.
> 
> And those are the error return values:
> 
>   - `EINVAL`: for invalid flags, unaligned `head` address, `index` out of
>   range, when `head` is NULL or `index` is not zero when using
>   `FUTEX_ROBUST_LIST2_FLAG_NEW_ENTRY`.
>   - `ENOMEM`: the allocation of the array of robust list heads failed.
>   - `EFAULT`: `head` address can't be accessed.
>   - `ENOSPC`: when `FUTEX_ROBUST_LIST2_FLAG_NEW_ENTRY` is used but there's
>   no empty index available at the moment.
> 
> The array of lists is dynamically allocated on first use, but has a fixed
> size determined by the kernel. Userspace should use sysctl interfaces
> to gather how many `head` indexes are allocated
> (`futex.robust_list2_list_limit`) and how many elements each list can
> handle (`futex.robust_list2_elements_per_list`).
> 
> 8 slots cover the target use case with headroom. However, userspace should
> always check this number and not make assumptions.
> 
> The first two slots are internally reserved for the kernel, to store the
> original syscall robust_list_head's (the native and compat one). Map the
> indexes in such a way that userspace can't touch those indexes with the new
> syscall and needs to use the original syscalls to manipulate such
> addresses.
> 
> The array of lists is destroyed only during task exit. There are no
> guarantees about the order of the lists.
> 
> Signed-off-by: André Almeida <andrealmeid@igalia.com>
> ---
>   include/uapi/linux/futex.h |  7 +++++++
>   kernel/futex/core.c        | 32 ++++++++++++++++++++++++++++++++
>   kernel/futex/futex.h       |  2 ++
>   kernel/futex/syscalls.c    | 30 ++++++++++++++++++++++++++++++
>   4 files changed, 71 insertions(+)
> 
> [...]
>
> diff --git a/kernel/futex/syscalls.c b/kernel/futex/syscalls.c
> index 8e7aec8fe03b..af75ffb70956 100644
> --- a/kernel/futex/syscalls.c
> +++ b/kernel/futex/syscalls.c
> @@ -115,6 +115,36 @@ SYSCALL_DEFINE3(get_robust_list, int, pid,
>   	return put_user(head, head_ptr);
>   }
>   
> +SYSCALL_DEFINE3(set_robust_list2, struct robust_list_head * __user, head,

__user should be before the * aiui

> +		unsigned int, index, unsigned int, flags)
> +{
> +	size_t align = sizeof(u64), head_size = sizeof(*head);
> +	bool new = false, compat = false;
> +
> +	if (flags & ~FUTEX_ROBUST_LIST2_FLAGS)
> +		return -EINVAL;
> +
> +	if (flags & FUTEX_ROBUST_LIST2_FLAG_NEW_ENTRY) {
> +		if (index || !head)
> +			return -EINVAL;
> +		new = true;
> +	}
> +
> +	if (flags & FUTEX_ROBUST_LIST2_FLAG_32BIT_ENTRY || in_compat_syscall()) {
> +		compat = true;
> +		align = sizeof(u32);
> +		head_size = sizeof(struct robust_list_head32);
> +	}
> +
> +	if (!IS_ALIGNED((uintptr_t)head, align))
> +		return -EINVAL;
> +
> +	if (head && unlikely(!access_ok(head, head_size)))
> +		return -EFAULT;
> +
> +	return futex_robust_list_install((uintptr_t) head, index, new, compat);
> +}
> +
>   long do_futex(u32 __user *uaddr, int op, u32 val, ktime_t *timeout,
>   		u32 __user *uaddr2, u32 val2, u32 val3)
>   {
> 

