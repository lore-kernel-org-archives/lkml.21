Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416500;
	b=qH8hqR2vi+t1T9qRqe9BlUnsfGUHQqM95V4LV/u/+R7wagWAUQP8k7AtRx6VHG13GAD2
	 IWdoZBDZId0UdP7tmOzuZbIYkF+pAESzXWvo0xDBL+j7HQHCw+3NGv6Fd+vFWK9yHuaza
	 qoLsyJW5Xppy/whJuolevZfPX/LaCf0w4/FfeZEdQRGQLd01pBymvxOulFAn1NNXB5kFC
	 hinHbpbXuSw+0eWynzt/Zof+qPV7gw3pNh1vLdPhyXLGkZrxLbWD1IHKVLjd6xNO+Io0D
	 I0FTfi3reuoOhTqC1NbbLWWinVariwdAaSjflGKYzBIERk0JICqduJ+qfVNZ53Nw96Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RFtb0cE0Vnt3qHjGibXjbbAPeZ2KRyR4qfh7PCPfFhY=;
	b=NrWaZXmPKq3MbS8WWtaARI93b5/yokhSdhcIT4JdyMFcjFbpo5G/DxUCNrqwKC/6mK0l
	 BLcEpJtOaeEJ3J1OJVVqoHyg9VYAtoq+Y8zMhJnRr+t98EMSmg98LIw7TpwjhnMbQ8EtF
	 pMU8HU6g3WCjGZWsuiji+W94+K8D3hNsa0FXjdZKZyGEpnCKceWow5qCDAxenjJVSv0le
	 HcKGwZZ4YzN9cyij5QKWnVzrsIPc3KKr8T36GNilORJIbkm1Lvbdb/i+KhSgpj+vKeGFD
	 TMhwOv8aww/+LGJpvd8fNQaCApNUQQQ5WMPjey3C14hyS+80/nFnok9kCxn5fDtMaXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQWFrbW4;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C049606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C049606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQWFrbW4
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1027634a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796416499; x=1797021299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RFtb0cE0Vnt3qHjGibXjbbAPeZ2KRyR4qfh7PCPfFhY=;
        b=SQWFrbW4tM3YfJEaFu7j3aMsUHUAO5vevqGyZpeSysV8b25BML930kgvk31DmSeNIA
         pr8QJW9IHdZnOEt8QmDAG6gHzIygu5PgQpA58SOG0CetXUPC4d6O1UMHJbyM25Th7g7V
         Nw6h0WvNYsR2uMQtmDX1m0TcnNVVKhi4OYl+7onDZxNskpZrsDfOT/NOorEppkJb8x5Z
         /WBiC8oWds65UM0CYGb8ERPN+3Xfapjd03EqEqjPvTB/5qtorf0miNvZfK7rHIMhX55K
         myh0jIweUheIC2o40va7vXyYt+qWmCKYT0Xee1hnNcAEsC3z9A8AIshpGUftkYy+a6Ij
         h/5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416499; x=1797021299;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFtb0cE0Vnt3qHjGibXjbbAPeZ2KRyR4qfh7PCPfFhY=;
        b=Iyb+WqdkYiVSbXyMM7f6Fd7CTj760vvGjOW/0WNHO+OCmHlSdZZs+cx5btb7j4Rn8O
         1auh1LVDL40fgAP1wxJzJ1VbVJhOFTCE00ItbgaQnrokMy4YtCrNCsUUuNPzB/9xUKBv
         1ZkNyNR/hMelFmI/9HBpdvNlLu2DLSKKFSIY2P79UAYGypsdMDHgg25fxVeRhDGChlGq
         3Ujju00XI3H0QbtuFcvA/hn9u1ZmIDO86yZR4xDmHFvp0OiyZrzWFdpmms6Dc+7QDjau
         HUlSy0M0oqjARnG85VWk8c5tyA+eM9PgfPOOGACutI+y0NR53Kscue+nFyz6889L8SkA
         U1+w==
X-Forwarded-Encrypted: i=1; AL+hErEXF57ZsQidZJhW7yQnFBhAiLZ4jdM/k0ALQWwGcxeygLkI8nP8OQJ6Z/M0hU56NePhaIapfWT2UV0Mpec=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEPcHAmQ0caYKPn0ByA1pe6E97swgTBJgXWT9s4X/H3MHC59Ac
	6eGkCtZWuiMfrWf1bbqv3Vo9Dx9uJ5t1tbYg4sbjxig9shhZrmKoncGB
X-Gm-Gg: AZFdTZcPDUZ3Gc39pdxSprgMjKzS9d5f1VPFLuMYn6odQOQzQwaXrTqsAPq96F1kzT5
	ZgWfo3WZluS9N5+edonGnZkcEdlX+IfSDuwokKaTy22ZxlteOdTQ1kMsH3gwr++FHB6rIvlQDuF
	bYjmTBpY2jBm4uFgE3kGcU0jQQZDPKxI2ZUIkk3g6H0MDU9tkeuDJjh7FkkargKXhr0mVy5hoUQ
	nVGRlu+6oak/nZ7VLgup8dxkWyuKZ6mCOF1JwQVjmK+Rh6o6qDRWNbi+8f31+AkgYKkYg/mUByd
	KAXyXyGzeOtYrslPctciOwc/noGHpLlVV4llfvjAHfENw9PGgzTktkuii4vM+h9uM52tUJf7c1K
	rwIz9JvPQXKcBZXCqRaHd01M7CP5mF3m2ca5LT7mjofeusvJM20w8TyeACGb6sL/HssmA9JT17g
	MBZX691RmTRyznhmGInaUefZikU97kX4FyTLTEm/1zex9f3zHayX1i5o1qEVNPxQboyOgdbe8Vt
	OmelT6c1F8MrXjNlZ2JaFM525QN9o4k6Iv4ISOYGFQ4k8FANXSl68o9hWQLcs5y04yMgSYuyspe
	l7g6ENz5+ynYM3whIhThNvOWBXA2JQ+mIMLN
X-Received: by 2002:a17:90b:5292:b0:3b4:c0a:9b01 with SMTP id 98e67ed59e1d1-3b5e0622d37mr2306964a91.35.1796416499156;
        Fri, 04 Dec 2026 12:34:59 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:8509:32cb:87b:3644:198f:9c15])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de04dbbasm5323987a91.6.2026.12.04.12.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:34:58 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: mike.leach@arm.com,
	james.clark@linaro.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	leo.yan@arm.com,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow arm,primecell-periphid
Date: Sat,  5 Dec 2026 05:34:54 +0900
Message-ID: <20261204203455.16-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <d6e12a58-ddc4-40db-9037-6993bec6bd5a@arm.com>
References: <20261203145953.1889-1-26rote@gmail.com> <20261203145953.1889-2-26rote@gmail.com> <d6e12a58-ddc4-40db-9037-6993bec6bd5a@arm.com>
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

On Thu, Dec 03, 2026 at 05:12:50PM +0000, Suzuki K Poulose wrote:
> Do we need such DT bindings changes ? This is indeed a documented
> property for AMBA (arm,primecell) and is used by the AMBA bus driver
> alone. What is the recommendation ?

Hi Suzuki,

Not anymore. v2 marks the node status = "fail" instead, as shikra.dtsi
does for its DCC TPDM, so this patch is dropped:
https://lore.kernel.org/all/20261204202341.1456-1-26rote@gmail.com/

Thanks,
Joonhoe Kim

(Resent with the original Cc list; my first copy went to Suzuki only by
mistake. Sorry for the duplicate.)
