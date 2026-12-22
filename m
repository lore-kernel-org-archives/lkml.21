Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947676;
	b=u78AZjzzgkAShCAbugkxhKUGl1WbKcE67S6OUr63gAc+sCASxova/bwNz8/NAgHj81U4
	 xOOVppLowH++Ra0eacOdH0u28gipPXzrmasjSzS7u+pmMuDZeX7G8eq60cXDvs7XRSTr7
	 z+eZvmrjyxKekg87ZFeTfIkActx4cvPyv75mnoXzXiZ1W8pw7czPFbdH1eKvp6cOACYPI
	 GDPiP6HHPBCm2RCVNSDpYKNg4Ewxt2JZnZ7QwgAzYsBLumeQS/HRVRklOpar2xz+aA5/P
	 04xlUJhxlnPXtMop5tQMeawdNExGfsEaRSKRBjXbxy9Jhl1yH2JyqyuotaJUfN+GvPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
	b=4ARefTdhAZrjP+4BVmQOOWkfsSEO3xtkzj0Ixhi+BJYej0pPQpWKk4AFRyl+/z2mAYHq
	 BzCwgxFI+TGQLAx3h9ARH9MWLJ+QJItqmqrfGz95rhRsqKRSnfJliKMjEGg8MNyuA4rmx
	 6OMqTgdcmH/FzZDwrez7W9Y58ttseWIzWUqmQLQEvJGqbb5Wvgf8HGMNzCO/viJM+RAx1
	 /7PJzNtklyC0zwO65cgFxMCaw9Id20xqlgJ0xwdVnQVs299HMLqSspqw02bcgH/tjNWPh
	 k016Nq2HzQLs3J0QzbWuqzODd+XLJXIYNBUfYo2Pd7wzMIJ9MB69RPZOqwBaWv9rIwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOczEaGW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DBD606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69DBD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOczEaGW
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3be058bbc73so6076841fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:54:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947675; cv=none;
        d=google.com; s=arc-20260327;
        b=QV39YPCV+yxAXzZaW0sKPX0yOutsVQQS167jxNz4qoYrmv2S0Ce8AOkdakjJ58Qcgi
         RB3lKGm8FG2Ri/ebG2c5qeWO7/8wXKhlSexxqdryW7751SM4NUn3Czcx4SDsyRmI9xyI
         91F0rP9DvR4c4FwvHJXLV0yJV8he8mxROtpUEfRn1KAODmuNEpjPtLt8N14PbRAZq6O/
         Ypr6IIapFEzd8KEcv1XSToZUopK8waJt2xPSwpL1QtJxSDU5z0FvuZd/H92SuAhIo2J/
         s1BuGE/nCkliHi6wMwj88TOKXOsQnQGMH/VEhD4UsrcRbggXlr6OtVvJK6UcIx/u9A8G
         chxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        fh=RUFxeIAF2EFFFQ4OwGloEqURPxEyCRnd2ble7tw9NRk=;
        b=O0ukpeB7JlUd0wW7McG6dUVsL+/Fc+bq+t/f3bkpc4/qWpI0tqZZJQM9JSK48JO9Lo
         RZd1qpRrbvLYYPwyp27EUNYnrmg76VBruRSNSE/UBaXO5Z+h1lAqrmq3uSZdnOpXB+I4
         QnkbiFYuvG5IUak07rtgXhUTWNWlbcDFRvxfM/LcEqxYVwAl2rWLKBEbFf6p2tPH1lpo
         Bx99S0Izn6c8O1+PJnEkFKSOS9cvTXfZtbjPXjrO+px2vvbaX0jTUE4Q+K6pRocAyDRz
         R0JoL9ICPUIil82JMAfZB2z33axgfRBawrcLRIocJU2gFZDhN0LBcVZaHqODWBZATDLn
         upxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947675; x=1798552475; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        b=XOczEaGWzfElYUbRF0DNQpdvs30XVYv+f3jFlYSDkaIgDT7VKuqJ0xdD1UWldH8VKT
         J7Nn11vcRWWxAtcQxKfNoNeCnb6AUWuWpnga075Wmm/ozvLVNus3gmp/L6f9ISz6B4PM
         UbYThQMMjUAJCztcaDsnFKOWWQqpZpgMEdaqcS6/Z16FSdWHQ6xG+vei2icW6zU/6VTn
         7zQ1Ra0KS9tsWw8UBm1GSzQIC9P34hKUsIYsXEjBegE4brTvqfLf7Xe4O3rPxNjpCZax
         vA5O+ndOlBjEp4t/8kab8NUtFWJ29ldMv/7fvcUCcnxmq1viTgnpayukSRnl5JnI4/a8
         IBLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947675; x=1798552475;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        b=XSqKBCAOHP2R1Yc/WeuEW0kBRlB15Q5JysO0KhUIIyera8cwxevaJ+kvmhzf8uuEv/
         39FFqf3Hppuzh5pxemXYR/k/f5surfo4FS0VxlWqWj41bZFszDINMifOmh+pk3rhKnlU
         hGNE97xb9c8iyx12PoSUtxQexP+PQHv2o6/lIVX5BSm4JpL903cl6j08Qn9X55oVb8B9
         KAD4WElvo/EqSGlEZnlmEc5CykjCul1Kgb0nR5sVv/zr0L/PeDqV+GtTrT8kTQf/gFAa
         F47lkih5xArSElVvAaXSM0aJAzE4VNSPIqYF+ZyX9ux1bVtfCCbDHjwID0Kd/8xZWkJe
         0Aag==
X-Forwarded-Encrypted: i=1; AL+hErFKhkSBYAa/iyvag8ZzcOTj7qIH+QnEq2n8Pdh50fG42T+dUGOFOwglWAPnX8oe/tHThgv7UfG8YTSMLIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeJHuGJCkn3VMyTeKP/9LPR2aaOy6jFJPNamwueUvTaeBVvTn5
	p4w1tqlzpQvy+OBQknIFccTGiICM5GMHSs9Joth1w3STHOL1sgazVcImBuNS6ap2ISQBFuCC1CX
	oK0REqdNJJSFoLg5xKKrceciqeBnI3tA=
X-Gm-Gg: AZFdTZfYqmUwk52LFDed6sDCYDoGYeOERJ2Hk05tfdfSs6jypXFEBpno/u0C03B6Flc
	krKguS92vaHpmww7iPgtGmCZSJb6+CTFexKWPEElbtUk/hobkeC/XGrEGmlfqRH1O+RGlbmghKZ
	h0KSaO/iIy3auxQFB+Gz1M35ZM+zTO35iOYWxl6GdGtH4+XS7yJEvkGowY8J3YZM7+xjBRdQ/o9
	wN46IRWsTyOZoBBXGH6BfQqQ+vcGxv7WDYbuJGfVs7sJyTtmSrsRn97W+2v4lOfXPfvcUtJZaWb
	Qp8YfXfOYyYKehl+7s+io4Dt/UlFiBW1aroBks0JvhhgL0PM6eDm4N84rWkugc0nrvgGD54pBy+
	hIlSfgXStcKRLQQzea2K9iWNzugoPgMPo1eYjnNuN7TSckBJgcJsQNac26D54WsA7C29IGVVpLQ
	tWD0PT3PfUqRnCrjLl
X-Received: by 2002:a05:6512:10c8:b0:5c5:51ef:2872 with SMTP id
 2adb3069b0e04-5c5a3d2c3b7mr580101e87.55.1797947674343; Tue, 22 Dec 2026
 05:54:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com> <20261221105315-GKA342804@kernel.org>
 <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>
 <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
 <CAAYdFTeMwBXj0Fz23qZNv8kDfGKMGR-tZLa03og=_2WzsVe-KQ@mail.gmail.com> <CH5PR19MB997156F10BCC7DE10DF2E818CEAC58A@CH5PR19MB997156.namprd19.prod.outlook.com>
In-Reply-To: <CH5PR19MB997156F10BCC7DE10DF2E818CEAC58A@CH5PR19MB997156.namprd19.prod.outlook.com>
From: shun peng <pengshun2007@gmail.com>
Date: Tue, 22 Dec 2026 21:53:57 +0800
X-Gm-Features: Aa3M54qwfBuKAjhhk7KTdQVk8Bo_bFjgBYnv1LYePaAG7os35KY59w0M3pdfop4
Message-ID: <CAAYdFTfyueOpeY5weYVDn+EMztAr5Gio4NO3jRkQjZbcaFfSLA@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Liu Changjie <liucj1228@outlook.com>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, Yixun Lan <dlan@kernel.org>, 
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Changjie,

Thanks a lot for repeating the tests on a real bus!

This matches what I observed on K3 with the FlexCAN TIMER.
It's really helpful, especially since I only have remote access
to the board. I'll drop fsl,clk-source from the K3 DTS in v3.

Thanks also for clarifying the IRQ situation on K1. I'd be happy
to share my test code if you ever look into IRQ 17.

Best regards,
Peng Shun
