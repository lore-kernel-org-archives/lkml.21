Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797713822;
	b=LNy+iGIMmZcLsjC1aMDM3GJHhY5AsQECkeSjEndgJq1f7yAkoKahDnMv+dCnKW4ASSFb
	 eXj0MKWwq695t2EmOxVRnt1EKarykPY32RfNW1XlvZboZKbqk4rk9llkqMNYrOPa+4+Jf
	 v5PlkvPs/H/3rziMALtIswTyu8hLU+3PkXPPjr5TlEN64OXNOiEQiKcTqZFHyWCQHUjb1
	 AqRPIrASlkJPW/vKWbshjGdjKSCmaBlS+42y6MFpOKk6IWFTUINn8MYYmASkbLU8Pdr9A
	 fdOSNamgJrH8yO/Dkp34WEEVzfxKcj41cPLmVwrQ2FH3AX5CD9plaujeqhG9t823drg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xhg6YL7XaHbvecJJswoFEBcbtWkg0Y2fxXY9x2q6x8Y=;
	b=ii/B0u7fABSNdQd2dxnHvc60PDNO3Rl0o1rK4BQlY8yhM238viALGrIJ3zB6DhX2llk1
	 cVPWkXAah0S64UUwfmda20AVSUFf8jZ2B6Ru5q7QAD583CTofKK+bJv+WZ/uMcoVPPpXY
	 fW+p0dzvBtgf4s5H73FbHxGzgH36hw3HOaztllnnC95rPIpuO8EtR28bxsbqtj4OPB12l
	 2Sf7lCHwDNbw+ryV1ruCcoG/953b33qpDUeJxv9Kd/Z2YNMOHi7i2KmtSXzFlYpJpDvPF
	 Z7mYOv0R4VmKAvF6se9NOjwj0r0JvyobzgXU8ffGEsPGHFbtCcBjGETAl58xbGhcvuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjdcw343;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D9A606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D9A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjdcw343
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3874781a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:57:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797713820; cv=none;
        d=google.com; s=arc-20260327;
        b=mU0xDrO5EG1k1FYdhZUtrEVo54WoBpEcvRnanaHxIC95lTYfsY7F0STlm1v4C656sE
         W7lLEgqp2l1ieG2RwJtR52DYUwsfVGROdONk/0swSLInhGc3RD7X6HnNyZ5pbAqxail9
         mxdGNecE9PJih1ZdedSkUtzJuodfpJhh7kxnM85F6DqGYxTJ0IJDwPPXWQDnpz72lBRl
         eb+kBz+k+Kirxa/SRz+wrN/7MdIQqS8fCw0W/9jm9NVuCycxN3Pji4KRlC1kkQgHOHVX
         zgjccrfs0M79bTp4AeJjGLervstZNIvB5YlnGXVSJ2eTk5jC2y0oI26tkKJs8DzVLXGQ
         m74A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xhg6YL7XaHbvecJJswoFEBcbtWkg0Y2fxXY9x2q6x8Y=;
        fh=l0fy5ZJJwSQuuQbObu42qE4ezZIcyUCnQvem1I2ddJk=;
        b=i7XDI37dkISqhJS+gQ2cCihte4w68s5sTtrdY1Gmpmft3JvLf43TTfCxXP9Jm2lKTQ
         0GE1oFiJ/qeAxuJE94di0yLmDxwhdEawoklho0M6PXJsRcrFesT7SksfNLfit53FV7Hb
         ppDkEQzO+qhI50rtBwDZMkz5KsWI5H9do9cDKF8hdj/ugTfWkAJ+ebcWJxUmXZd/bfD9
         Hyuje7CrshJEeaJamv2FnSjzMEQLBzszE4+gFoy1Xu2BCOw+kAafyfxPYwv2vCQCdWFl
         xNDQuDkVoMkG99u42PWDzpuZCyCItYAhP0aogRGnsfZduGn54wyYJwxZwJJflTfvWl1X
         roOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713820; x=1798318620; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhg6YL7XaHbvecJJswoFEBcbtWkg0Y2fxXY9x2q6x8Y=;
        b=Zjdcw343p8NoaQ9LVLWeqU8DH2qFTGlGM+PvplXCpLjIcLZ/qa9cSuBGuB/elrrVGs
         Q59Sw5xaLb8/woraoki5X8yrikR+Jlh+GMYtIp/z5m759yyidtjoEJHoUOCsDn4oMYzd
         mW2DIfoJDpDYRzJ0HJMFn7UcVqQWRF+qS+m+a/+8Q6kvdnOceX3C3amJRepab5dvNkGw
         H9iErNKY2lVPfDPzOvorgdVAPPZ98CHk3O5g5Mx0iNU4O8lMaK4KBOuSqTBSQc7cCLtA
         oiEJEFA2piwSVILXVt+fgEvp0MGpqxSwVnCSCJUip14zVilm6A+OkfZhQQbAZy8xmShB
         MAMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713820; x=1798318620;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xhg6YL7XaHbvecJJswoFEBcbtWkg0Y2fxXY9x2q6x8Y=;
        b=l3clzKzcg6l1B8UopL0PWI/VictpSkONSuF0z6fo6dVlg9m3R0bsuijp3CmJxbC2sT
         Vp9WbOvG8NlKepjpvU3Z1VLmcElHlBwLm5rB6LtPvjR+z9g0SKiyHM2zIdXMJsHe4hCK
         eplOQbHND/KUZb7MRzvUrSWqJ3sWWssK3Bf1ZvbEaIyEjV7/EOz+vTybwLpuqs07IU9+
         5Dv7WNE5nBy84seajYjTN4jLaCaFW9lxdIlsPrfiRG8y2ggQgegZAddGpZ+s7Lkw2VOk
         K8bLx2R5l+b7uTcZw8TIVwI4QuSjqqCX1h5yrWHImJAcpzGgDoAOwM8HsiFhV68deXAB
         6n4Q==
X-Forwarded-Encrypted: i=1; AL+hErFp0n6bLv4WF1hXA/88z3aiJdBq8TY+t7VA1AAXxi151HqmLKKEZnkkPfdlUVYf58tBEIkxTKFDlHNhLmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlFPFEZQQ+fw4OoFc6CBWtNJuctfLiKHYoVT/C+ZoWirnmzGm1
	aV5kBNH6UCYOYpYpraxv51YJ3Qz1qVERaSL9d+UIMK6zSOoP1vMaBybATbmxnjoNAG2Cniu+yNh
	GjxU3FLSLizevFhitw7X97xmXkiQmIx4=
X-Gm-Gg: AZFdTZcGDywOgomQ+sZRoito6GrBAdHxWxMl8UCXj8sBn4OUeKqiooL3dXr+bIaDHj6
	Ya+WFjTbw+R1xsMWNsOE2zDy55CbQCIPnke6ztKnriFQRjn/thQqWDlFi+TVGQJD5R8RnWh5lHY
	xAwurmL/9Pq5oxe6AY5HraGFvx7F85XvsPU8YIeu4u1ca455lJuq3tSEelnvwa5/nAEdYcoE4nU
	iFEcc2aB2BWvky+m882nKtlTwRkr1HgjEIPDPKe0UN/MRwmd1DnkWRgOoHIp3Wsi3OUkiNJ2Mla
	IjDHf99xTJ2YsK1hhCI3CfcP3HqwI4B6xWlj+oevbWDqBaLWRF4FSMkgqLMfLQWO8rkF65QWQ3x
	+fzTQ49hyGJkHK/NmHfRhfDxGTYj5pVcqIlrL0+eViC9s9vgHvu1o3sLbAfkV1iBIGNmddIIbeQ
	BnvMqw/BupEzqP7uYzTVUPjVQ0jEkvloDQjN54gWgHEOgbMcyMkGn5mgvXsuC1H6nUbCpmRcOxG
	crffGSWoHihvTwQlWVh2uBEPG3aBDCsGAUiqoBPLRcRTD/fhyUVTSpwGBs=
X-Received: by 2002:a05:6402:1ed6:b0:6cd:f3b2:8e2e with SMTP id
 4fb4d7f45d1cf-6ce64a7f60cmr1197904a12.21.1797713820177; Sat, 19 Dec 2026
 12:57:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABtUotOE+6AJpp9ewj3rDWRM=MdHOtcvqAhVmaZ+QAbZK4fSRg@mail.gmail.com>
 <CABtUotOKGaiBUF0NWNL1igWnExLzPOLcCcVhn+uujU7bmxm9Jw@mail.gmail.com>
In-Reply-To: <CABtUotOKGaiBUF0NWNL1igWnExLzPOLcCcVhn+uujU7bmxm9Jw@mail.gmail.com>
From: Marcel Moosbrugger <marcelmoosbrugger@gmail.com>
Date: Sat, 19 Dec 2026 21:56:49 +0100
X-Gm-Features: Aa3M54pgTssF5gqO63HAWWjc9RryCCkDJD9nYAfO4GT9d-WrxaGBVoUGw1vlzpA
Message-ID: <CABtUotPfhVrCsTSax0vNhd9En_XncOmXErbDjDzMJExaqPcovA@mail.gmail.com>
Subject: Re: [BUG] intel_idle: Arrow Lake-H hard freezes, stopped by
 max_cstate=1 but not =2
To: rafael@kernel.org, artem.bityutskiy@linux.intel.com
Cc: lenb@kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Resending as plain text: linux-pm and LKML rejected the first copy
as HTML. Sorry for the duplicate.

Hello,

A follow-up with new data. The crashlogs these freezes leave now decode
to an error in the power management firmware, and the same hang occurs
on Windows.

1. iclg 2.0.0 (github.com/intel/crashlog, released 2026-12-16) decodes
   the Punit crashlog reason field. All eight records from the GU605CW
   triage to

     MCA.BANK4.INTERNAL_UNCLASSIFIED_002H.MSCOD_0096H

   raised either by the compute-die Punit (dcode_mca 0x96) or by the SoC
   Punit (punit_internal_error, pcode_mca 0x96). A Lenovo Yoga Pro 9
   (285H) record gives the same 0x96. An ASUS Vivobook S 14 (225H) gives
   pcode_mca and dcode_mca 0x80, in three records. No core MCA bank is
   collected in any of them. Details in comments 23 and 26 of the bug.

2. It is not Linux-specific. A Yoga Pro 9 on its factory Windows 11
   hangs the same way and logs BERT crashlogs with the same SoC Punit
   reason (0x44) as three of mine [2]. A GU605CW owner on Windows
   reports that disabling CPU idle states stops the hangs [3].

3. The cap holds. This GU605CW: no freeze in more than 800 awake hours
   with max_cstate=1 since 2026-10-25. The ThinkPad: about 1275 h. Two
   more owners (GU605CR, Vivobook) started =1 on 12-14 and 12-19.

4. The rate depends on the kernel. Without the cap, the GU605CR went
   from about one freeze per 20 h on 7.2.15 to one per 5 h on 7.3.6,
   and back after rolling back the kernel and NVIDIA driver together.
   The 225H had 4 in 6 days on 7.3.x.

The questions from my first mail, now with a concrete code:

- What do Pcode/Dcode MCA 0x96 and 0x80 mean on Arrow Lake-H, and is
  this ARL036/ARL037?
- Which firmware has the fix? If none is out yet, would an intel_idle
  quirk for ARROWLAKE_H be acceptable? I can test any patch.

Thanks,
Marcel Moosbrugger

[2] https://github.com/intel/crashlog/issues/122
[3] https://rog-forum.asus.com/t5/gaming-notebooks/modern-standby-freeze-crash-on-asus-zephyrus-g16-285h-rtx-5080/td-p/1142390
