Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797263031;
	b=a6dhM3H393JQcZNtD/MkPIRjYsmr1IiOyvFdqagheY3JoNAAiXI+DimMHPDA88HjQ/SD
	 4P5u4vOd2gxNF9L3Z6Yw/hJIydHNlIfU3xmnmJbdshmduhaI/dvYFXIo+mTPIpKB0RE2e
	 KwcjbP/0EoSFC57gHblsIrsKW1w6aE4dfQyqPSIINiXewDFRKfDI8V1LZEf00Pln/Ml2U
	 qPs9jhtVMHGiOBjYHjQmlKJbUJcCLXQaDB8xJH1z6WbaRYLJQFXH8WGiRShKwRp/rCP+R
	 LnZtgLLCStQu5e+2KTES8tjUfGOkM0D2Am9Vdutdnv9yDLiW7svZkx6NAA5JAuuSdCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tAYXbzKzAOoBWmM7HRn/4kVhKvX3XsNV/e07/T3+WRs=;
	b=swvBqEhrBiVQs4qVkK1yhqzyVz/LYzP/Sm7SngHjYCgjP5HHVbsIWYtUJ/Y0tc3pn4ld
	 IOaHkzc/wvOefOHL7QM1CWk8J0TJ5pulpsz3b1Le0tje140ySxdsz8Xpm0i/sRMECKUHF
	 UeaiHoIWKaWnxlqT/KBmmm7f60SFBy2R2du2i9RndmVBFOgBR/QSi7qCcc+VjDFHgMV5N
	 vah2UgbsbNec1k86GOTWQcFuLE82MYbHLCFnC1/+Ws1/4whDryZrVLi/zR4d4G0e9YGEF
	 1wn42tsZ8/1b7fpSm29p9TbM55dYqyZWE4qQsQ6j9JfMXrexlo8XgNRwnHhR87riV0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TU3WhXAP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23646606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23646606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TU3WhXAP
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55ee895fc8so279611666b.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:43:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797263029; cv=none;
        d=google.com; s=arc-20260327;
        b=SmuwSRtHzVjy55FQxHnq5wQmBRl5pszu0x9PLM9yGMUrtg4qrqw4uD2+AigEE9kTxt
         BXb1eyHhkWsP/fmqR6ODEKK4rA0zFT4s6lSqOPMjbwyb5i0HFpRlGVs+uzpoMOAs3Fa3
         Y9A1fi+hy4UlpBU4SO9CGjIFaMJVDB23tf2DPto7utJ7Y0FHnebJiblRX0lZhbkRztVo
         YhwTiJBVyEY/p2unwX3wAWlvDocynI16B+4aPt+4anImSSgS2VES6gyhHK36WKU8uPvX
         /8PbuLO5Act3S/oJP4hf6ef2tUa0/OLqUB1ekd0A5UlRDL4vg+xtDucT3LzBCVuclQK1
         n/cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tAYXbzKzAOoBWmM7HRn/4kVhKvX3XsNV/e07/T3+WRs=;
        fh=r4PqTMuAeSnIo6CPkb91fsHQH2FOCTZc7YJbe+2A4x4=;
        b=Un5rEhngIBAiouQqs4CtoBtWXLqLOadDhfI9/AjQXHdL8zIscnA2qQfaI/cVOdDFev
         jJ3knmz7aALvFtlcK9EFf77/nnR8tOSqXD8yScFTGcsO7YH1aMJrmMJUTi1I8+QOe0Ks
         UOO1nAkKg2Tji++Hs9HerAlth03xSPZopuwPkTBTwzCx5kNxAbbYFwW3QVEHbpusPnJ+
         NRwEmGLWvtipx1V5xhxPye8WxuU92VXKHEHrGObzhzaDH0gg9XFxpnId3RCYO5tdrPK8
         w2C0FpLfsF0lnX3oH2qt967JhgEtGp/Z1Pgn4Hrg0bsnKf3Rp3Oou6DlB/QfmV6TbP7U
         f1dQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797263029; x=1797867829; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAYXbzKzAOoBWmM7HRn/4kVhKvX3XsNV/e07/T3+WRs=;
        b=TU3WhXAPtknwaPTf/gTUfg/6Vq/ft3D06Ntpwh8nLI+KeeG/c1YDsIvvos9CfxQXy6
         7l/6hN8q6bj44SgoSIdMQKewdzNHPWog7lRG5Hs+8KOEOfrMbOwvqIZbaoBFpC/iDwLp
         wsrh3X56eAaVKOQM2mfSAP9JsW2kCSc5bDVklvFuXXLKNkfFjTXtc6qedXXb2B/pajBE
         0xCMxcOMQr0uok3YcG4Hp6UnHJRt3mPSO4VQPPqHzRb98JOTRyTevbb8L54Et2V3wxde
         4WllrpXICQAFWobN3KRzfxYJRDdy8VAuAIFN8TttOJCBP/vrBXBZbRiIpzrpyUYuRWht
         JP7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263029; x=1797867829;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tAYXbzKzAOoBWmM7HRn/4kVhKvX3XsNV/e07/T3+WRs=;
        b=sxZgfD+F1dIiUp55G5AcKCacScuiGsiIX2xqDh4VBRdiKTWN8CLc8rOtHIL7SfjS7I
         2WJ72XAOpyBe9xfmZhaPdsrEbRMXwXnq8EhATuOGJTtwgVH0i6eO93lXFrNTczkCqKdQ
         CSiYlPlgEiJ/e58e95xkiEdjAcv+DnbT7FAvxWjKR1jeE8+nUHr3Ms+p+HeZ+5AFj4i5
         LyuWGP850/DNcwfS3Rg2zOdojdSX5A5KhHkT0R/S1KMSqGmyx/+ErbymtfeNDGyLrI6E
         LRrXfVy8IhyL5RUiU6RQmMFykUIBCRDn6kJ0hiHeMPP86mdsP954kClDkpuoSRvGOSSo
         IeUQ==
X-Forwarded-Encrypted: i=1; AL+hErGSPSc5gB7JnUpwH12gpSVNzE/IqFDYlB7cpN+cneU5ygLEk0ajkl698u3/P7+gdxVAu3djzSuRqXZgT68=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqIttTONY4FqRkm6pAfeZF+Jx4014q877YmeGmnY86W9KQsBIP
	69ol5OdkyKpyvrHjT7ADLI05xzPbkp65zLYj5LDBO9or0LeCReQ5ZWofZougx3nSIjupNaqFK8l
	cd6BWQM1tHEiDsUS7PHpsdbvGcV5ohyOH+hae9VGQbg==
X-Gm-Gg: AZFdTZcvG/5vYYL/BcJJnYVJr4QNTDgBvFGV31mIJ4srW5BU740bus2Pkwl8RsCd5lO
	6qboHMIGsDJiB/78N5cGGeNk9Fp0XV6TqaJXg/yQ/wBDeN0jNV+2dieiWSx5nb/qj9SQoBxlb/x
	GvHS2XwL9gcAtGbcPuX4HqxAc7AnUbgZ0CzntUGwGpMgEwoKkgBz7SkEkWKjIt5O3RByQaKUc6j
	f5xQ0NIRDGPj8mtGpMj/gkRxTjwumf4fY6u4Pxxl3zGH0vDnXk0MdicSpaT/Xx8M8mYZYb+P0c0
	Hkoxc5jTW7TV4CbZMJ5URKksxcuKIvJt0bqlpJ0JIGrGHf8xEI1Oi58gT35S3r/blziwRKEkTTA
	H+PTjzeKZwyhalYBGZZJl/Sq090nO880sQu5I6zSHR5/sEOMygxoUdMkVI/Zmc7wkReCDTg==
X-Received: by 2002:a17:907:6611:b0:c55:854c:3735 with SMTP id
 a640c23a62f3a-c55f3825b57mr410647866b.9.1797263029343; Mon, 14 Dec 2026
 07:43:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-8-vincent.guittot@linaro.org> <20261212062546.591-1-hdanton@sina.com>
In-Reply-To: <20261212062546.591-1-hdanton@sina.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 16:43:37 +0100
X-Gm-Features: Aa3M54qPGxEwPMZ5XBD743yyPwlZLsKjWEEYg9FLFR1D-lBIvgCLS1uFkUErMmg
Message-ID: <CAKfTPtAML8sm9FWhfaisT74yi_XHiVCJKsnAY-SSig+0HF0XvA@mail.gmail.com>
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting CPU
To: Hillf Danton <hdanton@sina.com>
Cc: kprateek.nayak@amd.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 07:26, Hillf Danton <hdanton@sina.com> wrote:
>
> On Fri, 11 Dec 2026 15:11:05 +0100 Vincent Guittot wrote:
> > Add a new level for selecting CPU when select_task_rq_fair() fails to find
> > an idle CPU. This last level compares the min slice to select a CPU where
> > the task could run 1st.
> > This helps a waking task to select a CPU where a longer slice runs
> > instead of one where a task with the same or shorter slice already runs.
> >
> What is missing is -- why is a CPU with longer slice is preferred.
> I failed to find the answer in the rest of the pacthset.

Task with shorter slice can cancel the slice protection of current and
preempt it whereas task with same or longer slice wait for the end of
the slice protection
