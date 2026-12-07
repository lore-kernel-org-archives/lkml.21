Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632994;
	b=Vj1l/g2kBQj/l7Mi2rA3cVZqUpO/DT6WgISliu9LnXrFwTODuEDK+gjqbq2354ILsrMv
	 eZthRETW4f8Z643cQpmmZNBI2YN1hQaN/8DcFkromilxEpxkc5R/nZl1bql5IjEC74s7+
	 ZufeLcPAA7KBo4msv1JJTgpiPY5D+frqWY5ChsxV231bRQP0+Q0MZla5uH1vtEjFgq0Qb
	 bFre1GSZyNbhwUFT7VIvKZgMEtsCiu1jkBulzF8RAzka/LgPYTr9FooDXVa4luuSOOBnw
	 LqHezED/Ijl8fUmo2h4I8yHXgSOKc6YHrddzA+ZHXNnyI9ShLm6cO+OOapj38G+BGYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YdeZINLDJ1ULpWDuiHRUmRO0KemTwtcIfHInVNC7Am8=;
	b=tY8SPpAaRXXY2xOKTECY6whwtqzTiqx5A0nG4210tl42b/TFVVMDx6Mu9ASyiOyoJDNm
	 V1Ar18MKlgS43NeDQ7fxwcLIFKxNNxgon5BBtzhm/fcU6vxboW3rm0TaUoV453KpIEOZ8
	 qlrlfF1Hf6qpWSUJ7j8ahne4Eg0F/Wc+h2ldisvEtdWP4DfpSS86A4YYARen97bwJLhTB
	 96oQ7ulhy1rsZD0KNbm7PR6Od5DHk+70B/HaqQH63U44itw/aX7xZQgnq2KMWflR9O837
	 fuEk5c0hLwusc7nE0YZUhlNXGEymDoKf13x72k1+69lfF+vSZu2xC9RQYxRRKYhxD3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqlzyFVU;
	arc=none smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9C4606A33B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A9C4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqlzyFVU
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4b5cae8da04so1128108fac.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796632993; x=1797237793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YdeZINLDJ1ULpWDuiHRUmRO0KemTwtcIfHInVNC7Am8=;
        b=dqlzyFVUNfWWPuyjI1cJZ+TS1fzDZR2KyA5H05EDcVOKkmQlS1dpSheyWOee93qnGA
         y1gD/zE13KaLF6kb+UhlV0YBlC0Rha/8bAmHDb9Bmsa2lmQ7tMkCtE47jP0v3Bcu7gmC
         gNLyo/4sm/Maq/R99IZUrLw6vlW5THPOAJngHGScFH5OghB6CDuT+oTuXDXnlyVWUStd
         FS8ePVdkTN/9MKuy30TS5I5wzdOniU4O8MkbLyypzMBWl4/7SJ7K6tnFk2x1jrtva5EX
         XvV5R5qPqTsUQnzvzIgsX7hnZxaNXM0oXorPLpNNkGxzhSS02iGO7l+k/AP0rlIGdcig
         8u9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632993; x=1797237793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YdeZINLDJ1ULpWDuiHRUmRO0KemTwtcIfHInVNC7Am8=;
        b=RdnoDHCafEIwQf8zAane1J9/TMtMhza8ARk3ilMhu2wn6IcEx+5cb5mJKvdx2UrPN5
         JWfWP8L+zVGHDXy49Wf2Be5Zm+UnZ+H2OfSFpsjMiX83nFXdtKPTYd2Iv+Qc9iNtE0dd
         /ixadCuQDuan72u+RkoMNFuFALgiXaYmg8oyrW0SJuD47Jqnfzw3na80siSrEydnFiSM
         O+pQWZcr2rqc6zHB7zgoJMoOMiLo1Mor93ISls+Ky6Hjv3zBp6G69BgcGrC6kFg58RHE
         yezyfepsmO6+n+TvU84cD6+m3/nAn+ZGXmMrxFkbqYsdZ9RjKOSopEr0zcasBj3Vguft
         2ujQ==
X-Forwarded-Encrypted: i=1; AL+hErESjbhI8Q4P2T2YVQSkppUD7N8MTibut0WGLVxKAWFIDPBkjROOKuZwzfahIAVU73ylgAlhQ/Pe6KjbvQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu9Trr7DcOypl8k1FkNQY2Hyqw1bTIDxsTIFYr/EYFV9uzSSOK
	263De7lsrFw6y76h034/gdwgfKn8KM2/PKKgg0Hgm/HqJoRogAa64f71
X-Gm-Gg: AZFdTZcqS01vuXS98BY8zxzzY8XfX8otX3BSd7mbzXLNme1gcKShx5L1VwnP16fg0Cv
	m1n1OSP3lGimiW1Nje7B7gEK39dt8B/OtwpgUD7RiTEabHlqik9XN4XjHiC5q13aifIRJE8k9WE
	3SaQt7rcLRt9Sw8peMlN2DQp5hp6NNb0pr6K3YVlSVZByEcb00M4r/fJK8GxHfRzWcr/tarCSoF
	z0IXizVK/hEc7VhzyHiqfJWZkkXO1Jdj77EmKwSESXEYRG4Wrmw24F/VnTK62ONiPjwsTmau35l
	6VxQnEQkb68JnhoHCauVVUuJ0EPPgc8/xEu0kSsyPOaVKlN8v8wfE8HTx5J1Pdw/jbhXYii6oZh
	TeUeuq8agv22iIuirdKhuRLOx+Knd+EE8mmunFNTLPYYc9UNUMOcH4fZ3dSRbNDbaj4XgwTZxmN
	bF5nTMS4PKBb+nwdvh0HJuQztatJjt3OVC6862rMcnEdSlXE5UsN48+keEpnyMCGTEi1ZP/RKdn
	gKi0Mc11X8egglNfL5HCLI0Xxh8sEuh/eRIAongwOKcIoEaULdWEkt1hHoDpVqan1lWXgo9U8Xv
	kDwX+Tz5b4hEPHj/6hRnpRuovkAl1ig1+X6I1w4OAqTEiA==
X-Received: by 2002:a05:6870:2247:b0:48f:e0e5:a1ea with SMTP id 586e51a60fabf-4e3d7bc3696mr7935605fac.47.1796632993189;
        Mon, 07 Dec 2026 00:43:13 -0800 (PST)
Received: from AERO17 ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c0c702dcsm7434387fac.13.2026.12.07.00.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:43:12 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Lyude Paul <lyude@redhat.com>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: Aaron Kling <webgeek1234@gmail.com>,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/nouveau/clk/gp10b: synchronize initial pstate on clock init
Date: Mon,  7 Dec 2026 16:43:02 +0800
Message-ID: <20261207084302.72706-1-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In gp10b_clk_init(), the GPU clock is initially programmed to the
highest performance state base->func->nr_pstates - 1, matching the
BPMP firmware default.

Because gp10b_clk provides a custom .init callback, nvkm_clk_init()
returns early before setting clk->pstate = -1. Since gp10b_clk_new()
zero-initializes struct gp10b_clk via kzalloc_obj(), base->pstate is
left at 0 instead of matching the programmed state.

When gk20a_devfreq_init() initializes devfreq shortly after, an idle
GPU requests the lowest performance state, pstate index 0, through
gk20a_devfreq_target() and nvkm_clk_ustate(). In nvkm_pstate_work(),
pstate != clk->pstate evaluates to 0 != 0, so nvkm_pstate_prog() is
not called and the GPU clock remains at 1300.5 MHz instead of dropping
to 114.75 MHz on Tegra186.

Set base->pstate to base->func->nr_pstates - 1 upon successful initial
clock programming so software state matches the hardware clock and the
first downclocking transition takes effect.

Fixes: d5603737e7ec ("drm/nouveau: Support reclocking on gp10b")
Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c
index 7fa8beb951..1e26b1f962 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c
@@ -23,6 +23,7 @@ gp10b_clk_init(struct nvkm_clk *base)
 		nvkm_error(subdev, "cannot initialize clock\n");
 		return ret;
 	}
+	base->pstate = base->func->nr_pstates - 1;
 
 	ret = gk20a_devfreq_init(base, &clk->devfreq);
 	if (ret)
-- 
2.56.1

