Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018382;
	b=B6TVv2i9cOj+pZPGN1Fl5ous5SnTvstOwpq5+0d1Yn2PBnAW713fUS8hjrhjqoJLgevE
	 50Fpwyn1ca4ytV2H1NW1SJwuAR46oaYFDDHx+i6X+o5v4cF0jkW9JLG8VxJfDPKSsBP8Q
	 eGmSi+ZjGoo0pzlPeZ+3ebEmDvsEvHqTHVnoMmhI4hFoBvRf9WttKqb/YegX+pzlD0mQE
	 Z6nq2uvDnBGEM6LhWnJptB3GfOAnALnmCwNMoH844iQBGQf3lqXxKKFRVxdkA3gD+2dwJ
	 S4EwwltGsJldQ6nyDWelzGXPw22dZ4rDcNGToCSH9B27zOnDq5mScHXsFCnqoJLcJyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wfuq1+MkUjni4WiwB55lFT85mbNDmNSgRDesqnPLnCg=;
	b=DNcG2umGxE2Eqe3g8nbcFrBqt8ysQkhddFq1QOb9oL034Ikowqexv4QWxYXEt6y2rqQM
	 aRNnbJR4AhYz1a4emlB6kidJcMefgBv159HZedBJXfHcxte/h8nYXQeBOkmB37TufuXD1
	 tTuJV2eF4XqU04KbF7B274mksgYawjVJajOGRJd1yiNj8yYargR3M6OHIuIsSlOBzDM34
	 4kLLMVsmNe17enAm0yvC7rN9jznnPFybEVmOeGhnfoMp3ZjTMU/HL4+nvf/XD6+ys3mDy
	 nGHnzpJvT3Ks+tOvAUI1IvSjYeruSaXbcjlWKHYZ4HH6F8arU/6vNGi8zcZ/lRYupaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=archive.org;
	spf=pass smtp.mailfrom=archive.org;
	dkim=pass header.d=archive.org header.i=@archive.org header.a=rsa-sha256 header.s=google header.b=ZBtGP7fI;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD65606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD65606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=archive.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=archive.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=archive.org header.i=@archive.org header.a=rsa-sha256 header.s=google header.b=ZBtGP7fI
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38692f62b22so14878691eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=archive.org; s=google; t=1796018381; x=1796623181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wfuq1+MkUjni4WiwB55lFT85mbNDmNSgRDesqnPLnCg=;
        b=ZBtGP7fITrspce9r6aKwBLEHG5kjAHtRg7aGTo3EmSNsZHzFWMkJmbqAheEihqjcTY
         Ar+rLfB6bQD8v/ircbJUEZ4FKgZEGrHmO8NVlXX4sCfPT2M8sKf+dnhWcx5ZYm5LyI5i
         y++D2HiVFrmco/LZcB8pQU8dJzEzo6Ty7bOGR+qMfHaZUZaZnunf0WKgDtMy44JHjEMm
         TSIHvIx+b08OUA6NV0CLRaZSLe3dT5My1gob2adRFaDzNsHfYUXTQvyUq7P/QZAzhQby
         hoW5I6HF1r4vJHYZNFwIs8Ls1+oCaBOESQUjEZUSTo/a2ShUYB3AVCdGR+3RGjec/jOk
         w5MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018381; x=1796623181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wfuq1+MkUjni4WiwB55lFT85mbNDmNSgRDesqnPLnCg=;
        b=NVYc1wcfrMW8GtR2ZGhNCLm1/q9BHO2vocVroV2uOoEL1LibRE1cfsI4/FrkbTEiiU
         X+zszZrM51fUuzI5M8uqc6YFHn972+bSshPjyz/1f5RtSQsuaDkdOOjY9tMGwqj9q22t
         2IIR/x3tAZL01gqu0r8ORH+rvAnh7sLImVkp4QEuBIHj4yFSVu6cL7sq8rV8MLTIgVXs
         BVXkfDnqJCfgB0z6G+GGotW8ReAz1CwB4mKyNXPYhIOKusiBakVJ2LKIJlqaD9ebU49l
         Iq5J0xujDUGi8NTnJK8xiNBQqigTGCZLIb91FP5x7W16fMG8nG6QWoRaSZoz4N2MpMLK
         iuCA==
X-Forwarded-Encrypted: i=1; AL+hErGyxtD9F31JM6w7H/iGJeW+KqKjy+Ar5LyhHLpBIkq68qOLJjthmmrv2ol2VExR6/Q028rOAy+8YFH6uao=@vger.kernel.org
X-Gm-Message-State: APuU4Z8k5WhJQvPvRtxjSxxnBim0ZFd7f12G/6+8F0RinG/Y6Jo2u+ZG
	XMr4Cfr5+6+EVhvmvYYgiGE7F3bf1TtCIcnGB/75KZ+b2Un7ffKIZJfZ0f419VXavjy7DuhgyTg
	LC3xUsc8=
X-Gm-Gg: AZFdTZe7y6k+g+YoUCnrp6ZfVCa/nZ7/TKsXDyYiOlUiy/GHt/466DJG4o2vV411lXW
	6F0tIHgpTZnPQ0qUo1EPq1XyDhgJtK8NnTa+8XD3zQOfW95EfGEP5u0Wq2ZRTvzgwI2ybZt7p4+
	3AYtJjw0LGbbn7UTN9RHXEzWhY9P3OLTWGw9YCM28IS1P/pbz8Qzf74/hB+E+hZoyN7ylz67LBX
	zmX0+Q9uLFxfpW8G8cr/nJKQC6hS6xXL2twzuAWdGNz+1/6TSF+gqcuIQIO+uDV/nblOM4G7ygc
	UrYkq8yQu7y8Lu+auI2U54yP6YjZDyMjSt52z2fY3mbGb/qFMy56g6LZN+4OEg/l7o3OLqq4QRL
	ffWNQvcPwy1WzRoAQEsMOiT3NpD5GAITnguWWLvWA5We+Ec9F44cSnlaYpyA/PPqJP48hjPQ5BE
	Y2EARlShRtC0W6PfwMI7xGcyeUpd9+m8e+WvA44nPYFoFk+TJCKBCRGdOvUHaCMpCVuv17o1OUx
	NLvZuy1XSKxWt/PH7Ov3W6cbqrcvE4RLAig7lRhOtB8usW8ghhb4RsMrvGVox/oymQiNTjuEsFS
	D9AcosGx7doC0DcYdX4mBDzM5Q==
X-Received: by 2002:a05:693c:87cc:20b0:358:3426:d601 with SMTP id 5a478bee46e88-3856c0d0961mr31903512eec.2.1796018380591;
        Sun, 29 Nov 2026 21:59:40 -0800 (PST)
Received: from omarchy ([98.47.114.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm87498891eec.20.2026.11.29.21.59.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:59:40 -0800 (PST)
From: Raymond Berger <ray.berger@archive.org>
To: aditya.garg@linux.dev
Cc: Lukas Wunner <lukas@wunner.de>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jose Roberto de Souza <jose.souza@intel.com>,
	Ville Syrjala <ville.syrjala@linux.intel.com>,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Andre Eikmeyer <dev@deq.rocks>,
	Yossef Osman <yossef.osman@proton.me>,
	Alexander Fischer <alexander.fischer@kait2en.org>
Subject: Re: [PATCH RESEND] drm/i915/psr: enable PSR on Apple T2 eDP panels
Date: Sun, 29 Nov 2026 21:59:24 -0800
Message-ID: <20261130055924.17083-1-ray.berger@archive.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112165956.61633-1-aditya.garg@linux.dev>
References: <20261112165956.61633-1-aditya.garg@linux.dev>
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

Tested on a MacBookAir9,1 with 7.2.15 plus the t2linux patches. v4
doesn't apply to 7.2.15, so I tested v3, which differs from v4 only
in using drm_dp_dpcd_writeb() instead of drm_dp_dpcd_write_byte().

The panel enters PSR1, with no visible problems while typing,
scrolling or playing video. Idle on battery, screen on at fixed
brightness, toggling PSR via i915_edp_psr_debug in one boot (60 s
each):

  PSR off: package 1.37 W, PC6 32%, battery draw 5.38 W
  PSR on:  package 1.10 W, PC6 46%, battery draw 5.17 W

On Ville's question about matching on the GPU subsystem IDs instead
of the T2 bridge: here the iGPU is 8086:8a5c, subsystem 106b:020d.

Tested-by: Raymond Berger <ray.berger@archive.org>

I used Claude Opus 5.5 to help run these tests and go through the
logs.
