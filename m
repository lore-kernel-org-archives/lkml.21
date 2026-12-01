Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147097;
	b=Od0DSYOD+zA3j3lGH34VSdkxCgoBfDbab4SNooVslGPzsiQwGo160Hd64Mw/PetK5OC9
	 SIpaoEooCSVPSEkljAglr8AKm/wVyLP72PBYgp5FcPd6+QgZdSfNzqdW6jzXhA3DXwsF3
	 sO3+g1vBdczJ6CZIeKe2etKvFYBZtsFYcNqCsxa8ZV7t6+UIRUniQ09rCTUYpk0cT0qB+
	 2ESkXzXW3fIW5EjGqVy/ZfCol137/e2Htsc+mswsBhy911iPL6qOkN91YD40nOqpDMQpY
	 SpF8LABF1frngkUkWj03E4L0KnKAp4hgqTXCctOPw4ZB6It4s/gPgQiGvydLFDo8v4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QN54NVx2gMl2NURUP5bcTxug3t1ND/BnedviwvHjijw=;
	b=MeRtD7lMaXw/BSlECGFbN7i5avVDNoqKm8kcUyE5Ehn0nCBoUI8T7LrUxCF6pQYWv6BB
	 8CneF6VmmFYcEhs/QaSDJoew8eX9gC0TCyfLCP3l5tYftOW2WQAnRYa7GEjSrgVZ87v++
	 1DlCeJqV70Sp/jRFf4/IaQnCiy7UQwyP7zc4Vq2ojWN3Q1/Fz7l3ZudGXQ8WhRIHoPn0i
	 In/HeQBnxEfXOiWKVP9IcXput9LN5u4+s9R/LS/hNKQgh118qyqDfmgZqUH1Vf2np+LSj
	 pLV1bFLyC9Lj3uWxzyc3okcOiPpXK4kN3maAQoyN1MEMP5pP6YSK0KxNv+rUEHtYtCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MKlQ8HIM;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC3760A3816
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC3760A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MKlQ8HIM
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso115607855e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796147096; x=1796751896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QN54NVx2gMl2NURUP5bcTxug3t1ND/BnedviwvHjijw=;
        b=MKlQ8HIMNQ3ibcl+OQLFnNMQ+5G+jAYoHXUd8aQfDZmzFLgxoo2bRupSN8x7VbYuLb
         hmnxu++wzPuTHrYfj8OvI1Jd27LfEor/PcnHaR2jamj1jZR1lF3FSwNGuIP3OdBizSuz
         xeZ8EMqKAdKuVi6ndMcxXiJ+hrNy4+0qcy8p7xePMSWc7PVMb8n9NiAxATyWqM+klYYa
         rdL5pD0GO69qugn18xKx2gu8WjKBZr2fIN/i++luqQKkxUFkyTdAz5s7sWaWlYLB7cA+
         KKo3rrNRhjsyC34tye5Fv+Q1j+OpLOMbz347+BU7gbQHVNySARurzAFRmLsINWv1VzBa
         fAOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147096; x=1796751896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QN54NVx2gMl2NURUP5bcTxug3t1ND/BnedviwvHjijw=;
        b=jlCPka+x0y8Ln2VQpegPZOtpF+6pAh+Y7qa4pP3lLEAv3BLgP34Zukf4ioGS0UvlY/
         c5Rhecj9AylJeiyIgkwghBv9/2lqliFSIAGCnS9QDwfdHPTxqxPMAyY3mSB35P3pAj5J
         Fbk2kITIU1A5dFWZY1qVl6V9Z/3pZRwGepjIeN6IU66rEV2DwZf0UAglGH/aEhtOu8iU
         Bex/1BSF8RuVAO+F8HvSA7DThhziyR5D/qD4VByNLhOpcDO0ktCwWgZCDicR7Mejuk0J
         telr+eQALW8PrHbks8Fd4vy+mfV1t7tUEdJOQlDQsQBFnNMN2km1s0frDf5Ch38K6G38
         tosQ==
X-Forwarded-Encrypted: i=1; AL+hErEjuOUYRZviq3bNHoMtd/nGMI0nigFBUhkusiSbRzIzh3eA40cxWP53goAQDPJsfJBXEH2KT1ItWfwEsGw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PCwqK/Q1gmInWMWD8Ffum/OX3WCAxACBsbIeYS3ekxzSkRpOD
	Ukmqr5w3I2D5cGFhd1wceKRBSmDi2zTD8MPrMo2xLE0BjG09H/V4cPqjBzxONA==
X-Gm-Gg: AZFdTZchSnJcAVV8Ot4oj1ndiF6u7S6gwGPKVc2eukD/awcG2YwlP6kcJJGKguCabfS
	ZOIffgm8ncob+1wLY99VR5eRW1oR99vdFl/krRa4R+DhbWAs2DFY2r9bn73epcVzL7CfYhxkwqy
	3jR2Os6GDTIJXI/Hqefu/xLeZRK6N/kMG5Tf/DkL2XLPich7P1FNRv9CkzQNazDh35rhiquIPh/
	MZfiem2wq5OiG1JbrEhcrCMjlK2FWmJtv4duVMNds9vExHhHuc+kQkFRWb6LiQD7pw2eE20QFYH
	Z3RdDc98j8deMNKlXP2CzZ/qDLqtmRqAPwNlfN+iMvtS7qjtkqkFAGsu6ktL2Lr+aJp5N6omr+C
	stOW17VSd/aa4/MSl4Sa59M3UIAnhtMp+2Mt0uAPmwhMlTx2bc8vO0n1PbdMfC/mS4aa0D07bSE
	b3gGCS+a381lugYqZ7Gm9kZWiHnKHajntXnjeURzA9pnkJwiXoeJA93JuaZ8VbRUnI+koTs6sZ5
	xQUXYs+n094HJln2iualD02SYj8ij5mynSsEcHc83qq7zy7VP6d7WfYCam4ELptFrEg0urWUYdp
	SJrRzML5Bzhoh/S2jouKqlydgU99URjKrJWjMflpx/8AVt9yv9PM5W8x9DPWUc1XYUxvBagq153
	/
X-Received: by 2002:a05:600d:8449:b0:4bb:8e95:8ce1 with SMTP id 5b1f17b1804b1-4bb8e958ce4mr558672605e9.23.1796147095727;
        Tue, 01 Dec 2026 09:44:55 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm627482245e9.3.2026.12.01.09.44.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:44:55 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] irq_work: Fix use-after-free in irq_work_run_cpu() on PREEMPT_RT
Date: Tue,  1 Dec 2026 18:44:06 +0100
Message-ID: <20261201174407.69625-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201160519.0NCaM2Ev@linutronix.de>
References: <20261130093411.5582-1-parri.andrea@gmail.com> <20261201080525.SHqAV1O5@linutronix.de> <20261201133039.7540-1-parri.andrea@gmail.com> <20261201160519.0NCaM2Ev@linutronix.de>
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

On Tue, Dec 01, 2026 at 05:05:19PM +0100, Sebastian Andrzej Siewior wrote:
> and now I am thinking about removing the RCU requirement which would
> also remove the requirement for the RCU read section here. I think. I
> keep you posted.

Sounds good, thanks.  In case it helps, Sashiko's review of Jiayuan's
v1 [1] raised a possible lost wakeup there, since the waiter is read
before IRQ_WORK_BUSY is cleared.

[1] https://sashiko.dev/#/patchset/20260325030508.321405-1-jiayuan.chen%40linux.dev

Thanks,
  Andrea
