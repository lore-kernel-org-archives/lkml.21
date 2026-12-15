Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797301455;
	b=tYWBVhqE1XTPZ8TRzMbZC9xDlHKnfWW9718lJY0/JXjWFrShh9KHr0yt86YC/6Y//6bg
	 DMkjCc5AFxZweouDb4Ns8sMWcrQERLTkFQJrQZKprhNjG15LN6t7HsRPaIl9KbtvwUa+B
	 0WCIHaws+ptkGLL97JmK7t6bxZENh7w14R88PSx6vCjSKvUtPO3k97EpmZ+vY3Upnsdg0
	 eKmXWe/vV5oMyKHdKycq3TVYeLeMRaURpFITVVBWAn09EjNiEL1JNt5qmIdcPb9ZONK0L
	 AaT2PYTrml9Dn9Wbwy15w9lzCXQSALs/qgjQuYEXlDgl66lcICfZXIvFLljtJAJsdrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=V42L3K4HUcxa9n869X49joZIeJqoe+wCE7LkyviOhE0=;
	b=T1/peIKIiQtv6LSyG8Bmm1OM1b+EGm+kBxsJeHWFYUpEIFiuDA+FgsKizGemw/Qc+MkO
	 iXNVhZOgYxGrmnbrVHqHu+/vm9UenuOoXzU2OdjwuXXiOSc2qmSIoxriyxqmlpcH6RnTk
	 zxRlYEEL+3prSafljMOaRN9RzzU3gSqf+WvM/+ZsPuAHQ1dsctVnnCfnN6QFCO9oz/qm6
	 ph5XUbbVaaCdy0e/q0zdhSPxI2QnYh9gfyG+WNtvnNKw7Wcht23orY5oloVURr3LQ5kpt
	 FMpeSpsxsegQtCyULabOSqYsqurCBXPyP+OteAXPZ7RP1dU3Jl8UyDnbsNV4NKKLiPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiuLesN3;
	arc=fail smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380D0606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiuLesN3
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-677bc4704cbso285788d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:24:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797301454; cv=none;
        d=google.com; s=arc-20260327;
        b=reVZ8mSPMSBFn5VGoebgYh8oQUeuIvb8e5g6eQNDw7KXz22/LVC6KpxFGxjtww03XC
         /ZA6ITRqpshoFxgTuYFdAEntF9Yfsu9V55a8BLkN5gO6JASA+pcwZg12qwIiAbpkRn+F
         6JW6HvBUih4pKHM0tAehK11jnXOFq7BEGVL3t+kvR1i/7oSZV2dnJPNp9TbNwQP12bHr
         /cOKXeywNJQhHgRWurfWJAVx7yO1eiGt4We5eNcWSWTrAjntzKppD23SOCveD3VnxMLG
         po3dzgs09sD8vDxD75enBPQHdNO/Kt3pzJAzggazP7hhCf1IcgOJMDnx2qlrBqCvZfXM
         AcvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=V42L3K4HUcxa9n869X49joZIeJqoe+wCE7LkyviOhE0=;
        fh=wo0m+o+6byq5pRxeJY9kkJv+dW5/3ykx+Dx9WgBSdN0=;
        b=qrEghOPtZ/xAWSwbUa5SH8o671P1MFvsXlw1b6Fhnno63Lw+t/yRunDQnHPtcS2ZFW
         9BHLPzHrg8OA2xbhZB+dRa0KiQMvk7ivmJZffMFGkYe5jWLowG09ZxF4sNT1Z3k7uLg1
         VgKg5VPX4kXV7XjdI+vssCv+pxfcPqi3VTnH8OzzJn1Ie9i2zTbghit6vQfauqHRWgo/
         ZFw7SALNcSUPQjq+ijLhvf44j/hgPWJt+Of+2OLVVCBrRg/6hCe07/be3HJclBl+XoMx
         6HPcCsQROK/BnhqFmLrR6blx74gRfgF+75Wyd7zbiVYdy61lWU9Y0/dlkJE4m/EypJlh
         /iQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797301454; x=1797906254; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V42L3K4HUcxa9n869X49joZIeJqoe+wCE7LkyviOhE0=;
        b=tiuLesN3D6RGcHpMRlqWrU0HQas8kAQsIJKNBdJoMyV8MeLbKBPs7GtSNIXkrMzKAD
         eXep1x7LxH3+TfsiYrtn13DxS2KfVVmEYfhRIQa3i5XTwM41JCJvO5xDOEalzZnlopQG
         GRSZ6imxWQyloo2pB5H2AvF5Y6x7Z2W0MyuH8Q53E3xcRK5K4btOwt/tFNp2rXv9esG0
         JnfxHRxV82vLWXFuxbJUkKB0VxBFxH2ojVel1gjD+D9xywDbiq2d4BNTSt4fq5I+rk+p
         oATvN49e2suTtzZVNrMto2OmH3QKduAh7GQOdsiO+ijBfu6qPbz3vSAiEEwSk02+Ca3p
         8UwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301454; x=1797906254;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V42L3K4HUcxa9n869X49joZIeJqoe+wCE7LkyviOhE0=;
        b=OOgL9Gx9WPXCa6MjgafhQSWkSqD073FwWHb6GdYc/SbDUYANR1WkQtZUxyDv+drwIx
         ucxFakD/4r8iA5UDlgYNS4Ym7MB2miRpmAAfu4tyxIhm2YqM0UY6FhmlleJMbjuYkaf9
         Ne/t25nSzgR2+nVopCrl3JniEv8nTI+aloWd460lf/qDZtM1zxTNJm+7oVYtX5KVORTs
         k87C7hlci6u3TPA3weRwGYLTiUHTQonUR69LBQb0/IBvBmT91UqNkxSbuxJbXJzagymO
         Kdn2NgNLue59ZLBVqrPb7xWKdbSwEPlYRiCAxJ4YiAFMh9kg7JjvrkwzYojujy95a2K9
         RcFw==
X-Forwarded-Encrypted: i=1; AL+hErG6M1OQhkP2BH6wC33gMrcx05gksmZx6uoulsDrmlQ6OEpTlTsil7x2iDHnfe8EQnDpEmVZKx8sZtA2OM4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNa5wP+Kd8Nm6ch6Yx+/n2khe54QbiszfVgDofdyaiNf6f0R/h
	axwD6v4QrQJbGELecxNLHdZv5WPN1MY+WKL8bm6JnHg4cuor27YC7qQ0BslDCVU7aJ38UWwWm+9
	TDnq4LzMMc2anQ2+uJZSSzKIvyWv+xyk=
X-Gm-Gg: AZFdTZeFCjv+7izu3/xTMzlZnlKvXu6LtTdi38mfvUolrB4bSi4ZRcdpOElR51GHtcO
	DrB47drOi5QgLqkw+kXcGasNQdRJtgWmK+yC8xDxX+BFCk4E5NCe37iLIHixJvvimNMT9Q55s/E
	cn2ABKSJHvdYKf8oNLtOrEAC1JxfM8wYpkTCwRO7VdXhRZswuQ9RvT/zEZfeLMwyZi44rwAl9KM
	X/ZKeda2OmJjGNt8xZO0Fa0aA10HOGVt1twIlKg0E94L4J5IcF72oGCILClb2xBjlwR/9ZnQyE9
	kDLjgWvi1gitSapw9OJIOdgUyUVdypoltXKc1N+5GKLaK0UUjq8wZk4uoJz8I/a1LgNYwZq8adx
	bqdi66xla6iArNJzT3Si2HDFJTcY/2M74MVcjdA==
X-Received: by 2002:a05:690e:1383:b0:67d:b8a9:2575 with SMTP id
 956f58d0204a3-68067dc6783mr2595257d50.30.1797301454290; Mon, 14 Dec 2026
 18:24:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126105325.2521938-1-luolongjuna@gmail.com>
In-Reply-To: <20261126105325.2521938-1-luolongjuna@gmail.com>
From: Longjun Luo <luolongjuna@gmail.com>
Date: Tue, 15 Dec 2026 10:24:02 +0800
X-Gm-Features: Aa3M54qVcY5dQI1gK-dAqVDaTOxqC6w3mipipTgLAnAolo8KAI0odqipIE4HlMo
Message-ID: <CAKL4jwVsRsuCM4wQ-wWvAaMu5xzAjmgfitDTaxTQLGNK2=iQFQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] objtool/klp: Fix the offset and length used to read
 SHF_STRINGS data
To: jpoimboe@kernel.org, peterz@infradead.org
Cc: mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org, 
	puranjay@kernel.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, live-patching@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Gentle ping on this series.
