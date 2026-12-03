Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796260779;
	b=vBlDAtX84ZMFXwlK/4iiPay3bowBxQY+DGQZ1zPm5m+JQk+lhubqNkYLpRJvudix1lBj
	 0fRXA00QucI4F0frxmtX0FKR4yB96xuh3jfUY+Gidrk4tdQrQUtUJQSGD+uadgOEDb1C1
	 sm8TFTBaKxy4lZ0uiamlF0msD7CD28KUYqFPoQc2acQhUGtbm7T1+DxPa3nXwAzaCubEL
	 GiswvnJJ0EOEWBuvFVeoWVghrOrBAEN3tqxfm02wWYkro2Weccq7vT+7FCVWvwAoPzmDx
	 bbO1/3juix/fV5rLPUjGiF1TXDIXCjiwbZ/sa/MKa3wNehv9HNx1xElrRZZyfBwgtnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=1GRJk6i3V66s6Gbd8IiDbO1FlXSGtzPdTmTqbd+/3lE=;
	b=4BsVx6vGwAbba/H9EcVs2V2xJUOyga8urKqNX7Oh+UWf5/r123kxoqz0i5v0RT0w/dZe
	 vs74ZY0r7nRx4xoH52a5LpOS5LA6ADBN4n4WFKzgynISX39QXbXsq+8s4yDzdlS6YCmi6
	 UvWZNlg//sUBLdKQOv20o5wD4+IJTcyGQbOM4zDa9YdUFCpzqDtpl4jvMBOy3Lkf/LKnD
	 vmfMUs72EM6xyYJ4eks/Uq9JyDrnqe3RAZOzLtzVzccUpVsFoIDe0ur89gYgjRJhejK1d
	 FUv4A3inaUA2OFhi6htlZ+4hlc1et62Q+qzZltwEOAADDg99S+be1DhRfeiRL+aUHqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QxOgrZg9;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA0B606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA0B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QxOgrZg9
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f06ff94acfso68187815ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796260778; x=1796865578; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1GRJk6i3V66s6Gbd8IiDbO1FlXSGtzPdTmTqbd+/3lE=;
        b=QxOgrZg9wYayWQnBXzxwwIPqdo1y3fu4edUzkXjNML9nVJbGIv6SZLCR1Wz9prp1bN
         DSe13fETC3Lf6O09h7DIX+v4zb4Pp6ryd5wBRU8upkhQ/zYl23p8fDC3EVRATImzP1qq
         z/t+9oM8Chducbt+KAVf+8lA/ur1EoAAIt0yjF5Hr6kxDpJ6wXEXrPjNEVaJaVAgPmyY
         V0/9weQicCbVbNlPGzmrOqBEk8QTurUBiQ1g2XzP+mWJ8Sdy5rfxSUYLkJc7Al9wiBmA
         eId8mK28pdpiAgHpXm/mj3KQRJGowYoHFn6V3TJvx2XOi+bYrU7HF1UrGms6CzcD4uu6
         GoRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796260778; x=1796865578;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1GRJk6i3V66s6Gbd8IiDbO1FlXSGtzPdTmTqbd+/3lE=;
        b=hLZMZ3fnDbdZN92tUdePyPnpqhZrdFf+yLZXR1SHC8h85V6X3KymIwk4uU00eiZ3bT
         9WjhYYoUTX/8MhhG9mlVw/g9nA1uWZ/OuWMl5h3s9jenb9Ypn4IEDyJKVyA0fulV603E
         ahbd+RU7NZAJjz6BRciH3nkpMo4zYzjefxLqU61OHDZqq1Zck4lQzvATvAVMTn4/+WLf
         wwveXbf9uo9NcHPfnHr3YNsLkJ51YBz0TbJHBK7YJh/5mdy0wEi7hT1bODF/+HRBH1J6
         Om+PPBvWpBLUhC+Dlm5qCO0i8WWoKX9P23or6moS3mEDuS0rZ/wWI9iAMWplAab5ZsOs
         P8OQ==
X-Forwarded-Encrypted: i=1; AL+hErF4K/Lzjb5nnThMmgrWDlqdNa4Jqd1X7dAd+eExEt0FnI+GaDriv80TnUrVw3nEs0gIiizyJsrBR6coMOM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Z0f+PbVspKg56LcYxxBLjE2b0rJQZ3TfroMT5ZZkzabTxVZH8
	nNKLCqnLp89ftlpmAtqjUQ9dp/Cn61HCRG5+g5nhCSzaB4PcsxIgr6UH
X-Gm-Gg: AZFdTZcC4uru1FbPxoSjHYE73CX6eNY7lJCDDI0JI96CgOOn9WDSB8BhOL85UQK3jGb
	jDv8Jvb6l3BKMn//BuUSPUriL/0GhAtLRP1CyIa2Lg4L5qwQKmrtw+d6uzxnfM/K9qTyf+BrGLD
	GLS5qDEf+PIH4WDr0RLtl/Th3n5m5/gRtsZMVp4wZbJDzjZjbFSyeTC5kDixkqq0E/EexsRs0uM
	C7+swSFKm+Yc4TxmVXiF5EXAgiHHURz7yqnxRC3Q1bSVCt7kjLioDWMDylbTiqy8lHbIvcw2Sz3
	T6UF+Tp7aUs8ifSabsLHD4H+9NaZXow8X73uCB4tLt50XbJibjrOBzMGne3RKgahyiWsrJS6IWU
	BFXQLvne6VcAJx39qHDWTENTsseAdV0etq7uHHTZAhOdrxW1hao9I/OXNtJxu2YbHvbUQ0ZDlsT
	vN8SqpmSumgnn/F/B+A42m+sLmXkRdXUtSVHRQSWB8AaJf9ae2KgawMpFkWM2zMYvTwHB6jb2xG
	Q1QgiDC8LCvpennLqmHtfMjUv11myIASknanuok3seFeXm3qTmyvYHbMWCSfmeGKXxfWiVE6mwo
	XQsFzQTNYw5zaNKlzctcQlWCMiDIt+NolnWrifxaaIUb4XY2QCq6MKdERJnz/HVmKjIhxI6dbxO
	TZYEXlO64/8XcQB38hfLWB9iz17cXCMUOnA==
X-Received: by 2002:a17:90b:2651:b0:3b5:b5f3:5305 with SMTP id 98e67ed59e1d1-3b5b5f35611mr2593183a91.16.1796260778186;
        Wed, 02 Dec 2026 17:19:38 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784eab9sm1612144a91.7.2026.12.02.17.19.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:19:37 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:19:37 +0000
Message-Id: <DNAPAX5LYJWA.5SAT1FYRW4NI@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>,
 <benbwgardon@gmail.com>, <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Michal Hocko"
 <mhocko@suse.com>, "Christian Brauner" <brauner@kernel.org>
Subject: Re: [PATCH bpf-next v4 12/17] mm, bpf: introduce
 bpf_oom_proactive_kill() for proactive OOM prevention
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>,
 "Tejun Heo" <tj@kernel.org>
In-Reply-To: <20261202210415.517651-13-bgardon@google.com>
References: <20261202210415.517651-1-bgardon@google.com> <20261202210415.517651-13-bgardon@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 01:04 PM Ben Gardon <bgardon@google.com> wrote:
> It cannot directly terminate a specific task chosen by a proactive
> userspace/BPF policy.

It can with patches 2-4:

  proactive prog            bpf_oom_ops handler
  store pid in a map
  bpf_out_of_memory(memcg)
                            oc->bpf_declared is set
                            bpf_task_from_pid(pid)
                            bpf_oom_kill_process(oc, task, msg)
                            return 1
Drop this patch ?
