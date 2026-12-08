Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796773971;
	b=X69mflwlae6WPMTdvGgYD3hmRUzfvdNGZfgzvE10sK+fTOUnavhLdaShz9EbipfpLzcJ
	 8d3YjFL+UsuoYVTtGxUCQXKYK2+/P5+t7bQgLxiDb3ViGENoip7blq5mTD7hg/8Pun88r
	 GrMl4CRjJYBZMrLug7DuhqIILwyWizVZJzu9+2EgiWEFKx1w+FGZdZ5FYcHPdqJ0aLGmh
	 lunXTnJx9Amfn/EfFreoqJ2psfT68u0aDeIq7nrTRqB5vYg8zK0leFPqWEWmGYEq0hOcq
	 vW6TkAn8lIEI1+QdGrzg9b3KbxpzBnqZtZqABx/4rpGEnX5L3RBbnAefBE+iBSpUTlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zJLWVQrYc2lCJwpPcxavr4BgypneSQBse+6mpStuh/c=;
	b=sBMMMpQ1g204rN5vkl8edBS2I2RjAfWUoLoEmGkca2ebj4UfvhFsDOmdtK7hObUJwBI2
	 J2pFAOqhYOJJGOUrslF6xhXsfrm7T3l0hbvr0g4s7cNYxlTjotVmSRl1ZlIpmkKMHGPFi
	 FJ4Jz13IBVOkHMVEE0PWprFNqtnSGtjXAtg4K3fb4lvRAEUr8jbS5aXpgAJSLi8zvp0pe
	 wtQn3W9rqBELgyMfSQVavGaok7pXrpt0ZxTby1+RjC5ETjd/8Fh9NlV0Kjq/Mapsq0IkA
	 pRoqX22lzGq7SPcGrTkQfRfgcy40IdL9QABSBz+igmGAtEfXGn/ZzXXvWdhcJongc/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mZkuiTaT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07E2606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mZkuiTaT
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so469469a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:52:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796773969; cv=none;
        d=google.com; s=arc-20260327;
        b=o5YWrD6HO4ULbvyzVpgVejU4N3EYi5XFZbwJapcFv2IGf2heUA7BSeaNkKcF59AVx0
         Nxpjsv1lhKY0byOWzeT0mcPxKzvq7MXDrStKbMX53fgH66QKyBlSjJqhfQoxz9utmwll
         ILXl9UaAy6bTRR+Vth86YOwwNz55d3XqmSJ59UYdS9/zBWyWWpRUfA6fOozWAG8h03h8
         03MA2nCCFtI4Cyptnw3KjJvw+5TJwYQg0eceXpVM+jsUF0Y/3c/e3xde43OKgAg+tjqY
         XSt5Xng96GMnbgWeehgnbNtIHgpgSMsdPMUbxrTUS3nn1be+tiK5a8/AJP+m+LXsyfIt
         feMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zJLWVQrYc2lCJwpPcxavr4BgypneSQBse+6mpStuh/c=;
        fh=s7/0wSwPpxqQqHZwoUFflX1H4hCbl5mDS/Dy3bVXXTY=;
        b=sEV5kgy4CJumxdsc+Dh8E4rDMpeJIMv9iWMt0BcvUOMgUCC/T8SPRWQ+56nZu4K+j6
         6sU4qMLHW5K3ZIcLQhK3GyURvpyfG8030o7Cal5js+xGy0JnLm2y2Zplsq1BSpDcsZa4
         /dMwH2IRJ2ejqWdPg5Raspn2ZkGqO5LbRDmBj9zBJdsL9c9QHijExDISInwU0fjF7aWk
         EwHPDKbOm38CkTeksGuh+qoCrFYHIP3+PecPWWhwV4+2cUkszoRCXxf30yXvnbSer4mx
         RGIqcOSsS5FyElGzCLUk9ssluP5VPgLztzSTjUP9Q4uCCYDHYDNumRXNKkaWEXSzfWxo
         ciCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796773969; x=1797378769; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJLWVQrYc2lCJwpPcxavr4BgypneSQBse+6mpStuh/c=;
        b=mZkuiTaTG6086UU//tcGZ+32Jw8XZ+uwAAwA1nj6Dj8aeRYTLAHCzfBHLL6TY94u8E
         34dTYtK2LBLvanIlTiWO5Crz1DusSfP5M9CtGtMJAmBdgZcNyoqUEK8sGY9uUOowDHIt
         Ye2F7BpgZ5T3frCk/V3DfvKzCakbY9J2vkTzm9MjjnisjUA6SRAbmyRKBFBReiKFoU98
         ztobnIex6qyI/7NdZhuBmj1rG7gj7oFffmt8XgY/WrsKOH9cDy+bitnrnYIxhL12DpBt
         pvNdg58psZfL8ONmWV/8tTpUSoGCY2Q0rN6NH6glbA6G55I4zTRgICHYU9TswCrTzPZl
         Ex2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773969; x=1797378769;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zJLWVQrYc2lCJwpPcxavr4BgypneSQBse+6mpStuh/c=;
        b=gKjukUWFMdIJY+fxwHtYz9iskpp5w6bEE4zAEPiVxYSIDm6JTHVyt4khgoL0AVP63n
         GpAuKC5a3qNFcoxQBm26MJZ0H119hbB0XySv2+0LBEToHMPQ/Fe1G2ljRHAUwATbhrUS
         uqdqLfHJEjfl8x2K34mFAFK7KHJLL+wLXuGNaUoXrM27K0fkAIcWDdQ/rlOqUA14z856
         Ucq786AmJzf4bM4zknqryTkNfehogHsoasrbFjuMwJ/jwQp3JoT+N6dI4exRwl/CC1TA
         cH534S8FDgWFoSSTb4eTJZvDdNUHS/yyTnUMJmhb7lQ8HDpBGcZCeJh0+cLWyldkPcZ4
         w9rw==
X-Forwarded-Encrypted: i=1; AL+hErE3we2sTNlsUsw66kQJDvdajmLyq7Va60EJL25s+OSgHYRErdej/vC00smaGhtM/V6+3IGSysVaYlyqKYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfXOOGmOybc3z1Cfo2FHsM1sSPbIm/87sXpL4LBTRaCBpWC656
	Ih4lzAqUlvAhgRpRTAn0G7PHi5IDYDr1+uMKuro1DGMebKyaglowCsPz28h6OYzaurcTJOIvGDO
	YyYCHrhzw8lS1TvXIBzBOJQEjiF5kvVNohpZwr+P+2A==
X-Gm-Gg: AZFdTZcT/GMcfW4/7SJv9a4g2XN9qP2V7kOCYYYrBW+8dFxCuTs2ynrcJu2668ATQ26
	LlzKxWc+bHJv6N9mxjoZ0XI0I4TEypu3/hDzWE91LvSP3FGSlG0LPpgg//lvmAJz7PHj450VPxx
	NvWTEvn1OKaAXHvo6HBlsWFpGqe9uF4xBd/IGzUI1DAm9QsxeFqRWvveoOzaPVlWtao6FT19tKD
	GFD84iYAGZ6tpHEGI67LQR4Gnil93cSkNtomJebZq/lvKJYmy+pYvE/aVvv4IhxNasZe/Mp3rzq
	onSgGU5RBwwuSVGCiws+OkJgNnmjVlWdVe86SyIpomOUnKY0fv6WJloQ55mpJ4sYrc8zHwa2PX2
	r+fVh3J0YplHldWAT11/mvjEGf0C4FECtDXycxgIm6TpCvy2EPTgPKgIbT7edSTFUC2+I84Qv6+
	OZyMD3BmrCujNpWAeaI4omk0vgTcQ=
X-Received: by 2002:a05:6402:1e91:b0:6bc:a422:faa4 with SMTP id
 4fb4d7f45d1cf-6be65e17775mr441724a12.23.1796773969027; Tue, 08 Dec 2026
 15:52:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-2-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-2-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 00:52:38 +0100
X-Gm-Features: Aa3M54o1iVH8w5FIs7it80je5wOgLJzalJ96ysiEBWLruKjj6fQFhtknZ-cqGds
Message-ID: <CAOJNxRLa=DJ2NfPR4CWHx7JG8VpgOMdzvq7jqorU9vkOZtoCPQ@mail.gmail.com>
Subject: Re: [PATCH 2/8] libceph: count each piece of a sparse read extent
 once on msgr2
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> prepare_sparse_read_cont() receives an extent into the message's data a
> piece at a time, a page at most, but takes the whole extent off
> data_len_remain when it sets up the first piece, and each later piece
> again.

I couldn't reproduce this one: base + patches 5 and 6, and base +
patches 3, 5 and 6, with slow replies on ms_mode=crc (5012 and 5329
reads) gave no WARNING in revoke_at_prepare_sparse_data().  As in your
runs my extents were all a page or smaller, so the multi-page case was
never hit.

From reading the code the change is right: the first piece now takes
off only what it sets up, like the later pieces, and the revoke then
skips exactly the rest of the extent.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
