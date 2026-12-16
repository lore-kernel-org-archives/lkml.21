Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420140;
	b=T6AeVHPaN0oj85URFowFPJou4wx0EEW86fad/ztsKit7A7/bYyPL/rHCAUKmd6/MQATD
	 if3Xly7Bv0XwhJk/KZt7W+9EKfiF/w4IJGPk9rhfvcNl9ZYJYnblDFMDUrQ58eLpKf79n
	 E2nvmuW+6qAvFR2r18xZ0/3U/zFrEOHkhxhoGZ8ie7iFopBF22sCLNT4qc1juc3bTH3HU
	 q7KShzqLAKZM6Sy2I2ZCN7bhFQKSdi7+SHKngGU2sEUH95G8OY+uVZDeYyPV3bnJDil7L
	 JIVoHkCsJits6yVH0+i+ZaGwkdcZuRvr6MfB6jGRTjM4w9pVA8FmM1joYWYfhK9+d6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420140;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=qkQ5iKbVuAO3YAw4dAqm++BaiV7TxKnkJlyklwIWwOg=;
	b=gO/aFM0PSokK0bOc7S4oRcqImsI4i+6WMbbR+pUXbhJOjSmPqVFEXNZOh+3U6M3rGLli
	 6TlBqiQy1samklIGpf2AFyuGaGLc5GmsvR1Xkssv9dkMe43PJUssByzyg/frxQw1OkH2U
	 v2lXUJwfXMBAENUQ42jiGb+RkiGGrzsbatmqEvBmyrGyzvdxIRjUviLOv2WW3PZ2kt7ho
	 /OeXLlzbTmK/xM3GL4E9+aQhGw26/gFlVTS6nfXVJdTJHHaLvd8alz9fEFmkoq5Vfsbb1
	 kBewSxNI8hFP9jtJaHBd7Fy1TKf/6PCeEGP3/aUY1F+rrFzwTfL7aJgBtpeSol4xr1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sN4zd4DM;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E30606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E30606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sN4zd4DM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1210E4E419E0;
	Wed, 16 Dec 2026 11:22:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D92D660887;
	Wed, 16 Dec 2026 11:22:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0DB5B103C1EE6;
	Wed, 16 Dec 2026 12:22:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797420136; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=qkQ5iKbVuAO3YAw4dAqm++BaiV7TxKnkJlyklwIWwOg=;
	b=sN4zd4DMnwGst7vGMWNt0dypWQJm2z/F+dIB+SDrrwI6GVqhuG0d0q1sG6IYww80Q8zYfU
	4zRUhQONOf1YcYysL8RBFEJZ4brmfylth1D53vsOinvxqDD7Lz6BBTXqS1o9Jd5c6AXX0X
	xjpzACObtfOW8J/wEWeSbwK8qsLYhRohCpHyLx081d8pilpZQJ30+aDuamvhLjN1TxeLS1
	1R1+o7kjTyg2VgPY/YRIqs4Z+2HAukvL/rOFeVpwMH/Lu8OI0SfTL3UHlbEjAMyGcKgDL+
	hJdI0afmc/KKy78/l6w0whC/9CA00/RB0hjv048VYJfbcZLEc5N6h7/Q3n4/CA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Cc: Alexander Aring <alex.aring@gmail.com>,  Stefan Schmidt
 <stefan@datenfreihafen.org>,  "David S. Miller" <davem@davemloft.net>,
  Eric Dumazet <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>,
  Paolo Abeni <pabeni@redhat.com>,  luob87709@gmail.com,  Simon Horman
 <horms@kernel.org>,  linux-wpan@vger.kernel.org,  netdev@vger.kernel.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] mac802154: disable beacon and scan work
 synchronously during teardown
In-Reply-To: <20261214091700.500-1-luob87709@gmail.com> (Bin Luo via's message
	of "Mon, 14 Dec 2026 17:17:00 +0800")
References: <20261214091700.500-1-luob87709@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 12:22:12 +0100
Message-ID: <87mrq5cvx7.fsf@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 14/12/2026 at 17:17:00 +08, Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org> wrote:

> From: Bin Luo <luob87709@gmail.com>
>
> mac802154_stop_beacons_locked() uses cancel_delayed_work(), which does
> not wait for a currently running mac802154_beacon_worker().  While
> ieee802154_unregister_hw() holds RTNL in ieee802154_remove_interfaces(),
> an in-flight mac802154_beacon_worker() can be blocked waiting on RTNL
> inside mac802154_transmit_beacon().  Once ieee802154_unregister_hw()
> releases RTNL, the worker resumes and unconditionally re-arms
> local->beacon_work for local->beacon_interval.
>
> Commit f89a03c1e1db ("mac802154: Cancel scan work synchronously during
> hardware teardown") added cancel_delayed_work_sync(&local->scan_work) to
> ieee802154_unregister_hw(), but missed local->beacon_work.  Because
> destroy_workqueue(local->mac_wq) does not cancel pending delayed-work
> timers, ieee802154_free_hw() then frees struct ieee802154_local while
> local->beacon_work.timer is still active, triggering:
>
>   ODEBUG: free active (active state 0) object: ... object type: timer_list
>           hint: mac802154_beacon_worker+0x0/0x990
>   WARNING: lib/debugobjects.c:629 at debug_print_object+0x189/0x2a0
>   Call Trace:
>    debug_check_no_obj_freed+0x4b7/0x600
>    kfree+0x2db/0x530
>    device_release+0xc8/0x240
>    kobject_put+0x14d/0x280
>    hwsim_del_radio_nl+0x136/0x1d0
>
> Use disable_delayed_work_sync() for both local->scan_work and
> local->beacon_work in ieee802154_unregister_hw() before destroying
> local->mac_wq, so neither delayed work can remain armed or be re-queued
> (including by a concurrently running mac802154_rx_mac_cmd_worker()).
> Also check mac802154_is_beaconing(local) before re-queueing in
> mac802154_beacon_worker() so stopping beacons does not schedule an extra
> delayed tick.
>
> Fixes: 3accf4762734 ("mac802154: Handle basic beaconing")
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
