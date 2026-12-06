Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571777;
	b=I0gNvNugwl3XF2BNoTXGDnlFriv7jBpTqjDGeJzXeaHTIJFPbhsabP+hTMqO24W7YlIq
	 8TGwe5Izb88H8conbfouHsUUZk7IxE2B7Yb7oJZO+DB6cE9U3DNFmioWdmQokMCDUnZ6p
	 iI3O5rEZDHzYyB5sUEyBlH0UFBdrNdlj1xBeKTWhsr03vONeaKa7epRVf3L0T5n39Fp6/
	 Ggy8eDhCHv4lF1mtn4gqQ387/Y05SVLyj+mjzMXfC/d2gJFI/kYNIczInNGcH6kMDUrsm
	 P6wyWXlRqWArznKC8eIEWs9toDYqxM0E8OoFkXgEMT8vaCNhq5YupZeQAE6Rv2clBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RHLhyR5OZidlIgARCSrDzATiZilOfOMYr1bFaODhGwY=;
	b=vGiR1Z4PKBv+wnixZyBVUBNbskFNECPacqTSQ+fUR+9S+YkkFONOVs/RsNUqw8WycFg+
	 dZlIfuw6Jqi+OZIUc/wyzLTHMs+YeIthOW/uXWu4WpqaY8OxONgMtpbzoY+30g5KIgrB9
	 J3JMOF+f7tdftcBHK0ch+NaNGzgyMaGrFoacfy0Zl8VhMdC4DxXGSjaMSWxaizf3prNap
	 DoZJ4MBbcCuYkqs1kbijQ6LHJ7P7ZGHnjX7ho2IIhY7YY6OGz39d6rKLV8y/kKSLh0cRc
	 9tk29xU+4s9K6Dps/m/fqZlJOzltsvf9ZNURsE7biibPY/t/QR1uhOR+7LYbd3A17ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivVdfe5A;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCD2606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DCD2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivVdfe5A
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1059437f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796571776; x=1797176576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RHLhyR5OZidlIgARCSrDzATiZilOfOMYr1bFaODhGwY=;
        b=ivVdfe5AQtbYSGUbBvPSSq/KxwCmlrjaxqKoS4WPA6K+9Vat8+PEwSo3OLDuUtzl1s
         3IsKxlXFR3otIPdlynKtlA0as0PS9+FpUTBKJFnn8O4PIeX60dJg3zSLPJD94VDOCgyQ
         2jpfOpQ2/9pJgogQwTvhba6I4WLVZNiocOfY328+pU2vNH918I4ib3O5IUBF4oMi/hi6
         P07kQBhJm9etIU4JxvIeIulrbK5BgYfQjopT5D5xlTSCwjt7WJAp+a2qjxrx1mrlpJTA
         mqR7EoEnsA4C9+AiYfxUSDGy1OjdHeyjqLixOaVcnOwxWc4zmN/SbwF9a2X3r5twDK8l
         syaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571776; x=1797176576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHLhyR5OZidlIgARCSrDzATiZilOfOMYr1bFaODhGwY=;
        b=qwQGnypiUJWjIoW1jOgBq53Ae8zuIjidOS13xvcyYzFtQN6Eg4qpiD6hrWwpLVZ09x
         e9qdtAKiZAYnx9awZHRyIjdGFAS+hs9rCZaSXYvWzaQ+QAQhPWqWmoutjaVfa7EahHh7
         LcU/v7goDX+pFEBrajBC0Xuj0tUOHTBUAD2qi/SlbawcEmOmKicUz19Vc3lt/K8KQ+6r
         eshv34A0hDc7Jg5zweByAC/rclvPQAZ1x+LWgQ94BoFLHGxHfsEGF9mVKiNnpnt3XP+8
         yxOr/iDstVOU6QH+57Lv9IohdSbumW6pNwKk5YXj1Slff+h2S69fXVlm5AlY5H3yjLWH
         cOrw==
X-Gm-Message-State: AB4q+uFDIbWgGlomgq6c3f8/UsNZjDpZoRgtc+nki2QzT9AVQheue4iM
	8PHoDuNlsrcw/zWm5W5Tz/3HGo1NMnNozNzVORELvB+zrctnTsUfoI+/
X-Gm-Gg: AZFdTZcHCgJs55JlQL/sUvU9JN3+QaTCbWJExMGlMWXvqDsNeaBIqvi/KLikqhk8TsN
	njyRMkU6C9yZZL2gw+as9zlh9KIfMFq5YUQmQ/mJfclXxA9KRBt95TgXfE8kBc8BOkzT7Jdzjjw
	UlqKWD8ej1E1P14/J3wCzmt9ArpcfolRXDHf0F0xBuyEdsrgp9RXLwMvk9xxBHpkzkLEBH2PU7V
	DsUJEtZtdl3Am2uv0WfNYIliBD+T/N/FGVCKT0SP551ryJ/AofFjxXB8k2ZuDEkIUy3+Uzk7OOw
	i2sZCEOsavSNAvHD1Y+uPEo9qJCJ5OZiwPWRsM7KO4wW9B1pNwf9AWII7LhSlUPw74rmXyC9giK
	OAFOlcxmTZy5gYflTFeOqeHEk2SFUJn6Ze5MvxESlH6YyHio5k01k4X2mAehHTRvAjFzwjQg6BP
	TmunjTBm+S5IbiTLWIUzHs9o4VpwnOUNykzoZm+Rd1XFzgNbSy6BBfhh7XMVH1Q7FWgI/QqT/iD
	n3Tb4Ag8W+AvaPfbXPOocRkzF4jPVeIRHFcUInNw76kpaS5zuC73FDFyYJ6y57lqI493STqrYI6
	pR7EW9gLvmGY3AFZP0i+5lUckPLQ6iW0P7/lzGOtUBsvSpGCWo3w3+BmYAtq1pT7FHqDu8dssc1
	pIhTi4WOvs1taEqNJ9UZy
X-Received: by 2002:a05:6000:18a4:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4d1ecced498mr15892358f8f.53.1796571775580;
        Sun, 06 Dec 2026 07:42:55 -0800 (PST)
Received: from ?IPV6:2a0d:e487:419d:c934:db1f:58a0:980:8f76? ([2a0d:e487:419d:c934:db1f:58a0:980:8f76])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm18256768f8f.52.2026.12.06.07.42.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 07:42:55 -0800 (PST)
Message-ID: <4af6f568-77b5-4c6d-9189-c20871bcaf58@gmail.com>
Date: Sun, 6 Dec 2026 16:42:52 +0100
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
Subject: Re: [libc-coord] [PATCH v9 04/14] futex: Introduce
 futex_get_robust_lists() and futex_sched_data::robust_lists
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
 <20261204-tonyk-robust_futex-v9-4-743d68d488b5@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261204-tonyk-robust_futex-v9-4-743d68d488b5@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/4/26 5:15 PM, André Almeida wrote:
> Add a new field robust_lists to struct futex_sched_data. This field stores
> a pointer to an array of robust list head pointers, to support multi-lists
> per task.
> 
> Create futex_get_robust_lists() to get the robust_lists pointer. If the
> list is not yet allocated, try to allocate it. The caller is responsible
> for checking if the allocation failed and if it's a NULL pointer.
> Allocation is race free giving that this is a per-task data, allocated from

given that :)

> syscall context.
> 
> futex_sched_data::robust_lists has two reserved indexes:
> `FUTEX_ROBUST_LIST2_NATIVE_IDX` to store the robust list head pointer for
> the current syscall set_robust_list() and `FUTEX_ROBUST_LIST2_COMPAT_IDX`
> for the compat entry point head pointer. Those elements will be used to
> replace futex_sched_data::{robust_list, robust_list32}.
> 
> futex_sched_data::robust_lists will be freed in a following commit.
> 
> Signed-off-by: André Almeida <andrealmeid@igalia.com>
> ---
>   include/linux/futex.h       |  1 +
>   include/linux/futex_types.h |  2 ++
>   kernel/futex/core.c         | 12 ++++++++++++
>   kernel/futex/futex.h        |  8 ++++++++
>   4 files changed, 23 insertions(+)
> 
> [...]
> 
> diff --git a/kernel/futex/core.c b/kernel/futex/core.c
> index bcfa59168911..dc5b6379060e 100644
> --- a/kernel/futex/core.c
> +++ b/kernel/futex/core.c
> @@ -1124,6 +1124,18 @@ static int handle_futex_death(u32 __user *uaddr, struct task_struct *curr,
>   	return 0;
>   }
>   
> +uintptr_t *futex_get_robust_lists(void)
> +{
> +	uintptr_t *rl = current->futex.robust_lists;
> +
> +	if (!rl) {
> +		rl = kcalloc(FUTEX_ROBUST_LIST2_MAX_IDX, sizeof(*rl), GFP_KERNEL);
> +		current->futex.robust_lists = rl;

Weak-ordering architectures like AArch64 or POWER (from another CPU's 
get_robust_list, starting on patch 6) can see this pointer before the 
zeroing stores, so thus can leak the stale heap contents (from before 
kcalloc's stores) straight to userspace.


> +	}
> +
> +	return rl;
> +}
> +
>   /*
>    * Fetch a robust-list pointer. Bit 0 signals PI futexes:
>    */
> 
> [...]
