Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796326325;
	b=bsyj9Zsf82bIEjOzyQeTF+OZ5q+HfrYTlUCSd89lCH9rmXDAMp4fkT32ew6ealqhgCME
	 8dkdbGZKXLSz4vPfPD/Bp11J9LmBDhDhRF70ymDoXAncjBE9j4wfBfV1mGmg5S0NJNLb1
	 t0NVSxHcRNfe9AMwg/+REf9NrqkJH+VAV0xaTFZRQyOpUpRUIptmLSD02OGoL4/QgTkZh
	 Ug9eO1QWcLh2XiormleoS9ZQT+h6yJF4yRwh2r/zl5q3hi5M/zPYe2L0yh2sfWrXZybhQ
	 xpmJvTCBJ0eJ8xJEp/MI9m5Dy6H0XnVNzyhQiddrP6BxZO8kjEMyztG8Jyp7S9Kynfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3ktZY1ExqNVFmr13auIu5KsQSldtkcf+vWoi1TR+zpY=;
	b=V7LpzyT7JJ7NoJJ+3wtgN5zarClLaVokq1g0rZpc0dW/5rXaWk2A0OxCDztrdzS5hfr5
	 fwKdBdjYvzO43s3qIIB/dRBdeBdq0vF+2xsdhO+Jfceez7WWQ/T4BPdDHrFwu6r+umFQx
	 3w5mXQlTaTjnsAIrDPC4EwgbyjryaYxWqnFgk2aWUEh2IejHrSCn/coYRWRq5hub0q7Ct
	 Iygt16LqqK2I0eVx2RGIaiBiOrP4ngcSbaoVa8jpTO/xGT0VSFbQ6r+y+ol3DZGTzfToT
	 Ljx0kR+e63bDF2wF6FfIuDREzOYDttd4lhDOsPM1SA+5mzaunGCV9MWYbJLivwZtG5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=acyt0Skv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6D4606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A6D4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=acyt0Skv
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f9938cso188754c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:32:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796326323; cv=none;
        d=google.com; s=arc-20260327;
        b=D4R+1PrfSXs+j7XPPznJFrtwzpbM5bcxVE4outurvwIerDulSDDxawzOnV4BhynN//
         F0A3fF3yuzCMdGHyI2ZdOZRu/5L10yDpJDGIj3GTPBFPaerqjN8GWvpuemykLAoZxKnX
         Rt2bJIwZpTANt3Qi2hqL5GYDYsuYBofECOLjq3HFyz6gdaiuAD/1sgq5zVl0NrTS4pPm
         jvUDLWjIDJ7DlavLA9XN632avzTic5IxeJle7mY7OQuicsFfGeU2pBDIZuQXA8Zy9YTF
         4ZPuNhuepj6Xolm60sEiFaBoj/53Gs0RNFxHBED3n13LCD+/OAW9hjq2NxToFm5jjJxu
         ChlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3ktZY1ExqNVFmr13auIu5KsQSldtkcf+vWoi1TR+zpY=;
        fh=bGlomMygSbPJNGEMPfr5u40Q5SC7gJR6sQPi+eXTTxM=;
        b=bvVCNEQA9/gP5xcPSJ418yHWPxHwKluJx49+QbhOS3AzZJFNw4y/6veNa6v2tUnrNh
         F2k8H7hr6EKlYJ+O7MGy4TugCmMqd2zGsvh57wZ97gEKsoytmmLMIGiGeHUDjrCmFHGU
         U20qg1F1AYcSLmszrCE2ue8sBeeqVKHL/Oq4mdCTRfefehe5dlozF/EMrhyvP+cw6u0F
         yrxAcR94HgpuQ8dVnNlblmwLhoejSN1Asg6oDkJC/IDVlp7xmqM2dx2wgcHQpDULAXvP
         LrBlo9k2uKny9e+s0y1D0WHCyP3OKDJmHzKyCZ7rFzYtRdfQW/d544aHF5jqck9AJlM0
         0s/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796326323; x=1796931123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ktZY1ExqNVFmr13auIu5KsQSldtkcf+vWoi1TR+zpY=;
        b=acyt0SkvwZTTZBMsJ9liBPG6YrgpgNSMsaZ77Yzzvbkt5i8mD+8H6KmIGIFPPI1iOY
         g3ZKhM1WSJMnVJkTDMNvnDTcLqkW3n9tGxrYL8lcVqKGlvKv82lZrc1Jmpo8zJDDz/1Z
         VfckL9QEy09cr52lso35p9kn/n0ui1h3jZPmo3zi63SuHLmffMhoWyibC7TitQrgZq/D
         7jxO30oY7U56Ulelc31D7vJ8rFKrlHNZJ45sT+HyRdM3O21WxfXzEXoIaKEeFncv5NK8
         S4DxCgjuarhWQvKnNki3zEtsX0l1P28W89YoTKc4uJblahk3T1L5yV5PjH+DIyyCgmGW
         1A0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326323; x=1796931123;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ktZY1ExqNVFmr13auIu5KsQSldtkcf+vWoi1TR+zpY=;
        b=MMNusOWQXhU59dKYlxXOhE7ucytD8zVNlOjnxnRkEeWGJCcAh8BICOARTjP7LekS81
         ZG+aKfHap/9AB/ehykb2t617HiI/rsK/8p6wRN/bn4mCZw1eetEoVkgYy5KOtyYDWHQK
         Cq/mXsWiH8zdIkt5tcRo2PdnAKZa4v0ZymCla8LE7AudiSHPmdSPoLroDK7ugYJcUUsT
         04wje4XfL4UUPIaBqtUMwDX1EXOhU7ziDCsI8Go7y1DwH08spw6vPe7ltNzlspyKOuHn
         ho2+YBj0SVRerYxgjSof4Y9XtGB4MXcLPdc7a0u/R6omPK93CuVVsRsa6ZC1VfZqLEr5
         lu3Q==
X-Forwarded-Encrypted: i=1; AL+hErHjsOy7BjqW8/C84QWE5Y2f6lTtry0PC7fVwQQ8xcIBTALYtMqUzyKs6Gbvnao0ifJAmhGjrnMlgDy6XxA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HZGxfb4rI3VXQsVqNGJPl9OnNIiTBtPluRpHH9mRR8HfVj0U+
	Otq84AIoK3HuDNsQMX4sQLNjV6ZatcwGtXpeCfN1a2TMQ18jK16qfx3hZaXsx3yTjs5U6g++JYd
	C/R2Xofq+9eKTbOhpVek3gJYeCBQYyuNb7OKrWRFT
X-Gm-Gg: AZFdTZebQgl0io6j9Mh43/gtaKziNzvRJEhceZXQRisLYBscF59izM1GVgPvK/13qzR
	gYroT+DLWkuB8VtkTeHOvCwGWSe3EMo286qpnnU2KDBqCKbGOumNx1981A3ryqNsXen51rnBdri
	BUVPJ7fbkXBSaGp4ssiI/cKb5LK4axNccY4ohWolsEigQOHib9Vo3WWVeoKQzT3MRoiEvU9pYPV
	Q8RPApRO9F1sS9LlLlxr+742+aWl3PaHogjPd/kOJKDDt9S9cca+GEJ/YQEKCkhxGnPsUuOfN/U
	9V0d10Ug5qdZbVlDe3NkzHC+7yrD2b8vgY16PWhe0uQWTvh/fRE9X7bve1MSmhEtVyu9n89jzmz
	goGWOHTm9atYd61OXavG4DZhinYaN+4ASf39qa9fWIEWCGHUB++8wRc05ksJanx7huTlO7+SuMH
	fFDznPPN90Xzvuv5GXeTldXWTWOqMxvGVAqgT+mLIOiIBNHipG+wn+pr26eh8rzQYPQk5aAZ64g
	3bMJohAolLfiWDGPisNdGno8ng78C4TPaPAVw==
X-Received: by 2002:a05:701b:2403:b0:1b5:bcec:8fa8 with SMTP id
 a92af1059eb24-1b5bcec9204mr7829960c88.23.1796326321850; Thu, 03 Dec 2026
 11:32:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203105952.3324247-1-sashal@kernel.org> <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
 <20261203175322.4123696-1-sashal@kernel.org> <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com>
 <20261203181504.46492-1-sashal@kernel.org>
In-Reply-To: <20261203181504.46492-1-sashal@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Thu, 3 Dec 2026 11:31:46 -0800
X-Gm-Features: Aa3M54pfnhTTWHucWKFV1q3v7vP6Lb7MwHIRkUlFwia3EwttRzqdUBbwdrO1HZ8
Message-ID: <CAKwvOd=gucwxJKenHmmkJBjbYcLwvJhont-hkfrFVYMDRdRNgA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
To: Sasha Levin <sashal@kernel.org>
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Ajay KV <ajay.k.v@intel.com>, Kiran K <kiran.k@intel.com>, Rosen Penev <rosenp@gmail.com>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-bluetooth@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:15=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> On Thu, Dec 03, 2026 at 01:01:48PM -0500, Luiz Augusto von Dentz wrote:
> >By clang 23 you mean LLVM=3D1 as well? There is a ton of other errors if
> >I enable CONFIG_WERROR so I assume this is just checking for new
> >errors in which case we need some sort of history to compare to.
>
> LLVM=3D1 is the usual way, but CC=3Dclang is enough since the option only
> depends on CC_IS_CLANG.
>
> You don't need CONFIG_WERROR for this. All of these warnings are tagged
> -Wthread-safety-something, so your CI can just fail if any line in the
> build output contains "-Wthread-safety".
>
> Could you send me the build log with the other errors? I've been
> fixing the new clang 23 warnings around the tree, so I'd like to see
> what's still there.

We've been having a few maintainers dragging @$$ on merging fixes for
nascent compiler diagnostics, such as -Wunsequenced-volatile. See also
https://github.com/ClangBuiltLinux/continuous-integration2/pull/943.

We could use help from other kernel devs that also observe these
warnings help provide reviewed-by and tested-by tags on the
outstanding patches. :pray:
--=20
Thanks,
~Nick Desaulniers
