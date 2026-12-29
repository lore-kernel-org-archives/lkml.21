Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519885;
	b=XBbsYKQL0G1J4ORoNRjFpiITUjvyfWywoVcBIDSh2pD8iqKo2r0VykPQDvzRa2tszpK1
	 UxHkP2btrIksTz3tcrf3/PAhiEwaF6+lxM0QUmJshVaHgBe48tw2tpmq5Q0E2vhCMXrlP
	 Z9rsOmZ/nP573J+Gf/yTJdKAvsGexA5nxwUpHksRGeGlvIr+rjefkuF/t1juz+W/qGGEq
	 Lx/kwZEPwn/l7GgEg7vsKixG5uatb2+WDIyEE7p+RPm6nrB+8icC/KtwTN8FNWyGaS1u5
	 OjQK7GywAXwSRYP4+3r8WEUTxrHYN5HSPCqn8cmyLcTRbQB8TSi+uNoT4yX0O7pmu3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZdapKdrcgICVGu6E/YMWzjkMP8z7GIB+sCHeKnQnoYE=;
	b=ppYtk7VM8HjFqW23cpJzBFGHf+2d+KNOUk88Y5vGBXrIJeKLf1Qm7BRsfTTE+vIctk8S
	 yV6KF25/l8/0KKvyD1XHBNWS3cG0v+TMq26GvRwtABGnu+gHSGOJGuvMX8TINp34N/gJD
	 dzzgWGW115RCvAThsHTyiHrC2jdUBKCXEYKm2wSCuRJw7TueCLnnI8eyjpIDAWAdhM3u1
	 eUxIZGjxL30JXvDxYn4bRdIAWX3IPaqIQPkbEcW8XRzFmXaUdeRP5zkLL0tDbnU4pVIOt
	 +0yF5B5lG4ucwJbomhOtVqwQ0izL9mrBveVscjkdglMYGywclCPKIIzHHJMquBgQPpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJwqsUR6;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CEB606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67CEB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJwqsUR6
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b7839816d1so7682801c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519884; x=1799124684; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZdapKdrcgICVGu6E/YMWzjkMP8z7GIB+sCHeKnQnoYE=;
        b=OJwqsUR6kybiREWopwb4ZivFdL9xCf5X0LJNPJjRR2juwCLIWe27OmB5XEDd6CebCx
         9/rBKTZhuLAIiOb5mfl0Q2J+i6uMJboGJKZAjf+rzvTJJ5DlUZKazldJJfnf7/csSzwh
         nSjj/5W1nRJ4RNSWhu2aG0uw5NU10IS2nVpcFJSwf0ADK4FpEPriMFdKKakU+smY+O+u
         1d5ZZ6w/attsqkWY65wjZV+wuDwl/O73Tq885FNCTd9SVR/16n1l0h42gqGnLPL3xT1B
         988xfl+DyD1QlngbPlcFHYEdokeJI15wz7hqGvoxHPtJzDSxE98/bUmC7JxwagWfGpPu
         vcZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519884; x=1799124684;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdapKdrcgICVGu6E/YMWzjkMP8z7GIB+sCHeKnQnoYE=;
        b=rkdV9qdQRH225mf63JagGG9KxQHyzA55tlGd1CS3zFHBjGqbsWt0W3YORwOtlGgFRd
         qhPapVPxfoVawmOyUJEJD4PVAUtpLoLR7pQ9JMFKZi7h5bXL71Vt5Xzar+MOho5UizbE
         H9UMtbeTHAzeic66R8ooOEyiq6wAxQCb1r6UKb3dQvYt8vW88/wQPIYUi/I43M9XaDy2
         cuvVqJU1bN+e/DrAF2dh+vbuiEdh01pOGtHJqt8Fh8rgW6wukRd5uueC+zISEIvL1wLt
         qgnWc7CM2pB+CrQhN0zdwJoziqfSVnh5CYNQKCP2IdNUutOqbYKWYrMydTC7sER70R41
         5UDw==
X-Forwarded-Encrypted: i=1; AL+hErHP10XyDu6V5XyQyFdl0E9chvBRaXpUk+f8jsMx3Oi0xqLZfiCe+KoXOwEnEBxPN8rvEf6DmaXKuk2wuhY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCtfbJNZa57k+8sS1s07jtWynIMpoAXv5IHbvXoPS8u+EVYGr9
	j0pr5++r0GljglXIJOrUN2rJt0wK35AX/S7itb3ciOQphrhPnLjzBVk3
X-Gm-Gg: AZFdTZflnRpUsxxUgecfLsCw3Rqd4uyA42elRVzA1So8x8auJem4KrzWqLXkew1/YJI
	04tXTSYuPC8wh0OmBHt1ywJNGtlKhU0/LJo6A4X3n+w28jAnHX/CVmjWiXRz/6lEYbuMbG1weQq
	EOTP/2srwk0YjXALyn1KbrGIkINMJdTiRjAXkpxX1CdTMzuUskViXDoPTQtFAnWNdQCipL6gnpF
	MlUDf1YZJOAU/8yakKcQ+a2iqzvmV2/9/3owF5uuHyfGIcNRcz5rfk9GIDwDtEKGB2wOPceWgcG
	gKAz0u9/Q4IDniJUvAlvEFS+4QQzpLutd6mDfwqJ5Ywok0DNYdrhMj9+nrkH2ioVjITFfe0i9AE
	cJ2jN4hpCX0nX1jS6fQ+7y7OiwYXYKJxLETJBrlUC5wj16efbbuMDL3rMIxwN53MyCC/Wjzv4aV
	BsB3InZsiI+wxTvUY4+U4Vae94V1ZhA75Npc64dZ7qjbJ4M9jEE5ofvYad4r6mkhmToo1nD9SCh
	BhTSGNOeCojcDj5MDo6ZMl0oXdKsDipUNYxFBuVXfEnuBXlg75u3LG2nV3fAz0QbGkJblAU3GdA
	xtQp5sOx29beaUsjDr9/qSss53WuZXsgDFQLWtpAik5n9IPDloX/2SsWG104tIzJggqb9jnUv0O
	gTnzheOXyAUi1CgVO
X-Received: by 2002:a05:7023:e5d:10b0:1c4:b62b:d6d2 with SMTP id a92af1059eb24-1c9b81886acmr22756942c88.15.1798519884163;
        Mon, 28 Dec 2026 20:51:24 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6960:a960:f197:a848])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm100176534c88.11.2026.12.28.20.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:51:22 -0800 (PST)
Date: Mon, 28 Dec 2026 20:51:20 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Zhenao Chen <huocaijiasuo@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] Input: hideep - fix sysfs attribute permissions
Message-ID: <azM7VMNUg0s_mO3g@google.com>
References: <179851197644.15736.9001173463068956824@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179851197644.15736.9001173463068956824@gmail.com>

On Tue, Dec 29, 2026 at 10:39:36AM +0800, Zhenao Chen wrote:
> The version and product_id sysfs attributes only provide a show
> callback, but they are declared with mode 0664, so they appear
> writable even though there is no store callback behind them.
> Declare them with mode 0444 to match their read-only nature.
> 
> The update_fw attribute only provides a store callback, but it is
> also declared with mode 0664. Declare it with mode 0200 so that it
> is write-only for the owner and not group-writable.
> 
> Fixes: 842ff286166e ("Input: add support for HiDeep touchscreen")
> Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>

Applied, thank you.

-- 
Dmitry
