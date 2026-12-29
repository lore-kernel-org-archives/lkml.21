Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586417;
	b=JpOeokOUSzlhUhE9z9Dc2ebg7z3sV5Iq8mNR7XyLKHcg80ZZddnWGzkUihwKnKUQpz46
	 pigqSSado81XTExWeYzdFqrOT+7TEdpuAQDXI3OIV5Dh9AVN6iZ2ym8yLgshtBcTWSaCE
	 8uRpz5PJz0Vwo9nKqTD3e68SqCtO76zUPKyKTBLrwZLcqmLMtX11o3B49b1Dvc79xdXxT
	 rsHuUKstWMnk7s0pOtf6zSld/E15vLJ4UE1henP3CkW9kRDaA18NWNoPDRxp9KPONKXIa
	 Ie9KFja/aMXPSFvA2tnfIYHOsz9C9grulXyVGLCB81SCAsu+CwMqYaN4QA5CfzKvl8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OZ5qdSUlQW1i9jmBbfHqo8IhtX+/msu9OBuB3p68cEo=;
	b=pzkRhoYOBWHq7l/YOHND2Fowb4eO4EFLyH0Zn2rnTTEGlk78U9DANYBeXDpYiC5vvIk/
	 yscLYBEBmdJPR0eQMbJ18SrMKVppox/NAwuDV8O85wgjzrkkVfQCFXPqrkiDK+Ak/71Yq
	 Ih0lez+SWPkC6q60HhaSIISTnSio8I6TEF3rSxSXCEvGYa84h5UU5jiomGG59sNqivQ4z
	 zEZEZLq0lS/o8YkgqlUV/ciACD56x4+lJzHBY5Ms01mnxRWh6ZODYh2p/u/s/Itmur+57
	 e8FWEoH9oRCvrxn11fjF7iARzRDfowGeHIfpJlz7FsntNzl6RvoDE5jPU7eyKJojbJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mgcmibRA;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05170606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05170606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mgcmibRA
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aad61c18cso22881233eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798586416; x=1799191216; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OZ5qdSUlQW1i9jmBbfHqo8IhtX+/msu9OBuB3p68cEo=;
        b=mgcmibRAgx8394FSzsvpsdY9IaMHkAPNXpQ2RefHEuytZR2Uhhu1m5eRYP7uIefFx4
         7nwwmH2pT3JqY9BcU7irI44Y0tvmMLXUlTa8JS+V8d+uJfadU0+0k2/35ETGQTQBqmuj
         28bDmPptFKUMIl/lrDaB/dh1ybt0aZXGuHnloxyK7M8Dp5+tFiOqW+KozGMdH10BRtEb
         raocq+ccP3bsXvw5HHq+Ye4vEPGI3+Zwy1GZWr1BQzYvSuOvybcSwIhw/UigVJ/cr2D6
         rmf+bKanAGKnqpeTY/aSBAHx/X+TOT+A34onPTkbNKxV3/ajHXXQsDDuXf15pcfUOoZP
         H9KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586416; x=1799191216;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZ5qdSUlQW1i9jmBbfHqo8IhtX+/msu9OBuB3p68cEo=;
        b=ie4fS1ZFrHpjyT0PGaCym/SSdIXWHEi3mgfS4YCVl2lXBK14ES63b9NUGatKpe/SHR
         /Fiibv1/ifESeOa3ACPSpOHqw7ygA613gnEhEk9TULaFNwiYXfzySJCtejynKc2RnAMr
         0PDlJPW1I7HLzr10wuJLgcPynBPjogR5e0jZVzgWfIYIoatSpbxSt9LYGMZMfH29h4qq
         8s5FQOHjPikG+wiJvpfHt93Xdxsd4ZivNd5d0E9YektYIZVFGE5AyuRLW0aFABLNMFpY
         NasoOL0CtwmaoFniGUSyPnZkf39yFBaexkT7TEx+eY18n2XmTEgyqn+uJVZFFcGLSn1D
         vQKQ==
X-Forwarded-Encrypted: i=1; AL+hErEQezPn3BQALimDcP+fqcLxQOoYmI8e8l2httKLyXe7DsRsKvKn22e1VdRkDRUoIFltp1+TL7j5lL3rkNA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHy2wTjkzWVR08PFBwbGvmIoHshkK/nCIcbtZQMN9cV/jMr2csv
	JOxU3nIOv8t71c0/v2EdkB2tTMfFlgjZ+EG2qWFJ09kmA6SW9UDOG5ejspSY5rskSO8O4mcEIR1
	XpQ+hNVw5IbtJrBnu8apRyPxLxU8rIA==
X-Received: from dycrm8.prod.google.com ([2002:a05:693c:2a08:b0:383:9b3f:7909])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:3c04:b0:38d:5778:aa58 with SMTP id 5a478bee46e88-38d5778b581mr9817704eec.18.1798586415696;
 Tue, 29 Dec 2026 15:20:15 -0800 (PST)
Date: Tue, 29 Dec 2026 23:20:14 +0000
In-Reply-To: <d7025dad-33d1-4fc1-ad1c-70c2c1156f3a@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221211120.3778774-1-samagazaryan@google.com> <d7025dad-33d1-4fc1-ad1c-70c2c1156f3a@intel.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229232014.1873647-1-samagazaryan@google.com>
Subject: Re: [PATCH v3 0/4] i3c: master: Fix IBI teardown when DAA re-adds a device
From: Sam Agazaryan <samagazaryan@google.com>
To: Adrian Hunter <adrian.hunter@intel.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Jeremy Kerr <jk@codeconstruct.com.au>, Joel Stanley <joel@jms.id.au>, 
	Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Felix Marti <felixmarti@microsoft.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 28, 2026 at 07:56:38PM +0200, Adrian Hunter wrote:
> Hi Sam
>
> Thanks for working on this. Rather than making the teardown safe, could
> we avoid it altogether by keeping olddev?
>
> The idea is to keep olddev and free newdev instead. SETNEWDA moves the
> device back to its old address as it does now, and then newdev is
> detached and freed. olddev's i3c_device, IBI info, workqueue, pool and
> controller state are never touched. If SETNEWDA fails, olddev is
> reattached at the DAA-assigned address instead.

Hi Adrian,

Agreed on keeping olddev and discarding newdev avoids the teardown, at
least this way we don't need to worry about stale device pointers, and
all the other overhead.

I think patches 1 through 3 still stand on their own alongside this
change. Patch 1 fixes an independent slot leak in dw-i3c-master on
oversized payloads, and patches 2 and 3 still protect
i3c_dev_free_ibi_locked() on driver unbind when a target is unresponsive
and i3c_dev_disable_ibi_locked() fails, leaving queued IBI work holding
slots when ops->free_ibi() frees the pool. So for v4, keeping patches 1
through 3 and replacing patch 4 with the keep-olddev approach looks like
a good combination.

For the keep-olddev patch itself:

- On the normal SETNEWDA success path, detach and free newdev and send
  ENEC again if olddev has IBIs enabled so controllers that auto-DISEC
  at the temporary address re-enable target events.
- On the rare SETNEWDA failure path, disable IBIs at the controller
  level before reattaching olddev at the DAA-assigned address and
  re-enable them afterwards, with a small fix in dw-i3c-master to keep
  devs[].ibi_dev aligned when data->index moves.

Thinking about the future too, what about taking this a step further
along the lines of your point 6 and having controllers pass PID, BCR,
and DCR straight up from DAA so the core could identify an existing
device without allocating a temporary newdev at all?

Looking at the drivers the DAT-based controllers like mipi-i3c-hci and
dw-i3c-master still need a DAT entry for the DAA-assigned address to
issue directed SETNEWDA and extending the DAA-to-core interface would
touch every controller driver.

Keeping the current do_daa() interface for v4 and leaving PID/BCR/DCR
reporting as a separate follow-up seems cleaner to me, and that way we
can eventually do away with allocating a new device altogether if simply
reattaching.

Does this plan for v4 sound reasonable to you and Frank?

Thanks,
Sam
