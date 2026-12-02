Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235524;
	b=dUlcDooSacj4KJJNmDE1T2s0sNQv4UEd/KdF4jsyr9UvbgTTFt5DJOR7JPRU14+KovMl
	 xXVN/FjJJPAET+HugdvRSnatEueLhEfgE51NurmCLgaqv2T3c2xriBt42SIzJEbSrmXH5
	 8YLtXSaDbm03dkdS3ItiOhVXH3qN1wonA2hGGuTErF7rCR5IekOY/aqXdeZMD+lP6lO86
	 e0+h0OUMPxv3WW+Xq+XiIgrkr1vQe65gY2Z0/1Z63rPtktO325hzQmC+DeqeVT6L9Gcq+
	 6d7mbXSjrQxPtFVvNJ7+i/wTwR1z72+UsK4E787eni/vflmMW/Wh8To1zS9Q0PxyZ8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
	b=lxlhwTpdpRF9PeyXfiTBe156wmCwN3buPl7pHMVNuE86KzNygYQgzsLgh2JBKEK+eggF
	 9XD1dIr0rGpy2Lp0ursOTxKrS+uy625HsAutOe1lJa9bhNa/85sf2GakIaXqBciICS25g
	 8lbRBxO/YNEMAm8UK5MXyQ0NH0q9jXAwR5/yMTXzO0jDdqPhoXedLhd/+NhId0OCBT8wy
	 Fsn/225v+mmEFTwV3LbUhYBXJ1Rfj1oeHCxITKLRdFHRFgr8WMil1Nvq4aEoCG3rfktaz
	 HxcGtpQAKtFn0TmANNuRF9jd1JPJHmsSvndpQ90f2YrWC4KrquRVLTofYl3zjvfdqow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZomvRtwx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40E1606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40E1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZomvRtwx
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04fab527eso100524975ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:18:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235523; cv=none;
        d=google.com; s=arc-20260327;
        b=D+EUNFLnnig2xVQam44H8AsEwZ8LWZeMj0ETtvXCagi6rp/xxCyuPwAi5z6TyeGfVA
         S+V5hEDOeWNsEWKkMynpQgbHWZgFPceeVBtpTDxwwRUoT+8fq9bEgXWtjNx9ZFnKttyt
         dYdY/G1Xa37zXLzKbZdL827waOWzgVHjOnpu2wTLvhiGgX3uHrvdqVnOsJOk24zqmgXG
         uQ2ikPI8DISHvr2JBPfvMDH0sQS3cTSrS8oAqq3IoaI1E+7MnmQE4gielcEeV61feHA+
         BCBFJ+DE00MT3Uvd+PURD1wWU2J3AsaIvmUAv2DzEQuUMeQjeyg0jAYfIxuRvLvdGFka
         UFWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
        fh=Ff8sAqe6u5KqFuryxFuOCMT6F/aLTxkNZ79GA2vEOZE=;
        b=p5StSYFmn6VPyab8DWkEMRGDOzrbnRQX8hc7wUXk7hrD9lkVEKK5bv1Cd1FMqAKA2B
         4d9oiaHO48ou2s7L50mKdU50/v1u0fFZHqVWHJWKwhgoVxI0xQJOqdFAgXXN9jkptdBe
         9uyf89XJyajne5a7rZ3VTZSGlRNlKqb2qTDYI++psGxXcTS+FlxZrY3/bZWzCsUevs/E
         ozR+XqM9AbZcpYRWzYhO2MsEi6Y4w/xXHKmXsOHRiV4FigptmHnIMwjp832ZfNz2gkGr
         zcn4h8BGNZ1XaMIrEWjLiv3tusH2ZYo0b5LkZhnAmonidVR7h4lvR7Tf1My7jLxpfiSm
         1U4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235523; x=1796840323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
        b=ZomvRtwx9PIjXjMVgP5Pm3ythXqto64XH/H9271CVH0t5O32BuQqLIXIIxhpmzlTF/
         1Aq17GNvFoXk2Ny4Q0j1qXHLHhKwxlpwLV/0yz8dKrD0mxSHMFIkehCI/VOG1rACli4D
         IiDUShFqNL2TJHRsx6/+Qm5WW4B02k3vaapjpuPULfyKghPA4mBlGDE3Yp+AHBSILoNR
         r1SOrfaxjMfdc/eag1QQbtp5CJzkR7GvS4rNxkk1SE36Wsx6+knd6RVMRlkIJUYv+PQC
         LKIz8uTUfCnYuseXeoqacTig4UeRSC4XiuEkBOs2ua7vX3flJFGKdUUeHUrBfswBFmQC
         ezIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235523; x=1796840323;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
        b=gcrMgoT1u3m1lE9Umrj95yruK6Tnu8PIU9/YCr/19MBTHMaXRpf+RUzl4s+vRM4pJ9
         KQR/IPilp4IOas8BOfbuHRS43j2F5wAiGe8IRW44jiCKjZMw3M0+4X+da4HH11wHvMtZ
         L7KNjpGBX0d7yuVBybzVCloueBt0K+jahuuYcxvyhOZcmkCzyYIyhuxBmS4JYASatpET
         /gxbEPiMvIZbHiZUKdPA/u2ajAnpD0qXC1ZewStLth7PpXCSE0At03Dw2TsoPF0epZwL
         VZzySUHsy9cdAJj2a6ThlFz23xk5LZpdmjPpAYjBDfq6H5QC7U4E99pDC2w/MTsZwa56
         +eLA==
X-Forwarded-Encrypted: i=1; AL+hErGB3WZS26QUPFKpO+kcVWg6jiPfk4qzR7pYDuevIXAODWRlvKuVeFLEkJFnIuuHnnJPuMWr6vDt02/k8Vg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oHJhuY4cpiwVdgay5+L0QWCgwpO7gg+C+du1hJ1sDMytyE/Yg
	0pZ2qTGCjoPTvorUSMmQehWLBDzkYi1c4sSYXwX0PuE52Kh1Tv9cKMnqND3uY3f1pByjwdQytyd
	MwVUk1ws4+K5T221YIYgr3g0l8BZDQzA=
X-Gm-Gg: AZFdTZfnc0NcqPgw3xnc1nWyGHYRnrBdR7/MMqCru9Bbx34idiAGyj+5VxAhKs+VF3H
	CIMD/suBc7in06UD+B7SMqQk58xlr+HvpmtsybJ526ZQdrhnyvf4dIfLSY5o+bhs0SXrvZCqNbT
	DqPCCxJs8T7nVSqRRfKrTVI8tGZvQVCPAmM3Y2cxqPUtLW5g+gjoPGg2aKodHUR/5lCyNzzo3Jh
	htHQTSJNJn7VfWI4cE847qD3JNS0Qu2qWAjq1qDoT3TQFng9WLiTMLrOofkYXmQ+xP0bgl8L795
	/EojPlgKw4G770xPqRtxHA4a0G4Q/iGYRlOdKlZ2slJTcGou3ILx8R5oNcvHrnT1lV47Kt14T8B
	7GzNUfa3I934hrTaGsYwCP9MbV45oMTUXy8xR
X-Received: by 2002:a17:902:ec8a:b0:2f0:446d:30cb with SMTP id
 d9443c01a7336-2f0446d312emr467209525ad.15.1796235522902; Wed, 02 Dec 2026
 10:18:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260902-07-k3-sdhci-fix-v1-6-b15c5d0f64fd@kernel.org>
 <20260907155300.1411173-1-alan.tseng.cs@gmail.com> <CABdCQ=Mi3M8vGCYjURicNWy-Bh22qN199jOdHA5rEfTzui2b_A@mail.gmail.com>
 <CACwt7EYh9+MZHC7Qn910iOxvnjd42u_NoSX3+YpjQCxCxtY=6Q@mail.gmail.com> <20261201063004-GKE27669@kernel.org>
In-Reply-To: <20261201063004-GKE27669@kernel.org>
From: Iker Pedrosa <ikerpedrosam@gmail.com>
Date: Wed, 2 Dec 2026 19:18:00 +0100
X-Gm-Features: Aa3M54r4yLPLy-QIEHzBUGv5ej7KEmocitB8oHaHM9aXm5MMBZp26dziP8WqDtY
Message-ID: <CABdCQ=P6ZxREgBDfdFyuW7TMuuXJLB-PJ9Ry7z0J=7Rv+Vo2Kg@mail.gmail.com>
Subject: Re: [PATCH 6/7] mmc: sdhci-of-k1: Improve RX tuning window
To: Yixun Lan <dlan@kernel.org>
Cc: alan <alan.tseng.cs@gmail.com>, adrian.hunter@intel.com, ulfh@kernel.org, 
	long.wan@linux.spacemit.com, linux-mmc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

El mar, 1 dic 2026 a las 7:30, Yixun Lan (<dlan@kernel.org>) escribi=C3=B3:
>
> Hi
>
> On 19:58 Sat 19 Sep     , alan wrote:
> > On Tue, Sep 15, 2026, Iker Pedrosa wrote:
> > > A jump from a minimum window size of 3 to 50 delay codes is quite dra=
matic.
> > > Could you clarify how 50 was chosen? Is there a specific hardware spe=
cification,
> > > phy datasheet recommendation, or test dataset across multiple boards =
that
> > > justifies this exact number?
> >
> > 50 is not my number; Yixun would need to answer where it comes from. Wh=
at
> > I can add is what the vendor driver does. In SpacemiT's sdhci-of-k1x.c
> > (bianbu linux-6.6), the defaults when DT says nothing are:
> >
> The 50 number is a configuration suggested from vendor, which should work
> for all boards, it's still an value derived from statistics, not caclulat=
ed
> precisely..

Thanks for the clarification. The vendor's explanation of how 50 was
chosen addresses my concern.
