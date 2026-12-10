Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916678;
	b=1FOF325I9Bm9FsmntOVKpR30vcvIiiZ6LurUZPJe+NB+WiuyZIVFyjHK3J/6NxpI60pJ
	 aWaH/IWcnqRSRgb2VOWJ6qRNLDJLWTv7tC5i0wjB0uVsB82qnrUdJRGIFWmgLwRwBJifC
	 sRdeCMFGXFBthleqMnrvqIvX7GiQiY4IBPZBdsHmI9PX/smaDU4YGbvAjjcQl9MdrT6bb
	 dFiKCccXhOhHDWZjtIrj2RmgVnHcGuTo1Zb2q7S/+PZhCYFD6bo+Zobyj/nK1EIL3cshV
	 rkETbIDauQZIfSGnPm0c2xJVIFwn6aE4bbuWTox5o1IvgNB8oZ6KkDZfaVlt2sTVMXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=f997XQoVKXciInSbJlxoza7MNb5reFBjJDpL+C3hkxk=;
	b=QD3H+uV+sFnF5ijaT3CPGMjehBlCtAEDeaemDZWtq+ni0ecpbbSRkLM9kcfZD6TpWctj
	 jY649jMxcnsYIc8nU7UEXW8uWBHX2zrnRR/BpZ2zbFrugLiziOk6cBC/zirVfLLGjQ+Hb
	 eELRkiB2Ce5A14j1wMeDC+wWgsi2wknzV8WWAkrRqXwedy3hWHgGXWlEGhv+vZS/grZOP
	 3QFIwko+I8yQ3S7a0a5u6FDjOizMJ/XW2m1XCGqRj33nrH7Qm51URVUQhyVuOcr6+EdTC
	 JivUO+pUfXUur47LEFx9kCu2JSpTVqMVFaUDDIiu56kI8w4aLMBmviXUMNrYFe9WKog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hkqZrziJ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF120606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF120606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hkqZrziJ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso4347579eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796916677; x=1797521477; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f997XQoVKXciInSbJlxoza7MNb5reFBjJDpL+C3hkxk=;
        b=hkqZrziJFzwkQ1sLSn9GI2KtZMiwMU+i0clgCuiTTM1R2rOHZe6zQvcAu1q0yeiaRN
         6HQreAzo4Np4F9x27gSZ6x2EZtTOCQ2tfQGRwge7FqKsbmVNSxwLFuoLw/zzrL7Kd3Dd
         s2NEQVqQTnvGwIJCrPWGzmG9suQEV22RUI+Gjt3OX3O33qmNsigjW3SHH5paAvB8rJkk
         AhuoRBJVa8wviDnZPFJQ4gwBI6NKZPlCYognk5J3o728lGFlqNlZdXtnNKR6dM3IIUvo
         4IJNQokGEfYDZDkTk/j4cyOhueE5dxCNEMRcKZceZUT8BaMt89c/agoaI5DmX8/yaQWM
         8Scg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916677; x=1797521477;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f997XQoVKXciInSbJlxoza7MNb5reFBjJDpL+C3hkxk=;
        b=pMzKZGGEIN5F9gjoN2NWO2Et9cDy6WQyNtKZGiwuB8JpdPMmkuTxkbRfSCwArj3auW
         gO48WNJ8PISxRxNJdVo/I8xureaC6qcx4YAJT3GuBq1kh1NNK7VaSByF36qM3L4fIg4q
         U+W25tgAOKdQPmJBaf24BWRjXy90tiIjhudEGmlDeCXzIFB7Q3tOMC6V4lhaxWP0iRND
         tXU6j01A3wL0y65oQ9JWM4Nw4wCXIl6M28/a+ddY3APtOZGnG+c3Kj7r9VSRJBvMj7/O
         qNOiWjMOeesYs5I0SGy21PqfhX82LLQSrvEhFWP0eoZTEuY6/fBHicm/iFAVSRdNxMl7
         sTDQ==
X-Forwarded-Encrypted: i=1; AL+hErF3kQBq3WUDrSzu4gNDHmklvBIhMzxksw10lQlKhIwfgL27PeF5buE3Dre7bDcxMw21pWcFW5Zb+sCjZkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0cpqvz/CM5vtGnl7OpPcizDsC1ssL+g5ThhVwXTtvuUgAvvhV
	dqLGsYi2y75rkeM9nTeDF81ddVD4m7d+aCxxaVN2ppc6aMFKAzihPYUX/MUPK7mweE4=
X-Gm-Gg: AZFdTZeNxYTSLCxSOYQ4N/SSOE2wkbhtepJf6jHukb6hK9X1fbCSeSDWbIegOQva9TL
	fff4CXQFDSZu8QvllawqAb/bCd4w5PFmiQnoISoTGnXA9uiGtSH3lSZE7eQiupNr6lWTu6nEQ2X
	Zp3BjOBURzaowz0wR3J3MQ/5rcSxtZ5hwdJ3Kl2gttLGTeHFJtw365M/QmFdJ71E8KQ6eHW+2jr
	8sRV1IMGWlTTyy0hAQM8l459GnyZXLJ2zK9k99LHnmbPzb1pP2jzfmibvlwqW/hH3e/Daop+exH
	2ffaTUvQ+x651rIpo4rVnAR7sXtqJI85Mq5LvB5df36cpzPXzMLOYOcEgcQsdjez8c4d0I0Ox5j
	A0ffMRR/UWDCFq/gt2giQtt/IpT7eGsY66Ojj0BfY/e/vI+wVasHCFiHi4tbaWLeZIIocyGTpE/
	Bz3ycfOw/GnFP1+GwMV+FuxZTE3tT6buj2AmJjaFu9ZWl3tpsEaqbxslNJ9yMMqQMVrfWNzpoRi
	NYlSwpXy81OMbwMEH5oJDNhG85ni1ZD4Dof9EGbuWJoW3ibDqnQtkoQWTMAnKqIqdv/iJgxuXEq
	+Hqx2FY2uPWt6CvTIj0LnGIgvIB4tQK2Nhtx6x8EUhh/sDCzhvvirbn7SCJHqBqoeBgMekdZb/G
	y8amY3sPd8HndRgks5+NVIAKnGC6Gfpe8jo3d1ucNnX7sgPOF
X-Received: by 2002:a05:693c:8642:10b0:387:465a:8e77 with SMTP id 5a478bee46e88-389bc58f6f4mr6277516eec.16.1796916676750;
        Thu, 10 Dec 2026 07:31:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm20879415eec.13.2026.12.10.07.31.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:31:16 -0800 (PST)
Message-ID: <9ec4ebda-1c3e-4af6-8f68-98116523943e@kernel.dk>
Date: Thu, 10 Dec 2026 08:31:15 -0700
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
Subject: Re: [PATCH v1] drbd: fix use-after-frees of disk_conf and rs_plan_s
 in chg-disk-opts
To: Binbin Deng <18983559317@163.com>, philipp.reisner@linbit.com,
 lars.ellenberg@linbit.com, christoph.boehmwalder@linbit.com
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20260922150104.156635-1-18983559317@163.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20260922150104.156635-1-18983559317@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 9/22/26 9:01 AM, Binbin Deng wrote:
> drbd_nl_chg_disk_opts_doit() installs a new disk_conf, drops conf_update
> and then keeps reading from the old and the new object. A concurrent
> receive_SyncParam(), which runs from the receiver thread and serialises
> on the same mutex, may install another disk_conf and kfree() the published
> one as soon as conf_update is released.  Its synchronize_rcu() does not
> wait for these reads, because they are not inside an RCU read-side
> critical section, so the object can be freed while it is still being read.
> 
> BUG: KASAN: slab-use-after-free in drbd_nl_chg_disk_opts_doit+0x16a8/0x18b0
> Read of size 1 at addr ffff888100d84950 by task drbdsetup-84/100447
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0x53/0x70
>  print_report+0xd0/0x630
>  ? __pfx__raw_spin_lock_irqsave+0x10/0x10
>  ? drbd_nl_chg_disk_opts_doit+0x16a8/0x18b0
>  ? genlmsg_put+0x12f/0x330
>  ? __pfx_drbd_nl_chg_disk_opts_doit+0x10/0x10
>  ? __nla_parse+0x24/0x30
>  ? genl_family_rcv_msg_attrs_parse.isra.0+0x17a/0x290
>  genl_family_rcv_msg_doit+0x1e0/0x2c0
>  ? __pfx_genl_family_rcv_msg_doit+0x10/0x10
>  ? __pfx_cred_has_capability.isra.0+0x10/0x10
>  genl_rcv_msg+0x419/0x6d0
>  ? __pfx_genl_rcv_msg+0x10/0x10
>  ? __pfx_drbd_pre_doit+0x10/0x10
>  ? __pfx_drbd_nl_chg_disk_opts_doit+0x10/0x10
>  ? __pfx_drbd_post_doit+0x10/0x10
>  netlink_rcv_skb+0x11f/0x350
>  ? __pfx_genl_rcv_msg+0x10/0x10
>  ? __pfx_netlink_rcv_skb+0x10/0x10
>  ? __pfx___netlink_lookup+0x10/0x10
>  genl_rcv+0x23/0x30
>  netlink_unicast+0x5f5/0x860
>  ? __pfx_netlink_unicast+0x10/0x10
>  ? __pfx_sock_has_perm+0x10/0x10
>  netlink_sendmsg+0x70a/0xba0
>  ? __pfx_netlink_sendmsg+0x10/0x10
>  ? selinux_socket_sendmsg+0x8c/0x270
>  sock_write_iter+0x405/0x4a0
>  ? __pfx_sock_write_iter+0x10/0x10
>  ? __file_has_perm+0x30f/0x410
>  ? folio_add_new_anon_rmap+0x254/0x5d0
>  vfs_write+0xa4b/0xcf0
>  ? __handle_mm_fault+0xd1a/0x1e30
>  ? __pfx_vfs_write+0x10/0x10
>  ? fdget_pos+0x53/0x4b0
>  ksys_write+0x17c/0x1c0
>  ? __pfx_ksys_write+0x10/0x10
>  do_syscall_64+0xf9/0x540
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
>  </TASK>
> 
> Fix this by caching the values needed from the disk_conf objects while
> conf_update is still held, and by waiting for a grace period before
> freeing the previous rs_plan_s.
> 
> Fixes: 813472ced7fac ("drbd: RCU for rs_plan_s")
> Signed-off-by: Binbin Deng <18983559317@163.com>
> ---
>  drivers/block/drbd/drbd_nl.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
> index b77f901fc3ef..f34ed481217e 100644
> --- a/drivers/block/drbd/drbd_nl.c
> +++ b/drivers/block/drbd/drbd_nl.c
> @@ -1657,7 +1657,6 @@ int drbd_nl_chg_disk_opts_doit(struct sk_buff *skb, struct genl_info *info)
>  		old_plan = device->rs_plan_s;
>  		rcu_assign_pointer(device->rs_plan_s, new_plan);
>  	}
> -
>  	mutex_unlock(&device->resource->conf_update);
>  
>  	if (new_disk_conf->al_updates)

Please look at your patch before sending, this hunk does not belong in
here.

-- 
Jens Axboe

