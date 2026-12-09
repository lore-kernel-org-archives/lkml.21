Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831187;
	b=OYOZ0u3Kro6ZUsWbmeomOGaxc9OGYOa5b5fylz3s5yIBmXhZ3wW5GsiIasvyeA6mLEqf
	 XzQxTXOdMhJ1kuNkY/S2Vr4ekMAxXObWtKOieu8fkJTM04qaIXHtB8psyTGBZ/GhesZaW
	 7ehVRI83eTJS2P6SZomk70P5GndV9jdBGaHL3QDoadTKysHYn2q0JqHE6CqOHTmkrpGeX
	 fuVs7CPQppjsJ1Ka21cHAuXpvyATsnjqqFV6RyGUyzGkZq4Ngm8SMH8nP4Xlf2Shauv/D
	 PdeSesk8HoAq7vxWDAHtP8DCHbT379w9tWY5BNoJRpiMBUAsfjyUMEpZMdgU6qc1UWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831187;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ubQQ69YJUWvgUBWWGSiqWTHcUYJV940WPPf/iwNk9VE=;
	b=dQypyzwIKLtKa1US904+w8q+aKpmHK+B7pgofvd2iZ91YD8IWVIxJREOnNAvQafcZk91
	 u5gxNgNINPvEwqq70Bt7JeMGEWzjhDirmarRR6MSQ4In+I8x6QQXMR0riPw+MC54814pH
	 nGP362B/qBz4AoBkKhKXTVQVJvhUqFAWEyFPZwLqfWZsMugJyKi5sNrtaDALqUMnhmfjq
	 Z++MWUi3EZj1rN3VKBh/3rII8H2HdunhX0G5P94CzSmJYsNpnnoap58kxcYfVwNDRiRFB
	 q5KzjOAHosDlXXQZV3/V1b5Qn9uhftYzq0etgISlPJlftUREwT7hPgBC0jR5O81qSng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=IDMqAaW7;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20091606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20091606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=IDMqAaW7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=ubQQ69YJUWvgUBWWGSiqWTHcUYJV940WPPf/iwNk9VE=; t=1796831187; x=2112191187; 
	b=IDMqAaW78hvpGM59OStyoBbAQMr4eNzmM8rF/QasnmMrRT0+MSqYmCVZqP2IXJLKU7HIQXZypJ0
	oFk0lv9e1y0CboN1NTbqdt1l/y/spVecCC8e1h+/a+OZMvsV2w1Xb2XianxizdXITRMOV3Wonq5Pn
	Kgdniod8wJf/EIY6qM31MBpYnfuAbdg3LV6e2Wik77Abp/wPZRpZlLZevS6Y2bkmd9jdRMFYtVTZg
	3TKXVP/k16mD6/YSFgDVFrz+iYPfdqZAddwHUyIKtZiTkQLkIpa8kBfkFHmLhHquaJKyUJioIN6ab
	XVQ7aQiYONvV0JwGHD8oW80Cp3rFOnWx6MRg==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJs5-00000003zRQ-3KBZ;
	Wed, 09 Dec 2026 16:46:22 +0100
Message-ID: <03df7a4f-b2ad-47e9-b5a5-1a4ed50900eb@igalia.com>
Date: Thu, 10 Dec 2026 00:46:16 +0900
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
Subject: Re: [PATCH v3 3/6] sched_ext: Add p->scx.bpf_priv for O(1) task
 context lookup
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261206053728.2026272-1-changwoo@igalia.com>
 <20261206053728.2026272-4-changwoo@igalia.com>
 <de52814856da3287b353abc48ca64358@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <de52814856da3287b353abc48ca64358@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/8/26 9:57 AM, Tejun Heo wrote:
> Hello, Changwoo.
> 
> On Sun, Dec 06, 2026 at 02:37:25PM +0900, Changwoo Min wrote:
>> +	/*
>> +	 * Not in scx_reset_task_fields(), which also runs when @p leaves the
>> +	 * ext class. The value stays until @p leaves @sch.
>> +	 */
>> +	WRITE_ONCE(p->scx.bpf_priv, 0);
> 
> ops.init_task() should be able to set the value. @p may still be on another
> scheduler when ops.init_task() runs, so the value would have to be staged
> and then installed when the ownership switches. Maybe
> scx_bpf_task_set_priv() can stage the value when called from
> ops.init_task() for @p, and scx_set_task_sched() can both clear the old
> value and install the staged one? That'd also remove the above comment,
> which is a bit confusing.

Done in v4. Called from the scheduler's ops.init_task() for @p, the
kfunc stages the value in p->scx.bpf_priv_oob. scx_set_task_sched()
installs it when @p switches to the scheduler and clears the value when
@p leaves, so the comment above is gone. A failed or cancelled init
drops the staged value. The kfunc recognizes ops.init_task() by a
marker set around the op in current, and also requires in_task(), as
an interrupt on that CPU sees the same current.

scx_qmap and the scx task data library now set the value from
ops.init_task() too, which also covers the tasks that never get enabled
under SCX_OPS_SWITCH_PARTIAL. The selftests check that the staged value
reaches the new owner when the scheduler loads, on fork and in the
sub-scheduler handoffs.

> 
>> +	/* Fast path, rechecked under @p's locks below */
>> +	if (!scx_task_on_sched(sch, p))
>> +		return false;
> 
> A scheduler isn't expected to call this on tasks that it doesn't own, so
> this only speeds up a cold path. Maybe drop it?

Dropped.

> 
>> +	locked = p == current->scx.kf_tasks[0] || p == current->scx.kf_tasks[1];
>> +	if (!locked && (scx_locked_rq() || current->scx.kf_tasks[0]))
>> +		return false;
>> +
>> +	/* If no lock is held, pin @p by taking its locks */
>> +	if (!locked)
>> +		rq = task_rq_lock(p, &rf);
> 
> select_cpu_from_kfunc() has a similar test. Can the two share a helper?
> I think the rule can be:
> 
> - From an op called for @p, the lock the op holds covers @p.
> 
> - With no lock held, grab the lock. As only the ownership has to be
>    pinned, p->pi_lock alone should be enough here.
> 
> - Anything else can trigger scx_error() instead of failing silently, as
>    the caller can always tell from the context it's in.
> 
> select_cpu_from_kfunc() currently tests task_rq(p) against scx_locked_rq()
> in the locked case, but AFAICS switching it to the above should be fine.

Done. scx_kf_pin_task() implements the rule, and both kfuncs use it and
trigger their own scx_error(). For select_cpu_from_kfunc(), the only
behavior change is that ops.enqueue() can no longer pick a CPU for a
task other than the one being enqueued, as ops.select_cpu().
rq->scx.in_select_cpu had no reader left after that, so v4 drops it.

> 
>> +	/* The sched owns @p from after ops.init_task() until ops.exit_task() */
>> +	state = scx_get_task_state(p);
>> +	if (scx_task_on_sched(sch, p) &&
>> +	    (state == SCX_TASK_INIT || state == SCX_TASK_READY ||
>> +	     state == SCX_TASK_ENABLED)) {
> 
> If scx_set_task_sched() always overwrites the value, I don't think the
> state test is necessary.
> 

Dropped. The kfunc now compares p->scx.sched with the caller, which
works without sub-schedulers too since p->scx.sched is maintained
there now.

>> +		/*
>> +		 * Lockless readers may dereference @priv. Order the stores that
>> +		 * set up what @priv points to before the store that publishes it.
>> +		 */
>> +		smp_wmb();
>> +		WRITE_ONCE(p->scx.bpf_priv, priv);
> 
> smp_store_release()? For 32bit, how about just making the feature depend
> on CONFIG_64BIT? That should take care of the torn value concern too.
Done for both. The kfunc and the install in scx_set_task_sched() use
smp_store_release(), and the kfunc and those stores are built only on
CONFIG_64BIT.

Thanks,
Changwoo
