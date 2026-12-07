Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670624;
	b=MBK+Jg2KHUW7ObT5HO3SCUMSJJhjhr40jb05C9f2bWtOyTfcknfmUpnVUs60uGHn0zU9
	 JNLRifMK+lvsVFmlJmnPx6pb6n0CnP9CPK5p/Fravv6pMqTXE4BegRQ0kd4PdvisWyvbw
	 L9AMZUJpNHcvtXbwAPptuAVzahb9Nfa8AEKXQrJJO4zaNwQEdKzHchqizX2Wg25MetHP2
	 Q8MaOPjX75LVlBaD+VZkHwTddnaid2HGr1fzEk74A46axHj1bpbzWAix7zVmcC2rAFplp
	 gdHFRtHUW7mFoEI1rYEIg3yYB1f351Kz5/PK8Z81WTMVZb7nTL7LdZwhjEf7zXMsEkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=66o49VYEF4wER1zWH6GX1M0eGGca6S2ToU7pOlf/fdc=;
	b=Cgk07GEOpRYVzT3TZ0wyaGnGLD5l3c7oYyVp5NtQVH+2xdvAUn0bGXz3S4RpIqPJDNaY
	 8pQRcJnOMRNgR07mE+VvbzITZKYkhuRbG30OPegwGwdxn1g992siEN0wHzYgnPQIA51gJ
	 yJaS1bxG/fTcHzLTgTD7fh4d45d9zkc9hvhyFfZam2kqAIy0OLYrZt6RvFSW10K+YeIs/
	 Z/osx5MwP1HBuvpW9DAxvfcc+OWpKhxN74HugWpgfTyMsx71kK63T6OCDELfwAPVZZIyT
	 mtnq5smarC6iZHId5sSf3Cyd1PB/zRlyKXusGsGSvu5en3FiwFp952LeE/3mrtIVRXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPhZSMc8;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B8E606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPhZSMc8
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso589542e87.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670622; x=1797275422; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=66o49VYEF4wER1zWH6GX1M0eGGca6S2ToU7pOlf/fdc=;
        b=MPhZSMc8r8A4FrqldNgP+8J2NekysEJyaPD4g6YIHu4bv2gayB9JGgMzIVM540iA49
         9QdzRnUmScY3sxEiDcoi/RKQBulFFAp/UiUEAA+WhhxfMJtASZ7cwdS1RAalsmIu+yd7
         41V25AKEkVL3HY62TpDYHcRngp1BJa6axX774uLclnnI88VsPp9YGbKGpckrJi7HI163
         MKYhUbSeTFUlQ+b1iWYaoQWwAeXKR7rkw2iyQzePH4rRb4Vl9QtZZabGze1EzdU2hq5T
         tC5Ycrm/vJ8e56bRH7jlQDrcvTWC2hshQ0pFP5+uEwAeMKjY90lF9grIIjnZU9TmVoUB
         uJhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670622; x=1797275422;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66o49VYEF4wER1zWH6GX1M0eGGca6S2ToU7pOlf/fdc=;
        b=gDlXeqOZAy2TvfyGpz+jfHS8Suqy1WR8+FegryHD5odqWMcc2FFozs/sxe3rnwsmf4
         /2/C3UOUk8j5aWh//f4pUJFJDnrGDH7rvEG64jltKC+9D2O89Gd5/jVp+OKj6DQcVrK5
         t+vJ88lewjEmfjEryeGsgvr/e8nAt6WfiTZ+M5rYVxH+X2oKDv8+CIg7I/gUlXRMpKj5
         gw3S8/u9UvuFp7lfhKYJSWag0wF7jYxVxqbCSYslHD3RyPa92t6k7GNjEqRQtfd3iXhK
         /3Iol3hu7ouSR+SOOdPuOWM//+XajvgunGhdtDCnx5+qqqNUgUgTJ5deStW6rcief7l/
         U8Uw==
X-Forwarded-Encrypted: i=1; AL+hErFjGuTz3cjIE+302TiCMakpDrNMXmpaoFb97RKTJ5pLYg086ki87pz5TX++sNmKVtmpC2+y5ToHg3tarb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzAVbCIbgb1Wq+VWAJN7U3A7I6RyrPrGapx3+9BZoLkn+bu1bF
	JTB1UqjeMNTiL4Th7WHq/P2t1aEtQnF+MrAZB16w5Op6HsRYFZtx6SaHwLQGTbAph4M=
X-Gm-Gg: AZFdTZerZFGvKTsU+ymyTTL+mwOHfbAeVSgwYBNum098ajBjflqMQ7gmCIjOMUZrBIP
	pbKg7Njuyqyifv69VD9NVCI8U41ZxDG9qPJm/X0DFCQsAWJ4Z4dnzxoW6705fFigFhF5O80Twlk
	6nsxW2X/BBHbKQp8YX6tZ2jxjNWPt8NXMOJ5f+EE1mLg17ds90OPW5ZY5VKtX/J9Y1Q8XJ5Qmdv
	H4H3cfLcRY+hFSPjEzBtDVy8vNnpAyxLaYy6G8Z5jmI5GntA24T0cyTfefqz7OUcDtEvX7LPZ/w
	A76vUhnS1YyCbxHfC4aFoku429sD8dxM6COiEOyDY0mEKw5nNj3ZDQAAOTLw/8NKxUdQVYFShmi
	LKNcp+oW1YqnhdyhKBsRe/4DMLJjOlWtYWatwri23FNxY145y77oHTZ9MHB51VXVEx0Xx4UkbNM
	U2NGYLNLVs0n7hSEN0cg9WYbQHtlgkrAMKVaCsMh7ORIhvxQbMlDVTdLO0xhVf8TLMZDvRlaFda
	sY17eDiDNMSidUtcgXC5MBr0pKznPhX0EnMctJTKrkiqULt3w6ldgPE/84Un8Ygm2c+pqmWr6wQ
	DiWpUIJclugDlvcdnBg2fIvkz6XM4HZnFHLf5hZPSBXNzCRTB+dh9tcANBewQ/Q=
X-Received: by 2002:a05:6512:224b:b0:5c3:7f9a:86be with SMTP id 2adb3069b0e04-5c385f424c8mr2601086e87.2.1796670622230;
        Mon, 07 Dec 2026 11:10:22 -0800 (PST)
Received: from [192.168.0.103] ([91.223.70.239])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a1e7ca3esm713034e87.10.2026.12.07.11.10.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:10:21 -0800 (PST)
Message-ID: <df5c7ad4-c2e8-4c2d-9198-e3c9ff8a99dc@gmail.com>
Date: Mon, 7 Dec 2026 22:10:20 +0300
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
Subject: Re: [PATCH] percpu_ref: replace the global switch waitqueue with
 hashed waitqueues
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, dennis@kernel.org,
 tj@kernel.org, cl@gentwo.org
References: <20261207001028.523644-1-shalasheg@gmail.com>
 <20261206201537.d41706c07d347236f1dc071b@linux-foundation.org>
Content-Language: en-US
From: Egor Shalashnov <shalasheg@gmail.com>
In-Reply-To: <20261206201537.d41706c07d347236f1dc071b@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 07/12/2026 07:15, Andrew Morton wrote:
> Could you please try that with your discard test and tell us how it
> compares with the Locks64+WQ64 numbers?
I tested your suggestion with the same discard workload.
Here are the results:

Volume (TB)    Locks64+WQ64    wait_var    Speedup
          1          0.116       0.104      1.11x
          2          0.207       0.212      0.98x
          4          0.390       0.386      1.01x
          8          0.668       0.682      0.98x
         16          1.312       1.340      0.98x
         32          2.354       2.456      0.96x
         64          4.946       4.762      1.04x
        128          9.532       9.405      1.01x
        256         19.501      19.822      0.98x

My concern is sharing the table with other subsystems.
__var_waitqueue() uses the same bit_wait_table as bit_waitqueue(),
so this includes wait_on_bit() users as well. Existing users
include buffer-head I/O, inode direct-I/O waits, NFS/SUNRPC,
Btrfs and XFS.

The wakeup path in your version is:

percpu_ref_call_confirm_rcu()
  store_release_wake_up(&data->confirm_switch, NULL)
    wake_up_var(var)
      __wake_up_bit(__var_waitqueue(var), var, -1)
        /* Empty-queue check: is this hash bucket nonempty? */
        if (waitqueue_active(wq_head))
          __wake_up(...)
            __wake_up_common_lock(...)
              spin_lock_irqsave(&wq_head->lock, flags)
              __wake_up_common(...)  /* scan queued waiters */

Here, var is &data->confirm_switch.

In particular, the empty-queue check applies to the entire hash
bucket. An unrelated waiter in the same bucket can therefore
make a percpu_ref completion take the queue lock and scan its
waiters even when nobody is waiting for that reference. Address
filtering avoids unrelated task wakeups, but the queue lock and
traversal are still shared.

In this particular test, the two implementations perform
similarly. However, the test does not measure the effect of
concurrent activity from other users of the shared table.
I would therefore still prefer keeping the waitqueue table
dedicated to percpu_ref, to avoid potential contention with
other subsystems in either direction.

Thanks.
