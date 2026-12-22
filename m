Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797899293;
	b=hsOqakZ0q/SzszkYFD03M5KtASW1dPGK9SLyITLB2GcXseoFiY+ZYIRybGtvGmp1FhTH
	 /hPUePxhWGMfcrUHuEiMrIYbH8bp4iIygBhYCI4xJHbynmedz/cQaF6DyMUyG5rSNK5Qp
	 2Lw/R9Eg60qQU+AkNLBWmlJlI3qlz/oL/XuWkhjAGuiWm9r7zKFhK7wGOyuu1THRik2XG
	 PYo6orVRY5g1os14Aa7mcgpFSRt8J1sG5oq63KeRkntbQ3cTp/kubJOcYj8dhbMr5Xr+8
	 BwmMrFncD9EgrArSYACo52xOejtBP7MvdMUKl8zhQlRSFdAGMIv+n6002xwDbho1LOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vv+MZNZ1bdTvPu+6Q7lVTMHcm75NBj8S6dEjVXf260c=;
	b=3gmCLN6fRjFblI9kFOzQbXCPhNrn0C4AnHa9NwrJ/1nOcwo1T/7L3Y/JLrPFSJ3M5qlF
	 1Vj5iNWJNv83Hx6lDgPwTUShO44pSmZkarKzG1QO1+ZB79VXDfA20qqJ8CZ5ruT30YWgJ
	 bSH0UEy8HTFq5GKmq1BeR1ug5/tpzlUMOx7EG+grsel+rX9059o3Zil9B9r/F8mZKeL5g
	 jh8chBLySgnqg3voSfdaj9qtydO44CI5gIcJ1w7TpIjIDRvMgKabLYUWlMOVfHCQMvnES
	 PjdCjCRnpJH2Ry87iz4AeHwqednIDLJQg/rPIeRZ/dbYh7igMsGHGLWfbqINzYvRPpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZdi0OeL;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5193606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5193606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZdi0OeL
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so1656205e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797899291; x=1798504091; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vv+MZNZ1bdTvPu+6Q7lVTMHcm75NBj8S6dEjVXf260c=;
        b=uZdi0OeLrVrdZUFJ3EiJ2H1gs9Z4mEO2Y6lsHC/zPGF5u/ZEN1iF7E15XMyNOmPNaW
         sAl8aHmydE31pYHa+AsIUPHuAuFdgGJI11Y1fkhUmgexjrP7I4q74JHulBMY7As7RwOk
         3vWeK0g+c6nYWmafNSQG3H2avf+eI3TLVv/XMqExAStS2TL8INNZ5glnm02oSdxAOx3g
         U7WWHs0wyHgJbWNs7WxUXBJBKGRJQuYDh57aozTrOT336gzkdTiD1UeboBdsvtJGDu9i
         qUa5qmT4LTnH9pJezZX3VX9fRhU+qyPg/kO1b/EaFdOlGMf+aM71xUDkgLqCn8B7YqlE
         5/Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797899291; x=1798504091;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vv+MZNZ1bdTvPu+6Q7lVTMHcm75NBj8S6dEjVXf260c=;
        b=B0UepmBwXUfim2y0dvvF2uTRpWK1Pu1UdAOmyR0aHH2CygPVMmB3+O1Xr13u67MAip
         ahyNxROdhZNzh84SPbAOyERltXPsYpfzJFUn8ArJzvCyoFWQuqzTaQpX4apivWPxfQlH
         Yc3qWOl2f9TCJr3Ouz3IluCXNVdXMBB6mccYlQi9PIBry5qF9u80WoJMJcFS/iB7N7yn
         VEeOC4ptUNEINV/Q8Aa72Dki/Iyd485AYV7eQLgmTWSHJLeg8tnSbMgb2sNYp/JsdyxE
         YOXFAwh9qw+i7dDjzRpkg1YrLsPI2pWfhuUlyuSF04cJWj5mhfcsekFoMQXOtafSNU4T
         lzBw==
X-Forwarded-Encrypted: i=1; AL+hErFrDE/cD6M1YFr1bx4NlUAOAhMSSY+4frNc5WYgCBdQK9/EUJNHr/SaGMMKZApS97qJxce5XN+ZSZ63Blk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGfwh4kV7/WolRuO8wfV65S9Rxx6qodKkd5UMBLZlbg4YzTpfd
	LRL/HyeNv8WABr7vwhv1FbqeZFQPIXEkxFPXTLyOEs9As5aWkfSctptafZ+Mdg==
X-Gm-Gg: AZFdTZerEQRWJ6gDzVTxSEQvNUSN+n6fUZgId5nW1En7ZR56EqSyWMSuaKL+ZACOUQL
	AYjfg6VC/P/WHm7CDJCyOui/8fqurGFXo+p251Cxwau5U/XMKoiLdqYwK5JQTveiP7sMltjReEL
	magBiUVnXXXSqW5I7DCfTwvpz3OQmnpdPzBFvneEyCM4/37+M2pJ1lI5am1UVF1KXFGnJ/yv8iD
	MXwKWztTyCeJca3SUXgh4TZd+LgjkpErYqDevTmP13wG03NLdiGIB3eLaYu3d7lSBXmMizgNGo1
	hV4ce45hPNxURlVbyog4jSxiFG3ds+1bJ88fERMqOm/fqOOnCkoesBUGVCvTjQFslMwvMYHLJvq
	6gjArqXXjrhF5pRa+/cI79blusix0Dwzpvloh786ecNPFmRk41UGvImAW9Ls/9t+FISZ7AqpjIy
	Ofx8ZksMm4hSq3DnYd+euhJgXTgGYvJoZo9CMKDIdglxQMghuEoGLlmD6sUhwrwtbXOm3MjflSy
	qYzcFvds+JeqCO02pXQuXo99vyMIMdq39jVS/zZy5axOAPD0lGoZWJRv44SUvLIMSXKttCVIXDl
	VB50tDucvdvLbFGzvDQLGKYtdmgABSM/NtlXd96Fb6807zF+oovMzhI1ZNKjIjIvj1fAaL2E4KE
	gX+2UQE3oX7OYnvNBnd31+A/ukRrLzuA=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bdcf8911b6mr6600995e9.10.1797899291036;
        Mon, 21 Dec 2026 16:28:11 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcf88c139sm11913875e9.9.2026.12.21.16.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:28:10 -0800 (PST)
Date: Tue, 22 Dec 2026 02:28:09 +0200
From: Michail Tatas <michail.tatas@gmail.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Douglas Anderson <dianders@chromium.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] drm/panel: feixin-k101-im2ba02: Inline init sequence
Message-ID: <aynEGXh-NXlBMBcd@michalis-linux>
References: <20261221140439.916486-1-michail.tatas@gmail.com>
 <20261221140439.916486-4-michail.tatas@gmail.com>
 <402638679fc4936743e6ae3b493f0c8907d8850f.camel@iscas.ac.cn>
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
In-Reply-To: <402638679fc4936743e6ae3b493f0c8907d8850f.camel@iscas.ac.cn>

> > +	mipi_dsi_dcs_write_seq_multi(ctx, MIPI_DCS_EXIT_SLEEP_MODE, 0x00);
> 
> Maybe it's worthful to also convert this to a dedicated function call with
> standardized command.
> 
> Thanks,
> Icenowy

Hi Icenowy,

I kept the raw write because mipi_dsi_dcs_exit_sleep_mode_multi() sends
the command without the 0x00 parameter. It probably makes no difference,
but since I don't have the hardware to test it, I matched the original
code exactly. Other drivers do the same, e.g. nt37705. I could do this
with a call to mipi_dsi_dcs_exit_sleep_mode_multi() but I would not feel
too confident with this change without testing on real hardware.

Best regards,
Michail
