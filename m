Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058560;
	b=WxsnV/VlRvkKY8qFabeCc31P1JJeOiFb3bb15gBpGyJEVFtk05QwjImUrfJgffLiudKE
	 AkD2eSewWIYNh7RJTf8av5ZtIz1USxQbngAyfsN+wHJxXxhp3kfBl2+EE+/bVBOR1og9l
	 SZ1J/n+f0l6252z4gbyAX/j0mmRF9AHKXJYniBUvk5P1ewNO8pr9gZJVIIvXGhE3hF4cD
	 wTtN1fY9Ss1cLPCFbprxLu6L8AmtIu9zwL+APgj/Itua4CB/AkxWsvtk8y0TyVNPVLXGg
	 9uDVYcEDIqskiltB94RgZPqEUz3xHIs/NYAyPgJv5QePX1RBPMuf3N1EaibSZ/qGAUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RJxUU3DgwotjPRYvp1/kZnMLWuHUKn6oPPeHSMzbJcw=;
	b=vzzMa29dv/QDTm0sGhKn5ik/cm0mKCLgsV91G461wKDtNA6PiL12dWy9+SlR3TT7Aa8m
	 XTxzX/ENA8lksZ3E0UI8bCtVD0OczeEaqtJBE6e/PiUZ0q1/fqGnIDyy9HgWxfvcfjCYO
	 gY3A0qCFREF9TMn+txVe1M1rTmy85bD5+xZQe7K7i/g9Jk36im5f88+wFg/KlBZkyjV88
	 ViTSC1zHTsUMVwVhNt5kOf3irXiojjYfPS5ZgLn3WddfF4I2PL4QnBwuX/KMjUNCGuH8n
	 N+SqKIe9hVymx1M22ODb3tzsEDojWlxAI61dbfwiomfSbZr+gvBl6nEpXg938YH3+mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIuWG7xk;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB607606A338
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB607606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIuWG7xk
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so6839521f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058558; x=1796663358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJxUU3DgwotjPRYvp1/kZnMLWuHUKn6oPPeHSMzbJcw=;
        b=GIuWG7xkRo4zQz0ImHgguKh2LDZKJ/jIIgJC6ApYxh9mmHDu8J3UXBAPRdhiVVn98i
         cOlOK1mhF6bUX5XJY0M7w1zq7h4Ci0EkewIm1IVLh+aXFZy4sdwVqtXw6mPjTtNQnKAM
         KA7ppANeT8yM8rWPrrAENd3rEfyaL017gdVQl86sfeVSW5oFNVjnsfFLAGLBKDmcNu60
         rjn3/s75WUuIMRFKGbnvfleThy6iyj0rLVD//SbCg1oEGEHLISrTIrClY6OpPWqN8Oc8
         17/afVhBFi06+3pHZ37IVi+fOUJ3O/P6gW9Gk6lUnbKVSGwNNDpru3+cSAELanDRQx3O
         Zwkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058558; x=1796663358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJxUU3DgwotjPRYvp1/kZnMLWuHUKn6oPPeHSMzbJcw=;
        b=ttTvwHT7hos4W47EC361pAyUthDgpJ0R/ZbVEaekDPj0CvuMYn2RwqsLI11Jv1mNeQ
         D5n8/uNFoBMPLIXDGHnQs4FyLAfLH9tVqPdTz63z8UOmVviiWhI/2jL/a8Y4S6+1xtaB
         SRywnwp6IQGzU8zWLR8rlVT/vazx5wXpvDz0X8DRLJZLKGkp25BiECqqpPn1fNIzstaU
         GETZgmflKIHB+4CAFnBMiUGxauU/Gs3yzkH5BAcW/WY/zV/eSgkKrzMhr71uMYBuFgAb
         UCppa4HRgAbUTjnv/dGlP3nuoft+kiR/mOLAMTIJLFD3hxS6dagm7SF1TmF/cRWHB/3o
         SLrQ==
X-Forwarded-Encrypted: i=1; AL+hErHWJEfFksIXhl8alayxN/nzfsYw8DLHv8zWUlsJlOYaOJb0mR3pIcQiQlz/A5KTAa7PNPRIZZrjG+U623k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KxLGJu63oj6TGT5jkDC4atWlAwVHEV0Zk5icy8fws2PPY9W2S
	3SxlyeG+HSqdy1wU6P1jgnPWCnXS07bnIaGqTGfTAMe4p042Vd2jxt5M
X-Gm-Gg: AZFdTZczJk49bfUEyUReF1lP+iWq49b65ANN7EUdM+/nTuOVIv5JqUG/HycmUkCHMIg
	rAnbGa8Rd5jH+yPkct3oFLVDuL2o+r01CSa5H3uQZvxDRSCXfBgeVxfIKr1TZdbckLgrohBpudW
	OQ+Io24f0iG7+ZCM3j2FFBlI3b+VXgmJWPUXeRiOb28xVqEewxXR0sqZp6iKRTyZVQCWunHqJCP
	8PShowpAkrHTL156qOCndfdKRzqgZaF82VZIvYZuMdz1FqTh/k+GnB4IHGp4szCjgUjP0+/BPRa
	aIOpR4C9ra6mEvyAmW2wlrMVGD5MDtrGvU3le9B2TRFfZjgrGm+7r/tgTZi+HX/9Nde50/+sAcZ
	99KA/M/pPVK904nH01s26+AbkcpMboXc25qH2AQpcFzEreCDPGIocPD54xI7+2lnDSSo95SW8MB
	6XMHBeGnSOnF85DRuYgi/+KhBUV96AaJ+twRo8SMozUbbFQMiHe4mu1z0R3P7RFlFRoXtBAvK6w
	VilWzVxkuBrXE9T1DXg/Njw4OV9q0pJ7jsSNtWX7ZtIADmtyTajb6aiw/Y3uVz0/3pGJECRma98
	Xd1OhdV8M912CO/zmNtOQz/ZmBRyMsvYNioMqLaELJCLKMIrxRBTE+/ohDPPeauxu9punD8mJ1n
	u9f8zkhHCMwdu0k1TX5ry64pK
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bb888120famr697622085e9.16.1796058557881;
        Mon, 30 Nov 2026 09:09:17 -0800 (PST)
Received: from grig.fritz.box (2001-4dd7-b726-0-868b-9925-e1cb-3b72.ipv6dyn.netcologne.de. [2001:4dd7:b726:0:868b:9925:e1cb:3b72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1009436075e9.12.2026.11.30.09.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:09:17 -0800 (PST)
From: Vladimir Kanishchev <grenudi@gmail.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vladimir Kanishchev <grenudi@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/10] clk: qcom: several fixes for stability on MSM8996/98 platforms
Date: Mon, 30 Nov 2026 18:08:50 +0100
Message-ID: <20261130170855.3784416-1-grenudi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261019-msm8998-fix-clocks-v1-0-370949e4d8a0@oss.qualcomm.com>
References: <20261019-msm8998-fix-clocks-v1-0-370949e4d8a0@oss.qualcomm.com>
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

Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)

Tested on a Google Pixel 2 (walleye, MSM8998) with all 10 patches applied
on v7.3 (b4 shazam of this thread), booted from RAM without
clk_ignore_unused.

The phone stayed up past 110 s with a shell answering at 1 min 55 s and
2 min 1 s, and no reset. clk_summary lists none of gcc_gpu_bimc_gfx_src_clk,
gcc_gpu_snoc_dvm_gfx_clk, gcc_mmss_qm_core_clk or gcc_mmss_qm_ahb_clk.
clk_disable_unused raised four "status stuck at on" warnings (vmem_ahb_clk,
vmem_maxi_clk, mdss_ahb_clk, gcc_rx1_usb2_clkref_clk); none is a clock
this series touches.

I did not boot the base without the series and without clk_ignore_unused
as a control, so this shows the series boots cleanly, not that it fixed
a failure.
