Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231209;
	b=cqIZdZkMVH6D30Jvr3kuAdlZQZx9JTIIrUoaP/VT6bqUZeecnTzpYJcHPqQuaR4zWJo8
	 oW4GuUU/U38DYQ+z0zmiNzcY9cKkoCZZG70l4/jUTOnShXu7fDVIu/yyUQXunwAus1HTj
	 5/F96c5dIWjMpReQtRKvGkQwRY+G1Gt765Lk9KvU+hx4S1dSyvIPtrtbbkmaKi9oH1KbE
	 EnedqowokP/Ri40oUg9pUIdILTwQ/k8jvZjGFq5yd0veV2Rg5PEnoeVz67pWARUL+LxD0
	 Zgr+Z5dGG4S+BlaRyb7hWo0XziErsN9Iz/ShozT9a77hHVGpQQf3c8xiZUD5InL0lXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=Q8M3eOTfIdW4NgIhNoIh7SVqLt7CR2XXqc8u8q55WAY=;
	b=H7YRyLJ30rBUemEwQpA2LaA0x1t6ZF6kJwR6qQS9OQY7ktPm9mQnJoeGBQg5v8Lq0j8M
	 JYQdphGiRq3XFevxsVsXAkgHLcxxHriAtagtKfTD4NmBv5YmgmjSuwJNh6zwygMeqKsIO
	 HA2cgIV6YDTso+ZWc56HNBivZbIOLqFyOX2MXzQAfLUDcqL93YU7CyKxDiL+2JmQwB4Ul
	 Pz65KT9BHKvPk0a1e4LrUpUWNQM5Djy5ebugHRhkc10RPq76EQbBDooH50MotTjsGNr5Q
	 9mb3pW9t6YcL1I5w8ObLD3lgL4xgs+1mRuOvjOnDeVFEeE0mqXLfUMgA+k+EHiWjhAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cy8WoOLO;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F82606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cy8WoOLO
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f06ff94acfso14477665ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231208; x=1797836008; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q8M3eOTfIdW4NgIhNoIh7SVqLt7CR2XXqc8u8q55WAY=;
        b=Cy8WoOLOvp6HroRqlOcKBDNS12vDm/uUCYERQ5vLcJxvk081DuxULRJCsV0krRWH63
         MrEUk+Ur9p9a8R0eJpyRrBYmcDjABgfV4XEgUlV2sGyRZgQiTDSOZdGdj20ymIOZ2DzW
         S2NywV88FgRt2zKi89hXj/Z26kBBgBlm5U3Fk1WU2g/8rt2Y0kKnYspeKizx4ADpcXt7
         VpzBe8zgFU81bUdUc5PQPYBkTAl63Ktq0V0hPEqpg/yuy6jtm+eh6cFLycBfisYVTDod
         AVQYYXzgjRgQPbQ7DSQ3xw07naoXExUvXwbMfdSaLgMqF/0z2fTls9nghtrLbJaMndSX
         BTvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231208; x=1797836008;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8M3eOTfIdW4NgIhNoIh7SVqLt7CR2XXqc8u8q55WAY=;
        b=vf/7L5+ypCHOYvlJW4tgaLLu0OnnmfQpLJFFAGfqwQFedncESaYliL+xEp4s2hk+Lq
         H/HLNRIbrGljJdIgaELdWHcy3yQndWsraEKlHeIIdVoSmkhOLykl9P+H5wOtYFBcPJC3
         svAWeDcWbadwLG9fta8MjBZMgDLlR7Kw8zVolns0u7f6sAH+sTgSVzxZSFlFthlPm483
         ji6jO4J3fsvKL12B+2/NmKA0HZ/vyj0rqaE6XiMy122BbKQ+N1CZgHxx2r7323k3ynSQ
         9WwvYhmzLLuhoAer5wyLWBAsVHmQsn2svlWfgEkRD3mWtprOdDJTpi3d9aOpfPVY0rtw
         21/A==
X-Forwarded-Encrypted: i=1; AL+hErEckgjOtUGelemWX/Gm/kKiOkHhYVytSq3Ccx0UWip4tbJGdPqLgrXyTw9D6urlTxXFFgzkcI9KXncrynk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0cc3xakqYyINd0eh+GO5EuesAzTQOFlMlJwElYYQt+uE5YxU1
	oW6XHdYvg4mnZGsM6169FDDiL6HsijNG6k6iIsthoHWVLrhpq+5Vwy8+
X-Gm-Gg: AZFdTZf664s7FV3kApry1GhTA9NXlYmvouQ6ePaUAMQ3CEEet6tThiGujOOt2O1f3gu
	zMqMg8wUDKSm4bj8EFBMDMeHfATGE3RFHYKWzoj3ArXBGJ5Jkz6vp5t0GDmbp0LU0z7qrFwvSWf
	8hw4BWtwm6hMojevTF2mJgfI7oRZTSbF9Y6Z32SXJjTipgJE31AZV4QjAA+vz5D/OI2+Dg+bZQG
	2GZL5sdKes4qcO6E8fMd9Jz0CsMkYb85hn50tn87VfnqK7H8h/lbK5gBeMnP84NvIQK7FtdWvKO
	ZBWfRSdDyjEfXKexjKGN2SVM0PBHCeZfuNEXPSDZsNBdNf+6LgBlekMLJI5uWmVJ+sb7wBDowoo
	mCqT0RVl9Oj+JY7MZVNV578yyskpuZc8+3hQQO7gBHxvBb5lMmnQmHHfYjbVlbM/wZYXcP0rk+o
	/5nG+RPZw27TbegNmS5aY2FLwtYQJ5mKbEzOElSHmwkRY+8rI624uLuW+hNJ4VQGF/WeuMYrfYH
	PijKJ60kFOoVqUBoyHkVJOCvQ7CawoKktyUsnh9PK/PKn15xilw8xE/XjSJDuT9wSDBBL5A2mkg
	OQfaj/B+RUh+moHeyOld1FqdszG6aTODiXXhydG4vEmZRfPtBLFh
X-Received: by 2002:a17:902:f606:b0:2f1:8fcd:80eb with SMTP id d9443c01a7336-2f49f3890afmr44645015ad.8.1797231208268;
        Sun, 13 Dec 2026 22:53:28 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b65fsm33462475ad.20.2026.12.13.22.53.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:53:27 -0800 (PST)
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: jpiecuch@google.com
Cc: tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] sched_ext: Don't lose kicks arriving during dispatch_one()
Date: Mon, 14 Dec 2026 14:53:24 +0800
Message-Id: <179723120443.522020.10915761772873148377@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <20261211190756.2674089-4-jpiecuch@google.com>
References: <20261211190756.2674089-1-jpiecuch@google.com> <20261211190756.2674089-4-jpiecuch@google.com>

> +	if (unlikely(rq->scx.flags & SCX_RQ_DISPATCH_KICKED))
> +		return SCX_DSP_RETRY;

and:

> +	if (verdict != SCX_DSP_LOCAL && verdict != SCX_DSP_RETRY &&
> +	    unlikely(rq->scx.flags & SCX_RQ_DISPATCH_KICKED)) {
> +		if (verdict == SCX_DSP_PREV &&
> +		    (rq->scx.flags & SCX_RQ_DISPATCH_PREEMPTED) &&
> +		    prev->scx.slice)
> +			scx_set_task_slice(prev, 0);
> +		verdict = SCX_DSP_RETRY;
> +	}

What bounds this? RETRY_TASK restarts __pick_next_task() with IRQs disabled.
SCX_DSP_MAX_LOOPS is reset on every call and only covers the dispatch loop;
its break is what lets the cycle end.

prev_stale retries on a lock drop too, so maybe this is fine by construction.
What I'm unsure about is a remote kick re-arming it each time. What am I
missing?
