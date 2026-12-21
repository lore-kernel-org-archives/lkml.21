Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834442;
	b=2u6GLOKwSgBSUkSWTYHuwnXrV5IrIRb0B3xwW4STDfCI5Lblo0gqJCAsyBlGkHvhqQcz
	 w/5v444VnEI4brDWE5y2semWmT2DfyeJzELB9NFjPUhlwpsDMKn9E52DmhdNy3JnTVxP3
	 vDPiLdGgsSIg/PcYjdq8gKKtmBWCPGuYSRPcdZWSwzRTiscCAYWxih2tw9QkTUMhMya7o
	 uH1f3KmR0S3Wur03KV+rKuSUnTolpYlfTAa7XdlZASsTwjuzYHoEqH2gwFgvZDkUuyQOK
	 VFKGp9vMhv4uD/oOF3/RPvobVk3o12QlQzba3aK9+mHAla3ZAGFB36kCqVVRvG4UGCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=3lINUuXrVz+YXXgtsKpVkZo2iTEDgD9TDvw7UewR+Jo=;
	b=GbclPomZchCreCMbeNbIj/X0y9gxdsOoX25HFVwmtSX9vAJ4qWV57APliiu+yE/U6Op0
	 4U/SsmAD8N/BBTqdGfC7deyCXw8YBCkG4lBaCnaoAVYesttgS151c8jKKFC8thjsdC+/4
	 ToQ1+nVbBPSA4I3BALSPKZDUa1Q/1P4Dcg+BbXLqSTLghvNgaW0F6JNhGr9EER5YvU3yy
	 xH3C3wNsJrFM4F/KKaVEN+gpTATxOxersPlYvHH/c1nis/y9/5qACAorXlqr1z26u6TZT
	 u95t89lVuJNMYqDAjlfFKsND2XkDehvv4FuGQTvoN/WY/0r2KEQRhKPjP4qtwE71mPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hKn2MEwt;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F26606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F26606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hKn2MEwt
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso11698525ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797834442; x=1798439242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3lINUuXrVz+YXXgtsKpVkZo2iTEDgD9TDvw7UewR+Jo=;
        b=hKn2MEwtVP5Lp9doDkKfRBr8Lgh6fXdFhk3tlMxXamY+gqvtVoSp2Eny3flkmHxorZ
         P+9gYwk7VxLyQOfbdVu87BdUju/coUV4Lcm4NhzjJ/WU9C0U9zUZTJOZLzS/qUmdQPW0
         1w4+FW5A2a85D0GurH9J/C3E973CfdETSww3jgCZgMuxpmcDOS4nm+Tq0Szvmgs9ZyXW
         Sz7CxT1tPr+WcBoguivKrejC76mq+3ZJmCJRHh+DUT+UJtniE9uYe8OhddULLG5ieYHx
         zCwUcjvv32kUhURJXM5QMdpZMm2n57Sgx7FqQwaQ1RzhMO1nk2pTlUSqtgzKaQoh8z07
         Ie6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834442; x=1798439242;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3lINUuXrVz+YXXgtsKpVkZo2iTEDgD9TDvw7UewR+Jo=;
        b=MbW5RV4/YtGkwpiWQ5z2Bdlj9aCe4EO81CO6RMOdYNDntyVF5al5p7Z2cSMvBHURf6
         TqQMuUa7z0rTX/tSeBxgOo9cTFLizRsokiYsBicknDD33Ee2dB8nmpDYhOc22+FLkFn8
         MVDQ8B4Xm1qhBcgt9+kAIvvAv5hscAQzgWHlH2o3FCKUdK4eT/Ijt5IqzKLT2E77OTj3
         E/dIzmSMv+u/FdxBkMFzqLHnDyLLZ6SADMmFkC1R8SP3m6xPuDj/sd3GHKpRn92vffie
         cfWUt+QpGhYJ/X1kyXFdVE9d+tD0TIuzP2CbeBrQHzcLNjTfN+ff1jaFyb6xCqiHaGAC
         uMLA==
X-Forwarded-Encrypted: i=1; AL+hErHkjMNsL6tVya/yNI4Zb1bdkr61FHenD6VREaYCU0ZuasQ+XWcYnp00+t0s9W8ILZ7P0mIIAR2AW2vJJ8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6Cd0mz7fcVXNnicWPY7DoxR27AmOJ7snK6mgdrtAYWPE4IWtZ
	HEtqNV0G80CQJpjRYWaKYiBr8W3LlSRbkHfsTsVG0KFaNINAgsGKZ7WTL8hb4g/Jml7519eUUn9
	GP2BxlQkOXTCe71Xn0rAdLvLJ9ooC/tzMbQ==
X-Received: from plbla14.prod.google.com ([2002:a17:902:fa0e:b0:2ed:e740:3702])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ce0b:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f58cffb89dmr46772265ad.37.1797834441284;
 Sun, 20 Dec 2026 22:27:21 -0800 (PST)
Date: Mon, 21 Dec 2026 06:27:20 +0000
In-Reply-To: <20261220055753.336779-1-huanggaobin23@semi.ac.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261220055753.336779-1-huanggaobin23@semi.ac.cn>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221062720.3267041-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] cxl/pmem: release device locks before put_device() in devm_cxl_add_nvdimm()
From: Priyank Rathod <rathodpriyank@google.com>
To: Gaobin Huang <huanggaobin23@semi.ac.cn>
Cc: linux-cxl@vger.kernel.org, dave@stgolabs.net, jic23@kernel.org, 
	dave.jiang@intel.com, alison.schofield@intel.com, vishal@kernel.org, 
	djbw@kernel.org, iweiny@kernel.org, ming.li@zohomail.com, icheng@nvidia.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Gaobin,

v2 looks clean =E2=80=94 factoring cxl_register_nvdimm() removes all gotos =
from
the guarded section and ensures both device locks are dropped before
either the put_device(&cxl_nvb->dev) error path or
devm_add_action_or_reset().

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
