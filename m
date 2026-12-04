Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796368494;
	b=p87Y7XxkTIk0lDAEUCiqeRI5rQkiIBn8cFWSLKb86+UljFB4sAdQIwN7RvopwVU08rn1
	 9eDi/98KHtQbx441OtWbZehZvSdzcdpv7+lPMSdZjW0l5bKM8fwuX3l55m29DSg7jnMXk
	 4baqKVcNI5JheCj49PErG/5cpc4y8J7ITVfwBQp4I/cZkEInVrIofvQM4CqQpv/08KLRE
	 cmwkxsOl5VqSapaTd6FzdH6rr2beebQXqDM59KSJTpDqrorDlKmpgUMrXMLb7/T5OLpUi
	 TFyZ6CrZXEVySkIywzUG4dzfk30tQ7bDEvHbtUwOHw9ddg1jxaWjxOmXtmM72GgZDTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=e7p0E2MabSbnxi9flBGCgZa6sVAbe+1mmfzQ6U/rvgE=;
	b=mkSYPwqAyEzElbDM5uf2BGARtb7XPAQ2u+8wiWpe0bIQ6SFjfPiPcQvLOwW5UUSEuQ1l
	 Zo6u8oo9FJlcJrDuWxNXX/GdeyK6lvoJlJ+BLapXhMuc3ExGrxvg526fA38AAqUlUaj0J
	 CVU25V5uXK6idMj0S19NeV4LsoLztRY3vYyY0hNQvLEclHHEwipWUr3MlzDssi9rb+34x
	 +pFnutt/p7Y87fVOIM/d+fXRdNiyj718V4Lcid4f5ttBMd9VDZOuLdnsCOc5/ipo1M1yu
	 OBMbk2Ca/QsX4kbSFsbfaJiUPZmOzMVQ86SSJXqok+5LHATnccHY05e3MFbf6ZdkyuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5HOjo6j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8670E606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8670E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5HOjo6j
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b9fb2b4beso139095eaf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:14:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796368493; cv=none;
        d=google.com; s=arc-20260327;
        b=SbOxOGnVX9KaDuwCpSAbxDL3KNN0a29boUDi5TpPnJBuzbFfJFw6MyH/lo/jRxBbOH
         woHikUGIMfqwajwfSIRP4WhHULxYsqtvpZkkwJTTX/maMlRq6Vj3x1zSO+MJ9Hrj/VBg
         /QLYAdv2P3NgLidjM+Wf0xuQ5FYzA/BoRGtoXI2nas+yIUfMoueyG/w0XMrVh7F0Q7/J
         zhLl6lWyYqVq0BBvBDtTmZulJiESzPle8Nt010p+HRaqcACA+7iapsQe2tl2NDBX9biL
         NhWektGjl2BzCuDW2i8aLrk3bWBCbA2CwWkAkKdnaT8yojaEJk1NHTDDWAXZYOUmC5x2
         w7zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=e7p0E2MabSbnxi9flBGCgZa6sVAbe+1mmfzQ6U/rvgE=;
        fh=SLFVeHPrbAr1coI0/86s8Dkk0afy8O8iWYQI8DADdwo=;
        b=Jv2zS50B/dOCA0JfsLVKGFLlASQxu91auBqHcHjPal/ctrNSfAVPGnpEw3ESh191W8
         Y/HFX26XAkw9sevonFTfYyE+v4mSs+11LjAzjRJFHYEzOxFiiiEnTaEUBEqotGw6OpR0
         sZQNwbYFx7rMilGzJlVAge4WQrjPzzRT/xy3WU3ez1QRXLtwgKdWbFZBy3TUUjou0Dmp
         U9wfxMHeCRFOlEgTmQa6Otvf/e22K5MlQ53yjX+qi9t6A3/CAk5o6g/hUf5C31sr+ZU6
         UU0I5KqTp7Ye9ptLIKv4ArZxyiu/83eCG6LQtciDBaFhqmUfT44U0RKraT5Hyrptkh6w
         55JA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796368493; x=1796973293; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e7p0E2MabSbnxi9flBGCgZa6sVAbe+1mmfzQ6U/rvgE=;
        b=o5HOjo6jILzOPDrasP+hMP0c071h1H4wbp18Nde57HsSX/dP8HaE0WONlnxwauKDjU
         p5VITTNbAdc1z9dg8UYEYCxQ+OAYPTunsp422gdMi7fco1iHepPHyZaSllB+tGPbCfo8
         za9+WTIaLYUHelZpmMMkgcDAwlDrU7Emzmdus/iGi7MAYJMm4254qTU/LAHcXBwcS/BI
         g+koLPDr+vinv0PnioDX+6TLqGzm0PeWFbT9A6oJKYndU932DeLMB2JovPlN4myz9RcS
         fYBi1xXNdswfvPYAG9M3rdwDxE0EmRBKccNOUoSXKPOpWdmY8HtnAya7L+wcpEsVxu2G
         16yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368493; x=1796973293;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e7p0E2MabSbnxi9flBGCgZa6sVAbe+1mmfzQ6U/rvgE=;
        b=AVt0e4B2LTs28NKyDGottl0WFypNb2LuEG5PKaQ3xOsGad9bQIjvIhWygaOiSzX/J8
         oIQ+E9ImPXs36nGWPguLcqQjjYqv+TZo32UPGRM8D67CvRNNgUHsrpzLViB4zoBs6c77
         I2ld7p6Z1h63dQJJ/+Q30wSxa8B3+P/vH8qgF7a57kvfEwHunUc6MSLivnJGLbe50SMt
         EVs9gEQJOEjvkYPDK/3yeiU4dH/8HnvBNCLcODR7gcK0GyxuUeF/6OiKJYR9u7K3aRUz
         KjRFss9JgfzJG93H7ie0DmiK+YpM/onKXuIH9UzxU7A81ZekHzExzXxyGhaUnkRRWYbZ
         mnLg==
X-Forwarded-Encrypted: i=1; AL+hErFOXKVWY3oW7kmeE9cWXUPZFPUGp4L+ktW6IyVShPZ9fwIf0pUGrQw+0Ojk8t+hLgQMzUYeqNcP1E1QMCs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9M9IKsVwA5goQg7bvGD4NCTFgsL0L1uhzfYKZFVZreYH6YAj7u
	I1+xZDFKo5Wbkidxp5xeo6vLx4osWHmUxVfdwN5VbgKZd6fHCny9HHQDiXpPbG846k9G8W0QkEj
	YZcTKv4GD8U+NKBXeDRrBkLyZinevjDY=
X-Gm-Gg: AZFdTZdfEwfFxI0Ccmx4rx6tELLFP3JEWZEuJL0BHMhrFeZKcXG/wTh2GrRHHmgkJbL
	Mu71HDMlxNkhifFpv9f16mTBvEGZtzKUy0fcIuGR0jgxs2Eh2zWZpzkhzdM+SxZL8T3gUVoMFlU
	90Z6H0F0UodKIX541VQ0ykcj7cEG3qHPqnotXmdEEzBxypkcHHaWVoKGurlKp87hxbCmFhKbjrI
	tQj8DDEUEBDjqGumVgtJ4NOOFf/AQxAOd8O+3HElzIpsj5x36ynLmK64488eLU29itEm+FX1dIL
	VZDkNBSywMRYUfHFMrvQkqf01FSXIKwJLcAO0yiRDAENLJUZ9rpe9i4+z1NZUnWxGZuNwkv6Qkl
	xXeG/pQkkDk8GDeYczfWdM+Py9VYRUGinKL4mZV7WAx0mhQj8ODxVWE7YbxsvJMiujClLkymonK
	D2iqzXqRNlYD5I948xsO3UrC9Uj32KtLywaPDV4d2A2fuDOjPNq9xs
X-Received: by 2002:a05:6820:1396:b0:71b:d67f:89fb with SMTP id
 006d021491bc7-71bf21bdd03mr1064619eaf.73.1796368493429; Thu, 03 Dec 2026
 23:14:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103010437.55455-1-dennylin0707@gmail.com>
In-Reply-To: <20261103010437.55455-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 23:14:42 -0800
X-Gm-Features: Aa3M54q9DBnPvHj3_cofhbN1cQmqY2hSCGvHITkUWggJWOIAWORDSJuZjoYtNLo
Message-ID: <CAGEkeHc3cSd3607eTOW-YKVqUft=GVb9kf7WfNtjHkb09soQ9Q@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: advertise nodump in the statx attributes mask
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 2, 2026 at 5:04 PM Hungyu Lin <dennylin0707@gmail.com> wrote:
> ntfs_getattr() reports STATX_ATTR_NODUMP when ni->nodump is set, but
> omits the bit from attributes_mask. The returned mask therefore tells
> statx callers that the flag is unsupported even when attributes contains
> it. Callers that check both fields cannot recognize the nodump state.

Gentle ping. Could this be picked up?

Thanks,
Hungyu
