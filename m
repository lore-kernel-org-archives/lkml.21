Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102193;
	b=lWXhr5cHX69U8z4UQA5NKHNbPDPDGHZhtozSNLTc6WTAQBzwQMSmKs0zE6Gn/lN3VNHw
	 OWK1sTZqXyzG0oSMm3PCu87FaOY1n2ZZEE9p5/2AWQlh2gD/J0tER3X4Iuydp5gMjN9fj
	 sNFrw+Malbb2nV/yuIQs+OntWgyC4KnHObMXZtGBjccjoLXVAkfg2Bm0GF0VYZk6/3RNk
	 M32hQjlmSwSNZYbmrnIiLTTo8KUOaKnx5vTfmUegi6IUyg1Pidb1/HCtUGf51nuwkOqVT
	 BqnDSyGAnieytb180OHXINy5sYaYBax7gYyrvPjKLEq1lGUl1ggw7q6q/BAVElHVMGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=TLqXInH5ai2svoJhov/0TbFjSnerpj8hjCpqP59fxF4=;
	b=OCU7sk/hG0oyElqAip/XeqdZTrGbshV6TLSH+FVASlebgenMl4KIxf33iZslkO30nSBY
	 l4HUlKw3SVHOEbd8N0awjB41NBz5TBqwsc+Yzcf0qwcpe/wPKX8t2whRGVoFuxyL6QVbw
	 IkaDgm2FL5zvmNCrVmGvUPPl1LCnY4dlB7H/SWptUU15gVTtxnuTimZh3d6q2jZCO9EGb
	 Wtb65zV/5W/MOkPqZHIcnz5c/Ejt+pNtOCODR/4IfXHv/ChF3cH+OHZaocJc0NEObRSrD
	 uwYPHE8KamSKTdk207dxGkrQW9zxILmF7IqXA5S5fUOZe2UGAHAw/aDGvaTjHja52qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9bJmk6r;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B1B606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9bJmk6r
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so1908850b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102192; x=1796706992; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TLqXInH5ai2svoJhov/0TbFjSnerpj8hjCpqP59fxF4=;
        b=j9bJmk6rtvqjA48HDyxtQDZHDCGx2ls0qz0NksqlD8mebXrimlzfQ85Vw5SVGAQyQ1
         G0Vin8yM29q3nfcStBIVcOoUNEsTJM8l1ZzVrZQg0O8fA+PflUl5CS/DZeku8N5lEwfD
         4ebD/5Jm12Bfgl5QYbxEvkaMgYMGU4J4M7pq0Qsgt0NO5gf9OJC33NtwcStu3QJEzBlC
         Xadd8stTJY2nICaoROEm1o6k4OlCS3bL8+eQR7hv7u7SNhHqlBeWu8q323P5Hrcm2GLA
         UnUcThSNMhXhQsbtS6iX1MpmnHZ9JxdC3Y0w42remeG8EIdkGTLvWS/yZQ8LnI7Ky4Jv
         EGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102192; x=1796706992;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLqXInH5ai2svoJhov/0TbFjSnerpj8hjCpqP59fxF4=;
        b=A3KL3YjpdXrsuGbu+nAy87J+GzQBkKytGAGVUey+ZNWmk9tGPccT7vP/XpnfW3/urr
         ASNS+8t0fB48g9D8Hmziiraf50BylGgsRV0mkLLchgpv3qccs24G9pCg7uVs/lwMHprz
         rwksA8a7zQDquHyhmfFUeoCwRswRuQgauN6SgBCZDwnLB2AHKUKaxuAuxoDOAy4nYsC/
         4Q5Yd9DJwDSCHq5Y5Dt1Ijp2qvsiE9j0vhP5Ts97f5w/zBt6AODOHJnsEDE+6h7ZJ+n2
         FZxbrK+15tkubeQ4yqeiZgQg20ple3vYJNmqHJMHTLvMO3WYshcmbxkh0Fn05r8Qv1vQ
         +Fbw==
X-Forwarded-Encrypted: i=1; AL+hErFCDFUtX8NxOq1z6Yr3I4eUQni/u7JU65ruz2y1QCNwlewmJAvqnIMp+k9fot6m5HEQ5BTniYqRG40SsqI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fVNgC/KhpogpYM/sctQGtcpPNPnGeZMmHEqKKZwshMMkH1LzG
	nwmUgrHMQKc8xRRKKyRfUh7wtLXuSf77bnUZLZfUbF6OHJTqy/90T6Im
X-Gm-Gg: AZFdTZcXmgjb0Je6FJ/pGV7LNlh2FURfrDQ2nitVIQCI0qCLcd/Ok5oobqC2x+q3ugr
	E5vReyjC1GH6ftF2agljqxex6sBqSuAwMYUyGefIMFS/CkEbNpzarC7Z9YV6NSI5YntdEKWvw2m
	tOpi1b0aFGXLYRqXtMpLboLgLj/Uu6Wc06Hp3uQ+jYpt6J/mOFQ2ZqtIDBfiG7hEm6pZkfGBgmQ
	ZRt8FLmayvQKyWq5dFdM2ZJfsojLUj7YDtynslo8AuDnDs98jQHkuRKwZbLuV6XGinyPyNEI0Zo
	3t2ChjlSK+jkK4O0m5RC90LVurJOvc+hQY4F1UagvEhdUCX0MC6GCEC0S5z8Ch4DIhfAVSIAigT
	R6C25fyThdY9ar4jRut2e9tdVtgB2WGOJa/7tpLr0Fk02sPruQZUMgfMANBH2O1R0E9V2+6/UZx
	3HdUB3M8ekrhL/2dreDAvisI0vStkQKWLKr8PuM4fR4GoZYzB0nZ2Zg884NfSc/3qLmZGVNKWHU
	oP6gQDYtWQsu8QxoVKgTkoNZ3FOKydUyffCzLJ1ZqjLWofoW6zDSeskrq881ttqExmxm+SkBn86
	96jImnTduDfqoPCX145QLZZBVtwyuMtP6iZib4uY1EPdyeT5smqGPKgpjI5j8fTYhw6m8nLKPor
	orkH8LFjpYDdeOqEyxSYbJDkSM17IHbdUmUyvSXwYUEoAhf0R5QejrXgu
X-Received: by 2002:a05:6a00:2e14:b0:886:46c:8a1f with SMTP id d2e1a72fcca58-8c87ce317a2mr35397989b3a.35.1796102192042;
        Mon, 30 Nov 2026 21:16:32 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d3ba36fb92sm6314120b3a.46.2026.11.30.21.16.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:16:31 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 05:16:31 +0000
Message-Id: <DN9537NXMM11.13Y9QB9S3EIL4@gmail.com>
Subject: Re: [PATCH bpf v4 1/2] bpf: bound arena allocations to the user VMA
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <fadouse@pm.me>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
In-Reply-To: <20261122-b4-03-bpf-arena-vmalloc-oob-v4-8090cdc58ff8-v4-1-d542d1233623@pm.me>
References: <20261122-b4-03-bpf-arena-vmalloc-oob-v4-8090cdc58ff8-v4-0-d542d1233623@pm.me> <20261122-b4-03-bpf-arena-vmalloc-oob-v4-8090cdc58ff8-v4-1-d542d1233623@pm.me>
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

On Sun, Nov 22, 2026 at 04:35 AM YanXin Li via B4 Relay <devnull+fadouse.pm.me@kernel.org> wrote:
> An arena map initializes its free range tree to max_entries pages. When
> map_extra is zero, the first mmap() may cover fewer pages. Fixed-address
> allocations are bounded by the VMA size, but automatic allocations use

Already fixed differently.

pw-bot: cr
