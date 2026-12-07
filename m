Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603659;
	b=pDIoi2Hrh7m9aj+17iB21/xeI6iN+bTFD79SeOfFAxM/7mvgkg3PBWxYU2eDHByYJvMa
	 yhJlqESWjVGkHtXP0eyFma1+kMPDj/Y58o81x7S1AuydJd6G/heRH2hZrUhugEJtrJQOw
	 n2qNkPFnsm8lt10dZG81U6hou0cHj7un3DYf07lz5l2nMJpjDwxFNEnUq/koPjZ31CvWp
	 E5mgSZOANhji/YUfPb50UBNjHsOppKwhKEQiR0OzIPwxiLySnkWNR5bG7n8jlevhCpCHs
	 AnZ5jChoRb4Pvc0M/PNcp/uI0404qwqvUhCOQI2s7ZkEIFx8fAqdZKcTsgmls4dLdWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=c51YeYCWe6y/qHgArU81drcCLkYpuF2PFICE+HPCXDY=;
	b=4KYcBl1H5mfz41Z9HP0rh0NZyQUAO1PIkzecWrPxtlq0uUOfdHXclC0lxdoKyxiX2+hg
	 n67y54tvVeRaFLDCW6KpPcF0x0CWwCcD9ypQotgFpfcvXaegicbwLPIkzOSBV0+hVwjDD
	 HN1JMT3aCdsamumMb6ul3Y59GE0L6ZdiRQ+OvdwGoCZK6nn2KhSk96bxIC0bBkJyB2cLq
	 yqGm921XEZ3leHdLnDSgzpdNE9PX1s+cZ8c3KQWcQSNOXINtxjqaHlaqZkDI8JziTtS1B
	 wTVKrDlYI2RvexIzwQDzGlr040La7+YSpKF/b17z+AIAAwaDRHzkXTomGPDPKG6/+zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jX7Sw1ee;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD522606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD522606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jX7Sw1ee
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso4117102eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796603658; x=1797208458; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c51YeYCWe6y/qHgArU81drcCLkYpuF2PFICE+HPCXDY=;
        b=jX7Sw1eeu4JSJSI1pjpnAN3cxwd4RLltcWSNVzjnI3BHX0O3YGDfJOCBNKkDm9Bj0N
         anyo1Rohg7lMcxqBsnjU5zzxqSyQoH7OQ6vpjdBmdRGtBCdQDKVTjCZRq3Wq6qtmVBJ2
         p9zyTBjkgMk5t5LPgID/qG3CbFOof4x6zjp514IwnOB/0RPXKAmuqXDUug915RAGxuJ5
         srijKmzPQH4U8sjOdGgV0w/y7sSxu41B+vMO9brDmgkTSWczgSUOI5XZz8CuzoBMMQaO
         kqA5kPHhsouLlUeqLWkHVewQO7AKM1q8eJAve9Ljnx8VltmTzkBw3O4pVMrpg1l7HBgO
         8FMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603658; x=1797208458;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c51YeYCWe6y/qHgArU81drcCLkYpuF2PFICE+HPCXDY=;
        b=2QdA8xwANexXqcwAxvqYtglDEgdYaS5aeVP47bjdn8DSyq0++WM6u4ses/5klwGevR
         xTO/fC/pavUjr7XC4UbF13ynC0WOk5dVIW+Hw7Py0gfYcqRYAUZx5vsfrq0GhS7siRxO
         IEcWAX1L2x4RLYOfYTRvlP7YKONz4RwJP22fyxcKp4myczCii0v7cJlTnaf9QNvJKFHG
         TO4KKKxzuD11BufWr3jsnp427z1NWDlLR0af1LBqazM346YI7a4aOZrvCVxktuBX74C4
         LppXTPquvfWtfWaLSmioldnHR1uxMkDOOw4sFcrrBmpaVryVUR16poQHHQ32Mk9h3ts+
         oF0Q==
X-Forwarded-Encrypted: i=1; AL+hErHrJnD7p0xPRHv96BAGxl7vM6JkFhT/fYSGd/Weald+HYDFIGIIRm1m3MdVOFo3VnvYLZvUfRrtts59GzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrOFwwR1OdXwnhVVfDBvYtuQhU/ydp01j4S5uoDDXfq5YqCV3b
	too8MhNvsY9RZ+mknjRYyaIIQSDORyrT8ThB8gw4QCoXU4SmuTgLlJfcD1kJ8zUn1Q+e4R7fAv3
	VX+GbXJearw==
X-Received: from dycph6.prod.google.com ([2002:a05:7300:dd46:b0:384:71f1:1227])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:808c:b0:37e:9a3b:76a3
 with SMTP id 5a478bee46e88-3875215e106mr8791172eec.11.1796603657550; Sun, 06
 Dec 2026 16:34:17 -0800 (PST)
Date: Sun,  6 Dec 2026 16:34:16 -0800
In-Reply-To: <2026120729-grooving-gesture-e2b1@gregkh>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172157.3910122-1-irogers@google.com> <2026120729-grooving-gesture-e2b1@gregkh>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207003416.550115-1-irogers@google.com>
Subject: Re: [PATCH] dmaengine: ioatdma: Wait for kobject release in ioat_ktype
From: Ian Rogers <irogers@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Vinod Koul <vkoul@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

Fair point -- I should not have sent untested completion-based kobject
teardown patches, and you're right about the module-unload race after
complete() as well as the overly wordy changelogs.

I'm withdrawing this and the other completion-based kobj_type::release
patches and will leave the FIXME comments in place until they can be
properly reworked without completions and tested after v7.5-rc1.

Thanks,
Ian
