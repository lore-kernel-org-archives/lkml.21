Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795908677;
	b=pYjXSBXw2ECeZiwMUYnCY7fzRGkugHiDske1DRBph0NyIbdSHw7QhL2pibTR/NuFO14L
	 RWHNvJyasRCgIU48WnD13AOtfPzg/Eb6SNbHWXA8veupSi0X0tnPLNHT/MazCGcduTE6c
	 YwtToQhjeD2qT83MqugftFGlm3Siow26kgYYbR0vESam/whdpVSUe8EIHxv/LRKFo+vos
	 VDD6SEKzaXpa1ikHIEjBLMPN72yup3ZnGA0O3iPq88Ydi1y8HoLaeId7Vw5Kba08YW6PU
	 wPHEv5HoufGb6dUTsaV41qDOh9BWT8wEJN8sR85XSUs5bUaBvgglx8hslscPAMypD5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qYId0W8cWtMP6IBRg3GuPb0sSev8YJQm59+zFuEdmL0=;
	b=Uk6LM+WZSA0foo8yKP/2O9r4pdrjCHH24TaFYi4wCvV6i8VwLhmNmQFdUyYBT8dm8qne
	 mIUe8CeW0GkPBIwrE1uk01iKxelUVHw+wJZuXg4PcCY3x0/bV1LB7OGV18HQGcmauxac5
	 5pLi3hMsmFhCMqnYHAlEGpb4lNXkx5XhGnLeuZZ0ucLtDcGPG7/IoogpDDryLCK1dny6B
	 RBd6cOESGKbbbrSroEzE6efK8yH9o4lhCix2zt9ntzog839gx2NpgSGVwn/3we5Gp7gOF
	 teEsYVQlJ20nXNocFxpRTm3Bbc8RJmR3UkaLjNXP+d9AhVSnPsFHblckW4UY4yXqdUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjusWCDw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48E2606A323
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48E2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjusWCDw
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso12107462eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:31:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795908675; cv=none;
        d=google.com; s=arc-20260327;
        b=NBECgVFCN5S7fj0moGA+TuQUx9O9+RId5DxIKpJyf7TDz/a/XjjoT/9IpfAPHP/V69
         CUZXZ7w5Uz1pLNJX9J2mcrAPcZ3bmhdltV7szpe63yVaUJNGSgOG9CqSHMuAHObk5NLy
         6rM8QtysXQgqDbpL1kEyT3xUpA8QtgClldE/WMZmom01EIlag2JMKU5Wp28UU6n1yHAF
         jyKjk4xADW6o16ikKQ9IxEV1xexImbSgZJWS3zhlTXCCLgsVKaoaQiqHkg0f2d99yDNQ
         grduaXSr/1DWMKYCcacW1jlsNNwGiCSXpXatYbt+WBOt565Mh3p1KU44J3fSRf5Mq0uz
         GzcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qYId0W8cWtMP6IBRg3GuPb0sSev8YJQm59+zFuEdmL0=;
        fh=6ajrvNwzXJNtq/fVLBJlz3n3CSV/OPyoSf85ggQJheo=;
        b=Bjab06/Ac8biiyhzhlhumA2f2klEPx6IMRHcsFROzQn1EvdrqOTxz/5LDp+38i0iZS
         qFvDJSW5Rfv2LHiR2ozUNIKtsllwUlIRlmw0TdhHaV7REIc5qFmBtloR1Zpkh5ZYP2EG
         arkKe5BGvqkNu1Ou+IvUe4kJzPoKiagzc2qUwL8Io+iAXIfnHuamAvjN4dKt2W799POQ
         7xgvQu39tkY73GAGjIZOpAuJWgDNfBswIv6n5+FxddftDm+zJ00nkFWys0MtVqer78Mq
         S5iW/ftHx1H8s6DipHeieEsyvj1aS8mXW5XMmbIm3vuxFqKrronZI2XnF2JGpsVO8sVU
         S03A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908675; x=1796513475; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qYId0W8cWtMP6IBRg3GuPb0sSev8YJQm59+zFuEdmL0=;
        b=pjusWCDwUpMj/ORR+3XlQ6K1Nr7gvYiMTBQRgaSPCp1D8/+UpK5b8oWdnx9iqRT5XR
         HEb583xfM0L6wXsYy8zohEWTU0f9D2XAFaChbJw7rZupvnBkTpOvmdNzHTv+29uJpXpc
         92oRztJr5JLLDvCiO6DvIYPO9QbJH7ZIr5ou4gRtG/MrdTA279Jmuk/rL5iOL40qS+zL
         JiGwDqrfzu4sDplpoGxZsN6wu/14zCcnluE/GW+cRGD6uzU7deWydhLwqK+bmwuqsf5x
         rtp93mM7YmJnl92f1APEHDV99G3xUTIfM/b9CH7AycOrCNMjMW39c91m+owi1Zxvr+/z
         uO8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908675; x=1796513475;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qYId0W8cWtMP6IBRg3GuPb0sSev8YJQm59+zFuEdmL0=;
        b=mYeIZXIPpIpGPCHzVMWRjqrFI9bUXFisrjV8NspxHYFYorGp+ihzWqNJE/QLAHFPPX
         yQJk64bedgUAKMEJGUivqLKgrVW9+HAxm52ndPhjAm9ADLzZmuyn1HbhjaR5A4xr+HKN
         N+yFZzKJSQ4aOhAyArFBUcjKeS0xbpjONja+6V1yDXanapiKDsNdyY6CZj1yR5uchdn0
         Z3qD7aHmOV6Q2KuZEwnOJEVgSJ3CtnkAmYXj1m7EOGwdT9KA5b0chgOKfhXNaDJTsSK5
         YN+3ZXYICUZQa0jhX/BH3zfk5sxg0x+1gsKJYXzKvXH0v0StfIQY7g3yZpyElT9211IY
         WT1g==
X-Forwarded-Encrypted: i=1; AL+hErGm7GAcitqFiZvCxjzuibfmHsL2BwGP0tRCPYNdODzIl1e8VGrOWGiU4SGWskY6X0E2dpCCAgICRfbWJzA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DJewlxl1fSRrPvCXii4eV0uyObtSiq9Z0cCJfRxd/iKlpTp0E
	IaLd+UkrzslUbZPEr1oMF6azJU+WZqhZmIV0iicr7AdLLKf2LlLnqtuvR2Fh2DIXDnOHoCqVVaD
	jnlv47OxCemEFUJQ69cmcb6cykjpbPBYXSlzoxO/LtQ==
X-Gm-Gg: AZFdTZc615CtU1kJmLiVTd/tVwGJgg1poYBKog1Rq+nT82gJQGsdPTBKFCMyDSruPN6
	5YcP9/rDd58u8T3cI3Vee1hAiT9BoOnAN0y9F3hFoWrSUdhHmP2PxktwNPYRlWfXAFdsXXeL8NW
	tt3cBKSVr3Kseog48D2Zs8vs3I5BFL4U9IgXO1lqJKVPwL0+0maDIN9/gQwJFmF1pnIGYAxo5rS
	X4l66W5oxHTJ3nxpOtvJYAv6034nPIjJQ+1/WFTplLaRoi8/0fM6XM+flNYxcDdM6fLBMwm+QJQ
	pIBSDgelCFS22vtq2GFI97EVeg6yHXSxjHIrpeN4e9eLYdCgSkagZQ7FzRei93LlLgJ37tr3ALr
	tQTDPR8/lZC2zIiSdBcHVhmmphW0xD2+IVq50v8ueCMcrUN4HNkOIZ4tN0XJep2P9m5uQvg==
X-Received: by 2002:a05:7022:130d:b0:136:c443:80e5 with SMTP id
 a92af1059eb24-1b5568a15b7mr24597943c88.6.1795908675457; Sat, 28 Nov 2026
 15:31:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-btrfs-scrub-write-error-revalidated-v1-1-be9f21eede17@gmail.com>
 <fb362e93-183f-439c-b06b-3769b255ff67@gmx.com>
In-Reply-To: <fb362e93-183f-439c-b06b-3769b255ff67@gmx.com>
From: Wesley Atwell <atwellwea@gmail.com>
Date: Sat, 28 Nov 2026 16:31:04 -0700
X-Gm-Features: Aa3M54qARp6s4cCodxot2G2qLjvfpblr61iAZi6aCwIWsUtVCR-HvlbTkReFTVA
Message-ID: <CAN=sVvygS0ckTy2OgCZ-txn7qtzWiVna_Wde4q9Gfx3OrTHVmQ@mail.gmail.com>
Subject: Re: [PATCH] btrfs: count failed RAID1 scrub repair writes as uncorrectable
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Qu,

Thanks for reviewing the patch and putting together your subsequent
two-patch series.

Moving the reset into scrub_stripe_reset_bitmaps() is a cleaner
approach, and I appreciate the additional handling of read-only
scrub. Your feedback regarding the unnecessary locking is also
helpful, and I will incorporate it into future contributions.

The AI disclosure and verification details were included in good
faith to follow the kernel's published guidelines:

https://docs.kernel.org/process/generated-content.html
https://docs.kernel.org/process/coding-assistants.html

I recognize that this information could have been presented more
concisely, and I will improve that going forward while maintaining
the transparency encouraged by the documentation.

I welcome technical criticism and recognize that I have more to
learn. I would, however, appreciate keeping future discussions
focused on the technical merits of the contribution rather than
assumptions about my knowledge or abilities.

Ultimately, my objective was to identify genuine defects and
contribute toward improving the kernel. I am glad that the
investigation uncovered two real issues and that your series
addresses both of them.

I have no objection to a better implementation replacing mine.
Getting the defects corrected is more important to me than whose
implementation is ultimately merged.

Since your series addresses both findings, I do not intend to
submit a competing revision.

Thank you for taking the time to address these issues.

Regards,
Wesley
