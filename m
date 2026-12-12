Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797075153;
	b=qMh8LMbCKg4KtX07K9Qxy9BdtR5cKLPj3gz+aGuPs95gqZjBDLJkE4PeWFxcTb2fgU7q
	 HrtEdnCcmg34NGQXa5LrlQQOrULMNENSm4ILgP/gr/GKKPzDl4sq2CCJWpWhdlY4hfdzf
	 JxUq8mItdL9scB/gNSoTblXVkR6pFsRD0wu5sTnGUKb9aHTXod26cXw9ihHE7AnsdsiJ/
	 +9l/UuyZWTlNqI1YQjNAjb6LH2TwfPxciZCVkUIFi/mxesqAo2GKFRd0EhIAuOdz1tIk6
	 ZRlF1ZuV5QhzdlMc3EwmnrckyjMKjX8Vs/i8fuYSsjtCiklnQPwJzWYLiy4UsfivZ5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
	b=xZw0GwuVmiDK+FtEJb4chS4cSg0xp8uo625+bunIIJOMwFr/Oa2UQgISg6BuEnTW9/NU
	 QFGea+fyTMDXLseLRq9VOEWog6jCiAVosdgWQcuoTrQofLxBhUnoE+Knx8OV4Nb5GFDzN
	 yKmOLR27VqCnor1WrT+EQFsra902iOlMyNGGYT8JVkuO7tnitmA+KJjm5cLvjvA06nGu9
	 jKLJReR9wqtExbgM4AlhdhLMfLkkrv4/0DJvPKRTe0uQR96uvASQTguNPKrb4oOQvHnJp
	 FDJe/CR7FB8KXmLx6hhjR5Sw5L9beZXoYz56oAhysA6xk5eB2Vxm9uNqYsf/xBS+6XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AlmQGMMl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3338606A33E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3338606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AlmQGMMl
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso1259187e87.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:32:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797075151; cv=none;
        d=google.com; s=arc-20260327;
        b=ripToQFKHt39zVIxWDp+eOiLXhGeZcrhcHVeLpefZF+WWVwZk+Igfl0vxBivK/9kVF
         zs4sBepUSL6K/nPQdpQoM2HCzILROp8NJVVDIyPBdbwdPApv6tjnnjrzAGw1i4eNmPMG
         iYJPQEtkWEUIuavSlmQ2h8x/pxmvLFBTCgmkaAWhELY/rDwH3LuMzIZZWPmH9r4/+4u7
         eOAJWl61ZzXV34X2kEUKa+uYHkZwQGzV77ZJE58Uu8EhJJ2E2A044nD9s3lxRrqhfVMF
         9+MmV8V02Go77Y4Qvo6KdwM1jdnQbvRlb8auOSG/DB0wR4FsaVp8h07LKmPEONtciaef
         7PtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
        fh=l+D0P6qC1a584q4OWVv7+eKcvh8RaASW2qNKejsM7v8=;
        b=r/F0gmDPqikt0qC/4QXLP8NsqNp7GmX5gkhNQctA0AxPENXH/P8rCQEWtROOGpncHk
         XpQIVxlV3hd9W6SW8td8sylrLb0rpkZTGyqkrnMtb+jrvmCcKmee21zxPkpgmogQnyAZ
         KLdlS3n+/bxMu47D1Qw7uTQZrpGSFE8iP53pClJN/HRo5m6HQFdf+kAIi4rTiw9hlkKg
         LIWOUoVVnqqnvybhlH0d7iM8no9KvLkFP4qNVUjPYoICPUzGxMY3+ZlOe95+JBXnxO1X
         2zIoe1uHfOW8WVSAvvczQ0sHMzmNWS9FEyrUdJNyZ0SsqF7JKb+5xI13QL2KwqYs80uy
         x+rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797075151; x=1797679951; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
        b=AlmQGMMlv/+XSM7AdDsMuRcf/7kNyV0g9DWqBm+2ksXXC4HF4P4NzQH/u4Jplpo2pf
         Vc+XRvXsDBIc03Fku82n7BAOmS7OoC2ECc1yBLAqlzYOLxJNDh5zED1iKCKMqSOZBgJu
         Wkqr/Ol4JayeQ4BT2kdT1eRNLPFuaTwyDSMSqUBvIV2SyDxtNcZp1ZqrxuadIZ5AAB/n
         KC6rlQOz6H/L4PqvpXYti1hraqTaUYvWLG0zTNglZEdCIrSEEN77hnEUtHP0yoozOUDq
         xtgNJ25uO23vPazqYKMKHPkqtcSnQ88dKfKP2vyBVn6qEp67ElPXmTYbN1mMj1umgnfq
         /Gjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797075151; x=1797679951;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
        b=bFPH1vhf7mcCtTGVX3M+r7jWl5aO2qQkhJK7c0SSPGK3pGrnmK4+Tmw4WkEUpSfG5j
         Zy4cV/3gKGoLtKEDcBJUUBvlBxmItRtEFrUs7hXVu8xlB8D2bhI5LsHRqUB9KKzsoKsw
         y2FqEgQYIymU2VNc22+UgbCBZjS1iMGNeOxyecawOv1jC+Wu5Up+VMvI1jrf0ySQ20GS
         Mp33s1kZo1/9X7JvhXgTYFiVPT9qbJEG+0oUs9IMH4kg8Y7+C33TEx2MWplMtVwhRMOP
         qZtx0gDkp/M9kslTxyz728mLYs5gZez5usOKNaV0nqdAyGujV0dvvFV/s+wQYuos61e4
         KrXw==
X-Forwarded-Encrypted: i=1; AL+hErEikGO2opwhZvm5ICFWeXGzfTXH9a3q+m3NfPddaw+LRW7XhS0C5LgNfWRCvJxHQI80m65xFgyR5zdIo7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGyAJWVOmBLdB67z0cgbYxHVIg7sXS0YYCbwjuQ+iM6vxcioGu
	NbKVzzKIjXzpH4demn1Ktyv9RW2kC3KMl0qYFbMF8Q+3pRR8ZoCKZIgZ50BQJioodiQ2IlEWk20
	VSxmCqoQcSzPMaCOX8c2EyA9MNgHxCSY=
X-Gm-Gg: AZFdTZciXa3pDOxGuVpzGe7aN30xkP6PR0dRE1jAVOU9Ad7UE71GOamR7UydSN2YKBN
	tsDIOFk4oCspkdKPrs4aigZyaFn4X9JR7aYjgxy9tjkLt0+0ARh/W2HFzGhZma1Ib/Gmx3anruc
	Eq/VcIym1JAvo/0NKIQInT8VWvHHsp6RabdhO8kTLoErEY9MjcuzjzZ68CB4B3kiS+etK0MffU2
	KniXobhx+NZDSwKPXQw3sO+vpGsS3aVxzMp0WMmazWukz9j3pI4+kMPm32FGGwpafcDgZwnBSHK
	EPiBxUhCn0FULHEaId64mw81zQl3dqQ45GRCOuJgBuCFnyO63kvbk1JhUe+pV7bKosXUp3Ihe6u
	N2aHZ7YIrNR+ZI+OIIvC3274Wjrkza2fyKtYwVC4DF1OIOjvgzWLeOsx8fEOM
X-Received: by 2002:a05:6512:32d5:b0:5bf:e241:cd4f with SMTP id
 2adb3069b0e04-5c51891fad8mr161723e87.32.1797075150836; Sat, 12 Dec 2026
 03:32:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com> <9450dd2a-f4ac-40fe-a0f4-87d4da19cc36@gmail.com>
In-Reply-To: <9450dd2a-f4ac-40fe-a0f4-87d4da19cc36@gmail.com>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sat, 12 Dec 2026 08:31:52 -0300
X-Gm-Features: Aa3M54qe3Ji1QsEo6Y5hsMRg5kB7vJrIHbjO-G4U0bVcYZCxYn8OdmysA5ZYT_8
Message-ID: <CANxzQdEG89aeO4G-K7hvKsJ5YOhy8mK8g3epfF95N9ypG93fOw@mail.gmail.com>
Subject: Re: [PATCH 1/2] remoteproc: qcom: pas: Vote the SDM660 ADSP's power
 domain while it boots
To: Nickolay Goppen <goppennick2004@gmail.com>
Cc: devnull+fabricioakio.gmail.com@kernel.org, abelvesa@kernel.org, 
	alexeymin@minlexx.ru, andersson@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, konradybcio@kernel.org, krzk+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-remoteproc@vger.kernel.org, lumag@kernel.org, martin.botka1@gmail.com, 
	mathieu.poirier@linaro.org, robh@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 10:44:58AM +0300, Nickolay Goppen wrote:
> I've already added this in my series
> https://lore.kernel.org/linux-arm-msm/20261114-qcom-sdm660-rproc-pmdomain-v1-0-980f956e5154@mainlining.org/T/#m854e5af51a0bfede1a27aae53b9fcdbd1d982682

Sorry, I missed your series. Your patch 1 is the same change and was
sent first, so it should be the one applied; mine can be dropped.

Patch 2 of this series is still needed on top of it: with the driver
voting the node's current RPMPD_VDDCX, the ADSP on my SDM630 phone
still times out on a start after a stop. It starts with RPMPD_SSCCX.

Thanks,
Fabricio
