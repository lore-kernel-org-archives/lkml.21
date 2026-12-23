Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052359;
	b=SxJ79V6lnIx/9Qfh1hz536ab1wv2UmdaQNiPp0vlGw0HHfro3qbHhO4BOrWThYfIfCHA
	 Kwrzi8iNUHTgJKJF0ThkUN+M6pHJCoFe5iwlvl4i+5fQgcn5K4PHriwnxE+6owXRJQ+Ka
	 GAKgDHMzQ/FvlUovsUMiunUJYQQ8FWW7kduwNnn6UGOcg6xsqI4YHpWlP9bJ/Q5xpRI+k
	 Uh00TJv7EQS9ykTUUQY9mgkN8/oBK2jZvOqLqKvIIN2mTr+jyry1loIPn/hzZgIWTvChx
	 aCk7N5HS32uJIyMjO45l3X1eL7zLvAEEQIgyVAx9nfgh837PkoTs69la/wFxnGzclwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LX22DLuEBEK8e/FFnrTdCwmIqTRwuaQreIPuqYcOUdY=;
	b=qMdiYyI4WdrNdoDRxdwMGlrT9oG+6tR1ILUQ2OLR/nuOcoLfrKHl1SfoFVMXMdldWmnQ
	 Q1RFPt09hCAZqYWLXVArRJRX0BMc8FsWckKKTjnvi/DXZPIujQJ2ErC4+B7CJTziaOSCr
	 jMElAqQrNI5irJINQ0f7QPnFIw6lo3ENRhjAeD40627/hGX/fwP0RCSIArHNtJ6A+07ww
	 +vFRgA4yzn0jTmFpVdKiE8L5YtNm3IfE/5J9sjjxM4qeinELsb3NPHZqRU0dE+u5Spv7h
	 aBprEwSLR2GmgXW8OO5Wmddvszo8PabeiO6QKsjWccODOo2p6BABNxU9FgZILxI7bAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=YsPxVnPn;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5734606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5734606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=YsPxVnPn
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38acbc73b74so2315106eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798052358; x=1798657158; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LX22DLuEBEK8e/FFnrTdCwmIqTRwuaQreIPuqYcOUdY=;
        b=YsPxVnPnr/gHd1a2orcsJgdIuSt2k909eDH2wYK8JvYiIKrjRn3g2cZGynoEJ3bkiV
         0/eTjcxMGgeRe48s8M9RNqAwMfdvSD+L8VpAi0JUKeJKvG1EIwwyvlJ7tZ1EM74oPf38
         WmM7VTknRL6YfgzbsVUhuvXupyebeWB2NnQBxgVVW1CNX7Q0LawoisXfz9vbmZHLrsDS
         n6LYeOYad899P6rDgWPJMUEtjuHitQwL086jpCL55Bp/WuDOO2haYLdqyZMQzIs7oisA
         axfM3kCnu1h7WdwDS+6b5qrBDUTX/HmoSxcKvxe0o4yBKoPMn+u1dZFM37qSiqU01kXw
         ro/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052358; x=1798657158;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LX22DLuEBEK8e/FFnrTdCwmIqTRwuaQreIPuqYcOUdY=;
        b=PGc1uVi1tFBKNJ5pijYOygkvfs9N8f69tnwQD4H/xXxOd/zLBhf32wHmdAZwU2tXx4
         90zaXebNVvmXTahUN9votx6FMhGc4YkgPX3aAS8TvoxUqhCtpLcBEnhnaEQtuSz1ahfe
         i8hYZTWgMuUlnyaTmsHFslUT3sg6CbNHzHU18tb+VA0+zEm1LbQtN9IqDgxE3S67BR7s
         B5kNgV/6hyrxBFDTT4ZSpapgJKFhMr7+x4XnvXkql36OubICHcOBcZvOE5CYFTbBOwa4
         uPPP/RuIn/WuU8YKnRA2uoQwWyO2zD2O4tbpXR/NCVw079jwQdSa0VQw4wCkFdwYKHjh
         sbng==
X-Forwarded-Encrypted: i=1; AL+hErEiAm6mjcytT573EvIKBmlEopI88Tndf2EaOyxmzCrO+pU0R6I5RPqAca7g41tqut/npyH2oxTZXlm9ZsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ6Zzq3H/b52LQi6xDe8Cr+z8wyjtr7Pc0V0yQSRaamhhdSbkt
	Jj5BBKenGPWPRe+TcCdsRkJsij6d4XziKeuf6aMwdy2sZ3Efqx6sfp0cEi676kR2Wuc=
X-Gm-Gg: AZFdTZdw5DAzbJDtSQAWHtutLmYysTSITq54QtGMSdbjz/bPU4Cvf2vN3/1deH7jrZi
	tC0MfzIWyPBn9P967sULKuzuvcLv3QpSOGN9mmlroWmHkV4qtMWza0CuNmMX8FcJdN1+0Av2gjN
	9APuo3BuCw/CHAYz7Ryie3msdj0v2hhdKoT3+F1ddUaonEnTMljQMlbSEulJSBnx3MfB/uoTN0E
	fsvNUjwRKWMoLiZA5+hWoWZN5Pk0ni1h1j3Fpy2kYh5iyvQVLEqOxspdQmClEr/QckPI8uVtQhy
	S0nQJ7xJ7zmUcXfg27addRJe2WVwGIf747sf5rZ0YdwTE7pgWCEJpF2bS0GjsKRugdV/p+xzIMy
	/NSYzEEZpPeRTo8CkMDPMc9BV9igr4uQnjqkrVz3vj2xgaw5vx25YTSIhKC7lCF8JW8NJpnA4U+
	43gw3kXgOtj2twGg6z+NfTMqhUUu2ihe6KmR3YVcs3aB3agcPHvK0C4P70/9xUauTYaURrbvirk
	tGg2AUofi7JGiOGGeZaNXoVQTmB8zAQCBTTXFXt/3tYrQqWxdtDit4BS1tzeLrsg8qOAjsWpxC2
	fC7W5puc184uA9dzCa0WlAeQTii7N743xpHiaxn7p492dEUDelFGrY1BKq0WfKeQ7GNqDoE=
X-Received: by 2002:a05:693c:a8c2:20b0:38a:9d80:b4c4 with SMTP id 5a478bee46e88-38ad34a9506mr7362381eec.0.1798052357397;
        Wed, 23 Dec 2026 10:59:17 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm3601657eec.5.2026.12.23.10.59.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:59:16 -0800 (PST)
Date: Wed, 23 Dec 2026 10:59:15 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Dmitry Bogdanov <d.bogdanov@yadro.com>
Cc: Mohamed Khalfella <linux-nvme-bounces@lists.infradead.org>,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>, Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 07/17] nvme: Introduce FENCING and FENCED controller
 states
Message-ID: <20261223185915.GI724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-8-mkhalfella@purestorage.com>
 <20261203173102.GA19520@yadro.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203173102.GA19520@yadro.com>

On Thu 2026-12-03 20:31:02 +0300, Dmitry Bogdanov wrote:
> Hi Mohamed.
> 
> On Fri, Nov 13, 2026 at 07:04:21PM -0800, Mohamed Khalfella wrote:
> > 
> > Introduce two new controller states, FENCING and FENCED, and the state
> > machine transitions needed to support them. Transports will move a LIVE
> > controller into these states when an error is encountered; this patch
> > only adds the states themselves.
> > 
> > FENCING is entered from LIVE. While in FENCING the queues remain alive
> > but new requests are not allowed to be sent, and the controller cannot
> > be reset, since a reset cancels inflight IOs that must be held until
> > either CCR succeeds or time-based recovery completes. A new request
> > issued to a controller in FENCING or FENCED is failed with a host path
> > error, so a multipath request is retried on another path.
> > 
> > FENCED is a short-lived state entered from FENCING once fencing is
> > over. It is the only state from which RESETTING is reachable, so a
> > manual reset cannot take effect while the controller is in FENCING.
> > 
> > Deletion is allowed from both states. Callers of nvme_delete_ctrl()
> > assume deleting a live controller cannot fail, and they cannot wait for
> > the fence either. RDMA device removal and the TCP/RDMA module exit
> > paths hold the transport's controller list mutex, which ->free_ctrl
> > needs when the fence drops the last reference on another controller.
> > Instead the transport's ->stop_ctrl flushes the fencing works, so the
> > delete path waits the fence out without holding any lock.
> > 
> > A controller deleted while fencing does not keep the fence's hold on
> > its inflight requests. Once the state leaves FENCING they complete as
> > in any other delete and may be retried on another path before the
> > fence would have ended. This is a known limitation, to be addressed
> > separately.
> > 
> > Update nvme_available_path() to treat a controller in FENCING/FENCED
> > as an available path, both states are non-terminal, add the state
> > names to the sysfs state attribute and document them in
> > Documentation/ABI/stable/sysfs-nvme.
> 
> For the case when the the last path is in FENCING state the new request
> will be added to requeue list and will hang there until the inflight IO 
> has been failed by nvme_failover_req(), i.e. until RESETTING state. 
> That might be unexpected behavior for some applications.
> 
> fail_fast_tmo might help here, but it does not take FENCING state into
> acccount in your patchset.
> Could you, please, include FENCING time into fail-fast timer logic?

Good point. Before fencing, the error path went straight to RESETTING
and CONNECTING, so the fail-fast timer effectively started at the error.
With fencing in between, the fence time is added on the top and not
accounted for, just like mentioned above.

--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -190,8 +190,15 @@ static void nvme_failfast_work(struct work_struct *work)
        struct nvme_ctrl *ctrl = container_of(to_delayed_work(work),
                        struct nvme_ctrl, failfast_work);

-       if (nvme_ctrl_state(ctrl) != NVME_CTRL_CONNECTING)
+       switch (nvme_ctrl_state(ctrl)) {
+       case NVME_CTRL_FENCING:
+       case NVME_CTRL_FENCED:
+       case NVME_CTRL_RESETTING:
+       case NVME_CTRL_CONNECTING:
+               break;
+       default:
                return;
+       }

        set_bit(NVME_CTRL_FAILFAST_EXPIRED, &ctrl->flags);
        dev_info(ctrl->device, "failfast expired\n");
@@ -836,8 +843,9 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
                if (old_state == NVME_CTRL_CONNECTING)
                        nvme_stop_failfast_work(ctrl);
                nvme_kick_requeue_lists(ctrl);
-       } else if (new_state == NVME_CTRL_CONNECTING &&
-               old_state == NVME_CTRL_RESETTING) {
+       } else if (new_state == NVME_CTRL_FENCING ||
+                  (new_state == NVME_CTRL_CONNECTING &&
+                   old_state == NVME_CTRL_RESETTING)) {
                nvme_start_failfast_work(ctrl);
        }
        return changed;


The diff above should address the issue. Queuing fail-fast delayed work
when entering FENCING state. If the delayed work runs and we are still
in FENCING, FENCED, RESETTING, or CONNECTING it means we are still
either in fencing or connecting stage, and in both cases we go ahead and
fail queued bios.

> 
> 
> BR,
>  Dmitry
