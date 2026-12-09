Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823126;
	b=pOsg1jFI/w7xeKHjTaaK5jDmkR9qbTSniHyRIHnQRRia7Cg4fd7t0jEQ0wwhEKGn+1sZ
	 EPUEQTH1MaynD4XBn5sD715nHyvsZsltOGJ3UGlKFsm14wlUoBa/nO8bFao1e9khkiUUp
	 a83Z21FYd2rEhiLFc1yiapqSvP8POt41+JTIgxRcu7/npeepwR7/m/XEtjdtnO8XmeDZP
	 XzhE4nZ7B+yKxJ1ujhjvu47DMNLzLUCOS5ssHWqDgaIFlKklggBbAVapUzZuSIRifmDtS
	 1SR7yX+HOHNIPhzS+F0/2SkwjkwTjjmOnpcAE5iLRB/h+maQhDUBS9Xc1fjHtLkQB2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7k9ENXXla7GEMVTAUk0LQA6L2vqkjbHnPOMAYMY0EZI=;
	b=LeIQh5Xyo09GzqlULRnZfAzuoa2wh/BVcRNr5Y1eI3tGXu6yXhss/aQBbUGiIUNbIcpT
	 oLRJJedx4dVNO2MBktcEbrzTa9943A0fVr0mTOZSCt6gHAgsfxNxEiKtb3bhyQJT59wc1
	 9x+j6hqwTBuAtko3Xkj6vy9s5hN6zp5JdNe5CZWgTX6qNRw+GtBtF87PClD0xlZxz+owp
	 rDbXl3LBrJkXsoKNVcsQ0rxYx9BtEROybhI5EoO1hnUZ8NfAIMDLk52bcMh9OLK2zJ763
	 J8C9H1AOm6xKUMjQ8ekW+dyJ+Kfm55psQxY22gOXSgn5I/09DQTECA+hmmvC+l1i9uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/5QRTDk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746D8606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/5QRTDk
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso521751b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:32:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796823126; cv=none;
        d=google.com; s=arc-20260327;
        b=RmpeWW1YjOhf9fhtapdrVHxhrbGuZcxmI+djbPBgyO9Ep4lMe7VmFC1v7ke/1p1Qmn
         2XvF60oLpb9vEAcE5moX77yBh8YoiNLSLbfXVKU9rpBr2vj9go8FQxVi3jYJaTBMCk/W
         jT6/v84HS7zlyVzLOEV3SSRvulTEonV2vG9PN4aG54mSF9/axjA+lQivijQfflh7MS7g
         sITy6EDfVgjJVa3cL0ErYvUBD7AyHfAJFlMop7mRAycdPenhbgVSi25dhxaNXwqDHv4L
         WO/80m9jqNWf/NL1fm2mxt0CWGNYaYFimG7F4axJJUHR1lq6d1X83AP2LzLyUb8kF55M
         jPLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7k9ENXXla7GEMVTAUk0LQA6L2vqkjbHnPOMAYMY0EZI=;
        fh=AX3T4gCUzo9NKQKkhqAl/Q0NFE/X9ZXrIbpWRMDiups=;
        b=mN3CSkcRS1QtCF4kiYIJbl2+NY+/btMYXg3fP2lqV3zJynFNZIeTL9uEcYJJkQm9eY
         V+L3PrpwF/0dfPKx44aMD8fCgRqNqLiKGpw4JsoolrfWdjGz0+92E/aqtHNEuBDepJd0
         2TfFYhkBv+0Df0dJ7JtxD7c8bKKO6W+x4heBGGYyGOrfkfNvNDlDtizV7561XaUsK0y6
         7Sn8uiKUKyC9vHtM/pnUOlD6pz8rmdPAy4HiUPkZ5gtQFykgrpT5rYuj13/M14bAvqEt
         Fc/X3KZe6ITLPFOEJaF/9AbDl237OiPGqqfQj21qKhvu7RbUkLLvz9VM9E9bJlLs5GXM
         LqcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823126; x=1797427926; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7k9ENXXla7GEMVTAUk0LQA6L2vqkjbHnPOMAYMY0EZI=;
        b=J/5QRTDkkhNsVYByXHgcMvHFqXqdHSX8ytwmS6oY9is6vHsC7/bUXf5kXtNnKw5mSm
         hzCOvMN+418wyLW49pr2kzlZwENhPlI6VLqPKxA5D61l0+9539d85IpJZEzD8kBzVTfi
         epLXOvtv2rd9t5pJrcDh6qOCc2Jog74g3sLx5sAOaWcwr2ngLcJEpmVmUl6ZCykgAHXI
         FG3ojbOA93O+I/hru2Fx/jEr19Y7LK2sIA89Il7NjD8OW0mbTQNUL/EHQKFjcP0Qv5qH
         jBfOW58LL3hWri+ptToMZnctOAxmm3WrxXO+ie6d0NHCum5M8mT22gxkyMzvki+QH6bc
         bM8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823126; x=1797427926;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7k9ENXXla7GEMVTAUk0LQA6L2vqkjbHnPOMAYMY0EZI=;
        b=XPcs3dBl0xgWEfYtEFTSwV83kbwSDMwQpiBFCbSASWs6fGrXRhHSWtSlUYY8OkL26V
         Ids02JA1vKnBLhqXYEhUOo2Xd/QcjQ5s69KcnblvFERFKWP4quM9yaumPdYvfBl/5+I4
         oeuoEsTC8hQS6qek0tdhaxcVl2gv8os5yhuWlUMxj/z2JzB+KMBopSTRgnloanPeLDSc
         8n4alvjQtMhdkpHQrNlB9A1CiLMOoBBHNkIZZdBPZcknIqGpyVsWxc6+cuRBb90LQuav
         /xb1IUk7lCyjTvcv6sDG7wN7B72+lcFVoHKX2DM3nPeAsAeoZxQGbiViqEWfKW2sFsKh
         SbQg==
X-Forwarded-Encrypted: i=1; AL+hErEXCn238lN0Pt0FIwXSUOnfUPfbEklyKTkInmNtuNiwv98L3xawLOypFC6Ou+3DJkCAZCg1sEUQHjP19Ho=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcP7A7PvAH1OV6IDrp4K2igS5/y8/C840PWO6614oxvq9E3Ulk
	uUqkjShjFGSnTxa/9EWxmNjHr4yf6ogSWie7/ZUqKUn1Ovuq4t1x2e5FkSFV2I6Ro/pLgaiCih8
	R9vP7Qzx/d3BGxxNayLQIDBBWx5MRPf0=
X-Gm-Gg: AZFdTZfMrLiScm8wD/RjPOnanLxaOEYZ6hrnm1NUOWXfnRN/+aRU9IofBSTw0dP9Y9X
	B3ZgIQ9ABGEg2XFQjwCBaFZXO8svY7WdQ0hgJLQ5JlBi4FjXg/LXfphZmFc8ewgJqpTfWmnVXA2
	LBR+Wr0+RdBz9oB8HbbiYGduKw7F8zZARnF42Uah0FR67MAVDvHBq3Or7clO8IAj47C0t04NGFj
	B49Mv516thw14/9P19raQAgaqMBJu3PpdYrPgv/TdvaJqJCZLH7vjWb5bCo1MrRdhE+/rjC0BbI
	W03GXvukh6vaYAmbKg8MHkare5KcMXV3P77lrQWTuSjjuRVHSrM8mdr8vFiV7uFVkBjx8+F7Qn1
	3JsyPKmR9VgKuVeNSrW/rmi8UQ8VwWWboFz/oFa8=
X-Received: by 2002:a05:6a00:4b52:b0:8e1:b5e7:a95f with SMTP id
 d2e1a72fcca58-8e4f998ada7mr2847931b3a.24.1796823125741; Wed, 09 Dec 2026
 05:32:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204135754.639574-1-unsung0317@gmail.com> <20261204135754.639574-3-unsung0317@gmail.com>
 <axibe_A4JWvLF_TY@aschofie-mobl2.lan>
In-Reply-To: <axibe_A4JWvLF_TY@aschofie-mobl2.lan>
From: us l <unsung0317@gmail.com>
Date: Wed, 9 Dec 2026 22:31:54 +0900
X-Gm-Features: Aa3M54rJr6AnByJHb4GfSHSqMTnT88VyGcFZ4PxTMm0nGaxsO6VUs7BTZS_pnDc
Message-ID: <CAKKLb64WOv5=VQvPwYsm0Z+rncuV69SKKjMHpARkw7Yw+Xs3Qg@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] cxl/acpi: Correct the add_cxl_resources()
 kernel-doc on a trimmed window
To: Alison Schofield <alison.schofield@intel.com>
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
	Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>, 
	Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
	Richard Cheng <icheng@nvidia.com>, Ben Cheatham <benjamin.cheatham@amd.com>
Content-Type: text/plain; charset="UTF-8"

> Please fold this into patch 1, so that the comment and the -ENXIO change
> land together.

Will do.

> With the drawing and the first sentence changed to show that layout, and
> the rest of your v2 text kept, the comment should look like this:
[snip]

Thanks, I'll use this text as is.

I'll wait for Ben's report before sending v3, in case it needs another
change.

Thanks,

Unsung
