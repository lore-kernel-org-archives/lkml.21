Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617451;
	b=NfqaLJeY8OQxHM6wGh5I655BA1Of77myIJvi/blAfUcwkB6VCZfBYspVHJ9zagq2O8oJ
	 ZjG2FMypOK3/hw60DObqcYEhF/2mSDNyFroWnQ1sfRqfp1ps9vW858hjTaoY20dSlNURl
	 BK35ZuIG0wZEiqt+T6h9lM+iQnDxvZ0AlR9kEBlJAyaSV5NktmoGyhrvw0QwthIuMprOP
	 DxYx+r9Nq3LlDGNfTuRza5Sz4ptuM4/O1Ydufdsn4aS4wJ6zebdkv3UDJZM4ExyABru6U
	 h8bBiVouwAilYlHv8IvdaulNeimwd7vIahpyN+ce0gkiVORp+Q6itCvBJeDQsnxkeRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GS9hCuZYj42ktKqkQvKUwIBXW003yZEpQ4YeHjDFvJ8=;
	b=i7WhVATVR4MZ0pAEk06CESMJtn1EWI7y3YsudnIH1/xM305Oga/ktvdLiPWD85ot3zi2
	 thNr1Bst1+xo86Wzw2uMxqvgkieok+4Az06EuLabbTmLlU6YoFIIoXXAXKM6sv9u6mNfW
	 dqJjNh6EEgeuN06odIj3tAKw5PK/TcXZeCcaxWI46Fc0WDm/xzYUGQD6XEzUp/a9/QTu9
	 0FyBcTT56T3xeRtAykWWwAIySPVVOvi0Un3acJ/HHJ2t+kUjRQll4uyrdUOIv3zXJ4iVm
	 DhcEtCekM1oaGbhdyBGjIgBPw2IePIv1roUwSa+E2umwoKsw/VDva/tjmHOTCa5u9ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kiN9aYH5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D93D606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D93D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kiN9aYH5
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67db0791748so2938523d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:24:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796617450; cv=none;
        d=google.com; s=arc-20260327;
        b=cSjjixLWbzf0VHRumbzB/hS+AMVCOcVra82/1dXqtIXob6Fb1tngP8s0J66LpvxGdo
         8csufE1wXi/ezlQgj/DJ1btaQr8glqg4wl84NUGq7jsbVLU+NbXBBWVTQnceRnEMuxTO
         u7j2bbzfijzEPAAQwc3Kqvk41HQgqWe2K8F7vWgF6ytVmFc625jZQ2yxI3fy14Ams3vC
         4J31DF/Gc2mSL5hKL185yS5yN14haRB6TLVrykHe6Z/BZSwHNZNztDTTBd0c2yV2eCe4
         yfGOybVfuyBWLO+QCqpCop0hvyjT1hgVi9aQk3GXoZzwZrgroVFj2FATl771QYRf/X/7
         HP4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GS9hCuZYj42ktKqkQvKUwIBXW003yZEpQ4YeHjDFvJ8=;
        fh=VGt6mkEaBFjoY5W7fM1+G1TyHkGg5cq+s39/Ce0dImg=;
        b=gkyDQodPcdUyIv5enpPeEqVyHvWjTnLr+wXtUlwpkngQyWb7qqfvyv9Y8TwhvGE+uW
         /+vzh2f81LVAX+dp2+aKduI35fc/M0zWthUCQxAmi/tVGVsMVr1ehPzZ8f4IbjNtfa5m
         xevc8bvwNd+WANo00X62mLX0/TmeQyIu62x+rC5uZ0R7XVhxzHjSvbCxYyk6/VxGzHoS
         O5TGuiByvh8PUBr5EbHlwdTw1ycwaAnb9pc4zhiaRs/v65qc6y6Jl/ip8Xp7iFdyUMXZ
         uFOniymFX409mR/mupGNqhYMp/q97p7QihUOmdFqP6NLhUhWbxip3vMljnTO62k0T7UZ
         6BlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796617450; x=1797222250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GS9hCuZYj42ktKqkQvKUwIBXW003yZEpQ4YeHjDFvJ8=;
        b=kiN9aYH5TcFgwARR1cVplILPJq6PFwGF3mQDAnlAgwHt7F7B5K0QhFVyVJTIdRpwAt
         NMdty2ZwZivOcQYAbprjRk5J1ELsZb0OZmCU5eRo2PdUW5RMq5nsZ4BAVAjfu4OiVavQ
         GWLrf77hIb0KaZNtbWb4opaJcjbiGOPpjrC1U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617450; x=1797222250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GS9hCuZYj42ktKqkQvKUwIBXW003yZEpQ4YeHjDFvJ8=;
        b=MGVbj1zoIgV/S5Ax6Iv4KEhKyITF1ymWwLgF8TXFKNHwm6J+TqbnOwhgTT4zFuuiT9
         SXzlwZu8KJICtqlrJyFwAdEZfBbOkR515fybc6sGrFdMZzaogI5Phg+R9tDHeGPsWxDz
         Jv+GemVtcUPFNU+iaPFGDaNGkcEv8Sd8d6sKmTyLsFv4+eG0YyfWkjQdWlizCQA5ePzB
         OdkSA7NPZS5vqkW9Z9/jXEGc6OTxRypBUrS9Yz1Nrw1mqiFXBQ0GYkM1OJopS7Og4hsQ
         8K06G1N7SvzkjsmnTQXevfCdabays8bhaxVYLLZu9NfjstSLM1wOcUOAk29KVTQzcZYu
         AnUA==
X-Forwarded-Encrypted: i=1; AL+hErFxtk5G/K+oygN/lC0lC/6D7HKqLZ+BlnZFZOb0HMP7VI1pmnWoyREi78lN2VNPeJ9j3tFf5NqhKV0/qQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk7bK5SVWPQAS7ZWq7be7HJw25WB21NvN9vy29bdLxioEDTmHa
	/KSlluVdoPKTNML2TZ3Tm634ryXhheZwt/JqeYM23mMI/2mf/4pcny7nV1rybLl9CeM7cuZvpDZ
	4gfvJIMNU9JI84fKtMq/gKDZ26Ob2KnLIqT6ApGNc
X-Gm-Gg: AZFdTZclfHxlVri8Q2xU2XdAFp9SZiz5ZmjwUIKWRKZw7TMDQsNPlTXTwX+7BirR0/D
	Y3dRxT/m7QqHd97dkREf+i5EPcddM4AvKwoORBvjvwDIPA7/7SyOIT9pfEddVMYa9r6PgefSK5D
	r/KS+Kk3ooNNhdQPPPplJAPrb8ELmx+9ZhqDStVd9AsGRRMwDKN4XYx14LQVkg5vvUZRMnMkl5K
	eZPsBvqAe6plnoMeOeQaLxs9b6UVKtSu9JY8aHaJHmsM/RRRzn7Z/Q1eG2sgIXV4R8Gobo0JWJS
	XX9aPTT/EVXov0x1FUhD9GhJCUxg7DUx+oDTsPnLE2b4xdLvAd8ErOyB3vUKet3c8RnRA3vWsxb
	oBVCKnmWAy9zqwb0Skc3igy/4dP7lo2uTU1eN
X-Received: by 2002:a05:690e:4006:b0:67d:ab26:f8d9 with SMTP id
 956f58d0204a3-67f72411eacmr4688611d50.56.1796617450218; Sun, 06 Dec 2026
 20:24:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-gl9763e-lpm-ordering-v2-1-85e6bfac7f62@chromium.org>
 <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCNRWm6RTmAF3Hj319ri1Sg_pnoHku_BTzEZwiz9SBr6qA@mail.gmail.com> <TYZPR01MB426037CC656711F45A2818EED7572@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
In-Reply-To: <TYZPR01MB426037CC656711F45A2818EED7572@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
From: Athira Palliprath <palliprath@chromium.org>
Date: Mon, 7 Dec 2026 09:53:57 +0530
X-Gm-Features: Aa3M54prCGcuXtMGXA71XnIpFmMtyJljYEnmINFIIhNtRZGSsFktP2xcJTUDegM
Message-ID: <CAMdUbCPA4uk-ZyRGaKJZwLvpBtpJEdjkYZD0qwUF7EPTci8D=Q@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
To: =?UTF-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?= <Ben.Chuang@genesyslogic.com.tw>
Cc: Adrian Hunter <adrian.hunter@intel.com>, 
	=?UTF-8?B?U2VhbkhZQ2hlblvpmbPlrqPku7Bd?= <SeanHY.Chen@genesyslogic.com.tw>, 
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, Sven van Ashbrook <svenva@chromium.org>, 
	Tomasz Figa <tfiga@chromium.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Seth Coulter <seth.coulter5@gmail.com>, 
	Ulf Hansson <ulfh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ben,

Thanks a lot for the review and for pointing out PCIE_GLI_9763E_MB (0x888)!

On Mon, Dec 7, 2026 at 8:54 AM BenChuang[=E8=8E=8A=E6=99=BA=E9=87=8F]
<Ben.Chuang@genesyslogic.com.tw> wrote:
> One more thing: I think mailbox register 0x888
> (PCIE_GLI_9763E_MB) may also need to be restored when resuming from
> D3cold.
>
> Other than that, I have nothing else to add.

Since the driver currently only reads PCIE_GLI_9763E_MB during
gli_probe_slot_gl9763e() (to check CMDQ_OFF / ERP_ON) and does not cache
any per-slot saved register state yet, would it be okay to handle saving
and restoring 0x888 in a separate follow-up patch on top of this one?

To make sure I implement the follow-up safely, could you confirm:
1. Should the driver cache the value of 0x888 read during probe and write
   it back inside the GLI_9763E_VHS_REV_W window on resume?
2. Is writing the saved 0x888 value back on a D3hot resume (where power
   was not lost) safe, or does 0x888 contain any write-1-to-clear /
   action-trigger bits?

Also, if you're happy with v2 as-is, would you be okay with adding your
Reviewed-by or Acked-by tag?

Best regards,
Athira
