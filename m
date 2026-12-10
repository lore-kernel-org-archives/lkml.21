Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917278;
	b=PK+Mdp/2Xj3s+y3hTQ+IyVJvuSKwBG/k8dSp4+RuYnMPGja+lpDUgG8Pcc5a4+41pSW3
	 AvgZeq9UILtVwDMIuz7hxTn3JKDqG04ODx6y+FQcZ8RcBXTyOkwDRLIzt9Fz0MW9ybsUX
	 PAv27kUeBeJEonGqmwtW+eeODPxs9MFb7BPGorKn1Fz2t751K01EkHMGbIV2XguT5HtDY
	 jNA6P7XPXt3oRtLBC389z9iuirGFaFYNqYNbrN24TSWiuFyow07a2gBG2FQ3l0NxGUypV
	 kGXK7DPvQh0H3gsjTvn7USDytthpDb0FRUlwey+equQ7zgSGvnK+1EyUHDfWPc5/JjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=dHLPabQuk08MVma7BlXSIQupOJAstNdBwuNRHKHgY4E=;
	b=F1QWQdfE87J2vlD4P5cEnQZnAC2b1/o0sH0xuFd4ECw8JnthVEVZpg4uPlj3Qa2plJBY
	 wjTradLJ0m7UGRYGskFZP09mQdtR0+POFLbOcdPjP2AZD3i216d5NZBselyBR5mSeEzV/
	 8PT0qCqYcflrK/BvIZRpejvoHCJ3Jm7mhXM6TW1HetfRJ23k9n0IHLCPDrX70XIystQPy
	 zJ3fetPgvF+s6w0T1l3ue7+bNYO3svPUkNkDae/cU8Gjf+POnw8MY2D7d62e2/zYSqTHb
	 ciw+/JWc4hG2BGhNbQ8g76i4IMG5Iya8XF+40SG8CKffkVmR4+EPl7q48rnj+sqEGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SeJevRMF;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B904D606A686
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B904D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SeJevRMF
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-389b2887035so932152eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796917277; x=1797522077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dHLPabQuk08MVma7BlXSIQupOJAstNdBwuNRHKHgY4E=;
        b=SeJevRMFJov1s6dvpb5s6e9K++WwzU2WSig4jrmTabBkFQrJUpvkeiQC4RFH8wqKFC
         VQxj2izGLpSSQkf/zrMbh8Y1zz2o0he7c98qCFfoTJ5dnFwH15rd6vgkpkEc1JZIZUny
         fAZxliqfSDxfhRsZ0/jpD5QEw8R4eLNTNM0ADJLX7rL0x8r8d4u3C/cvtVsSFKlNW71U
         G6LbXKR3GoWOPWmaXm9itNOuGmow3uVpinVX9ZIfWsRLKd12zzLFn/8pUjkvg2WTJQuA
         wqJc17Ji/EbT/2iPu6tRGeLBflf43K5ZVMtmR3kokq8+pzPq8QBB0xHFzZbNpgM6OU20
         KcZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917277; x=1797522077;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dHLPabQuk08MVma7BlXSIQupOJAstNdBwuNRHKHgY4E=;
        b=wuiK8d/A8CtfJxSf5gI9sUw3Tz+uYPmW+2srMpN2Nnim5L2O824rM20TBVH9CHt2G6
         /vJbdGRdQYWEwMBFKUW2irl3aZl4jyeiRa7dqLwIvi2X5P0NwLoH8o0CsLGvKrG46oha
         D2DPXdScznX7JCD4I5vpg/3yAWxnD+WSF8Is9ZgRVIc5lbIjA3QeYliCrWO6+9Wr+w+q
         a27MmwEVKTtu6JboqhFgOIws49+MgoTJfEKtJwBHXB2lfvNN/ghmp/3+Zc8cJLtIRhpA
         K+CaUVzWochcbKI4olSatF/ZH0u27xGlAhzeXa5mHhrHdwB2PiAerp3k15JFPYuZybMh
         vYAw==
X-Forwarded-Encrypted: i=1; AL+hErGObxO9rLSi1Z5Tk5MXeel1urGDwVJpcYiuWDzfYUYDwJxPm3BcHUnhC4b0nLjzzwqZ0btSak/8KUiPjdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqRzMLBa5fXSkXF6NR/ezqr3CaHwH2sntwE+4jc6BYa3+BmghN
	01ouPShjDoOn8q9xiNX1zMCuyjrwT3rTQRwYjh1sWwDDUXKIFUYhgZkUhhGD4//dapg=
X-Gm-Gg: AZFdTZdQHuW+9OjG+7sZPDolKTYRcYGzSMeht5BTgS+i5Km/wM516HrerxpXsfLtzJn
	+lJmuA7q3uaq2BlWhQul/wfGJeKGm9wtjnjfyGnsegZY6aGoyLolKqCZDlwe5r9v8kmOcYX886a
	XRsO2vOEr95BuvSV6soROVfQyQF78ITG+aw1Z03Xoo7T/zNyzrw3cAH7RT9qnWqG2yv1gdypW98
	GuBd7jzHuhYC8yHJR1zFCSrKbPkSC6+wUbEfbd1Xy1aQ9nwiQCDrKZLbPLo8hM+KfqCemyg+dYy
	U0PEkpCWnfZuSQ6/dNV7nQg3Tctu1ted9Qp0Qo6ymf26TnNx2AzwaaVwVMXp/VqxEF6X5taT8Qf
	TU3ExrGUWXo5s9jykpOBOMS/1tDyl/CQGb1RXakcRVM8PIVsHRzDliPytiGHxwT8EHFIjEBN2gy
	qKvQe6E6yNCHhfXoCjMDMv+bPVgW3WWNL3Ck10W3hBfzSmwhOaeG/q1jLO2uZCMhYubHX8zJdgb
	CXcQf7CvOeD0E1Y3/09rt/h/55d8itZaW8O0Qb22nwy68H4jqSsHZGCwWC8TikfZ9JKGwpJze4L
	z7YGW69niW8b3VtO40Eb5yPE9/DZk/h/JGieaPZXU8PmF85gRjOmr3vNsPetJ6tItDqWKDx97M6
	tiVVCvMsLpZmETBd90fwIGXJGiqxeVI5TbZOmEqkCTA1mIiUP
X-Received: by 2002:a05:7301:f81:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389bc59e477mr5732513eec.24.1796917276876;
        Thu, 10 Dec 2026 07:41:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm40756459eec.3.2026.12.10.07.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:41:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, virtualization@lists.linux.dev, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
References: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
Subject: Re: [PATCH] virtio_blk: restore the cache mode after a device
 reset
Message-Id: <179691727596.31811.15291118812720341325.b4-ty@b4>
Date: Thu, 10 Dec 2026 08:41:15 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Thu, 10 Dec 2026 02:32:39 -0800, Haishuang Yan wrote:
> Writing to cache_type changes the wce config field of the device. The
> reset on suspend or PCI function reset reverts it, but the queue limits
> keep the mode the user set. After "write through" is set on a device that
> defaults to writeback, the device is back in writeback mode on resume
> while the block layer still sends no flushes, so fsync() returns success
> for data that may only be in the host cache.
> 
> [...]

Applied, thanks!

[1/1] virtio_blk: restore the cache mode after a device reset
      commit: fe225321b902907bc112577b33b0defd255844f2

Best regards,
-- 
Jens Axboe



