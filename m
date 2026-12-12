Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107949;
	b=WzTnGBj2NQwZNzXhsJ6lkfDD/GOHmDr74sNULo5E9GYmUTUv1iVVctGsHaJu68EKYLBp
	 PpuJvW7twCYXGFSJTuWjAIFlKYpDkyjNThrlsQ47IcEE63Lcw80X3mfzRk+4TGMlWfRMB
	 m3szjhUORXJPcM08Pwd+FvlF7SUULcRATCCEAvE9gbRm+sW40rujM6ruuzZlXzLaph7zu
	 FcKZM7DAbXg/UO4PGXOIZZH0p2w1e1qOYu9dgjp0Lh1DhTb2K2dQHUQJV8ta9CvGQyxEj
	 f1pRbcpUd44bE0c2AzeUx+a/51P+78hxkatYVW7JtH9cdYPjZ9z/O4tGv7LGuJBcBrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rQhHprD3BDs/8VNTlybbyQTGxQoz3MJEMFHw32Bd6GU=;
	b=HUh1w04X4bHET/4fQDiMOisCuFtXZPrKnABrixylCm9ZsQq/qXzScZ5eGrzCy/m0bavZ
	 YpCVPC4mtuLIHUrr0qlqwJ52aPyVO6PjbbImHDI3ew5f7hod2y6f/jokfbMW/7tdnVe8Z
	 b8g81EJ4lTdJLz4G58Sm39q4PeoEh+a5jmIrpCp8Zyjr0d/p2YdSV6WhV1CzLueu0mGEz
	 7iYmTh7hfmQnumNcSrlPqEVwNDh6qenCML3wH2LqGhu8oqQYwasyYnKsbiJvCkRNe1Gfw
	 pTc+fMP5sv4/NofUxw63xIlHH5VrzuYAp14tGStM6e3HqSzV8ggW1utTML/4ouo/E3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCppa3Rf;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B900606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B900606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCppa3Rf
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1291579f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797107947; x=1797712747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rQhHprD3BDs/8VNTlybbyQTGxQoz3MJEMFHw32Bd6GU=;
        b=vCppa3Rfsi1XZn5vH/SRCG0Dkd1GQ9NnReUbbWH0eQfyQHYrIyrbHK8v6eEM/Q0a7k
         VUx/9+ZGIhvKo+VBlh/jo41aKTy+gkmMCWammp7b495e8qR4afaOh9uLCVlldZa8mo8e
         6SoLmQY0ORsZRDUKMgqr4DY+2MZTgb1fckRRQHNCSCbf5MdzeERPGR63FKMxryghQhO4
         5MRwdpZGRIeJEZMPTC+w1LZnvRkNCE5A+PQ0Ng0Uzmy+S1YBWUX9Jqr3MJGDTdV0O8Wj
         GBpDSo+oHUbm/wjBLFHxH7jnmgWTvwaxNDQnvWL18HGvZ3FmYBdnvj0eed/oWicKxG5q
         brzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797107947; x=1797712747;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQhHprD3BDs/8VNTlybbyQTGxQoz3MJEMFHw32Bd6GU=;
        b=c1i1kIXvmoI1rImJpTNgouBn1ugz43bRNcJHpowrAU+zsMnYQa/onYPU7RbH3sdJ43
         EpvZa06n7xCkeZMZFte6/yBOcrmn8uGDLdIDJbECRLG2KsE6zuhByQt3qYN6YgNKdEN7
         InVOM73s8gmrRjhd5sHE3XDrZH4j2c+os/tQbxo50aVUJomO3Glr6zuoin+dPbIcZPlU
         BY1soi0B5MyFiiAs55mtuqLSeTt9jbapEKxOHPsLeJfXnFsINOSoJq+KTffxspuqqPAF
         VNe8h+36rXFRX2vCMn0aK7D2203IdlJ8HDPQJvXmjZ4MiCc8uruITAojRCu+57QEXRoH
         41cw==
X-Gm-Message-State: AB4q+uGLpBGscrsi9CmS0wwtw+JIkx8XPouycxTW0BTdSKXGZSu1aOMW
	HNPKN9gZEdsuqgIxV6wI6O+9vkjq/lPJ2ZMN7YILdJ0WQTX+58JD5htR
X-Gm-Gg: AZFdTZeC4W1UtYwZjfowch8JDYn5fT+dYiSv+wxfE7QzQgLFOvMpgAdVvzvveQvYG5E
	7AcGCNbU3gRxf8/P8RZJOCzx7AAtYlGmIo5jgrQ6KWZBcubSf5Z9PFTjhkj16cppb5+LTWeHvvH
	bEySu+HaBX8wpo9AT1u2q4tIhx8MITPQcI3IB1QsCjJG9nov5M1B8BrIjEYB5EDfnC3oA2Qq0Ra
	qgw0d2RdgD+tTC51lBXX/HVz3kGG8LC1ZjpTjCxfdeYO9wvHI3a92vjZ4VbL2otcFRO4HSrYYr/
	zyANN9o1tiQywrxvwpXS1r7S7w7OVT0GWOH60vEGhlZshAxEJeDBgYSuQ4qrqXNx43HagIMAVX3
	2jf2y0Jft2Nay/D63hF45NQW6VNOyqo/aCPXIIWC6KScy+EGFzVU+1RXhLh4t39S2tGJ9Kp+oTC
	MbIrgFzZ8ZxroTsnlhAFSvv1RmQDgtOxMt711Gpa6UDhJiZngRKV95tXMgel3KN0CN637mucn1S
	pXeizk1Hw6LwWt3zFgvU6UALdry4s1dr7KXUbhAQWzg7w1rN56NDcVQagTYd8r3tpVWNpwgON0v
	XsiITmrlOdr1C5qOkuGaE5ESE0KTUKPI5TlcCQPa/e82LTRcCHJhwp0mn1Xaewa47pqOJ3VvPK5
	RPOc=
X-Received: by 2002:a05:6000:2c05:b0:4bf:2f54:9818 with SMTP id ffacd0b85a97d-4e558613f58mr3002703f8f.34.1797107946696;
        Sat, 12 Dec 2026 12:39:06 -0800 (PST)
Received: from ?IPV6:2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f? ([2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61b8ca232sm496762f8f.27.2026.12.12.12.39.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:39:06 -0800 (PST)
Message-ID: <34b69462-9c71-4c7b-96c6-e975b2faa2ae@gmail.com>
Date: Sat, 12 Dec 2026 21:39:01 +0100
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
Subject: Re: [PATCH v10 02/14] futex: Make exit_robust_list32()
 unconditionally available for 64-bit kernels
To: =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>,
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Darren Hart <dvhart@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>,
 Arnd Bergmann <arnd@arndb.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>,
 Florian Weimer <fweimer@redhat.com>, Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-dev@igalia.com,
 libc-coord@lists.openwall.com
References: <20261211-tonyk-robust_futex-v10-0-b67ace9ff926@igalia.com>
 <20261211-tonyk-robust_futex-v10-2-b67ace9ff926@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261211-tonyk-robust_futex-v10-2-b67ace9ff926@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 1:27 PM, André Almeida wrote:
> The new syscall set_robust_list2() needs to handle both 64-bit and
> 32-bit robust lists, but not every 64-bit platform have compat entry
> points. Make exit_robust_list32() unconditionally available for 64-bit
> kernels regardless of having a compat configuration.
> 
> Signed-off-by: André Almeida <andrealmeid@igalia.com>
> ---
>   include/linux/futex_types.h | 2 +-
>   kernel/futex/core.c         | 6 ++++--
>   2 files changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/include/linux/futex_types.h b/include/linux/futex_types.h
> index f58616d7e20b..c2fff39d4072 100644
> --- a/include/linux/futex_types.h
> +++ b/include/linux/futex_types.h
> @@ -21,7 +21,7 @@ struct robust_list_head;
>    */
>   struct futex_sched_data {
>   	struct robust_list_head __user		*robust_list;
> -#ifdef CONFIG_COMPAT
> +#ifdef CONFIG_64BIT
>   	struct robust_list_head32 __user *robust_list32;
>   #endif
>   	struct list_head			pi_state_list;
> diff --git a/kernel/futex/core.c b/kernel/futex/core.c
> index 05eb4155ca18..077c9d302e7b 100644
> --- a/kernel/futex/core.c
> +++ b/kernel/futex/core.c
> @@ -1230,7 +1230,7 @@ static bool robust_list_clear_pending(unsigned long __user *pop)
>   	return false;
>   }
>   
> -#ifdef CONFIG_COMPAT
> +#ifdef CONFIG_64BIT
>   static void __user *futex_uaddr(struct robust_list __user *entry,
>   				s32 futex_offset)
>   {
> @@ -1341,6 +1341,8 @@ static bool robust_list_clear_pending32(u32 __user *pop)
>   	return false;
>   }
>   #else
> +static void exit_robust_list32(struct task_struct *curr,
> +			       struct robust_list_head32 __user *head) {}

Breaks i386 CONFIG_WERROR=y build because the function is not used 
(patch 2, 3 and 4 fail, 5 and onwards succeeds).

>   static bool robust_list_clear_pending32(u32 __user *pop_addr) { return false; }
>   #endif
>   
> @@ -1472,7 +1474,7 @@ static void futex_cleanup(struct task_struct *tsk)
>   		tsk->futex.robust_list = NULL;
>   	}
>   
> -#ifdef CONFIG_COMPAT
> +#ifdef CONFIG_64BIT
>   	if (unlikely(tsk->futex.robust_list32)) {
>   		exit_robust_list32(tsk);
>   		tsk->futex.robust_list32 = NULL;
> 

