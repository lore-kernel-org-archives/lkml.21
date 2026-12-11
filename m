Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023796;
	b=gfQxBEvokbQCceDT4zVRQjXm0NxHosX0xQMHxVwfhVG0hW1nVFaFDP+Vf2uf23U4hqQl
	 7CnVShtssYXKmVcSVtZfYJRpqQEHGaRuSGcV1XdkDgBKN+UCDsoIKGllOFvKkyfLwQ/D0
	 x8pJ2U+a+bEo3UwWKppPPqNLwpmNdq53pJI8SZy1teyHBpNoEoFwPm/LXOkBo+rPKLKLj
	 crTrWeOMzNS3MrzDkHTF/sPGdDs+zT4Xfs77naEl5j2ZH0ZpenlgmBs/Nv4PJqP0q/JfL
	 2Rguv0SfEoEzAmf4EU+25StmG6b1YsUl7Ct1VsZm114OWWftV6YnHxkrCIu+C5xt9IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=G+Ukn2CmhXmAnUppBvz27gWekOpxWl0KrQLcRrbhrAA=;
	b=RzYmkkIhRU1L2w9G4gk2asu5cMzsgcAh02EoO6vgCTBleAJ06ALY/2ZqCpLoMIe2v4W0
	 VQSbraNv8T2FE1havKy9uDVVxtxRWS56tkvdYRvmeSyrwNNQ+pm8EeRAR9XNuqIhu0maV
	 GZYaL5tDUEQ0VIV2hnSXpqN+PaMnxRXHB+2DDPT/+IaCE1DHqJPM8GzWpsGyNKzHjJkss
	 Vq3paLdg+RS5WVC2t9woZkvaQwiQGrwUKbwKlcKUVFa4xojRf6cQlt6xDLiXrDukKvlv9
	 QUnJ1ThWT5C8tSFVDBHfAe/mkInWYDRJY0ojcgNuMB6pBJ2iFiyJQ2L0jZjmRBs4obw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wzUzUbds;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7518B606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7518B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wzUzUbds
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b589050416so2139301c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023796; x=1797628596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+Ukn2CmhXmAnUppBvz27gWekOpxWl0KrQLcRrbhrAA=;
        b=wzUzUbdsfPOmUPNQJNM5CHoD3vwoSIyFB6bdtCaWEM5Uvh3KO0TsZ0CAYldcOPN3SD
         24qIDRn/B1XCEN2uzsv6FI0+SSzErqOnaostD3NEK/ljc18G5mJYKxB7+DiV/BkgW9JG
         4viqckToKN+bJZSqLOMpkZL+1c4yPWllHJQR718fF1R9h7N1NJQGg/iBxzdjg3LD94vV
         QB8nQlAHjYAtrwdjMGUHL3LIn9VTBxVKXYKr9gF6a59+Bw6djM+1Te+xTFKQAZxlD38F
         RY+66SHb42Ms+uzta8aSsZn2pLo+Nza1u+k6koceeMZSFun/VlcdsIEPCqYpQw9RCxYo
         vOWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023796; x=1797628596;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+Ukn2CmhXmAnUppBvz27gWekOpxWl0KrQLcRrbhrAA=;
        b=LTI82VRF+cAVmMeKokAW/VtLkA+/b9iocscpOSAviL5hUlyEZxgRJPiZ0tCz/HUUZT
         BLR7xu84nQBTyiVw3Io0/5+GxHH8jgDBYabEySbowCRF/26MqONeZwIYsZUh7ezbinzA
         4bochd/ufdE3YbgCKJcrvaBXDZJ9XsmG4lHc1aJW12r5YGCbjbWwAHpxW8XENcXMevCk
         T+4auTL5JiBpwsoOMj/uy+4TnlWaf9wu8wwR3X9bz55tHdbBSRxyDy/P16e9RfAKELfX
         MPXBZBGXavN/dUTh0VE0spRKhgTNBotcSgzrYStUFJTaELGoQvfoEzYSoL+pZaiXa1PQ
         qk+g==
X-Forwarded-Encrypted: i=1; AL+hErH3xbHACbHa9CUAUJeVKDhNP2NnvZRJYXugkShdNCLbQXf4TvWPpoHXJThlY/S8a8Whp6v8gd0TwOJ1w2g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mrztEGRMbBm2TGmKBGg+qYw18HMLUNpEKjw9JEvhEkJnp/RVd
	Ro0nYuVcbNdbpPjuZxEGP70Q6CJl0gVa/+ubWjG4lZ36gAW/bXhwmD/+WhCI6HPSN9MXfDEXeXn
	q1N3JILc=
X-Gm-Gg: AZFdTZc/C3XZ0AKMMcwUTXbiwTKFR311EYRDfu8vDrNBWxopHm8bDdlq6OdEb9NQq7k
	tlr0fm/I1xggJc6GFq1S4FoU1lrX8DRb5nMajTQA2O8KBaj05CDv/3Sfl6MMHezHiR/45vWy/WB
	z8IvULTcYpExlGtj+vv2JpdmHaGnnxNkhwNGTHHQb6GP0Vut33ZazfaqQr7ELqqicNCOh4hFmiQ
	8c6hNfhPtsAXBQpE/gU/wMinzDQpvj2vDRNCXvetxmJ36pQpn52YGVeFHvxAQgFDMRa5+w/iX3o
	/beAs4CCVURl87H7kcIDrwz2l8UzS2k8CGyF1Q7VFnHJ4OlohlYL/kAFSo/4NzEtPXWlZRPtqVF
	I5w478Mre2N+j8qSMhXs8pQQU3DLHJKHI81cS0q5lnC7gXYOfeSbsgBp8SqTBOE09s8OElzlrsk
	9En9G/wuqKbVEofHOeIF6oWHZMyHg/F7xNq0ivt+KwbcGLTLK9VV2OD3vhRNaghAzr9/miCrf3R
	PPCGcCOa5zsj6lFRrrQ1TTCss8mvTgOlauUoI/tRHzuQ34eW0aKs8umEVFz4v95FjskLQudqDHq
	30EpuJZ6jp+lkxT+vBETGroph6GdUHwC0UX81m3Te4QEfTIDEOc2uGzL3kRLbLbDdMmAHZo3Wv5
	Wo4AFi9G6oYYp7Ylnql9agxx06viDkxsDKsr6MFzi7VVf5OgC
X-Received: by 2002:a05:701a:cc5f:10b0:1b6:15a2:1af4 with SMTP id a92af1059eb24-1b615a21ec0mr2647657c88.22.1797023795505;
        Fri, 11 Dec 2026 13:16:35 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6204e5279sm874808c88.10.2026.12.11.13.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:16:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210160535.54513-1-zhaogongyi@bytedance.com>
References: <20261210160535.54513-1-zhaogongyi@bytedance.com>
Subject: Re: (subset) [PATCH 0/2] io_uring: address SQPOLL teardown lock
 waits
Message-Id: <179702379205.371922.2969055389195691621.b4-ty@b4>
Date: Fri, 11 Dec 2026 14:16:32 -0700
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


On Fri, 11 Dec 2026 00:05:33 +0800, Zhao Gongyi wrote:
> Two teardown paths can wait for ->uring_lock while SQPOLL holds it during
> SQE submission. The first patch stops new SQEs before taking the lock,
> while keeping ref killing under the lock and IOPOLL completion polling
> in the SQPOLL thread. The second patch avoids a group-exit timeout scan
> of SQPOLL rings, whose requests are handled by that thread.
> 
> The original reproducer was run four times per variant on 7.4-rc6 in
> x86 QEMU, with a 90-second observation window per run:
> 
> [...]

Applied, thanks!

[2/2] io_uring/cancel: skip SQPOLL in group-exit scan
      commit: 209bfc2f7f3122592e27604d205901eac9803bce

Best regards,
-- 
Jens Axboe



