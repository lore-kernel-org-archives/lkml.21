Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934574;
	b=jzTBdiiPI6VA703MqE89qFkpSM+64VW9dkzxUvOYjPIJrLtiXWZNkZ/+Mr3l9cQZBn7w
	 VLC5aZgXWPwEAZPppk9gXhA7/rCFX5xB1H/d0pNogSxAq/Wo1w7u3XYBYI+I9mdfWjYnn
	 mLz//JkD8K0ikqhxsMty6xu9OEb6l2mRTpQtcW9lmj0if1m+coKjSMoVY1qDEHoXQp5GI
	 SvnjmcFEZzkW2IRLiRydnwXa0SQDnmZmdnsWYQwNbdlKcNLx9XhmmOyTGfwwMk3tpHWZr
	 sbIx7+nDZQyYuxEwS5EPhzCCzxYjjngA10sNYsi/hv97AhP6iBQufvmEsIJBDuDaTUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iQ/BK5i3o3lYHcMJQjfk4Ll3/i0zxvQIHANQ53uiJlI=;
	b=WtabG4l2zInOK8WFn6vBYRsSuWD0x9U6zkw9trv2YcNl2IS0TDRqtIDZXPptNtJu9tL/
	 h2VJKd7xZib1GUVWt6bADtU2xeeDNKtw+buwn7tGf3ZLsO4kW9YZR7yzUUMai+GIleZbG
	 81Vwfzr9ZEJcs/D4EX1yy2iBNkB55p8OmLj0sP5F7Y5D9Fy3jKdpEsj7t1esWGQ25YYT8
	 kb6tB66KLzjBW1vt97I5n9DYVIFuTBwoZ9nWwFzTr1iS8/D/ZLG34nEG38H9uFr8nbUpe
	 rLwdw1iSJLfHOk+5iV2rCtcRqHK2zSPHF73Hv58AA//BRigqA1PKDECtLAWbF+t5p+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=aiLSBBhM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDE1606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEDE1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=aiLSBBhM
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b0dba37a7fso1771337b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:29:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796934573; cv=none;
        d=google.com; s=arc-20260327;
        b=hSXh4Z2KDthgs1CxBojxt5lhZrRxSxwyCeGR6cBTCVRhIO7Yke7OZLygRyqrtUODG+
         Or5B2aGaH41owhzuMtoiYBqHVQNo5nhq47gfi2ARFEiskrYAAcDx2WdP7FGawqCCSceG
         4gWFZWmWqyZiXUlRwH+qhi4y7/PNx57ZbJNqBZNNrGvLMSMReapxvDn38ghklGHizLwS
         3cLLtBzoke6jh7NqMe+az5QA5SFqIztB2XAwVX9fsttVLki9ijfeoQK7iWTuz8ZnnF1P
         LKBBAXiNnArFVYlAwvv51sCs1J8jEJQyL72JfulF9Xj5XLapcCdZccqtY6ckMyCpSVab
         emzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iQ/BK5i3o3lYHcMJQjfk4Ll3/i0zxvQIHANQ53uiJlI=;
        fh=XpFcvQ/zz+Zg4kIXpfZuStHvPAK0rlwSlZKXrEiyOok=;
        b=ra6MlLZC08Rkjl8nmyKokcf8LCjNMri9Q7tiZ1i9bEYZxOQ4fxS/V5Hw/NZeZ0A9ZY
         bSvOMuee82pqeOJF4BsOhXrFAhylsu7tbXwrnt6mCnRATED6qRsdneFJbELzBnRHtdQ4
         biTIo3tc3lfXBIJgm3Kd20Jgjx4yFmVnAH+dapNZfapxdBqzFlqN4/fBeJ71qM2Cpru7
         3c6ud2ueEopbDCfl2VebVRnt15Tg6rv7aQmzSlJ1M0IMOk8yO+LUuF/bP5yqZwxnHcxS
         l7k6ou108hwaXjwL/NXPZ1qkIVKpgQGmz0/9POMlUZm11sa8X7MtJJafv4ozYrlYIVMq
         v0xQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796934573; x=1797539373; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iQ/BK5i3o3lYHcMJQjfk4Ll3/i0zxvQIHANQ53uiJlI=;
        b=aiLSBBhMFjuKWAHeX+aGzF7ARpnWrFMBkJPyO32S7tO5P94gbMGvZY8S3KjdbK3Yz2
         XbM3cREEt/z/H4YPs+dlDhwjuahkJAMl6y9WejOnoq9t342D34DrIl9CNzuOuncFAue9
         FlFnlaIIyaDyAEcfPXenMwJYsIWtXcTKE1pZs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934573; x=1797539373;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iQ/BK5i3o3lYHcMJQjfk4Ll3/i0zxvQIHANQ53uiJlI=;
        b=YnWvsV1yOUst719/M3XQG0rwPWBzPn4RJIOta8Cj+1xwSgSG2ZAoY90bB80IBLmyk7
         CDX1V8/2SvTKcER4gPhK2bDW9ecNKBoOIWVGAt6dfwKriZ+r8GW8Z/howF9CJ6oeKPOJ
         xUObZAn9kje6UYLTQI9XOE/L0BA323Fh16hfIbYGAnYj+ERHhjIIJobP0lukKlbNUib6
         Jcw0I1ysX1AOSOoS0u4urLnN5SPWck7yAPoW3ZYePlv75P0g0OqGH/NU83vyFy8U3pd6
         tDq2fl7ABAb4OHsMRN5o8ieFLH5bk/Hx5wQ5l7Zu67B9TgB+/e9DHs4gWKvb1wQLX6Sk
         AUog==
X-Forwarded-Encrypted: i=1; AL+hErEotvd3wkDCWWn0/14JnxbNa3L34rmVTSjdnq4+Xz6ssIMTp5WvuhS2mO5fSQsBFg6+ErX5hrvqKzLLFVU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/u5BcGVb4vDE2dWHDH8L5KL3Ci2upTpxMjgnnPzUo1bkzax0RQ
	RnKFS54Dtn1niM2f7FbLhpwtFbyzBLIJI4JU3w8oJjXE5mAGHerdUkJsEl9lrMupJIvMYLwr7M7
	WS2IbtMR+wewacEJ3fVdi6RLJdbAP1SCLvkfotmYOEA==
X-Gm-Gg: AZFdTZccgK1B/hi46EptVLeHhN6Tb/a3wcFiYwYOwXK/bFzti0dyTk0o66eau+WAgRx
	0b1kQDDgFt2Ppo9Qcx0tDS7Iw/QjCeqXaQ+PxwHZo1zip+vIy/tkbk3C9QOrEZUfkQUdJ1jCHRh
	kTAckXqc8EGeKfGJtp/Gcprw2cRNdrHcPAGhax5HMK2TV9cVf99wa8Klqv9WfapgkCEvos/ofDr
	HriRgE/cU23a1x9xZ4Uw442ON5AcrspiRsXn5ESO0ctbjuRZp8NeUJHIwB2LQT4Sx+u4TLnWb0u
	9B1zNTH/zXEh0H2BXjhHcGH0n4mwuDcARWN3BDFvdWeiBRuyqzRRPFMh1NC4aeYy8CAJIoYb3iy
	BeedplRLV3C1FX0USqVebE9ajjZ8O+vTV1mTQ1ktohIsJZddyI3TN0NP58BhQVyxedJmvzw==
X-Received: by 2002:a05:690e:4087:b0:67d:c7c7:f904 with SMTP id
 956f58d0204a3-6804fe6b6b7mr279526d50.14.1796934572178; Thu, 10 Dec 2026
 12:29:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210074926.84472-1-namhyung@kernel.org> <20261210074926.84472-27-namhyung@kernel.org>
In-Reply-To: <20261210074926.84472-27-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Thu, 10 Dec 2026 12:29:15 -0800
X-Gm-Features: Aa3M54ohhPJRQAjZVs_mY6xcmlP_i1kPBaQiPL0q4CHQUc-QKgCaHDrwun8t2hA
Message-ID: <CA+w=M=TitQhoz2CfbtUwb6NB4JQwt46FAKHNYXP2wvKUWwBO8A@mail.gmail.com>
Subject: Re: [PATCH v2 26/26] perf test: Add lazy symbol DSO data cache test
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 11:49 PM Namhyung Kim wrote:
> Add test__symbol_lazy_cache() to verify that lazy symbol loading caches
> the symtab_type fd, reopens it cleanly after dso__data_close(), serves
> cached pages even after truncating the backing file, and frees the
> symtab_type page cache (while keeping the fd open) when
> dso__named_symbols() runs.

Thanks for switching to truncate(). Name 2 can now only come from the
cached page, and reading the same offset again after
dso__named_symbols() checks the free from 25/26 too. It passed 40 runs
under ASan here.

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
