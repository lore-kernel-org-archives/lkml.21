Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797386287;
	b=X1BdIRnTI6kF77iQHOr9WgNFaJm1PxzzNPqPvyCtxn2axCkc93/vgDwHRxJI0WK03tqG
	 bP9fyxdtBgPxhroQEDheDHv4jI0CS/8iLHm1yaYLp66v57WlXC0pr1ZCwQxKfjictdJT7
	 dARe0rGzRXl3m8oWEVeaUrmF/fws186M0dTWsBrLH9ToCp1bjbdRVYp+euY8aBQQbqeoS
	 Khkt2PTKLyamr8DptMmmz855b7uaMbIM8/UkM6KzVuriA7ffg5raFXWf1TdDqzZTvhW5i
	 RBgQVQAZQPq/tT2QXephy7isHST+ODn/jb81H10YaTjEaqfHp11Mrr8d0w7/cVGYkAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TNL0vhQZY/wAf7mtolRER+y977EC7TBkHy168Z+RePU=;
	b=tScTJLIukTyHfqoUUkm96AKsu+YvlFS5Qm731AXM8RgssaP07wBIAPG0lXZLP4CtKoP/
	 1XQwqwFCxedQpEdVVY7vrmqJ/RybfG2T1oK0971oCkO57oxewjZkBzDupV/zj1vkK9bXF
	 UD9+volKi2GIakjtVCu7rrfIQwrB1tTvAQV8+VKfaCW4zGlilUbvd7iK3n+eVFqD6Go6Y
	 vBM4RD0JR5eH5mJSZyVGMDGvoMpA2zaq2WoEOFzcuFVDLSO8UzPokNMq0om1AAUbdbDJ8
	 b6A/emq9t5geWZLHMLWApVmtXT2WJ2NVjl828jmr4HIp8q66ebvBN6Q+uvi5sGOznDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmqjAnn4;
	arc=fail smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC7C606A334
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC7C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmqjAnn4
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9213f004a14so14467996d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:58:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797386286; cv=none;
        d=google.com; s=arc-20260327;
        b=DqxWwDlfIlzXkXmXdwrhnZqjJvDfBfuq8K8IWdhp50IzDRtwk+OJW1h2EwINBmKGm2
         Yha/AcQSMUeRdXf3WlFTGJ6poqcRtx/zvYe9kSlzCtbQAL8afkqiX5WxHb6uj8IooXTC
         2NKE6xAFiC/5Rs6M7b6rfghopIHbydgHqmag9hsIF1HbK4+w/t1mtGR9xfIs4Vk7r8OY
         2KyHf9pBHYsWNLVzAw7WMC2duRIwtwLXhpXUSvRORVCvSjXTA5TX+PB96o17vQUIVq58
         PtQjPSu1fOsyu9GJM81Lwym2ttr4TX4TIFiSGnSmb2LImB7TtrVE3TRapTkFtSKjEeNe
         L14Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=TNL0vhQZY/wAf7mtolRER+y977EC7TBkHy168Z+RePU=;
        fh=IWfjjzJo1qkKDjCriggKhOsFPxSMZB+EggHm9MPr44g=;
        b=XrEp0RLYsGVkkXBY3HfdTiHucVLv5jVN1F8JvO4QPE+pOL+wqNsGIB7G6vnrJTSfdF
         3EA20Cx49TyQpGttpoLB7t7bCfAJEe0tSs2L6bVOkdOqMtGw4+2Xx57BavtwpznxnMHL
         5hKuORs6Mz8iEUHhvMZsQ59ieDK7joW8EBaN3jeba72uuCwWCLEFIyFTru5jLcLRGMcL
         nyMYdx+s8wfUnlJjX3WuD9NSQHD3kX898xUMEmoL8F/oMW3yng2cW/gxlY1khqLvpad9
         ozXGcMSgY4DLQe3CrmJsc00qXBRhX3Fd8agDx1XDefERErWwfm16lJbWZnzSY+FT0nvW
         qmQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386286; x=1797991086; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNL0vhQZY/wAf7mtolRER+y977EC7TBkHy168Z+RePU=;
        b=ZmqjAnn4Pp/z00ttyGNEnbS1xLDFPDV9Svsl5gbLTgc50vZyRuPq3pToxTZInixsoZ
         ND0C0T1AnjcVWxf7pvaHvv8HX5fM+1/VOhlykg0JK955JKnhLL/A+GeZQsKXU9GutaoN
         4BMTTxnrMWVtd+c0o5/42bA77zOuG/gH//RYzhdiW8a1t3gTmsLzzTL7Z5Anmla+sSYF
         UmOKIjlG9ZA9PTksVrgRZ3kYJQycXs0jy90fSHfbCYt5wlHBSSvQbxFCwjGXyPHs5VfW
         6tsX+SHbD/CUrGFGH+cc/e7T5MG647KF1SnlSrCPFGCJhnx+vcKkM1lAX2FhRLZiRkX4
         JLAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386286; x=1797991086;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNL0vhQZY/wAf7mtolRER+y977EC7TBkHy168Z+RePU=;
        b=WS9uC8Pw3+9etQLEI1JAdl3T1N6G/W2sJ9Zf8sKcwrktke5F7JTAz5a39Q+f27h+2w
         eecLtZ1/X3t1McLPtSGcb735E48XG36LcGEQYr1xdZWyQ8IbsMPzoNxt9jM/kvPTZapY
         u394Yz2GggP13EPhCNiIoZ2ePhpd5yGH9e6OJ52evczi0h8ThNqoe+9TVhZFxshgI+VL
         geVz4GX8xx1K5spgnQIfrfGvBJWDkbLKtJPki5Hr1rd0tOu478pa2O+1JcbkfUvBeg7o
         Fpa5bqUrKSIWBokOXnJcoOcRYt0keJ/n6YxRSDnKa7HWiYT+XG1J1TK4G1PyCGNy+brT
         E4Yg==
X-Forwarded-Encrypted: i=1; AL+hErF8dvUj43nKHHzsj0VytWyi7fy0SqUhrAiQrE/9RliPNZb1B2ePzBBU/yiq5rzmC8lz4atEqoZ0IH8auxc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMPnRIExIBqdqVvFqpY63mRRM0vYM5OF1xDdVLLuGTRy/6vs9J
	cgvVpaSIDdcSYgpSm8KCKNi8q86xgewNf+RVYpsavGTI75XEglTDcCxgIzvobCkbDL9HaoNK0r1
	QJjsikPact7EnGVQ3QgY1zC7NVJguYzQ=
X-Gm-Gg: AZFdTZcRB0oLD8k1ZAfL+9AOuq9e3lRoi9YvaQ+b1yg2+dBj2qbN2+cniZYnyrCJ/SW
	SU2rjCpgzrbASdCTkM6SwGtM9K6yutGyhSQM/KIazTlZmXHtUusJT2nRbaKqR3vLpPvpIRpMxE2
	/GScjPD20X8INABIYSqoeJdbJ9HRB0g7dWDMkDg5OqJFTNG+Ryi4A/ozAUpRcJXCHdsiALkdrJ2
	4/X7hSd5Tf771P6KNN6S9wqKKJS3EdT7Vz/6JvZ0JTa2kItTjrHJycJSM2PzLWmZ8997bLw+wUV
	rUdHtbUHgo2ooGKU7NtUyC6aSI46iPFXGHcPaleXxNnipMU+lyRk39abo1rNu393fF4geCkAhc7
	Rqu6a12FBMjFSnaz3alsrZC/Fn4sdwkLcSKFwSn+C8BPuLZvucBtNL+figV4+Eu0tFCd5fhN7Zv
	9ya1IRZRjuHfq+R93t8LQ=
X-Received: by 2002:a05:6214:2123:b0:91e:8d6d:21c8 with SMTP id
 6a1803df08f44-924368400cdmr17984596d6.54.1797386286201; Tue, 15 Dec 2026
 17:58:06 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 17:58:05 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 17:57:49 -0800
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
In-Reply-To: <741b68cb-2c25-41de-9b82-c7392f4dd350@linaro.org>
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com> <741b68cb-2c25-41de-9b82-c7392f4dd350@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:58:05 -0800
X-Gm-Features: Aa3M54pFOZSSAX2yY9I-VZCpui5Vxm5HbkqVx3JXPid9V8IW3gehEft5mfdpUzI
Message-ID: <CALemegGwRnM6DwuGyXxd_spS5w3=fMLSRTe=UKontgpd6GAO3A@mail.gmail.com>
Subject: Re: [PATCH 2/2] media: qcom: camss: Suspend PM clocks on runtime
 resume failure
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 02:50:44PM +0000, Bryan O'Donoghue wrote:
> On 15/12/2026 13:12, Lorenzo Golluscio via B4 Relay wrote:
> > Fixes: e4a73365ec8c ("media: qcom: camss: Add PM clock support and integrate with runtime PM")
>
> Not the correct Fixes:

e4a73365ec8c added pm_clk_resume() before the ICC loop without
suspending the clocks on failure (and 907488352d41 first populated
pm_clks, if you'd prefer that). It also reproduces without the CPU
latency QoS change (b2aa42597d06).

Which commit would you like referenced here?

Lorenzo
