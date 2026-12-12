Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797103581;
	b=kMYhNiMH8HkTb4JCc+UsNEHlCGFYf75wDIZKpKrjGqtEWZx9msKQpzwjGKiPzd/frxTG
	 bV6CeOlz05NLmCKWAOt+ffqX5hTpiOAX9u0wMo1CDwcYs94xtZ1xJuep7B85WcrHStvMY
	 pzq5K0qu5QJxaJkr6VfvQvlWt+J76glsAOYt0KLU3XA4Bv335kPHjhvl7/KUx6pAnzsao
	 jr3PJevKSlMO1U5JkUZdKTR/fuK41SASrbxY2YhoNObuAWeH3bpM+EwihLW5h4aWMiKJ5
	 oJ3YQ1JpWRYvVi1HhBLOOnhndJQ+kypTIOOBbC+Rtecsoqu9r1GdfZJHN8KsoY15Hhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797103581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Message-ID:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=UDck3bIehDxfAb7nj7IdXS4zcRwArOZMw1WQYYkfIGY=;
	b=I4TexqPJ7fCf2tZmd5MPQxW16KEom7vLv/kxGw72iALkiz0ydTqqiNnSeWAvtb9v0yPD
	 LhDoVCB8zIAX3pBwHs9sudWJjeto2T0y0naRYvjUgcWeLoFuGa5jnQsVC6g58kwEOyVQu
	 cjoj0Tk6e2bptsAn0PUdkwI6PxWIUsLTm6pl2NJA1mCtjvFxMlN69agXEHbw0R8weYRzA
	 uahnVa5BFdRkIUssd56+Olvzv0wCijmWsMSPyVW1te7kfcblU32C/IvDXc4x0lfYTauJN
	 Z+CAx700z+ECtdhgg/23ZxfHhZbjRM6nsWWE7ERUx3/I7YazIOoFVEh2MVuJaD72+iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xDT/HjSK";
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01AF606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01AF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDT/HjSK
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94960131b30so196468985a.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797103580; x=1797708380; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to
         :message-id:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UDck3bIehDxfAb7nj7IdXS4zcRwArOZMw1WQYYkfIGY=;
        b=xDT/HjSKEsdvgSEaYSDuM+TKxIzKtOTSgHEgx54V90E15u9giMlLOcnZS1mkJxgiYG
         RVgDS8LWm74uw/4uUxm9RvHqVy0ReCjXzC2mnEIiABCYyCtyt/H443iImyKFn9csS0bC
         0+uD48XxjrrttVXha+UfZ/WH+zUKZy91ZQnd7PA60ohcN2tjBEOz745TLUA0lAEji/GD
         YawgCszWKBuR1W/AM4b2ScdxUX41BkiCqbp9bREm4+xPBM4ceMUFchNurFm09l4HcDm2
         GfDDKjSUfWqrDTSn0hG9YkPSnZRay8Xt2yKUJyBX45DWXnWFUZ/Sv1BYnJg6dAXoJYx7
         J69A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797103580; x=1797708380;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to
         :message-id:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UDck3bIehDxfAb7nj7IdXS4zcRwArOZMw1WQYYkfIGY=;
        b=PIgSkdKFhhUIIeI7iLG99I3NTjlHa/a41I/Yjqv8sRqK/7rFu0p1YtwTPH4Lwb1bHV
         NpeXNRrKNDLM9eDsSA9daaXIyvzVapCp88SpDZPekVfCy3rHebQ0OBq04d79UOzybGMG
         DNMvm5TJpjv+rndEir4oG/LKZkcVDdH2DZnjna2CU56Yzet2I0cgZvLjnmGZefzW9Y+O
         IsN7E463eleIp4lwvjBZHwtfihyxcJ5QU64nQbpwBZ415Y4XrXKQu83mAuA88b2//fTJ
         4ibuvlR0kLPTQ+YBrSwlKjjM5CGf1HVlvcm9hnOsOlj3qcyqY9jd8qKnBdnmATzbIC6Q
         DBgA==
X-Forwarded-Encrypted: i=1; AL+hErGn7rDLa2Y70Iii+oU8Iem6va7jxSRWC+kWd8BfRM1YwSHqLU0H6jq+LrsMAv0cYrEVZqak/kWB2Puo95A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WMH+kzc5onTkZOrVe6/TplYnU1vW42NjunccSGET91boO9t6T
	J5+dhEYM6ZW5skeZgeqHxwZoNa9U+j/nMbpLV3jVUoxiAS4ETbGf7p72
X-Gm-Gg: AZFdTZcSKPVkH4zmlpuF9huz1JOaVU9rkQODfn/Gw1es+TpmHPqD5Ox7m1F5m0GANrh
	n+Jc37rl+pHJiL5MsSWYuli+jJ6izNZg/e4epr0RXtzqS4YIZFGHo5MJHN12crMFRzX+9WS5pwh
	v6SmOY0dBJKubqPMcbW33LCEF43FCjsnt+oJ3kovf38sFymGSrf2xeLTMCghWD62p2dnGsxYy92
	uR4sd12f62ON6nSXCHV4+NcaiYs3sS55nCLy69frC3PvLk7M9q8bEVEhegjZUoF/JDrwE9vWMpZ
	JGGyTKsqdROlPyz9Ns8PVvzClkEdNTeyJhbiKRWDneS5Pmk2L9cVJQpRcqeDWZT3DAquC1hs78Z
	Z/Pe3gIfDxp1xyhOujd45vTiktKFQgtwgSzY2BhY8n9masLpllGSBUdQTfTCXSL7A4+mcCSOWkz
	qXaAIxiiCavb3M2Xxew21BRkgmswNQWTbvDr9e/NfY4YLtALjf/9FdZWEGdhwm/K4M8ouiLav0f
	yeGDUY+phIQARipLZI1seI3eY49zYOOP6gNt3gzfFcM5LWIgyK2KEqJpm98Eoi+ie1Ovu3luH4a
	Op8J/PF6E4qFPdlTSfYIARJsQj2CN8DfCAGV3+tY1G96hNtQHNh8stZL7iefVHk6J6xT1lozSli
	2FaLk
X-Received: by 2002:a05:620a:3911:b0:949:73f3:843 with SMTP id af79cd13be357-94b003ad430mr368307485a.74.1797103579840;
        Sat, 12 Dec 2026 11:26:19 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94b6a0ec08dsm8216385a.12.2026.12.12.11.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:26:19 -0800 (PST)
From: ndokutovich@gmail.com
Date: Sat, 12 Dec 2026 22:26:17 +0300
Message-ID: <0e376ae141a7b8308af63f7c4e3bbdf3.ndokutovich@gmail.com>
To: Muhammed Sariyildiz <asiyee994@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/ipc: Use IPC_STAT to get queue information
In-Reply-To: <20261101194814.188536-1-asiyee994@gmail.com>
References: <20261101194814.188536-1-asiyee994@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Muhammed,

I reproduced the failure on 4ec72f133408 (mainline, after v7.4-rc6),
with the mm-nonmm-stable cleanup applied (the one that makes
dump_queue() return -ENOSYS and remove the queue before skipping).
CONFIG_CHECKPOINT_RESTORE was enabled, so the MSG_COPY path runs.

dump_queue() scans MSG_STAT over kernel queue-table indices 0..255.
With 300 queues already created the queue's index is above that range,
so the loop keeps the last msqid_ds it saw and the test fails:

  baseline:   not ok 1 Wrong message size: 15 (expected 0)
              not ok 2 Failed to check and destroy queue: -22
  + patch:    rc=0, no failures

IPC_STAT takes the queue id directly, which removes the failure. Your
patch still applies cleanly on top of the mm-nonmm-stable cleanup; if
you resend, this 300-queue setup reproduces the original bug and shows
the after-result.

Andrew is on Cc because the cleanup touching this function is in his
mm-nonmm-stable branch.

Thanks,
Nikolai Dokutovich
