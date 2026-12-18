Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797575829;
	b=2UA3JdyGx4vXoZZsfle6EAfQ+Y0CtMx4uVD1g9+Ln4268+ixCQLQ6Efv898aeA1u8iof
	 tPXwleFuQmC23y6RGK5Ek+FKN5DHxLxS4tRi8eczSl78p4mfBky1bblpBpqHWzjfqf3SW
	 1Xl0ha2VdJMpBKogtQp9uo4tD4LYNK5FzYvwODM399Q4sSoWtViHnHIWipaHutDucFd4I
	 IiVY43q7UeXw1Cy8e9x9OnzV/ACkuEjwb+px5FQ7lnDZqoFCgVGvkSbP6LYQOR+qmRCmN
	 Lh+qhT2ocFwx9HTotdFbzgW9Nm09DueE6gMttPxSP4Gf/unLS0Rwnxc08bXGrnlG8Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=jsO22cABI/CjLDPaheRIIaGRwbwhowga82CmteWSboA=;
	b=pTWkuFPCkirg3dREaAs6H6FjTj/Y5bq+G7LmBzoea7hfcEExyGM3vCSx6KhLOLrCf4sB
	 HU31RocXak4OhNMP5kb+VZ3aJ575/7+Z4xLwkVIMZl7Fsd866KVua2PXU+XmyYLrsJIOV
	 ZQrLSuoqSQH9/HNH3Qg15p94vLSX5YuMqzVQlP5iwuYJwbFDlAYRjH5qKTmplkJUZ9RCn
	 sN2qUegsg/n4nHl1/P5cqt2nFEVbTa1D5DvLT13THpFFiBmg1Xowup+2+S107PDumX24o
	 6w15kxy60aE1wioGqyQ/r+srRlW/Hw4gdAErk8ub1sVSAsTauzC1ciIti/M+JuMi2TQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8vPJMjW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41015606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41015606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8vPJMjW
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-680abc553baso296896d50.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:37:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797575828; cv=none;
        d=google.com; s=arc-20260327;
        b=EE1ZU5nJKWss6VvbpogWsOLwV1NRMYxQSJGu2D2VyYpnvLo9DISdDg/iqnsglGnlgl
         Bq1cNhUd2xsNXnmCh5KRtk9eiVpqYU7HKFEXMsh9l8i7EBtESIOhjqIpnf8ESlsTAn71
         wsSfcz0xUdCY0XXAw5RtYRI6soOftsU6W1Wg70Rl2lEyd2SJ84JFwKMbT31w2rZdx2oK
         r2Nj6x9LqfbOLpOirM8wQ5tJtnOHvqiKyBdzwHSaIyMYufJ/mceNd6v8M+rpSjAYsdmu
         335KdPkfZk/Zy8/B9K1J85wcanELJClvut4KTH3HiDnb56NPg0ogDJoEfY2pSdF92MZR
         JgRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=jsO22cABI/CjLDPaheRIIaGRwbwhowga82CmteWSboA=;
        fh=isrSJt2YCQFWsT7c8z3Wq0cRoHBdOBsaaBnbWg0Z5iQ=;
        b=DJgIE3mL1JNbSU/fAZC6lNgeqPyREmxKgYnrqoDiWw9ljUvNFbRihD4lUJpQCTZw62
         fP3VfLrSdpeH3Pr8I0R1CqRF3GAr36+1kpn4yFLBU73SxAn2Vu2b3fBkWFsZcYqyqJTq
         i1Z3qo7vKH5c8aRmaavoH0iymEbyDLT6B7ypIfyOuS6uScGcklOFVk+mPk+rFLRt8LhD
         sE47aaIOFQxIxy7B58KC7idAuS92xCkJXUnRDM9Ka8KBI6cXyc5yo+zHA1t06LL2mHAi
         oLiW5NcJDPfDPwVIFUsxaWBYTM1qe9Z5BEMyOn7gTkS0BX8wI8gtr+4QpRCkFkT5m3Vr
         1xuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797575828; x=1798180628; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jsO22cABI/CjLDPaheRIIaGRwbwhowga82CmteWSboA=;
        b=K8vPJMjWddmGIpOp0zWsIiV8ND5da1C5lYeajMKz1oFGYR0x/RmDJSErKB8oIHCGTB
         i03xyZaqbEGdvgsR2VlncEA7elXGci4hhbuvbV2fEjJuDTB9/U01yBxkG/Q/X1YpQPVA
         xMcIS6+Wf3/vUVwsr6suIAfMH8AY1utrS9gk/Dd0+t8fWM9aPOcxC17Wjg96TttdWqTj
         xaqJHPLP1D3XDLvuX6AkDcoyoTMbOdcEuIzEhaNCKWC5Wge4iu6kKC9gZa+d5xaXBQSY
         Li0B/K37ipSCwADhtgwiWzemSOP4IttulXNLObkNjJ6Zz3a8W3/+k+YGXb0fP7MfkGZX
         0j6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797575828; x=1798180628;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jsO22cABI/CjLDPaheRIIaGRwbwhowga82CmteWSboA=;
        b=gjXrghgpkWEwwuBujd7RYExhOAXOKlXVpPiVftYjuZphGOMR1+WWidzxS1reJCM8Df
         fTfilOXwEGWanJYoDi6TT9M7OXJkxQqbHmyLQeu5Ym7kJlHhKbakt4hr0CuB4imOCgFf
         JmT/l3rQQHYMQQhpkOOKewKyZXnuVb76icaIflNRmLtp5rhOlLo2s7nTkdK06xqn+uRP
         nAk8HXeuIpFlDxZZLQpIZCM1jLvLwqeVL+wPI6LJh/fiuEfmijatOz/1i0cvsoEi4P4+
         NdMluQELfXxL4mVfFefnERbo+VR4FsPAnV9ctyiSo3lrvE+9XWFyQSbupEPoZ7KYOvzw
         TJdw==
X-Forwarded-Encrypted: i=1; AL+hErH7nXOFUIwxoP2yFXIRhuU4/GBHM5Y+JqOby0DL0TYcm5GZsx/ef5tSTwIRQLArrGEIcGRb0tXwNwfOA8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSOquSC9/8yOyfM5zgrzcf82hiLvEKCeeT7nyPvN50vEWCix6v
	BuI2aPzPcQCfYO3nklkDXHlTR/FSFoYQYurbKenRycuyHU6EHnUFG0Rz5yGXR0kXhgvgjYEaTGz
	qyglq/6aeVuA0oZKt1Q/dLKQevUPIB3A=
X-Gm-Gg: AZFdTZfQMP+E+lJVJYPoo3RWJu79nDoxb1lHaR4cFGdIYY3IY165rYJPxHyY6CMWnfH
	jqVvJqHKiDC0w+OpSsZCTJK2wkavMiLRmFkmvwxKEfUgglGJPIehytp3t2RToVMROLvgOtvLXtU
	k3RjxnrnYVHxZddldFh5zVjnVnJ3gQcC0xJFxcUNF26KWpQZDKB5gwYC0K63CV6oc+SFHvBtXf/
	zfQWyDt89IGR2b4voBZ8qhBcYX47gCM2ZPfAA7hnxB/1TlBxL3FsIhCfHfwRxlOPhjnwD/jnOYr
	xff/GehZ3Lh1fqwm9UPGHuvZTCXBSs/elhZ5nqIZmxJv/8gCFpH35XujGNxNW1mGpH3tX23k2Te
	QaXsbJP8VE2SIsXr0B/z3JPGGoUCmu0bLv8N985tUw/huF2bimh59WxFLpOgS5PBkjq1ueBEcjw
	CrA5L0zHVZBBrLaDGicS3xX+vikNRYXDj2HI15cJ7pWIACy16zPLfGPhTcKsU0TgvffrYvrh3Do
	pcg9YeFagLmKKswDu/07L1krCvMsBPnhU0TRJyFfoCD
X-Received: by 2002:a05:690e:80c:10b0:680:ca4f:9f14 with SMTP id
 956f58d0204a3-680ca4fba9emr792594d50.44.1797575828344; Thu, 17 Dec 2026
 22:37:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 22:37:07 -0800
In-Reply-To: <aySmx-SheYHkkE6o@fedora>
References: <20261217084052.499-1-luob87709@gmail.com> <aySmx-SheYHkkE6o@fedora>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Thu, 17 Dec 2026 22:37:07 -0800
X-Gm-Features: Aa3M54qpUAsoMwTPvThv8CZdq4NNb7Rj6BztnTcLnQyMYw0vCvCmW8ZUsvpa9to
Message-ID: <CALa7h7GOqXyNwQZ2PoWfO3CkUT5JvtNWLcHT-r9bDVEoc8gcWQ@mail.gmail.com>
Subject: Re: [PATCH net] bonding: fix 3ad UAF and resource leaks in
 bond_enslave() error path
To: Hangbin Liu <hangbin.liu@linux.dev>, luob87709@gmail.com, 
	Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Lin Jiapeng <ljp1205831794@gmail.com>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

(Resending in plain text for the mailing lists.)

Hi Hangbin,

Thanks for checking and for the pointer!  I verified against latest
net-next that the err_dec_slave_cnt leaks are already fixed there, and
Jiapeng's series covers the 802.3ad UAF.  Please drop this patch -- I'll
make sure to base future netdev patches on latest net-next.

Best regards,
Bin
