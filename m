Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013900;
	b=vzjkrI/zegVB6yYxKuKkT9DtYV088eOvvTktZ8VC3MZH7MX33OVszUEG4K3voAzjYM0Z
	 8zr/ReKbqXlOrKXSiBQolE4Q4/D+8FHwnJJDEfqL/vTa5IwVuQ04xAQ+Yx0OoTslbJHJH
	 DO6ODW66QBMdLmW/o1kb8IuRM8/s5BklSJruR8ykOmuqlVrpkmtWE53bqGhcCjcfmnOi5
	 aryyHEK+k9Sn2pfuWQAbHBDnW+OKEOmKTIWZZBULGpKIcFEInwNPKblzXBuyFJy5aa6xK
	 VW3rh/78BuqH69lCSsZvBfEXjQa7kSxjDwXM8vXC8iMf6xUCZs1PB6Ta58wgAXHAICQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ld7xvKeNjR/i49M/WewOVzAGIvmhgAm1S3yDUtYuP6g=;
	b=CFUR4lM1k8rCQRE7yZVYsE/cXL5n4xeYMAsDQ4c/0WF76mXA7ngpYyIgABZrtlvShSft
	 vA+0wi5Zj+zMTyx48G5OwAZKrHt6KhcntxsbyZoW4lvetooTFnaP6e/aWq+qIDPhWTCpm
	 1EAkSi8W6Fit2cHY4rGYsqjHSPkl80TcZiMZa3pgrmIBR3g36lmtaWHIt+3nrI/TT1NIg
	 U2KK1tnDXtB+0aJ5ZvKmvOL62QV/KUixkDghc6kJViq1L21x0Ro9QFeKhr1Fn9iSjsFdA
	 4NMrBpyArGGgx8oQbg1H+cU4ogGSlNs0RNYNVT/ism6FFSe7GjI5A1oyrq9lOe7KeKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cke3RXzi;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BA0606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26BA0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cke3RXzi
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4b467581b98so93272525e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796013898; x=1796618698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ld7xvKeNjR/i49M/WewOVzAGIvmhgAm1S3yDUtYuP6g=;
        b=cke3RXziBv5G3A+3KqKmiHHDtBWKstM6FPL5VoBS9LriO0dg/cNM4gPTiUb1Bekjp8
         cOW6uqoK2BruQnxW8yth6uVjx0TL+vkB7/HnAYSMEYODAigPbjOFKwY6LLICQNhtyNCc
         dGy2U3s9C/CK5lCYF1PT9g9ilyc3D14c3o8gdFAjf8yOqg0yKCrnOkZzCvCm9KD+q9xU
         uFquj3AdMgIOc/tZoo1DRH9OvC95+XjRd1bLnI+swOmveGqUx2PxgCtuZjVURj6Imjaq
         7Xd+CqwSeJkMDiYGMNT/2xxyfsFosOkIIdWRtyJV1Nht/I1JHn5vAXX/JMn/it1bz1FO
         7lvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013898; x=1796618698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ld7xvKeNjR/i49M/WewOVzAGIvmhgAm1S3yDUtYuP6g=;
        b=qTu3p50B3iFq5CSgYY0jwmGPvNLxIuApVZXDd3TTskBuRsWanUrYlcQuGFg4ivM7n5
         /0Q4ZAaQqM/MSZHWPghuU+hzdDNFNymX3ZK+hSKAz2nEpOGrOMG5Pk9rJx6lP7dz8FO6
         u2g1Df2qdn0GstlJ5shRBMj8UkBxNM2P90DLMd739U47tPt/FsIn3Y1qJsJg2rhka11c
         Gt2O0QclFD4y2EsheZYdlCwIymoaVgu4zNyZRG1C6fQ0OwQ/0ADIRahEyOb7A0y18thF
         kFeTtPoKD1CUN++lRyQsr6YOR02MxhnotdeYSYTi3u/Z18F2Tv+PQOB6J7LuwrUqJQ0H
         QtnQ==
X-Forwarded-Encrypted: i=1; AL+hErHcP2O6VX7ol5UESikPtQy6wmOUC6HxfdSzUyYE22LCwnRmMDPLhOI5LnTrRvUz3aLCWrybefnXoCsR7OE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GOiHwKARdzm7XqZV29uhXGOWyeGPEfB0mWWGlaJE4991PBbhQ
	SvyopgNg58+Za4pumkB0KdjtpgL8pgpMe03XedTMQTv/eTmHrOIu6w/P
X-Gm-Gg: AZFdTZfOY6HWWYy1JK/Hx8mMcV3bFO8izh+Kg997BPs8ivtC7gjvRAq4lajSPn4iFUW
	RVk22Ju8ToMCEeBXoFU3aSOJUv3Lte9ANJcbEuzGvd/TqRpNKl8zGzA17lffqi7L7ApwK42x/tn
	nyzUcRKSjl++qmNJrgindeQLRFAxoO7hpPM30Vej9CY6A9E1FHPVdlQHqhAd6z9cMa5mJePTq1/
	KoiPR8fp+6tb32ywap+QEFslclLApowScH/tWtpetLMwL4SgNQ1N50vq4QRYEyyNi5sqhoicmzZ
	UHSeoDGA2zqp2FL1gtg4JXIwxb50PWQojiFyvSlBzAZI5oTTp1kywL9l2ge0fqt1W85OqHNX1rY
	eIiItx8u0Z+dFVsScuEMpWENgg5Ar/sTnNiJ4Gy2QYRkb/wQLQOvMuUo7jM/qTEc/yZ85pXrGPU
	odD+82Yglz49m4HMw78+9X3cdWF1o/+Yk7Xm53sLN7NjEgb4o4fk0cWdOzWquzj7eaxFR5O2S69
	gptDcPQbaRjY06UmMZCEcVb1/vbYR5uOwp0k2Q3q+KVtxX/CQVDAf+gv856LHCLPy1Viyx/CM0c
	yyBqIZ5dBcerkaVpRYjnJUBg6mv/qJq1rLZRqvkohoJStTtISQWq3FoZZVNatpkJxK6nkRl9ofA
	CkFW1RgYOw4ir99DfIChh6UbfmiVA/heykl7prG454/88dJyBYw63fEmBDPHV42nkhd2UyUg=
X-Received: by 2002:a05:600d:82e4:b0:4bb:6847:7927 with SMTP id 5b1f17b1804b1-4bb8882677cmr668706655e9.7.1796013898375;
        Sun, 29 Nov 2026 20:44:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-095-114-224-004.95.114.pool.telefonica.de. [95.114.224.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8960068fsm362875235e9.4.2026.11.29.20.44.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 20:44:57 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Wen Yang <wen.yang@linux.dev>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Gabriele Monaco <gmonaco@redhat.com>,
	Nam Cao <namcao@linutronix.de>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 04/14] rv: Disarm HA timers on the storage free path
Date: Mon, 30 Nov 2026 05:43:35 +0100
Message-Id: <20261130044335.31832-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <0ab3632933008e028855e158b4b978881a2715dc.1793900349.git.wen.yang@linux.dev>
References: <cover.1793900349.git.wen.yang@linux.dev> <0ab3632933008e028855e158b4b978881a2715dc.1793900349.git.wen.yang@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 6 Nov 2026 01:49:04 +0800, Wen Yang wrote:
> @@ -607,6 +631,7 @@ static inline void da_monitor_destroy(void)
>  	 * pending, we can safely assume no concurrent user.
>  	 */
>  	hash_for_each_safe(da_monitor_ht, bkt, tmp, mon_storage, node) {
> +		da_monitor_free_hook(&mon_storage->rv.da_mon);
>  		hash_del_rcu(&mon_storage->node);
>  		kfree(mon_storage);
>  	}

da_monitor_destroy() also needs rcu_barrier() after this loop so
in-flight da_kfree_cb() callbacks finish before teardown returns.

> @@ -551,6 +553,12 @@ static inline bool ha_cancel_timer(struct ha_monitor *ha_mon)
>  static inline void ha_cancel_timer_sync(struct ha_monitor *ha_mon) { }
>  #endif
>
> +static inline void ha_monitor_free_env(struct da_monitor *da_mon)
> +{
> +	if (da_monitoring(da_mon))
> +		ha_cancel_timer_sync(to_ha_monitor(da_mon));
> +}

A handler that already passed da_monitoring() can rearm the timer after
da_destroy_storage() clears monitoring and cancels it. The RCU callback
then sees monitoring disabled, skips the final cancel, and frees the
storage with the timer still pending.

A local stress test with 800 deadline tasks hit "ODEBUG: free active"
three times in each of two runs with a 300 us delay around reset and
once without it. I tested v8 patches 1, 2 and 4 on 7.4-rc5 with KASAN
and DEBUG_OBJECTS_TIMERS (up to five debugobjects reports per run).

Could we initialize the timer at storage creation and cancel it
unconditionally before freeing storage?

Thanks,
Karl
