Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452635;
	b=xnA2nYL0qOelJgFTm8vj3VinwK9+Mq+sK6UvS9UN1mjwc91YneLLceoJtpLKQ1CG4/Od
	 OCTJDfkG0MdeQ4ZhEUZipuMBT97xlrHRyv6+n38FFuajtrOxyquT59gTM8WPdPC+ojr19
	 LkkZLCVp4vR5UkqVGs7tHZqdFs1RVRSd3b/IIfwya29qnxp8pzX3ozdBR2jHf/nt+gVRh
	 O5v/I4jmJInMIYAyDCzvFL9RBXvLyJg+BD2q16Pay6iwm/hPzjWc577h7q1MEGdD7Afrb
	 xDi7V4ahDPF89X9U/Cyb493IdbACL8q4knWXKhveV9qgbzalP2fNJATOoBjVHsLzbyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452635;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F5YiuAEPylJyy70jTmTklwq0J8fven0Lk7xTQi5eQEo=;
	b=n8G6O7XS9NaWe9gb9+gPE/ZC8f2yJ9Bvqm8iXd3YJ37MLpe1j4yqb/7mF5nX0pW5l1eQ
	 nCu/YO36JngfsHb6XqHnGAxU1pv/U2NALE/+fC+YY0YsB55e4GwWLNnp8HPJYSc24fkyw
	 F20QWUA4JM4GgcAohYZFchAIqrGnG7IdsshOi6yQcQx6yMPvP+WJLNXWUpAkZjQ/iVu/9
	 ppvE4BHjGJjHNPL/0SzCi5oqRT8NK1psDMwUm1s5GFOZIhqTn8MBx7RKAckaPJZm2ukfn
	 ETl7p6IKIVHk452ogY0FAE6M3Mkvz3noxlhlcv5YLc9NirpAYlG7/8qWeDRM8W/bGxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="flO/Q+BR";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A7MGQuuR;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DC0606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99DC0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=flO/Q+BR;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A7MGQuuR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798452633;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=F5YiuAEPylJyy70jTmTklwq0J8fven0Lk7xTQi5eQEo=;
	b=flO/Q+BRC3Av4MqMyRLcckXncrX/wjPINYn4Z4g9izF+4waaEnZUmLQBOFw40SO+nXp0Uc
	i9p2nDXpGrkKMOiKc5Ietr/8VIHoBKDIm344l6QFSiegfYoXFwsi4WavkryorB61qUBJJF
	Ph5vLZPRZoYzAp1k6vaXIuAKUI/4V9k=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-399-CGQyGbfzO_qSVuX1eG9Ekw-1; Mon, 28 Dec 2026 10:10:31 +0000
X-MC-Unique: CGQyGbfzO_qSVuX1eG9Ekw-1
X-Mimecast-MFC-AGG-ID: CGQyGbfzO_qSVuX1eG9Ekw_1798452630
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4f16d2572d7so235073f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:10:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798452630; x=1799057430; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F5YiuAEPylJyy70jTmTklwq0J8fven0Lk7xTQi5eQEo=;
        b=A7MGQuuRJB8XHVSiPg3rxXazy6fQsWigOi/QwEuOiw5GYGAM4X34SyXyW1vYLMuPbO
         3pOGsOB+ODA+myNQSDhjrvKIiGHdAo8jlm9LnKJqwumPsQKuV8rcsfd4j6/4nDAH8r5/
         62ZV2Qy3DRMCKaMqNVCFnnjbRyj5Bgdj7MpngOIHTIc0RR5P4paaXsn+UmebS1NVSVCF
         VdWkSAgXIXHbmZvDIe1eUNaG0tAIow+w+Ld90+Zm9vQ+b6aeapDLLLVV//lA/dyr5i/n
         p8nD1Fok3dEKOqqUgn/v2/QGH+UyixNVB7Ebfbzt09kJZJWR526f317F9FUC0N+iBDKm
         v76w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452630; x=1799057430;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F5YiuAEPylJyy70jTmTklwq0J8fven0Lk7xTQi5eQEo=;
        b=QYEqidI+BVgZL1+oSZqJ16Anih+XZs4aYVtyCg01s4N5osPMjNQuayVMAp/IDVWYKH
         r9JorOpOqom2opkfMQQJ0ok5laCTYSmRjqtAezd9NR5+syQVVDyJD+zRH1NQMIRK8kCw
         aHTH8YbZaDcLjiO2DnGL8dcjgZPSzagN55nTynkhrxIRp1g5Ur3EPZqce+kYNdkg3Jou
         TWV5yXAogHLgucIZvTaTOOYtR5bpl4FgieKbvLpuBKjiBGKuU3i38TaUfW5Ya7YjzgSL
         Ktn+hXsYrG1cJGEWU+qo7Rj6BDWAFvDI8NFHRrr5hRvQ3N4rETUfyqHBwAAcedk9wZ4Y
         qUqA==
X-Forwarded-Encrypted: i=1; AL+hErHfR9rMFeYFuzI9d8L0yELzETppS/0xiImizp01EHZOc+xu4gNSj4t6IWlcS0G+fiX9WtZsoDOvk3yTThY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGp+5au67ZOKdnEGGNNdQ1cKMUnWpepjuEDl2zkvId8yECmytq
	1Y/NiWV63fucvhSXwDf9yubvSpQ38/j/GhwNaLz0rseKGYLcdX10iIJsIm9mpfnFntdQJ5ZwZCS
	dih4YoH/tO3FJxVHc3aTx3tC9WqQt1aSkfdi23w8CyEXSxQxNJup0To1pJKzG+bbcBQ==
X-Gm-Gg: AZFdTZcFj6cm2jBBrY2MhbWbBYWJDJ6SVYCdvhHZePzvyo520SGrRNqroV1Zn4Y26SR
	/KmdTcDu1m9OLdg+heYfeIVJtDLlzm8C0hwoHIvxmybZb4DLLv/sJI1jBIQKNWEgDMkn9TrP5qJ
	wzKokzeUmz033IjeIytP14TUQq+E3cEZr7otB6F6rX8zN4MHOsZjdUtbHppPsVV03BJPzLTZFtL
	y9RW/z/bhnhNhta4pe0nncPjujPTD75liJq03LtUHdV1+ZfXVdFJOnUMKT5ZxFv4bjQsOA8Iqpb
	X8tfpa58BWkgkzxuYsPirI4OqNuojy3aP/EfTuZnpmOrfy/eibnKdpqIye/+KnbE6rKhuyCfpu5
	ot07mIQxKj7KTgJQd+NF+nwbq3M8hMx3Rf5/n3m0QxNUrukI6u4k47w==
X-Received: by 2002:a5d:5e81:0:b0:4f1:6d25:71c8 with SMTP id ffacd0b85a97d-4f16d2572femr2469993f8f.34.1798452630150;
        Mon, 28 Dec 2026 02:10:30 -0800 (PST)
X-Received: by 2002:a5d:5e81:0:b0:4f1:6d25:71c8 with SMTP id ffacd0b85a97d-4f16d2572femr2469958f8f.34.1798452629717;
        Mon, 28 Dec 2026 02:10:29 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm52161122f8f.27.2026.12.28.02.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:10:28 -0800 (PST)
Date: Mon, 28 Dec 2026 05:10:26 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Cc: jpb@kernel.org, joro@8bytes.org, will@kernel.org, robin.murphy@arm.com,
	eric.auger@redhat.com, virtualization@lists.linux.dev,
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH] iommu/virtio: bound the probe-property walk to the probe
 buffer
Message-ID: <20261228050958-mutt-send-email-mst@kernel.org>
References: <sashiko-outbox-163970@kernel.org>
 <20261008102653.1084996-1-yhlee@isslab.korea.ac.kr>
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
In-Reply-To: <20261008102653.1084996-1-yhlee@isslab.korea.ac.kr>

On Thu, Oct 08, 2026 at 07:26:53PM +0900, Yehyeong Lee wrote:
> Thanks for the review.  Both points are the same concern: an unaligned property
> making mem->start and mem->end unaligned.
> 
> This is pre-existing.  viommu_add_resv_mem() already performed the le64_to_cpu()
> reads of mem->start and mem->end before this patch; the patch only adds the
> bounds check in the walk and moves the existing length check ahead of those
> reads, so it neither introduces nor widens the unaligned access.
> 
> And it does not fault on the architectures that build this driver.  VIRTIO_IOMMU
> depends on (ARM64 || X86) (drivers/iommu/Kconfig), and both select
> HAVE_EFFICIENT_UNALIGNED_ACCESS and read unaligned normal memory without
> trapping.  I tested this on x86-64: with the RESV_MEM property forced to an odd
> offset so mem->start and mem->end are misaligned, the values are read back
> correctly with no alignment fault, both with and without this patch (I have not
> run the same on arm64).  The 8-byte property alignment is a device-side
> requirement; the driver does not need to rely on it, since an unaligned property
> is still read correctly here.
> 
> If you would prefer the parser to be alignment-safe regardless, for instance for
> a UBSAN_ALIGNMENT build, I can convert the device-provided reads to
> get_unaligned_le64() as a follow-up.
> 
> Thanks,
> Yehyeong

Sure, pls go ahead.

-- 
MST
