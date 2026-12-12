Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797064026;
	b=eue0oVhvUFFbPPp9VaksqAQCnpwd9+6bfx42CFt0FyDsv0OSQ+acN9B4Kgijfw+7NGcV
	 5L7r3P1rswrZtcnOZ4dwrFdBJJ045sA0c1ngCU045Cuvo/WX+nlcwgY1LDurIXvlDYNRn
	 RXYvWw0EV4TmRs3WC5hyr1d/Mz70K4100J09XKGxF/V+QWWTE/0FLJI+I/BjkIgw4T9Sc
	 xSqTFyVHZn0zw3KKEuVfp5BJWWvpAT5V6XpnEngHKX2Vb5eTtr+bUXvGFh3Bt2IqbTX5X
	 omLcu44Rn7wfwrWwKyaa4D2yvH12z76gjLLbXfc/DrATWND7PtzXuAH2XNuDb0ye3AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=a2Y/66Jh2eG+nlE+VkxRlDlVDO6C/4/0EIbj+J8Fir8=;
	b=W/u15jQQyJ7vnybs6TmQElev+u55ChfYrryxT5GS6kP5fRqNrfItEY5D5vcBRXDX94rL
	 caSzsdBQaD8V+tO8ugGCa7GR2rNdxqF4vkCUDdFbr/a8CfU3nzYtNNXfTre7OgDmX3fDQ
	 yX4pJ9ZpLRNHvuShiF2jAQNMfv9bk+qwopbLgjncnEnKHs5i9fW2QhaNLD80fyrqj1qll
	 rpqU1krv8kHp53+9YdkGPCyQUHSE5gH3uLcQ0sQS4tBagtIteeL5YW47QKirgxXnC0+hZ
	 F34AKSQha5ANmcahK/2/NogfL4huR2ioX6MpQZ8T0FxYL9Od4w/O1OKivnnqDKn9Vnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I3KvnPKK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9BE606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I3KvnPKK
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b51871c5c4so10269747b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:27:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797064025; cv=none;
        d=google.com; s=arc-20260327;
        b=lQRFQorKvHvN9YtLu6sSEtuOaN9X59ZqbEQyAdqMvG+ZSdY810lVhzxADvpUhZDTpf
         zrCkYdK8YfOD/5QmBE6E8DqfwUHrIJtQ10efIK/ZvmDEXGZTr1K1V7XyRXHFJgI6aMqv
         3cfbesVWHywg/scPsE6vy0vXZfwYMyuYdehL9+Uhn0MEeF8oWGlEXbJxN0t70ha/vHJf
         eEX/3dr4QGGU3gt82RNnN1B+qBXB0gFgQoIUOU29CgeJD9tFgooLs4DEXGCVFZc8Ywqa
         zvoJTF07ygNeBIxPLe8ww2NEZcCmk8ZJpDgd7Z90kZaEvayslb7aLIMaIKioUms4co5h
         ulsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=a2Y/66Jh2eG+nlE+VkxRlDlVDO6C/4/0EIbj+J8Fir8=;
        fh=Z3GP7k9rgEuJqKQz27DjLkxAJZswwvUp68GrvCKSsrQ=;
        b=mUkPedIPFkgemWGnKjOj2bv3rGwEAAm8lxblYsx51x63T2OoGOrDaPIzJ0gj5VjkL9
         BCex3dGDRd6E9PfQLHajx/jJ94WftM05hcwaIvxVIVBvJ7mZWeG/JLK+UkEI8JtzxRTs
         BSudkWPSaftcg8dUQ4gqwjOxyWNvF8XpXjdxMmy8cnPW7eM84LFBcXyPA0LReKj7JgOR
         GvXlqmugm736oCNM8IccuT8BNHKZV8dpDxCklSnYc9x177vVq8md2x84b2TsoggLfTZQ
         iIQh50zIKALDNa2g05+IFqdc6n5oslv8ENeWOWoSv22YVKDeAWGE1VEMCFUSlXZWA4Rk
         WvdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797064025; x=1797668825; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2Y/66Jh2eG+nlE+VkxRlDlVDO6C/4/0EIbj+J8Fir8=;
        b=I3KvnPKK8eMGNEHZtbMbR0h92X6DJYL1sx1a5lvxibirsy+kovdieMTpwb8V/hu5YK
         vrNZdxdxjSJNXtrh2Wz6wuMd/n3Mi5FGXNioAZwszYWLT9Ps9MXtJAqlWdXuC/S2snxV
         4AyAEDbp9XGN8MuVXO1hmY6lva4vdsnAM1945PA3xfTOnl6kRcBFG+pkv+guiMq1hYAc
         XCQBFqyRfnUsnVr8yZlyBCCVpEzIjlvo+Bs/cNsyKcNiIE/VxfDx+RKBuPovH4rO7sNl
         fyr5gTUeuIJTr4w9+3fA7su7/u3ycgUFYNM0+X2cNPdGdj6gIqWtxv/v2MXyZON/JuAY
         sX9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064025; x=1797668825;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a2Y/66Jh2eG+nlE+VkxRlDlVDO6C/4/0EIbj+J8Fir8=;
        b=zIZBLW4Zs8TNnpvtd9ZRBWyeS9XsJcRJyrl4e0expTQbjvP2aI+2K8bnknq7SCaheu
         +EBVzlOtQQ1XF4VOMabGDVLHDlfnF3xoXIyW1zT7DzWTO1Yg241khnbWZgKpw4L9cYTN
         4TAF0n6HRlaCcJDYMZOkfTnzoKEPJqcxzszb9PKtKQfwH+idyzKLnMIULrpUoNHwoBuL
         VVZKLSIwHqOt072DO5K88nkHb9ukrhxKu9Ql3FrNJSEW0o7CKkPlC9CVja2lcqTmE17w
         /KKsmLjXHHmKC0q5pTukvKCaGF/2umaLR07JeVLhfng/v5kNLNRHyzwnO70Mcs4trxvp
         HaUA==
X-Forwarded-Encrypted: i=1; AL+hErHAxFws6o4LcQTUZFy1OOwcXEyqxZIbOwTyu2mzBevrrBr5OVk1KGMNxuzq5BLGISTAifjQNqzfNS6ce00=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDkkWi3JFL+nJO2CPpu7Anl/JBumVWLwaXXDjGaQY7nhyZYyze
	/Q/8uyYLlbX4PtkBxjyOyA3yBq/kok1FUs5h9CjodaRxvlketIfslwtdmogY+rc6meivPwfDdgI
	J9LKsZEEvccVyxSKICOXDhHLP4zBAyMMohuqo0+WnSQ==
X-Gm-Gg: AZFdTZeg4XmmiezEUqBb0FoqNtqWNFQpzQe4CReOXO4Melwn0o1ugOVRGdWfoCVkO/T
	3OF22YA7ZaZKlC2TsxxX0h1EJb0si751c996bitWEeXexVrom29nAKSzURCAJCROKbOtqjJN9Op
	WDBV/422JKNekRZhy31A0bo90qd1sKTIpFyKyLEu/kw6TrMyrpWIVJflqlROoByjNuw5LsGy+9N
	Jdbx2/HQLMpPh0evYgNxJuymB4ln9lC83P2FqNXls8lu22FoZ6QzJ4AvsF+NLIUoaEsh0k9pFSR
	PK5zuKF/4IaLIJEZbtvDUAGzeDNdTIuNv8xd6eL8wWVQ48LkFN5DLTD3KBC1OZHQcHp5Y3y7cdj
	qKT8UmWoQMjW5e0M/LG1hyMTCMQw3YSHXryAQQPEOgA==
X-Received: by 2002:a05:690c:6989:b0:873:5c6b:a321 with SMTP id
 00721157ae682-8b76fd70ab5mr6105157b3.27.1797064025404; Sat, 12 Dec 2026
 00:27:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com>
 <20261003-dpu-quad-pipe-fixed-v1-5-6a6a00917b71@oss.qualcomm.com> <e98e398a-6260-48db-8755-55d1f9498d61@oss.qualcomm.com>
In-Reply-To: <e98e398a-6260-48db-8755-55d1f9498d61@oss.qualcomm.com>
From: Jun Nie <jun.nie@linaro.org>
Date: Sat, 12 Dec 2026 16:26:54 +0800
X-Gm-Features: Aa3M54oQA-jPclfEAu_VFwCNTdz1c4qFdUeVRPdGfED01a7Qlk3bsf8Z_mEbcpw
Message-ID: <CABymUCPV2BLLcpBrM=KKjZnmKhO-nbUvGhztKfq100H6ykd+kw@mail.gmail.com>
Subject: Re: [PATCH 5/5] drm/msm/dpu: enable quad-pipe for DSC and dual-DSI case
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Vinod Polimera <quic_vpolimer@quicinc.com>, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > +     if (topology.num_intf == 2) {
> > +             if (dpu_use_virtual_planes && caps->has_3d_merge &&
> > +                 !topology.cwb_enabled &&
                          (dsc ? (caps->dsc_count > 3) : true) &&
> > +                 (mode->hdisplay > 2 * caps->max_mixer_width ||
> > +                  mode_rate > 2 * dpu_kms->perf.max_core_clk_rate))
> > +                     topology.num_lm = 4;
> > +             else
> > +                     topology.num_lm = 2;
> > +     } else {
> > +             if (dsc)
> > +                     topology.num_lm = min(2, dpu_kms->catalog->dsc_count);
> > +             else if (caps->has_3d_merge &&
> > +                      (mode->hdisplay > MAX_HDISPLAY_SPLIT ||
> > +                       mode_rate > dpu_kms->perf.max_core_clk_rate))
> > +                     topology.num_lm = 2;
> > +             else
> > +                     topology.num_lm = 1;
> > +     }
> > +
> > +     if (dsc)
> > +             topology.num_dsc = topology.num_lm;
>
>
> This may not work for Eliza, which has 4 LMs but only 3 DSCs. Should
> num_dsc be derived from the available DSC resources instead of num_lm?

num_dsc shall be aligned with mixer number. To address your case, above
condition should be added to make sure DSC resource is enough when
quad-pipe topology is decided.
