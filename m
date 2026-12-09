Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818608;
	b=iYgzFLkQZNjSfWVii4RhGkJLS+vTkru2reK1a9m/Z3McTMToEST2vCOdWAiJXx8e7YYn
	 XV+o+vQgQ7YVh9+E1AU+H/NpK6udjejLHKLRBfkdOuVRHKN46cFI7bMmqCBOwoSXM8q3W
	 n0OeJ/YQipOgzeyfPc65C9zvefqeckKMEvBD3ZU38pWG8vG0GURctXflgSFun0maW/Q3s
	 3SDeWi00/wMXtw2cVGDgsY+aHMLovaDINQgfZXUARMsXly94dm8rO2CnqY1VukZf218tt
	 erJO1ryZi0Xs+q6U+ogqH+CMzm8GxooBce6so/w+t8De5etK0KU2Ci15DKMjVatzJVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O552swJIZXecuXgbNbdD/Ok8nL2g8rwBYUyWbbZMf3o=;
	b=SJYpQghdWnPeEPaHHdeXArr+mNvJdIJME56YoTVyuvMSZ4SvZXrdndj64lwMwzv+w2+I
	 kedRR1N83n3Cq4MKYoJr6OdvzgryPbCoG2cz19rNAGulM/qld31W3XCzq0mr9Be4avsEu
	 4nCOcgJ9mNBjx2X71IZlbhzeULJ3+RAlx+jJhGt2smfnVnqMNH+3R3qxqbyZfAMAaNfoT
	 kMfWjLfWlZUCIg41w0qn3HDoYohRBuOisg8QwTf3smVPVhBp55vThuIenWHBw47CINrNd
	 N/IWuN1Q0BmkkTMaUozKty6CrM6AS8u5G8TOIAFgktLpOZfDIPL5fqN+XVoROXqattQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=cNHn3hd+;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D47606A680
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D47606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=cNHn3hd+
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so1906840eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796818607; x=1797423407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O552swJIZXecuXgbNbdD/Ok8nL2g8rwBYUyWbbZMf3o=;
        b=cNHn3hd+55scGX9rOVRImFqkF8CLNE4sIdmJfWuUls65OCLI9R6pr/uvdtk9zS8qMN
         0bzwPQfrq4jX9bBGrmVX74zxel4LQGta6/GhXRs+QDeLlMjgc1fTYuozHD3kbmMEzDtk
         4IxGyEwXU8LsCX0ZEH91BkNjwcV71eh7/rhAI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818607; x=1797423407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O552swJIZXecuXgbNbdD/Ok8nL2g8rwBYUyWbbZMf3o=;
        b=Omyn42plMNlnsLeaPQc7M0kBUAQzxlzGJe9UWfIa+mJhFGDYZXjjtmI4IFHyUmJ8SH
         3zh4YJWG56FIrZXRU3vI3lQCOBypYolRiSvIPoWlork04PQNxR3gcPC3bxuiZSothBPl
         KDFfVDdMNfPdxQahKziYFDRDAqGMje6GgvBzzgFNaRiCAuOZebgHDJeNfm3xxw0rZ7lP
         ZoMoxDulRqhyIWBdiZZbsz8rlD1yBA/KkTC0OxByWst+oKjUDxR0qiXyn2O2yyTGHdI1
         7N3eaIvFdJ3ws0cgiui2CjDkv8WzJHNPLgONMewUTUECg7imYz+G+723W9LlyeWu6BMQ
         sm9g==
X-Forwarded-Encrypted: i=1; AL+hErHl1e6tIMg346gS+SzRI830KoMlushDR9TIDKPl7Cqz2mOuSOYNEgPbzW3NKRJ8RleQ7a+nzwwcc0FIWcw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1Bkg3x4/cBiTfDJrxawHJTCOCUoj22rYdYt7WKirTedK1gznw
	530N7fPaffl9JG3y61nAa4sTS8qtjxRdwJXDuwVCgygDF45jwLKNEKnK9P/zjQrkLfo=
X-Gm-Gg: AZFdTZcM1b/zZKD1PbFcAHSrO3defc4bTwl0Prn/GaqWkUSeL+89yqgCfAuBOkP/xqx
	495uT4rr6K8z5LOkqL7LYLZmuWMewgAGAD988suSSsfMqxeml7vnE6Vh+EAJ5Dll9QVMimTBYHU
	S+ParuwqoF708JyMLJ3VPis3MrY72uEX48LUFqUMwJn1qru2TDlgDIMc5YaUGNdgIx8jaLJu+4j
	M1Oj7McJpsVd3v8xHa1Wt7N/GNU69/a0YHpp5uduGuom2QzQNtylig7cqDFVLxjw9uX0oE9nGT8
	HcMvRz0UfSEPlH3CwTQ3Nz7eqO/l0Mi49YAU+Wn8hje9VBQD0PbH0Q4NEKSpnlDB26AiLZYNpZk
	501tYnnZaClBmPYS+06FMRKodhDHrugpT7dz3egDsoXECiNQzIqE3ovioA/TchAOAPBXFOzP4Oi
	lbhf9Y3IkeaDkAkg4N6bcpcHyvMcvDyyiB7JY/mBGs3H6xW6ifNBCTCVNONgKuVoY/nPaAPn4DX
	5mOX1GtP8cIFLqewYxNUrWEAcly5A0jn6kGxYkoZH0PluNCt8xzmr9LjMiOXIeR1FlPoa0669FQ
	ukiRlKCQTjptvVo/AtnDNKa5fj3uiVkJ5sUSIdOP+qNTkVWtqxhpAibnYgXGh8iyKcNjXx4Ln03
	R3nQK9udRVSt3
X-Received: by 2002:a05:693c:894b:20b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389bc3bcec9mr2422833eec.41.1796818607025;
        Wed, 09 Dec 2026 04:16:47 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:16:46 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 2/7] accel/rocket: Reset the core before detaching its IOMMU
Date: Wed,  9 Dec 2026 21:16:17 +0900
Message-ID: <20261209121618.432800-2-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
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

On Sun, Dec 06, 2026 at 07:17:13AM +0000, Arun Iyengar wrote:
>  	rocket_core_reset(core);
>  
> +	iommu_detach_group(NULL, core->iommu_group);
> +

The detach is now outside job_lock, which is fine: the scheduler is
stopped, the interrupt is masked and synchronised, and in_flight_job is
already NULL, so nothing else can attach or detach here.

On a ROCK 5B+ (RK3588), backported to 7.2, with jobs that time out
because their client was killed: 34 "Enable stall request timed out" and
9 of the iommu.c:157 warnings in 12 job timeouts before, none of either
in 23 job timeouts with this patch.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Thanks,
Sidong
