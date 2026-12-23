Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018791;
	b=3sFqKSshX+H48iXTuMfHlXMer4ZXtG+Qv5qC8ObZ1MwGtHJG2bmyrJ/rrHecYZf/F0Kn
	 DCZHrxw8gSiKJeMo53AJo3rkya1jfkjPopXmY1UrpVVIJkcKdiM224UlYSE9ZJTOfXYGY
	 cRhZ9zozbmMIdxkAcP6bzPSHOWTTpTj30eMDnxBDr32+1LLvLnWa6XMRP89cnODtalbLC
	 /3GMHyJhLEux9BafesAhKBeUDmWzdhU2ThWONfpxLztLnUePX4jDlT5rskgkerg73C6vj
	 HG/Q+MoxHCaht0TvRSiIVF4QP8atnA4ymJFwUpLtqKeCwDQ3/5Vjd7nmZY0UETAKVxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4FfDAmVv4r1BLIqOjKfGme2VeZ7jNqmVQdp8nSKUdmE=;
	b=Fljxe2185aWPtgfVrLBK5yfYoWsk1+t5IDSAUaXQc1tJU8cWndroYIUHr/lJWcoRzJ0L
	 KtN/VE2UW0r2rg0DfXDL/zy1SCeFuNBJT900TD/gg5g1LqjGJRhPq3RMjzRmF0vuoPE7C
	 ZngoiDp0/9fEIHLNIVPnK9usqjVZblOAwCrfOORIXUNegbqqNVG5NHKkZ92kipIjZ6z4E
	 AqSsLjolcI/UGrZA78ORxC4Cdz5WbV6HHajEzF0XDyhDxoIhfZx7bXrF0l99InEL1uun6
	 cuClAXj3sbiqbynINTJRMG7DQKNv47yGXDO3faDSbP+BhmuaiLwvDyHGQ6oUjNI69jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=b5vaerxj;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F88606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=b5vaerxj
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so3246287eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798018789; x=1798623589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4FfDAmVv4r1BLIqOjKfGme2VeZ7jNqmVQdp8nSKUdmE=;
        b=b5vaerxjDuws/LZ30GGXugaxabMgkKc0W3fa2LFx+xtqlOzPJwalV9+3rJyKdxys6I
         XCnNDxHpUTOs6opczNZ1ldlmdIDw/x+6DrdRzsDtY2Tkm6CiM1b5sqLndN302EsEFtLo
         8SxQznlTf7bs/eRK3lQ/SNn2UorN4kyNysL0xIn952FCzqIqLHAspOIfFJvgMo1i25HM
         cJsAjUTKnfKcN/QvCyxEj8+5I78rrLJAr1YmRiLBIVIRPvC4sqc6CbqajVvBD5waQGHB
         Wur88kkg6oK3EYVVCJJlSrsCGubftuJvo+9F2+spoYztGvgXZSrB9svMxs2dypmZrEtf
         Iq/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018789; x=1798623589;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4FfDAmVv4r1BLIqOjKfGme2VeZ7jNqmVQdp8nSKUdmE=;
        b=XiTPDyci3Lm1GPgfReULZT9H4uErqjwQSdWftcVrFUfQ62o+/wvR8VYDj/ggPgzJyZ
         tUkEZ38VXZS1XkUSuf12B5jl4oXpmCUOrx6SR1a8cJxNBcxXa9DPQGGt2QFDC5cl28hJ
         Rg+k3MHksSVnxzTAHFl2tzGqSsUY79dqQpqTAvpFiB+qRQtDl+cJKJ+7YgN6W6G8o7Mp
         gKOwbkEbbUbXfnOTpeBIow5zXat6bxgIhzhuKFgKMtKAiPiyDONBk1OlouzDjjG6lTVR
         I1Z/KCXmJzf5nB9dUDlwm0I5LgjgHAGzMgzXI3Q4qLN1++1LqQpVzg42yISqlSctavcB
         WTHQ==
X-Forwarded-Encrypted: i=1; AL+hErFFrxu87Hb65fa0RamDxJIhKqnN4eSfqxO5f2vnUIjQhDtX3Z3e/+04UNNrASw3DfTK2U34Y1s8TNkdeyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEUhgFHwtgguvzZadSfED1thk4l/Od4AZjVV8e8wcIkHwnBntr
	oVPp8uVaYX+ROuygFi/I/AudxwldWgTT/jwMYsFdb2TxVFME+5wXcebLDDMFNtgbtOw=
X-Gm-Gg: AZFdTZfsr0QGCrm6UZ/iqQ5RDxdeHZSq7fcvZiONxszIPLkwy47PLgZWDOYMSdAUGJk
	PRsOhdxj/LC+E3KUg1TJsg3wRDk1kXoOySGm47CvXlYL7gO5H4H0rxs+VSYt0VKMal//WSvfcZL
	Zh6oBimoEXUZOukaSUlm9H9BrxvRZecaMvljAz0ldhUl6riiab4T2OAVwjX9w4qCkPy0gQB5hHu
	yN6knOt3kKTSdkeBCDNTYpIuwmkFjdPMdCsbTLRpwL6LDfkoSN1mJNtZWzkCAZ6l8qIoFoYLtk0
	ozWL3Rdlh9aOBV+RClzLZhc6wRraP7PuT0JzNtvVTDaiBQ0WUbzGKA32mHRyGx1Z2PJ6THgMJ1D
	BCb7WeYXDI2FEkUcP9aYV4LEhblaXUcYl6asL5MTdYMt6sl5uG9gXCjDJVxC2sZ32CKrKwOdW9Z
	89EgZU3wrF5mWoCyJhA+K/jCDO4yGQm5hmOPwwRw5+oAFfxqR1l99Sf/K8OtFGfHYyAgejqcaCW
	42bGISHmZ+HRsL0Lb4ya2/2XtQnDYf6Bug0Ejwm0wB8O+8ezTsimiHtCxVCq6ix0+nFrr/doowk
	HcUBFnBrn7uXnUf4pZ3DLA0VuKKrGLbqCtezXXdmVezWJdLi3uTzAfBEgniL5Kcr8kNwyYqNXkh
	TG69qKHxPklAJ/jg/WWyMolejyw==
X-Received: by 2002:a05:7300:7256:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-38b2787c522mr5262789eec.7.1798018789295;
        Wed, 23 Dec 2026 01:39:49 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm43172540eec.26.2026.12.23.01.39.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 01:39:48 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: clement.leger@linux.dev
Cc: linux-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	anup@brainfault.org,
	alex@ghiti.fr,
	atish.patra@linux.dev,
	himanshu.chauhan@oss.qualcomm.com
Subject: Re: [PATCH 7/7] RISCV: KVM: add SBI SSE PMU overflow event support
Date: Wed, 23 Dec 2026 17:39:15 +0800
Message-ID: <20261223093939.46798-2-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261220140727.1258131-8-clement.leger@linux.dev>
References: <20261220140727.1258131-8-clement.leger@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Clément,

Did you test this with PMU overflows delivered via SSE on the host
as well, or with the host using the regular PMU interrupt?

When a host PMU SSE interrupts a guest, rvpmu_ovf_handler() updates
the counter and period but skips perf_event_overflow(). That also
skips kvm_riscv_pmu_overflow() for a KVM-owned event, so neither
the guest SSE injection nor the IRQ fallback here gets a chance
to run for that overflow.

How about handling KVM-owned events separately while keeping the
guest sample filter for host perf events? I can help with the host
PMU side and test both delivery modes with you.

Thanks,
Zhanpeng
