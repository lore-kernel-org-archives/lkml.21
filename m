Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939279;
	b=B3GDIBxtVYypEZOKONd86a3eFdi3Rjh3vYMEH9ZjE8/h3pCoGriIIZ42DE6cWA5iIoZp
	 O+Y4YifyxoMQGK+UzH38D83cJkkWrR2/iHTAj0rPLxQ98ZQsl4wUoiYndByKoBOdn6voh
	 jSPoocOxpOOiv457XQq15CwXFcwvqqnC/Rj0Zn5qFKo7ahtIogKII56yIopd0s4omPpSy
	 Rf+MniwwmgOYT32mRkxGX1sIRuctSq9F/SlyX/8EB56bJAogdAkzVtR7vB39meThXxvzg
	 nDZEDwwpzxbISpKwo2/zpKN6GyIIybpbjG4BTeZygCIMBZAJ9VaDGJXvTHYU8eBjxvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939279;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Date:Content-Type:Content-Transfer-Encoding;
	bh=qaPi0KKrgolAQ8E8E7fQr8nBf1JsyVEvJBlEtPjCpzo=;
	b=wJy+Ob4TxLh6lXR1gz+MurwaUbapkNW741GvkF8tYqGnd1d+Y8AD16mEIkn7O9Cv/MW+
	 1RZjPlShjva0U82DSlQi/lVqQfZio+mzqFOOcGtM2VAxsFsIFKqntXTUQHLzvrLVSIHVv
	 DyGkaED/73qBnEEBjiMm84HAUvLyDJ002csYLv5fdDWEH1pl0V7igyZZc2Jbljl1MrnHR
	 yfjlr3edXdAjsoZihl8kTjhA5+aX5lUVKdgRe95qMXBQWK8aaPB3L6t+j95W6liRGPgmv
	 WwuX1IfQd6H6z1bI46wGOB6UCWfKfZhaqpRxnMpJUBcHcDDAiLS4JooZ7jColKXwJeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cUgGIKF7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="MKM/ocr/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73CD606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B73CD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cUgGIKF7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MKM/ocr/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797939277;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qaPi0KKrgolAQ8E8E7fQr8nBf1JsyVEvJBlEtPjCpzo=;
	b=cUgGIKF7NhTyy+B6Q7Wlr5nKhRrt7j40DncMSAoVhE53Ly++VMt61BNev+SlSG7v6N5Crx
	DaazzfBejVms0qPdUVzLodXPSGyYbzfjP4ZbKPDPq9DH+8ERMFbpyoC77/xIjIszQVkqzC
	J8DIla8/KWHFfKF4KlDRM5PFFwkGTk0=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-498-11G7GyeOMYOeWpJuDpeYIQ-1; Tue, 22 Dec 2026 11:34:35 +0000
X-MC-Unique: 11G7GyeOMYOeWpJuDpeYIQ-1
X-Mimecast-MFC-AGG-ID: 11G7GyeOMYOeWpJuDpeYIQ_1797939274
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbe929886dso9331515e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797939274; x=1798544074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qaPi0KKrgolAQ8E8E7fQr8nBf1JsyVEvJBlEtPjCpzo=;
        b=MKM/ocr/EdRM0CbEtLluBW08X6UDoxE6nSsJyuL6kBIWbheWjC8ewwMRtH1Eor1nij
         L/pjGDJcG8VcocScoMzW8/If6fs0S8bCOS8+Z6liX5fVIp3NHDSXEgLsD2Fs9w+BLSry
         orSG6QoH7D0KUhIcwSpgY8twJtbX9tPIjEW9GSqa+OKGRNOAAwBA14WNuIvNDNCMSIzG
         spXeLPstEP/e6EimJ8/91qdSVOOYomMUGyr4Oq1Z8Pz6It0iLPUP16mvWPP3LBaMpymC
         fI5LKEG588zLmPvycCOOdafHZeB0K7P8+ZahUf5Q0AYzNj44us2KN+pzZnOZ+NYgWx6h
         PaLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939274; x=1798544074;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaPi0KKrgolAQ8E8E7fQr8nBf1JsyVEvJBlEtPjCpzo=;
        b=wiPeDOEksji555GQHlP5eqdBd04sxbhpq16RJJm6RDYE18xet5H99GoY/a+2gFGTkk
         PS2MjpIZO6xsEvx0lGMdJQDkkRXcI6TPgGc/XZJIut51l2seYEHHwnKqxvjeLXh5H92a
         RxuJuMiFroRxxnjUDX0LladZR2ufel8ay5+xqJ6Tae3oQjoM6dZJ5Shovb99MZnMt1sr
         KpHqLjDAmY09Pg+q3Hu/JuXHEWm3zIP2Y9vgcaGcvkl2CqZQqXHh1Q3HvjohOI+e98AF
         1tDzaRsFdqWducfAiWJiHz/zBXXovDrZCGodCg4uAKabnUWqLJe8BC8oiMGmA71cTw8u
         uzfg==
X-Forwarded-Encrypted: i=1; AL+hErENXwqkO/Hx2bt6Kg484ggvD5xF5UsQIy3mvefmzz2hczIxBSKBsbWbVH5sT+HA4hyrgTJVNGvfDJb0/c0=@vger.kernel.org
X-Gm-Message-State: AB4q+uExogAKtH5idi/h4CYgWyvvy//21pua9QGLYg5JfEyZBMAgbWok
	SHGOKvW4BW4ow5GVMsX9VGHaawEAQbsjgRsW6pFvzW1g7jmqBS9mLaQao7rAxTRty/vyh/q0oxH
	vd2784qhU3kIn+yhc4UWppTBlP5fsZ1dnrSRm+/eCBxmkgysjuRYNeukfdl5tVrZ4fg==
X-Gm-Gg: AZFdTZf6lQAL9z4+rrJ2d7ponSDkcvGJ2n6LJfd/LzmypkKWLlVytHtPgXeaKbpxutY
	xlyuhhpq1iIJ6BbyeUca7nYQsahf1y/VtD8sGNIPzobCNw0kCr5JvYJWrUy18v9O2srdjVCJW7S
	hpRa0M3OlSEbijZ7UyNbyIXKq0zYYawXeThVtrog9eldgupdgWUVY8YM1D7/WFEdD1Rt44YBlkZ
	ASnDe76RpoFDXPOCx6V5fHdQo9AYq9HYAF4gRgatmuRIt07v4aWnS9e4YUuaaFzcOS6dE2no4Ac
	u2f6VVEA3RrOgwZeolREEMZDgLNVx7EwZuvEYyFquVykCguIHKd7kYrh6avey46kj2YnOqLIBRc
	St7qNMzckgDTYQCjLktekE/tGmwQrSZTgvUKGiwyus3yM35yfVEN5AQRQPw==
X-Received: by 2002:a05:600c:3b9e:b0:4bd:d203:9e33 with SMTP id 5b1f17b1804b1-4bdd2039fbcmr25258795e9.32.1797939274219;
        Tue, 22 Dec 2026 03:34:34 -0800 (PST)
X-Received: by 2002:a05:600c:3b9e:b0:4bd:d203:9e33 with SMTP id 5b1f17b1804b1-4bdd2039fbcmr25258295e9.32.1797939273871;
        Tue, 22 Dec 2026 03:34:33 -0800 (PST)
Received: from [127.0.0.1] ([185.168.96.228])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm286684825e9.11.2026.12.22.03.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:34:33 -0800 (PST)
From: "Gabriele Monaco" <gmonaco@redhat.com>
To: xyangxi5@gmail.com
Cc: rostedt@goodmis.org, namcao@linutronix.de, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, "Wen
 Yang" <wen.yang@linux.dev>
Subject: Re: [PATCH] rv: cancel HA timer after RCU grace period in
 da_destroy_storage()
Message-ID: <hylki-bIJBkKiQ-iyJ06okn0@redhat.com>
In-Reply-To: <20261222102227.2480342-1-xyangxi5@gmail.com>
References: <20261222102227.2480342-1-xyangxi5@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 11:34:32 +0000
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On 22 Dec 2026 at 11:22, Yangxi Xiang wrote:

> In per-object RV monitors, da_destroy_storage() cancels the=20
> hybrid-automata
> (HA) timer via da_monitor_reset_hook() before unlinking the entry with
> hash_del_rcu() and freeing it with kfree_rcu(). Under=20
> CONFIG_PREEMPT_RCU,
> the exiting task can be preempted between da_monitor_reset_hook() and
> hash_del_rcu(), and even if reordered, concurrent tracepoint readers=20
> that
> already looked up mon_storage under RCU before hash_del_rcu() can=20
> still
> re-arm the timer via mod_timer() or hrtimer_start() after
> da_monitor_reset_hook(). As a result, kfree_rcu() can free mon_storage
> while its timer is still armed, leading to timer list corruption and
> use-after-free (reported under CONFIG_DEBUG_OBJECTS_TIMERS as):
>
>   [   10.928302] ODEBUG: free active (active state 0) object:=20
> 0000000082af4b76 object type: timer_list hint:=20
> ha_monitor_timer_callback+0x0/0x4e0
>   [   10.928426] WARNING: lib/debugobjects.c:629 at=20
> debug_print_object+0xd6/0x120
>   [   10.961700] Call Trace:
>   [   10.962269]  <IRQ>
>   [   10.963898]  debug_check_no_obj_freed+0x38f/0x3f0
>   [   10.969212]  __rcu_free_sheaf_prepare+0x160/0x250
>   [   10.972055]  rcu_free_sheaf+0x1f/0x100
>   [   10.973675]  rcu_core+0x4e7/0x1390
>

Thanks for the patch, I believe that's the same issue addressed by [1].

Also from a quick look, you seem to be doing something strange, why=20
would you call
kfree_rcu() from an rcu callback instead of serialising everything=20
together?

What you do seems to be working by chance because rcu_barrier() waits=20
for long,
there's no need to delay the reset to an RCU callback unless you do a=20
synchronous
cancel, which is what [1] does.

Or am I missing the point of your submission?

Thanks,
Gabriele

[1] -=20
https://lore.kernel.org/lkml/e55a9daee462611cc1261e067473edd0cfd175d3.17972=
63673.git.wen.yang@linux.dev

> Unlink mon_storage with hash_del_rcu() first, cancel any pending timer
> with da_monitor_reset_hook() (leaving monitoring set so a subsequent
> da_monitor_reset() will not skip cancelling a re-armed timer), and=20
> defer
> final teardown via call_rcu() to da_free_storage_rcu(). Once the RCU
> grace period elapses, no reader can look up mon_storage or re-arm the
> timer; da_free_storage_rcu() then calls da_monitor_reset() and frees
> mon_storage with kfree_rcu() so any in-flight timer callback completes
> before the memory is freed. In da_monitor_destroy(), call=20
> rcu_barrier()
> after tracepoint_synchronize_unregister() and before=20
> da_monitor_sync_hook()
> so pending da_free_storage_rcu() callbacks complete before waiting for
> in-flight timer callbacks.
>
> Fixes: 4a24127bd6cb ("rv: Add support for per-object monitors in=20
> DA/HA")
> Fixes: 74e17bd6fc8e ("rv: Ensure synchronous cleanup for HA monitors")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
> ---
>  include/rv/da_monitor.h | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/include/rv/da_monitor.h b/include/rv/da_monitor.h
> index 6fc5ef8..51241f3 100644
> --- a/include/rv/da_monitor.h
> +++ b/include/rv/da_monitor.h
> @@ -543,6 +543,15 @@ static inline monitor_target=20
> da_get_target_by_id(da_id_type id)
>       return mon_storage->target;
>  }
>
> +static void da_free_storage_rcu(struct rcu_head *rcu)
> +{
> +     struct da_monitor_storage *mon_storage;
> +
> +     mon_storage =3D container_of(rcu, struct da_monitor_storage, rcu);
> +     da_monitor_reset(&mon_storage->rv.da_mon);
> +     kfree_rcu(mon_storage, rcu);
> +}
> +
>  /*
>   * da_destroy_storage - destroy the per-object storage
>   *
> @@ -562,9 +571,9 @@ static inline void da_destroy_storage(da_id_type=20
> id)
>
>       if (!mon_storage)
>               return;
> -     da_monitor_reset_hook(&mon_storage->rv.da_mon);
>       hash_del_rcu(&mon_storage->node);
> -     kfree_rcu(mon_storage, rcu);
> +     da_monitor_reset_hook(&mon_storage->rv.da_mon);
> +     call_rcu(&mon_storage->rcu, da_free_storage_rcu);
>  }
>
>  static void __da_monitor_reset_all(void (*reset)(struct da_monitor=20
> *))
> @@ -600,6 +609,7 @@ static inline void da_monitor_destroy(void)
>       int bkt;
>
>       tracepoint_synchronize_unregister();
> +     rcu_barrier();
>       da_monitor_reset_all();
>       da_monitor_sync_hook();
>       /*
> --
> 2.34.1
