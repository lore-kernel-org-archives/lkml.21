Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285620;
	b=Dep4Bf4kFU3FK73Po2S2ypuOQd7mJy603sDW9Ra+rPuDlUKLXaNMpXmGwlP86jiXXrG3
	 gO3T8lXwpWnVGRRP5dZqsui/ZBxcyQ8u+OhZZCCDjEkCrwWcWnKdeAgehKtwAEgGimR7/
	 Mk7zsSjJWCckgzg1Ys+hTTyxaq7dRJLrQj8TSBA9yFi8qwAIAWkuyqqVZ4fQWVmSjH919
	 WLpmh89Ld5t/aJtGjIRX+4Wt9uyGGqj6f8nvZ9cXGnNcV2TJk/yNGvz2pBFzSTroispEU
	 Z41DvYhwK613c53TYe9rJ4BC/hb0s2vjcKuphUyH6wIv1AyDrUD0k5fAj7SgeX+g4Jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RnwO+ECCigZXGZ2sGJLHdX2r/ufMntbv6pCYqAB/BHE=;
	b=EA5AW2SK/pA6NYDwpTreXqmoJcsyFFtVfwThlbW7nx33EC6LAk6Zs8j3QnIYzoegyhVr
	 PMyQR3eKpvuons4lapt4WBftBJBnqYqxawkV56L8gkd7Z60LeSubBDoe/iXeFKAA61WHH
	 jxlXeuE2DqFXI89Pk8wCRDPNwEqX4NInDr+9zfnXHdS/hi0KHrPoHfiNy7W2dKw9Aei+j
	 phLtly7rbex6Kv5c8JWotxnIFG9024VtOQD1xwqDiPL4Ma175ABX3a4CmwPf9X52MuosI
	 UJekuyjCd3xScmPe4olQH+esOVNrAgyCyINXleAu8MfR5F0Q5ZPzH+eNO0DTZD2hNXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FKo/BNip";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E714606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E714606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKo/BNip
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so1461801fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:00:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285619; cv=none;
        d=google.com; s=arc-20260327;
        b=V1kvgorRTh8D4sUiQlcc7giBM2Ooijl5hFtg2toQ0YuHI+T/503rH30aJU7R+RlZWg
         gaeMUbQRegJfhoUCFH2mvXoPQrWL1eqrQveOxO6A3smOcg8+F8BL/P3SuQySEjCYAXn3
         WQ37j8G828QWB/LUhkf7t6BODseuCHPKd04kmVMckbbM0rYoH1K37FFd+xY9BPqYksvM
         3AS94c8rIKwd2fOexcLeTHvgY7Q0/RDspEW5+rYf5aO2Uc2++Su0WlAUnbwKyB+9QOfY
         Ga1mrlahDtlEEwYK6pNvzjobeTDu51PG9zMbfIuFHDDILEGI8Y3dg1lOXDGu30v/g6Xj
         KSqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RnwO+ECCigZXGZ2sGJLHdX2r/ufMntbv6pCYqAB/BHE=;
        fh=cV9OCe2mhrgGiOTRxBNNA8Y5zJr0oJbt28sshqgovcg=;
        b=adqTivErwwtB4vNnDD12uDz594cL5HRU3mAdl+anN+aXlW3B5AstC0lpdZ9Hh/ZRbh
         qWPIWjdwugctIR9s2HNNYHdQqhz6gOWOcvz6UnH7nWq0qg/EW11NQ8LodDOT7uwfOpTu
         KOg52wXPTn/bFKw3qru7LvqJ/ID1L43MVPK8x4va4WzqVugc2GFfqW27dgTfXk2cosBK
         iRGzm1911myfk6UbeXF8AQBpLbNOlN8leWIXNCuQfOavluMRywVFGcA5X+loc9zrpkbZ
         WFIIjgiZPH/Vh5ueS3dzRbsOn/iPQ+pK7eQ4407q+r9TTJY2wRtqkbarQxL83MdBoULK
         v/Eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285619; x=1797890419; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RnwO+ECCigZXGZ2sGJLHdX2r/ufMntbv6pCYqAB/BHE=;
        b=FKo/BNipuSqUW9LMD9xDFUuXdF2eVTmhadXOkpbxfG2s/FpC9rNE4mWuIpCnUcH6Ur
         L2chWWtqnezGai0BdBSE6BH95QWs4IQGDIOUvOkFI0O+4zLk78L1XgHRp5yWPMkoTAUA
         6cxHGRNFWH13DULkwdD4fF9UenNvSJWYRxkYz0VbOwVtMukap/0uzI5A9V0S+POscxrx
         7pq4CIMIT/a8TrdRTMCudtW3BFPSC22VLgS0yJclQoc5rYW49PMRYwj5rJChhCvZIhrv
         HTWDoMWZDRHmvIVT4J93msAEW2M9dIDkcFCaL9JwDFap2ZdTa0qan/mLaaJ6KU01EIcv
         g8hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285619; x=1797890419;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RnwO+ECCigZXGZ2sGJLHdX2r/ufMntbv6pCYqAB/BHE=;
        b=p9ppZonhS86BvNBXv4IALu9eERLYPyk6aIG2ZO6GSz3ISQjyCPdRXWSwqdrhn4+xKm
         /lfKi81sGn38Zkc4E/7JHqtMvbEgjgRMJ24AY0JtpVz1pyuJ9yVodCmfM9eHS48kiHtZ
         WUa5bVrfqr4oOJ8f+zn0BXsf5t3Bfj/BsV7nJzrwFiCnlBay8tMB1qmAoykxyWRWsr3E
         47ITTgfQ5TNFGKh1yPj4epiCgR5OV7FM/4qpV6kFkF8gsga0eVkBb58HnGTVY5L245Ni
         sSmRsMAYPbd19rimJlh7sc13dWqYux00ZYBebga1GMfqi782Q7ImjTqW19KYb/hHcxKF
         mPEg==
X-Forwarded-Encrypted: i=1; AL+hErFQvfruJ8rLFOhYvxHwhBkkDIyJXkRda7UrOz2wBySGhMWxeFl6Mt1Fw1PdKDHSslpANCS0G6InJQJtJ+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaHSZiZVBPEXNQcooYp/QlmTo2Z9JcxcBhuQg5xCQLVscfuW/o
	okHVxHdTpn0cjwerxTUzvsLavvq6/5Jgh4hXwXVhETRdVYv/pNvqpiJSs58u2PTNfjjYKstyqnZ
	m498cuqu5PeR6UUDUqTlta0MLTV18hZU=
X-Gm-Gg: AZFdTZfe4tQVNaIrVc3AdwdlvOclnYAMnHXcKonQq1UhHCSAzdd2coYKR3SkI3BGsNB
	rF2FNkXUwDkFyNKzF49hjlV7pYdlx+LQoePhiWlsdPmoSV1nneT+B+StcaXSaeZX4KmyKcUvP/D
	a8GBD5u2pLAM2NbYApHspzBa1yrMHOfhsyM7zJ9M00mDT8jrNsW5DGBh54/if6y0/tPsRks2ZbQ
	T3HJPjDohQyYNmhXrPaKSBHGAQEI+kHfXfklMj+Bqn/f6NnvXP/nXnrGAralJ82lnimpgWVwK9M
	vtA7sOUe4pgR3BQ/W6Guqz3C1JRBUmJJ5TjN/5wF8H5574MQ7ZcLIMelAIBOn0yIi/9HLgrsKDe
	opD/vv/tAYxBueJag8iyP0Qr1shqZ+T0fYB2YDLN0Rsd8RKmLjfoMSRTZOQuPh9djIdx7sQbycH
	Xbu7ti3T3bsi3WQt6i0ePg+Pd5Z5LrL/ecAu+DT6eOHl03HPZWBVugJdti+0Kjwbn7BXFrEftQq
	w==
X-Received: by 2002:a05:651c:a147:b0:3b0:277b:562f with SMTP id
 38308e7fff4ca-3b875e1ab57mr1360441fa.24.1797285618556; Mon, 14 Dec 2026
 14:00:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com> <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
 <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com> <89cbc3c0-d507-4f95-b83e-907c734e8640@ieee.org>
In-Reply-To: <89cbc3c0-d507-4f95-b83e-907c734e8640@ieee.org>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 23:00:05 +0100
X-Gm-Features: Aa3M54qzBuS2mfzIQAi-wcaiIMR_baRnWzV8c4HI-rLqoBhHdcixKe864wyB1T0
Message-ID: <CAPcTEm_3ZMrJidpT1BdZepZTcwA5Pn7XNu9nnqUd2jJr_cpMjw@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: Alex Elder <elder@ieee.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 8:51 AM, Alex Elder wrote:
> Shouldn't both of those regions be carved out of the adsp_mem region somehow?

Hi Alex,

I don't have a Primus board, so I can't tell how its ADSP firmware
uses that range. Given Konrad's note that gpu_mem shouldn't be deleted
there either, it looks more like Primus' adsp_mem is simply too large
than that the ADSP really uses those regions.

On the policy question, I don't know of a written rule; keeping the
regions defined so nothing else ends up there is the usual reasoning,
as you say. So unless Konrad prefers otherwise, I'll leave
sc8180x-primus.dts out of v5 and keep ipa_fw_mem defined in
sc8180x.dtsi.

Thanks,
Robert
