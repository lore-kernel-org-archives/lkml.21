Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268043;
	b=VsT98sqXLhnYD/QgKazmyde3sCpBRniFuXVfyxSqrwxI1nRPI1JOLzVSMhkr4tJEZowz
	 g/HVrFoVgrF+aWn947oyGUsfDZw2DhoKQXgK5usNQTlnYIVriV1B+rY8i7aDQ30lWGBkT
	 fccURlSOgmDzyVkFya9ittlxLaOSIYsh/WMX/JxPt0lMPhB1W4dy0+Dlj6jGd1bZQjjnA
	 WTnNOnip0GtKJtVVUiBjP3ne4MzYfMyjaFnPO8QquIPY+d/obLwl+bz9/2pIS/InVIBZu
	 JoaSQTkCwX87mY979IEo434b7uE4ClF0TzPqKDI3aq7q1T4lRJHcabqmkInMYygAriQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SRysOtQ1GcCxSIip6OSH5OwlcazymNbAVcMBxFSUqS0=;
	b=DwZJMbheOTMyh6buY/p1z7WUpbyn2GmQPf7GQddToFvTRI5T5EdJsfITBKgnNf+i+t2U
	 x/b0rnEp+YNHW/nOHwzeoyySHVoc59s6xxO6QZHvALdhLxawxFo/v+UDRVZi2IfUeMQ3i
	 pB1sX6ulWhmcWGx2YzItdC0L2VuoUBjyutcJGa6VduxdQ53aqSFhd3AgD0DlGtmNYEvEQ
	 DFzRrgrLzcj50oITd9KWn+uIOfayz32vJsYA11cTs3tdny8v9JUG7i39SYT/rbhXAdmcD
	 AqwlR0T+tCIKTojSMvDyMyxwHjoyJbnzLaqXC2uuPQrdUJMVeTxu8bysv1/qMhj+kvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QGNK+C6X;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB76606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB76606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QGNK+C6X
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so327791b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 19:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796268042; x=1796872842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SRysOtQ1GcCxSIip6OSH5OwlcazymNbAVcMBxFSUqS0=;
        b=QGNK+C6XeakGJSM2IRCrb9DoJ3+WQ+BD/78OL50wBx++cde+Pog4ETuzMrzN8ti0y+
         xD1GN+aXK1ppQ5sC0hRJ33rDZ3g7iofPU8eKjlTKFpNWEhu7S5lZ1mdhYo9MDLzIlOit
         4wAK61PvgfLGM8f8zYq6psp2IKUnvzSyEeXE+xhnZqDUbxoVe7uA/4Cu74T0pXv5DbSs
         3cLX/nHIBsQm4BrES6I1CrmANMAylh547ULlUqxqB/jqoDeRLh1z7p/tnoV17hlgxaqv
         fG6cXDSyVeEqrYeo2QdUybwJyMTIVBnnmd7KgEvfXJ6+c4m+XYMU1SuoDiKy+v2EqcUU
         Zf+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268042; x=1796872842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SRysOtQ1GcCxSIip6OSH5OwlcazymNbAVcMBxFSUqS0=;
        b=O54ZoSSsIANQrszKeemzAzg9kDVXNgSyDcZD8DpPR85DyOqRduZK7u4zcxMNUZfscy
         i1S4mId5hHEraQGalTIy3Bml53dl2WetOXAdxDlBZRtbMARaep+Z33WQMhUIaNIDS1T+
         u66U/TCKx008nc8+2XNFIgzr5LX7qSFcZooKeDe6qpIucfqiD0gS//L2nrMa/Mh1fvFA
         29pZ0dc00WBIAYAtXcTfYWCDE1DcQ1X2Zg2GbZllfHHhRnOL6a8ZPiAV154nqopn8IAy
         07OTg7HhyN7mjmzBrHtshhr3jb0BLgUBfuYzLTuoTp/fzIOGLwtFYAUG9F57/qo6pYCG
         KW7g==
X-Forwarded-Encrypted: i=1; AL+hErFj5BtfqZKmpeQxSLhVgIzFRhkLOPJk7H58ZQMgg+/fwjtqfTTzc9pvT4ADlKNikRAZ1Ncpu/6ibcbGeGk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lLqunj6ri6QeoEXVNkRMoeXqFLsftDRvfijfUezPKXwNfWYF/
	0ilRr4xCHeznppvlS0tz6Q8nFmUD4rlsB7LKeMrqO90ZFQxFFLA9QWQYLIlbEz1UOQ==
X-Gm-Gg: AZFdTZfLv07+V2snI66mpwuTm8FBWS8uceiI3XxjsPXkWxeVmaYMWjyRpUh/FeLsdCL
	y4jUu/MO4nlSIhKp8Y66HdEnVQYHwFgB1nJ15IftDiduU3OYe2WtQun/tvDiA0jCxFsPntQaeNO
	TtwW4R9D26oJbVjEQrJ933reD5lwN25LuS8wFxd4/7zhuUWApRipRHDMw+pD7gFQtCrSykfkcZS
	BAQUvmjpqvncAgLvfxLdt74WkWl9BRc1DFO0bmhGQ7EF1fpKu6+H82rUaDsP0uRGyuOAnPkzMe7
	OipUx9r+p1S7Y7Mdd+lEOhMO7akWPap/+CiHznkDP47Ticaz5i9G7e7jYh2tmrxoIX4JlOpit6c
	twVN1Tc4CguU3wDvWyBkxKEh6jSDNNIaz/dTzpuubODM5mTBczJ+3uZLEDDt1HRqGSROxJNNhPp
	oW1eSc2U41UxTQ9WZ1BvxOBD49M8kForQP++iWmdfrxBgInKLMV4QrAaA1HgmWoy7nHUJYTmVVj
	I68RRcExTkaJQlor8kVbrQJlAG94F4xHEEAVNMAPTiuui3ljhJKsU00ydpwIhE77/hxjLia+1Fh
	rvzJH9gfINSC8t9gj2UPNelYzLtjuzvHXdhngOnXsHRZ8Tihhesn97iQD7BSjgbenAbvb3fS0Ky
	japDw7u9loyWqw8bhg/DqfbCr+nup/uQkYnBRNx+e
X-Received: by 2002:a05:6a00:a209:b0:88b:8701:b869 with SMTP id d2e1a72fcca58-8dccbc1dc9emr507987b3a.24.1796268042158;
        Wed, 02 Dec 2026 19:20:42 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b278f0sm22915229b3a.51.2026.12.02.19.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:20:41 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	s-vadapalli@ti.com,
	rogerq@kernel.org,
	bigeasy@linutronix.de,
	martin.kaistra@linutronix.de,
	vadim.fedorenko@linux.dev,
	r-sharma3@ti.com,
	robertcnelson@gmail.com,
	horms@kernel.org,
	nm@ti.com,
	vigneshr@ti.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v3 3/3] net: ethernet: ti: am65-cpts: implement PTP_SYS_OFFSET_PRECISE
Date: Thu,  3 Dec 2026 10:20:34 +0700
Message-ID: <20261203032034.3938726-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179626594629.3146.11520970966751095781@kernel.org>
References: <023fbf9c6866eb976bb77673aca2704b5c6121e7.1796179313.git.jjc@jclark.com> <179626594629.3146.11520970966751095781@kernel.org>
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

> [Severity: Medium]
> What happens here when the arch timer clocksource is reading the virtual
> counter with a non-zero CNTVOFF?
[ ... ]
> The commit message states the assumption:
>
>   The driver reads the GTC through the clocksource, which assumes that
>   the clocksource counter value equals the GTC count, that is a CNTVOFF
>   of 0.
>
> The code does not enforce it, though. Could getcrosststamp be withheld
> when !is_hyp_mode_available(), or the setup otherwise detected, so that
> an unsupported configuration gets -EOPNOTSUPP instead of wrong values?

is_hyp_mode_available() can't be used from a module. The other drivers
that cross-timestamp a hardware capture of the Arm counter
(dwmac-socfpga, and mlx5 and idpf on arm64) make the same assumption
without checking it. A check would belong in common code rather than in
each driver, so I would rather leave the assumption stated in the commit
message.

James
