Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285453;
	b=IVFynseTL8Er07XrD57bkJbVOVNgkCVtQMvmtYCunXPHtA5TDnXZzOl3pRiyzoLfAjQc
	 dsrmTY0UvhYiVyNJP8nQMMVO5hkQ4yXr9J4WhHj9I2k8fYyXLZ1zu9j1vKkdYt3O7F/nf
	 T7+rqGOsulVcl0nVx8Gq3T+atXSxyqk3mWNtTlLju+WwAYmYgwumXKgqOatZivWeb1Ycq
	 NnrWxCFxzCvOff8iUp+MgyowhC18pgJKFJ7Hidq8gao0cesoKRkbeu4jYLhjdrU8UnyUR
	 zlYxT7bOiD2bwsgXZvWVfzwhtItnksOoIHZHBp8rY+TQg00sPro/7l6sOvqaeXJzfag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=s/zumBjxjk+00sLaEZXgeNkobWI3IHM6WhiuaB6MTY4=;
	b=XPx1utE2w2Tt2LHQ3p1h/CTz2+bufEgWBvbdQclC/cZuRJ5DUC+5PH2hY21DVFM18ba8
	 JWCZcn1JshBlHCMbonT1WY02DzIhxECII1V0naqs0DPBpPb16umNE8A06qZwauZVJtvlR
	 rDXfdu2QYWel1unMmXWf4ynJSFtUmpd4QgDbCqDF/bGC6k/vXlh4fxiZJ1xJJF94KLyrc
	 V8titV4n69HfNP3jGNzS2xrYKz/63BFXCBopqwWcnndfaNOm+xps8alPPV6lKOJXC8GyW
	 MeFmRWPa7pyF58ZyCumtNIosXvxf2dVZep90CCc7sBXBnvuSo4iCtdCPiRjuysMGvVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDks6E1w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9EC606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD9EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDks6E1w
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so1347041fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:57:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285451; cv=none;
        d=google.com; s=arc-20260327;
        b=LDrQiwfMn3uCyz0xBjfsIdIoLSoZJMFpD9ytvwK7lkkVAs3Tcl6HZgmYRkLBps1KY8
         qW71IlfutrlIpsP6uSqu2TRq3TMAtlfmJJP/Ks9kO0m4xVbwdvRzdjfMGX53rOSZyCHw
         Xm5LqEP/xXwzt/orBHfu0qK+PKx0iJwEuUH90fyltmxXgmVBzzAO7YbN/AJt0R9IB/II
         /ElEYM+BV63hSI+G+UIm3N20nTQ4XkGgDxkcENIPHiL3dT1+yU2ye84U4aVgIwL6tS14
         JKHCURZ9yjASTrpM8dBPziqu9CR6y9eaP/S21ZQpmj4RHxVcZqDag/NwjhdYNArB2I6f
         X69g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=s/zumBjxjk+00sLaEZXgeNkobWI3IHM6WhiuaB6MTY4=;
        fh=OfXT2ewYDQyZoIXSLDSIpVzGaXRkQabp/froIL5lyPc=;
        b=ST7A5ahKvgVYVWd052bIyV4mQVd1/icJXRgtQZT8tNAtwMnoQ900EiIPmrNVNuNeCa
         TW3hTIwqwiK9ucb0A0Ag8tSRavJNaD/HsKW8Tp3hGHeIGavA7MR6o03pTZUV0TPFV54k
         ELZd5t8zh1DYU5/p0iFC01ID5AWsCeOEgJUDq0jOurvf4pJtBOBK9J9t9ltlEFUs7i6j
         6QLSIoRp+ByWd6Lb1vcI41Oda0rxWsEPb4SqzFq+ZLh/s/swj6Ww3fBI7q8mYJfWrnDX
         tNoqFsAJzqsTzl66opsBpdfpJ19GkPXwGyeepW+BpZa58S6W71pQxnolp2kzJUeq3keZ
         xwQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285451; x=1797890251; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s/zumBjxjk+00sLaEZXgeNkobWI3IHM6WhiuaB6MTY4=;
        b=EDks6E1wsSHnfIYSMgz1MzD9kcNaN1e/4XMqXr0FJBFiE/G8/LNIk2Sg984H/WCi3E
         ZI9By4saos4MCzEaW1KNxW0inmBcqyQANfTuS7O6MgdGOTJGF0+8k0nya9RDK1OWlxS3
         2RUgd+wfP/ImVT9MDTkPCvLQv50EoNRttDlVoEApRBfRStYgxFEO1ez6aFImuReGRC75
         iRKhNulxm3ByKs3cE+xC9cATI7uIzqx8U6jgvcYOotCSbppTzAdAtpV1oOXWjZdAfOyF
         P+5GVkE4++KjfRAE7TRPxoR8ZWK/KFG+pBLG7pOkiWSGQdaz+SPxIgaL5oiIGJeOs7uH
         I+tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285451; x=1797890251;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s/zumBjxjk+00sLaEZXgeNkobWI3IHM6WhiuaB6MTY4=;
        b=A88KHtTARIMOvYqi7Yu38boGB4oYXacO21BrFnZp72z/be9QYjohdURJPnpkh67aMu
         KpUcHWdMjl9YWyI9bC3jZMInZuI/LZZp71cM50VD+RmBVl873ZbHx/v4a46dCM2mId/I
         JpjpOCJ5elggZVrR5UilbMXGWzqyeFbzUqBd7SeeumHbTrqI1O7SYq+1j1Ep3hXPfhRG
         inUKnfjNsTbxWgkIReeVgy335lu8u2ROhVUd4Tj5quVGOF5EPXPdhT7TnYgm5JTbIZba
         s+pH9Xw4OFb+ZkpvrdQ12RsVeQEuGwZUI5A49qU+HJPlCd9J6sgx8bWDMRcC4TI7fHWP
         dDXw==
X-Forwarded-Encrypted: i=1; AL+hErGEOFHvjb2TiVLIVkbvrCjbZvC1rHin1N3MnPhVxCTgAvWo7ZfJwMHG1+Nr8ydYD95neA1v1PoWdyEt9bc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAYRjZRxYpOzw34MvT90sRLGwKKIyMt50hFqjS/CIoRWtOBO6K
	FXU5crNT6ED6sA41FUBAns2RxxfDyT+W1sSg8dJNqFQ/VHVcTSvX6Kjz0JqGu7gkcvXl0k929WV
	HMtMfRdt/Br/3YbEe9tseV/lc/TOQ81w=
X-Gm-Gg: AZFdTZeK4bmF2YpahpwWdFzLJEQIlMRopQiAVYG+XvADCFyJ6j06RISaC+s9X1ypsRY
	2bTFwpvzMkOxUVOBSGXyGsAk8ZpM4IRX8B3wYBfXAXAcVhqCQJtdZiHUBouPfVBzAu4nHQD4S11
	k1WxdTs+iy2qGWMxOF4QBnsvqtU+88+A18MYNEdWt5kGZlbt7aF9qmSPbyoT7r+iyhq5hqKgHrW
	lw3bWlrIzWRKGcdyIOrxghTXoIi+XmczajnJrCcoDDnYb5fEpFqjqmaSZrhOX7ku4AgYX+vhJQ1
	57f7/Ur8msMPV5g4bORYfnYAtBDJYXLmW5PNIAdpXMAnThoKEq2l5Vc8iJ9hFqtR0Jeg1jIAelR
	7hxsArdsmicHvi8JM98IIzubAaehAVsWQ2O1dBffqC4ZE6y+wJ+zFOPoi6JwmeG7pZlL97EuAM3
	53hmBj3mMG4Qo3MKN6l5zA3Bdpkh2WCgmfv1coVl1ppqmBEYbzCmGOueBjTo+ulgrX6iQBXVzAk
	w==
X-Received: by 2002:a05:6512:2552:b0:5c0:a67:e7d1 with SMTP id
 2adb3069b0e04-5c53f0c1bf0mr78830e87.12.1797285451010; Mon, 14 Dec 2026
 13:57:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-clk-dispcc-sm8250-mdp-no-init-park-v1-1-fc8847e5dc3d@gmail.com>
In-Reply-To: <20261207-clk-dispcc-sm8250-mdp-no-init-park-v1-1-fc8847e5dc3d@gmail.com>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 22:57:15 +0100
X-Gm-Features: Aa3M54r53g_cVIiBQX4wZlQLgab0YSAtVBap5ww8e8rFPALAwBayY6jUjyxOadY
Message-ID: <CAPcTEm9Kk3KCQMKRbfBLitgFOt3vHak8N7tP6HSoz=Me-3J=ug@mail.gmail.com>
Subject: Re: [PATCH] clk: qcom: dispcc-sm8250: use clk_rcg2_shared_no_init_park_ops
 for mdp_clk_src
To: Bjorn Andersson <andersson@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Douglas Anderson <dianders@chromium.org>, Jonathan Marek <jonathan@marek.ca>, 
	Stephen Boyd <swboyd@chromium.org>, linux-arm-msm@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-clk@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Please drop this patch. The same change from Roman Linev has already
been applied:

https://lore.kernel.org/r/20261122024001.375239-1-admin@mswin.me

Sorry for the noise.

Thanks,
Robert
