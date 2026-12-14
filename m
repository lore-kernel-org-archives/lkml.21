Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797263181;
	b=Qv4n/pYrQWku+FHyK1tOMS5B6264nnCj9bgfTZ1nwUlxc87AzrNztbv91BQ3qJPtI/0w
	 pHEwxIcaWYdIev5qyPYTODW/LqwT1vToLuVia7ozpZfCsPAhxIFZO2N3c2zw3Spp740FU
	 2ZtsnEs9PyJO0bbW8HP/2ow+jg4jCYsPmLDDsyut4ArpuqMBpT2nmALvFIPxHixThMowL
	 FlOMSr8iqi8mwcO8trAZ0furqalLEQ1yENeWHaHmFZ0NxPnPLn6iJfcec/sMGIr4ssE1L
	 Ef/74TTHsZMvByLD+i1BM4eFk8P8LYQ68Y18deoLQr50gnUKwIEhsxkmgcGGdfTLQSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oO7PeGpZBjCY2DwWVGkT0SCf1tueZ178irWddqtVUVg=;
	b=W+lP3uZkNvC3f1iOEHh9ur9EH9yg98PLZdE/IklLti7QqEadJ7AEO+Y3tPT02gS6beYp
	 1KaHav8DWb5vOHtwu56USK7GrkdEfUPwTZVteddH76RU8DkZ5LkvnvahgzKK4+rX/DHul
	 7Wyn8EEshs/Za194K4zFDt5dYbUqjWt0/vWdgq+hyJa68jdE71IjZBnv/dJjYI5mk3Ci4
	 3VVKiHKcIThp2XTx7Oi/UHBWsf/J/fRukpsu6yzt3yrFhs/FsjHOajW5mPOCyZuxqcNv9
	 xpiPfPobPyIhftoEIGkScRsZT57RGHiuK//58OmH14eS7Hog/VopQrJ6fOyElCccraw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycLVaOZZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E429606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E429606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycLVaOZZ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1754778eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:46:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797263181; cv=none;
        d=google.com; s=arc-20260327;
        b=giOrqElUQSXi3XE48iu7l6BXXUlzoESqKVFnz/s1ci2K4gBlE33gHxeUpcX+8RyMl9
         XmwUvZCbFI5RPiuZw4hGphFBMSmGlXEHOKSntKLMRLI/Y8ZBu4yiw+hiHfXCLaTzmqlL
         Ezw8SfTcWCDqKMaLUCHkjp42RvYJaah5XrBhikTNFyfcBE3dLo259JFCoC1eWGJkviUG
         lqN6sud/ocS6uAvr+fHWMQd3hMMwRatiplC+FuRMqa/uBEXuSh6bsaGuBYZNxH3Tnf8A
         /G4ysO+4i1Z5dto5+cC2yDCWf38K7U5Wv0blQhI/Iz/WbcP+FVQ5yT3kQfmBtQD8pRNl
         CINA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oO7PeGpZBjCY2DwWVGkT0SCf1tueZ178irWddqtVUVg=;
        fh=/9eKh9RzqaxMRAH1nTEuspGEHPeHl+04Gi9AeiyijPs=;
        b=ECXgD3QPm0HNFsVsKbtD/TSR0uMkaVg5ctuaLVEQGso2taTSFh7qe+MUnViWxqy0Zz
         x04m4AF4YiTaibBDG+5oBm3kNjv6Ij6mP9dYb7JlrAfwFYVhj8IfhfY3lcNFOKwD8c6d
         CBIRtaV9eZ78DIvOP4qMEmbf+cRopVe5J1F2a6hMkF3hzjg3EBma2G811W80S2D1CZau
         q9/j2vn7bKBJjm8rU0pAZkMnRAWWJyF8hSw9vLMH55pTwYfO36J9G05Tlf7j3dSMPldo
         SYokuVuPl/fJDRPWKc+MfIr9iCUy4cHOjtGF8ZaY6E2yGjEcMPRCXqjCttWGs6CerlKa
         D79Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263181; x=1797867981; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oO7PeGpZBjCY2DwWVGkT0SCf1tueZ178irWddqtVUVg=;
        b=ycLVaOZZP3eWkSryEdmhU7WtvjRf/wO+05fRdkBF140uic2q83orSPiAuP6uHHML92
         F0AedCb86Ngn1P1NzCF1Qhy+3j/vBi+uWMLNq1R7w64Tsdkb27lKuyY4QFBtvMKgZuyT
         4XzCvdf/Bi45ik4vosLviw0UrA/K2yCbOhPrk5NakXg6ep+xrlsAjeHfOoSzjyYxOWJh
         r/utIQqmSW7dE/0x8oYGGQHoT2KkQbHW3A1SYCTUq6GY1YID4jB3TUCmQrGAcs2PJETF
         117bybNoS8N0bEUbLia718yrnksq8HIYRHABtT1FXNsTC1PjZZJNeWRUBENMDx/MXgpi
         3iTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263181; x=1797867981;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oO7PeGpZBjCY2DwWVGkT0SCf1tueZ178irWddqtVUVg=;
        b=XZ3aKDEqMF86CUXM/suMch/ivhQ+4GXpQSodTQh9vbeKZaN1+vR7gAgF9F6jbtnTW7
         CnzzDH3JlHlXYSwYlmsXOtQZR5DHTJtkwS+f8UDQSzGnk0o+R0gRDcHDJGvpKxkSGNNq
         WL0wXqXNby+xhPHaKO5DzGI/hMeJfK9cBs7eAVFy5YcarApTzvstT81HMIidwCpt+Ftl
         kg2vVS/ysRJX9c4v2AeS8S7aVCT4B6Dhg3WwbuaprvIJQZ5pJnhjC3SLsmSzJ7P+Mo4b
         0nX7b29F+pRMEuWe8LZg30nH/at7JXT4i/sx6M2fVV229dAnT1nFALXw6hZ8dhcAJwSN
         +7Og==
X-Forwarded-Encrypted: i=1; AL+hErG5WfhSHvGxGc48cBm8ZwXi7edZeHMP4wJ5oqOUkE4jwbP5eRz1a+JrJ0VZZfz6Idy7GrlYbJZT7nSefAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+T+18MzLcdt0EIf8Cv36CCBytqnQXDcHdHwDEWzU2FHBxM/UH
	zA0KR3xGkOrpzWnlvvzw0GFO9Ckv9PLAQdZ6sxwBufAg+IM3HQBmjcPzZV0YxHLNJ7DT1F79aZI
	PrhfNEHKeW1egHibo/Pn29bXsMM21EKBYNEdAUazZYg==
X-Gm-Gg: AZFdTZdi0BwqLDU7hjvjJ4GsSoV/tb4EWcD+5Nzy3xYJ9wl3Jvbs7fp0+yDQPKEudsT
	hBLy1nRkBJQW8GUPJjiY2abcVNaii+3CSxMUANaEgV/mgpsw/Fo9lirtXy8djjiARO9yntGXMjw
	CT1kv1RkOIxVCe+UndlVVDOPn1uibCbdOIIkd+UKRZNpN7tvFYjNmHn2P3PsOS6gA66OUXxZZai
	ujyI8guVzGqnqSwxtgLoW1ACyRPkt9MPVgakg1Aab3y5tGV5AO0LngUbAfLYmjaB+bUB6ZjXPLz
	Pn3NrFfhLUuJg6UOW4/HiKIAVJkhEdPH5C7d918IO5ISqRfkMC3crzD6kGtxkRCguVCeQvpQbNQ
	AECm6KX7qXyGkZGuHXfVZXyjjTwN0BgksfLrS
X-Received: by 2002:a05:7301:650c:b0:389:eacf:dc26 with SMTP id
 5a478bee46e88-389fc99a7a8mr8094131eec.36.1797263180357; Mon, 14 Dec 2026
 07:46:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213063656.1523948-2-oss.patchbox@gmail.com> <h3bb5squuu3r5ohcxuphyngzw2mh3e3c6xogs4msjacibilrrp@qqfjef4qceer>
In-Reply-To: <h3bb5squuu3r5ohcxuphyngzw2mh3e3c6xogs4msjacibilrrp@qqfjef4qceer>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Mon, 14 Dec 2026 10:46:08 -0500
X-Gm-Features: Aa3M54pmaTQNnU-1d-stpE8k68KojYtb7YnFLAaLi_Bd1mmzoCG6v89H_BfeFJw
Message-ID: <CAGG=RgAF0Fhwf=7383fO7YUSmAKHuBcax8r5Ju8nUAVjTyg2xA@mail.gmail.com>
Subject: Re: [PATCH] gpio: virtio: use the virtqueue passed to the event callback
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: "Enrico Weigelt, metux IT consult" <info@metux.net>, Viresh Kumar <vireshk@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 04:21, Bartosz Golaszewski <brgl@kernel.org> wrote:
> What are these dependencies? You don't mention them at all in this
> email. They are in other subsystems. You need to make sure there's
> an immutable branch containing them I can pull or resend your patch once
> they're upstream.
>
> In general: please always describe dependencies of your patches.

Sorry, that was my bad. There are no dependencies. I made the patch
from a local branch that had unrelated fixes and git format-patch --base
listed them. This patch does not need any of them.
