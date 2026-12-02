Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210567;
	b=NtXJbsDxrsOKPHYxymbMv1a7vVcE0P0McVRkWIjToeTLqbEnPEb+KJoen8xFtOR7GIlQ
	 v4rKLx0owgXmY9NpUWSZFr6hTKo/CMtgzvun9UrRwIFWFLQW6Uq27QB61Zih0L/2hL1Ut
	 a/PeTrZawvSgmPmUi1bBeNOsGB4dZi09Y0oztH+7G+kNuKGaqJXvKuYlAc8up81j1MGyL
	 HXUhd6Fx1M6pvgsMrzVU7LwXipFK2gcy2T0qwbw8fCtBqZLvtlgIlVH8xNJG8mKyJTLhI
	 3pBNdAaLdpIrn2qEESEwmp/72IVaddnkOp0nybiZ0M+kypTgAWv3kTh3UlkmaYk1U4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Qp/7AOfsJAUxF9HPk2ibpc3bG8RBjJXXTPHx4m5kNyA=;
	b=rSSkECiA4crsjD2/bTUncvlJH2KUzbzmgBzz8oYA86JbnuETOUZznhxI9OI2yLsTWMnT
	 sseeUEdty2Pq+KbitwDas8q27vMG0cLHVu5oRe8OuUdKgx5/nz+yyPFBR7lwoGDF85rqb
	 WLZ3mYqMK7EpLSdjJHMBFEwBj0gwkdrc8TRDQbpARCczyc5SixusmEt8MVSjGvlX+lvyl
	 qnb5023+1fVHG4vJLMm7tmLvicrr83ELm+2knA8lFMY++WheG5O5dIGoFflFW7tbub0es
	 wdtlzYOLZ1mNBRv5jlyjie1OWfpR2npBa9cl7HQ/Q4eSs7K00WDPraQgL5qpjkyL0zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v+YoMT/5";
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A3B606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A3B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+YoMT/5
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so9916136a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210565; x=1796815365; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qp/7AOfsJAUxF9HPk2ibpc3bG8RBjJXXTPHx4m5kNyA=;
        b=v+YoMT/58727bahYaMN5IFYtyidslIhFrLpvfOCsxP3cJifqSdlnqiQ+HGraMrq0/k
         2AbBXMi5xaFIuI2l4jXHkTn6BfDvkSP6JDzIfPywFlX/tOYn3MPjIoBAxnUIt+BzSxKw
         SP22Ko34fJP2o6Ghfzu0B/ghX6/caj0aA32uP/k0MaEMlYQmeBWiECI5/FFBBeYyIprx
         g3JryNBsvSO0a6FKi6kd4RAomE6DR/U64uOYpvwiePc2GeNuJciHzyUhOo7usEkD5MKY
         nlj1DqV5PD/GJczBh85B5HVm3o/sJYV36D9NySrTiUl8d0oMPhcTNYluMvpeik+WnCd+
         a+KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210565; x=1796815365;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qp/7AOfsJAUxF9HPk2ibpc3bG8RBjJXXTPHx4m5kNyA=;
        b=nFr2LzoRo3FgMdyYnYwGtvAsF8emcuNSW8/kBLZ2PW+dcXsUOrv2y+hnTRk0eP/n3X
         M0YgiRYkQt3ubGrF2QDF+gOXm/ttad3QSU9OJGKi728/+BaRye56CMLyH46OvJ2bSGnI
         NYaDR5Bd0fNA6hXlflFW1ycoR/wmqXMkN+FZqSgmlCmk13y9EPmZi+KoFgcrqP3CTpxE
         Y3bEm0cD0bn4XumZfPQ1mzp7WR98N1RgEWP0vAOy/z8/OdScaWfq7KhUQRUdKyLkZkha
         Ap+LS/bBnSnkVS52Tzi6jbAT0DJ/ziBMaWD9KVyOglD2U7ryflCWxymfRLCzJDu0aYsk
         Tjjw==
X-Gm-Message-State: APuU4Z+NdyVpyDuy2SmCJrITJVwdmJHyIzcuPnHa49zrHZl5QaQ1gOeW
	MnwAGhuDzU5LggB4GpnanK4MhmNs7pqVh/b3wlA/tTXaEF6MvSg5pPDp
X-Gm-Gg: AZFdTZdWBgLOdM7pdMRD5+z7glk76tCC6XayuTg6DHcRC/svz5twgahygMSxxZSZ8+o
	7gwki5P+bIl4kqNoxrPE1bhhHsPUTTqvSmWJmEj8YYMd1iAmKGVVzCu67exGQHIPORiJd5WBIQm
	b3l1bXIol43BO8BCt3AeSzs87FT9Q6CrPiZMP4isp2Z1DPOrskmb6M+ZBz6ImZ6xgvQrMG3umJ/
	wJZaqpPCyWbBCDh6GdGoCHSzfFokupFPESGhwbScHA/GoIr1Dju3xsLOPMHwGsz09KV/AqD6rTf
	D9dvj3iGhoVkCX9OFUTlqMEtY/difxP5nwkXEQPcyYFKGcRBTqmVr4gI83X/HCoDVzvUxv4DOPe
	YI5J1heWvK+USPAfwd+Y+2nS4qmm8c8GXOSziZBo1/WdYfGbxnQxFj7QO6E2mpq3/Vdvkn8whfO
	hTe0ugPl746hRV6F+c5PlZSW+J2p11HzUHPXOZQQ3cjQkLR6uznLVonkh248KeFSR2mIzWIdtQa
	bgXL1Frx6MgrXYvQ7py96+NV9DwtY2MPaDvVGWlj6klAAjh3zs0U8Ur6c5rYX2zoXxENtpiqKw5
	LTDdc+yOWkGJbWdN3kq8E+Efq+YSyT//+t9cyrTsm2JQ7we9
X-Received: by 2002:a05:6402:1d4d:b0:6ba:860b:b544 with SMTP id 4fb4d7f45d1cf-6ba860bb7fbmr25312435a12.15.1796210564992;
        Wed, 02 Dec 2026 03:22:44 -0800 (PST)
Received: from localhost ([188.146.172.182])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370faeeasm16900091a12.22.2026.12.02.03.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:22:44 -0800 (PST)
Date: Wed, 2 Dec 2026 12:22:43 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: linux-media@vger.kernel.org, mchehab@kernel.org, mkrufky@linuxtv.org
Cc: linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3] media: mxl111sf: initialize state->d and fe_lock in
 probe
Message-ID: <jufxprtxlzwt32ve4px4w62f2pxezn62cehnrdrfzzq7yiad3s@4wyzko6bbglm>
References: <xbzvgut6eavjeo3q5cpysxdirlvgatcr7qjkyadz4eolcchfeo@rjhvhba7lvdh>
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
In-Reply-To: <xbzvgut6eavjeo3q5cpysxdirlvgatcr7qjkyadz4eolcchfeo@rjhvhba7lvdh>

Hi Mauro, Michael,

Could you please review this v3 for the media tree?

Syzbot is still reporting the mxl111sf probe-ordering crash on mainline.
A report from 28 November is at 7cd8495c0f16 [1].

In testing on 30 October at c03c1a14507d, the compat C reproducer
crashed 4/4 unpatched VMs. With the patch, it caused no target crash in
4 VMs over 240 seconds. Syzbot also reported no crash for the same code
on 11 November [2]. The code diff in v3 is unchanged. These patched
results are on that older base; I do not have a matched patched run for
the 28 November kernel.

[1] https://syzkaller.appspot.com/x/report.txt?x=175012bd580000
[2] https://syzkaller.appspot.com/x/bisect.txt?x=162d05a1580000

Kind Regards,
BART CHRONOWSKI
