Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423719;
	b=qjWpiJMp8n5qqq2k0vBrXyIwLQv1iO5bYMN4lhsLp8kxUHWsYXGD8zPf80n5HqElDHdI
	 b09Qb8vbUlOwi9Ej9W/IhOLaDiJbrl3ZRrT167t5ZPn90AgdQeiBOVeTlFcL0P+eN6RpL
	 T8YYhM/0Oo3d3eL+4QBgFM2Yd927KG8nGWvSwu3vo7dJkOagNEKAGs2xZfaQN60VOE4kJ
	 FpdULSkrI2SPPkeklGjbChqj4Z9tMyqu05uIglZATvWkuYVyHkaoGWa4kHeFm98tyLb71
	 iSo6m3mQ2NkwyBWxxk70kRalbQglup61EoWg+32LctdIGPyWKv6BiNl68wXmi6pdgrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ngXnVyfSa5+Hk+MO/RO5/2px7kJre+fFA1ftczxPpF8=;
	b=v2fBYWBQDSY64NULyoeUfao/Z0NPg+mVBPGIzdfOofnw1yCoXpg2dK4vhM3xAvH4AHn6
	 sMXuvVVeO7+1JElr5JCAbX/m/l8SB3rvntT0v5FLl2f0Vc+S0lh38BU5mPbEtFvlMhiKL
	 +vRUPbZrkjjqRlT/CpL/Z1CMAPpwpqqU+wfvB+/yNfSOzuE4lG3axEGYofwz89YzSePgf
	 zsyYgr/ZJgwugBNCRQHZTLPyGxFP7dhyN/KVZ6SOQeptCHiX0FeBWG8R8sgZeMLZp1bVC
	 CNVvq/q/WKbkba15xNHmVELzqqA5v8y5RLdsr+jqUvmV9GAYIZAyY1oEpTkTEqYAJEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+BTLLhZ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CD2606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8CD2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+BTLLhZ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so14104945e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423717; x=1798028517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ngXnVyfSa5+Hk+MO/RO5/2px7kJre+fFA1ftczxPpF8=;
        b=R+BTLLhZv21nC3gq+aDEmXeTojFcnRtsZqfWG4Hyxn1YL1VHeFHM5B61xaLEa3TxVr
         neyVcYvsT7iMXiqkaJjKmPzuw1kcBHQl0Sv4EeYUS4S+7iVDHXKljh8Tsqp7VXqcZHmK
         3SNhrrAdZMgi2NAFUcnFzNDvbJwXLXEcnG1DelSs+UCdGIa7o8s971qrDusyaPLvP/yS
         t3ht7SENQy3wnSZmPpyg4iwPsRziCZA61QwVDIqk0sayt1PhEFhrtxvfEiLCdvehrbpF
         jzbHCWUJid+4rmz93H03QE88wnaHItPoBPh2PLl7qfarrKBTn610eluSqRPttlkC7+Q1
         K6Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423717; x=1798028517;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngXnVyfSa5+Hk+MO/RO5/2px7kJre+fFA1ftczxPpF8=;
        b=cj51nVEfCkU1GnWbRqdup4x9xdEpXX+JPud9/ihxh9i7T/NnOsVamwckUbCDqBDIZx
         OTrusfpvLsFcqVhwwcTEaK5QO417ayCaO8aOfru+yJong85aV+ulXq6E4kOM0dWCBR4l
         Ia5xKAFr/b4ljdU89J6nBaaV3Ai6hbvCC1L9F4/MG6EDeXBbzRbkRMqR7jEMSCvTdSxz
         NVTk58NltH/s/yc09cgjI7yNN+CoYV4Emp3D3wCBFqzkYe1MFcVMM76oFUp8O+jyVNfT
         BFFhjCpkz9/s9rxtVU8mYNpRhw7GFdhIdy7nD6zZ3xBdYCAppdSyAg3AwoWQsweklZKA
         yYPQ==
X-Forwarded-Encrypted: i=1; AL+hErF9CsqIIf1LRI4wC6/SIsbREtfgIXmBdQ7LJyHFMLseKdnnOSghgn7BI2k8e4msMEsKxmM9QNvg+SLmr2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdOKjyWf68aLH6HXcbnUvF7kYW1aHpJB5p93a+wTQF6MwLsh6h
	66S3awD1EreauKw2bo9RGmD04O88VmQCwcJ5t4yz5mayrK1tKoHDnODL
X-Gm-Gg: AZFdTZf/u4jIc+u7Y6+nDy9BfwOGkGJfbVD2ncn0odMvN/I2DpmuWPDASsWdZf+wEKT
	2U1biDCEBUPVYvYhv3frBDk63kLbh3aF4yGWsPmqcEF40oCwk9QjwE/d6mhzV2uVXmAyS/prhVS
	3B+TFOKr/8jwg2u7F+vF+JR9xM/LGzQ3IkSuelg0Ew/UC7IZJkiTuTQX6PiXPDNUwPgcrKTjnpG
	THrXY+FMij5u4a5CsSAggP33OJfJweLaZ1pIzU0nkFfVF5YL9fiAs+fT5WUlO5yFLMobuzfvX1l
	ureWF46Daub4rNBwbcKChRn0OTzSv+jjDLBfEao9M9rVpfDlnAKPmAs6iREm7T2PHW4+KrIFq9r
	0Y7y7Ok+Y8E307zKIf8Ykoup2NvyjdG/boOG+DYVoT9n50eJQcfHl6yBOCR4uWRBdrMRBHpeNnZ
	uRgbO9QB3tCyyYSpGTJPNJqsyP6GnYhW9IK5kkUWGsQpxjjBgT7q9FvBU28C6KwnQ0N1MYkR2Rw
	Q0neP4cI2dD9I0VtKSwhfHh4cB4kAJz8WA4LV3a1sHYlcd3bCQ1EM1pbeEeyyJqjlyN932fCJwz
	bcsTXJYunV+cxuluWXhgybTXAeoAnqqmycxhqW57sJBOf4YDeU+0B/M3lcVmh1foJEp1XhiCwCm
	8U9AIgurQybjD8eGKvlJYQD5klVkYjJsDPAJ3NLrY1q27WC3ElpHjMIkBUVl5uRt/T9ElQU8G5E
	hrtwnYwvuMJOEevZMpZz+voYqa
X-Received: by 2002:a05:600c:64c7:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bd936c0edfmr36857645e9.34.1797423716982;
        Wed, 16 Dec 2026 04:21:56 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd928131b2sm54145685e9.0.2026.12.16.04.21.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:21:56 -0800 (PST)
Message-ID: <4f86a5c3-6a77-4baf-aa9c-1b21d1f5865b@gmail.com>
Date: Wed, 16 Dec 2026 12:21:45 +0000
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
Subject: Re: [PATCH] nvme-pci: charge dma-buf map memory to memcg
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>,
 Keith Busch <kbusch@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chris Mason <mason@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261207005219.2228793-1-hang.zhengyang1010@gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <20261207005219.2228793-1-hang.zhengyang1010@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 00:52, Hang Zhengyang wrote:
> nvme_dma_buf_io_map() allocates the map, an 8 byte entry for every 4K
> of the dma-buf, with GFP_KERNEL. Each dma-buf I/O context creates its
> own map on its first I/O, and io_uring creates a context for every
> registered buffer slot, so a dma-buf registered in many slots gets as
> many maps, none of them charged to the memcg. For a 256MiB dma-buf, the
> map takes 1MiB with the struct header. Registering one in 2000 slots
> and reading once through each took almost 2GiB, while the cgroup, with
> a 64MiB memory.max, was charged only 5.7MiB.
> 
> Allocate the map with GFP_KERNEL_ACCOUNT, as io_uring does for the
> registered buffer nodes since commit 075d5837bafc ("io_uring/rsrc: charge
> buffer arrays and nodes to memcg"). The map is charged to the task that
> creates it: for io_uring, the io-wq worker doing the first I/O through
> the slot.
> 
> Found, fixed and tested by Claude Code, I handled the review process.

Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>

-- 
Pavel Begunkov

