Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053165;
	b=vhIiAIeTOYUGJo9bj2hpiavo5tgagdWgxqp3WsghtnZv7cf8V46tlHy3mjep95gDHZJx
	 bjQ3Esf9G2DYmYQr5L8oJ4+eWTe5zna18zA/9ofVAntwTHqaHEIt4xKyn2WJeu1eClags
	 +HfoPZHOlm5tr1q5yOKwVNkrGmfZHC7wErhGhgNDpNxY80iSoeMH8z1QAIcAExNVCI0dT
	 pADGNaLOeBvwiKcocan6D7Z+29m/eKpThSpkF1+R7yom/1uPnhZBkSweEpAYvkBcVCqRC
	 hL0GJEt2wnjWMeM58IAJkB7lqqaIqhpS1ovdL9gOluk44fGFEVL+OPleY4yHZX4yXeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QdFK5KJbOkndG4AyLITPgsXXvZAnqdx2Samv5HejgoI=;
	b=GJeeAojj9I6o4I5T3rQh2VNw7mN+N/MLK/WsAy/YTrgnjNU7xFt5H7ykGtAMXQBQe4k2
	 rRSSjE6OqMnVcYJ0CxDPbyDkv/9Mva3Y0MkeeCKez6e/5fnVt5KPyKvKm5qBfHUNuT4kQ
	 Den8sWem3E1ob6bq8voDJX7qT3oWnGGHWJQLssYTP248qvhaMdb8SpUgD9mAJ5zs6CHop
	 uO3xOX1dY/Xzh3OmGTnKSFf1cj0JAxXdXcvT8/VDJ3MxFW50nwfWve+b3MB0RPUw2rhgb
	 LIz4vLe7Xee1qrcL1GltD3fcvo9UA0Oxy+FRcuP3xIOL+R7sWxXmc+qWnAmmkbR0Ttg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDM1WmQc;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED8E606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ED8E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDM1WmQc
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so101262195e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796053163; x=1796657963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QdFK5KJbOkndG4AyLITPgsXXvZAnqdx2Samv5HejgoI=;
        b=lDM1WmQcQWKAhg4e8/ks17QskT3r9SKtT8wBvlC+XkAQA8GH3jdXjr+kB0DJZjHwAb
         Y0VzA5P3xPxGJXXx7DtVuKHBqysO2WIBPHfIIRGovYihGF/aYeBh3WfB94dRe3gxOGbX
         WLf3LRic2KuOE4o01F2hLH34Ws+YucDC4S8iFnTqBUklW5xF9ZWZnsD0RI1lsjAXfILW
         SNBWqN56YiSDYe+1HSwmtgReR1tf5jrs+wFtWmw2eQwogLa/phsCskPVzw2Vcbndu7aU
         VGPV5xvGk0CtF4id6HkdB5Qnzq5MVawVzJnQ8X93zRNacmNc8MSJm6Gw6Kx83mitgcoV
         4Uig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053163; x=1796657963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QdFK5KJbOkndG4AyLITPgsXXvZAnqdx2Samv5HejgoI=;
        b=vm742aLfJ4eaZUkMQQQOuDePUVmWnfIZQBAPaHt3o7OufkE9GhTT08Y50iuKgI4Xzw
         dUqfMuraDDk0z5YakQ5CIk1nQ7snW+LIQsAx2m2vjuUzymomSr++0Nea/Iexw7a0H4YF
         t1ccui5GD1p8gBF36w18w9/hMEGXCbq3UlE5YV8ZhaUpb+xElSJsHE95qd8sd4dl8hcy
         QhxkxFOK65x6pEKszjCZz39RpYJkQ8DUPTc3GcVrcfbFTPvHEt8Qi1ncFrnhQrta81eL
         ygluKgSSbOvjowQ6f1JDgqb+bt4I5frGZpjobfUCQlZ2PYvH961Mv4vFpkbrune+J5TL
         1Hhw==
X-Forwarded-Encrypted: i=1; AL+hErHyLrq7ncZnZGq21u/EjdiAigg6Sjy4XMAlcf1k/sywIWI0vpjvnivJMFZCLvVQaCrsuCnq5T/ev+Tmm3A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/F3RiZqdoEq+gCtTEUspCDaYrAoxwLkDPNATjBrr+BJKaFY57r
	uGJ9NFfl9/PR1IDYuev2aP8iiqmyLbF54QkPVSkvgwpNpn55k0UEMtlz
X-Gm-Gg: AZFdTZcRmHYqpwR4MkLtG+X8oHqZAqNkE1W1HIGRc/3fv3239G5+9nBNJ50zzHXJzSy
	1S8iDyCazFP0jLnWixw5LnhUZsxwEdiWxUvxZ8U7t2vJnw3dehVtEZrG6CX5k5X/h06S8BKmGW8
	Io2/seaYTvbp8vyNqnKCQGds98shZ+TzxIDkQAmLf3G20EP80Hujn0JFcdfYFHB4eflJsuzk0Mn
	EacFxNYv2G8Sg3gm0Jafa+E+ZPbBqg+cz0N/5H1PIPe8wkgOUO+YiomOayzFqjg6XbAydgG3Ro4
	RCykZ2th0ghh1KcgLpHW7+t1kZhemlZMweuBVlF5dDOZp/smxdRHTQSy+v9uM8d1BUaXrqFFq7C
	vzBTDkofQ+dXclpd2Kdn4eFZIBJXAZAYE8gUGaW+udJ8Vth1otOmnl2WHjJErXzzfpry4WS6KU/
	lSsiKa6Z3vWhvYjZBLVsn5CZSsztmjt2kMrE+DWDXwOruIOuJSkvUUCTvwMPvTtupxuknAj62IN
	EjFvE6yrGjqx9bIvvJ3BxhOjIKWtlKj/y3j0wtR8nNrDcMWh6IqT2k+f543dmXjcHhQdz2hRTsE
	h6miWKnj/6vIqDXY9RqhOyFppWVWVXvuHXBC7Rcve4orM8OEQn22UXuI
X-Received: by 2002:a05:600c:b85:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bb8892ca5amr679027845e9.24.1796053163306;
        Mon, 30 Nov 2026 07:39:23 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62782435f8f.56.2026.11.30.07.39.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:39:22 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] sched/fair: Skip PELT on !CONFIG_SMP
Date: Mon, 30 Nov 2026 16:39:21 +0100
Message-ID: <20261130153921.1569491-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130081348.GJ2668804@noisy.programming.kicks-ass.net>
References: 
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

Hi Peter,

> Right, 99% (probably more) of the Linux kernels out there run SMP. It
> makes absolutely no sense to invest in UP.

Fair enough, I withdraw the RFC. For the record, this is what a
single-core board, the VF50 (one Cortex-A5, CONFIG_SMP=n), paid from
4.4.223 to 7.4-rc4, with the same initramfs and compiler and the product
config of each kernel:

                          4.4     6.12     7.4
  pipe round trip, us      72      106     196
  sched_yield, 2 calls     12       22      38
  fork and exec, ms      12.4     16.4    17.5

Of the step to 7.4, cac5cefbade9 alone took the pipe from 95-100 to
137-142 us.

Mehmet
