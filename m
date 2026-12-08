Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698586;
	b=iHn6rrS7LdhfcblMk58amsVELWV9WGiG3WH3nef+2Cm1fkg5q80JxTVWQMlDihY/diUj
	 QKODixQIWh/xgNccwj1jf4g5ADbhltU6fpf+YrYvaSucgl13RakSiy2aNBoEp29CtjntF
	 QHFmIJDZB3sbFV1DTE31p19Z/OjFChmsnns7uxIFuWc9qlRfU4Sj4TssJfZtkEpC1JROV
	 XlcNI4KPpkMUrbMoM8XrdDrTWivMgwg17aLidQsM+YyIzXtSaiGl1sso2SKB9xVB/cA26
	 IDkeP4tzO48bD3KgT46SonJgGVy+TJ/CNipfgMTNOSfYql5p7UABOhw2vk6UNaQCt3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=2HFtcno5gd2dKGSZr4fJiTQrJo5fnDDEy32qy9ddYdo=;
	b=N/B4WX9FaKOsrEdMK5rH4RwN5Sf45v/Nd7aCtAwNOkDmqN8J9v+Vv5rPbyZ5GLORP1QP
	 EPT3O3ER8iIGVcx6Ankfcjxbqh4Y1TJ39egg7Rs6gi+CYnBTE7U9I5E93FQI16s5GhTm4
	 gfo5Sw7bWBPwso3kZ9Pqo0SROa2qP2K3RqykbLyIDL0QxoUV9y9qKe29fNyyOCyAYsnME
	 W7yuuBiNw0rmZsEubW7b5mJbU3NgoB/EZe5h1hXRjUKF6dgwM3nEkefbxe9wenyrosozW
	 N8iz1g7mN31jY40HThmXah/uuYeUve8ix6PsX67OPKhSMhGzqoLLpOdtN7xAEOSYEtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VYtwwTIw;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D932606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D932606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VYtwwTIw
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495c71055bso75770585a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796698585; x=1797303385; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2HFtcno5gd2dKGSZr4fJiTQrJo5fnDDEy32qy9ddYdo=;
        b=VYtwwTIw14zLcUSpNotmVA51zz9nEI62XG49nn40bYBzsTnc3v769DPAr7kGW4Fx/k
         4K2QUjqxX4oIDZKbnhiItxPVjk7U/GCyqO6OrMoCWGpk8RVCDAobaik6TRJ0ciqzsQZu
         VYhIwZzyF1nJKf+UW7AUl5/Wt10TpnYeZyvViqoDhtUJHJ1wo8pSiRxr6xWNrLVbdRHn
         8ySW9T/Oo7jpe7NRF99kN/pnXnEdLjpMly1qBBh6GEZLvXQ1TDIzDiBoB2UvyS3Ft7lz
         nM+ufTCFauw4B2wqEbs2MoLO9PTiol83he3c8guJDL/TWAmTqQthNjpWDY7vhb507DDe
         WY7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698585; x=1797303385;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2HFtcno5gd2dKGSZr4fJiTQrJo5fnDDEy32qy9ddYdo=;
        b=zE5SRkZmXEQKvEJ4TNXDotqTa2cRIKgteXBk8V8Tv6kmhtLLMfY7tnDJbTtcfqQy7R
         1zuAgrGC5iLsFqEuSLCDgVkTlFCbxPoCdVyjq7g8AX3pIKkZg0nixs0SpvupK9Rt1Ivi
         9qnpSSpuZNOh98hodQ6NsXfF3E0PGTPUoS1jEz00qc06laGYbhtdjDAJr3tTBLH/mzBm
         uADRP/BBbYuiXagUL2egHzeL0fYTBDFL4PiuV2p6AgENLnG+Cutvm1Qhn1XQ3jqEJEJZ
         rH5ePfxFQCHtbpETM6nAR8QdojAfdigvRs8tQv7L20eD/XwP4UrKD+Utm6em3V6EXCy7
         bqRw==
X-Forwarded-Encrypted: i=1; AL+hErFyAW9uIUp/ZMntD4v1XyWTLeWx6cVYoFx9cdfTVtU4DY54dC53kxKRb6EqLGy4zT1a5dJpZhL15aNfRro=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mob/hFD7iyKRZrcGmXMuNqOEHP+7Ny6fehr0/ZKaTcsKrDO7d
	neoh7v0mfRy9FVve/lmeJgzgHY5LSr0Tll3yoGYWWxHGIXdASTQ/otnWFw9P2Dro/a6oNsiC+/+
	IGdnyZOGpnw==
X-Received: from qkbec47.prod.google.com ([2002:a05:620a:486f:b0:945:c41b:315e])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4625:b0:94a:e52:b566
 with SMTP id af79cd13be357-94a8279b7b8mr1991258985a.28.1796698584925; Mon, 07
 Dec 2026 18:56:24 -0800 (PST)
Date: Mon, 07 Dec 2026 21:56:24 -0500
In-Reply-To: <20261201071121.258-1-zhaofeng2@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179610001649.3146.6303117369174207988@kernel.org> <20261201071121.258-1-zhaofeng2@cmss.chinamobile.com>
Message-ID: <willemb.13d3372e8d1b2@google.com>
Subject: Re: [PATCH v2] net: ethernet: sunplus: spl2sw: fix OF node leak in spl2sw_probe()
From: Willem de Bruijn <willemb@google.com>
To: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>, netdev-bot+sashiko@kernel.org
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>, Wells Lu <wells.lu@sunplus.com>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

zhaofeng2 wrote:
> From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
> 
> Hi,
> 
> Thanks for the second look.  Both in-scope High issues were already
> addressed by a follow-up patch sent later the same day:
> 
>   "net: ethernet: sunplus: spl2sw: fix further OF node leaks in
>    probe and remove"
>   Message-ID: <20261130071505.1232-1-zhaofeng2@cmss.chinamobile.com>
> 
> It drops port_np on every exit from the loop body (the two continue
> paths, the three goto out_unregister_dev paths, and after each
> successful iteration), drops phy_np on the -EPROBE_DEFER and
> init_netdev error exits, and drops mac->phy_node both in the
> out_unregister_dev unwind and in spl2sw_remove().  It applies on top
> of this v2.
> 
> You are also right that the v2 commit message line about the
> post-loop error paths being "covered" only referred to the
> eth_ports_np reference; the follow-up patch covers the phy-handle
> references on those paths as described above.
> 
> The remaining pre-existing issue (net_device registered before the
> driver-private fields, phydev and NAPI instances are set up) is a
> probe-ordering problem unrelated to the OF leaks; fixing it means
> deferring register_netdev() until after the NAPI/phy setup, which is
> beyond this series.  I can look into it separately if the maintainers
> want it addressed.

Please fold the follow-up and the v2 spl2sw_probe() patch into a single
clean new thread (not in-reply-to) targeting [PATCH net-next]
(currently OPEN), keeping the Fixes tags and CC the maintainers from
scripts/get_maintainer.pl. 

pw-bot: cr
