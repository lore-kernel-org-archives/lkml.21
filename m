Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963875;
	b=vw7ZMW7/ocBYOPp4CtLQ3m3uX5XH45JaEdHShyxM5UvJceR5pJFyMSKoMlzrzTrEDdAC
	 LDx474wB5TQ/pjnJP/ZjXGP+pixRJVYcsf1YIar2VYbs4NCLLV06s5gHqIzsD/7ZsT/7i
	 YjKLemmyd4iYTipICpJ6vdOE1bOYNXd716KmNFNmlN0WBivAYTSqgJ1QTtjjxIb9N5KVF
	 GQSHhwSYj0a2jJUumQr5gUPv+h42f2ILlwj9Di1PdmruyXoUQxwc/iURnM9v2g2sFYD12
	 K4cRjQsAOlFeiOetMNNtHhuYVceti35IlvNpDZULU60jWrq1T0y8yfaqysSFA7/8QEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=g3zxM5hUt8eoj8H5Z79ZVJb/xcsg9OvZVnFxpQmnx+8=;
	b=lCQq2AZTuSNhagMTaSiqkLjc8W2h8EgiEghi86tAybaiuTSb4Pi5h3klqxOEF+2yjEsT
	 nLcVcoCfCWaONzqyP8BvOQYI36pxFsQzjXtK7gI6aCjeUb7eMR1FoF/r/1ntaCovwpPit
	 xHGXqWNa485KITfS7h3TZXKLgagw0lTWTrRYIvltdesREA3lEBfiFu/gWPWEpIH7yH+6z
	 POPkeU/Nkx4DddmqLQc5mAou9dbNqQuwNLOC6TQCc/Oy3jAaVN0LpsTENBVKTOCyeJLHG
	 TpjjRKA3+moFd2Jj7hATyjytf484ZR4J/KlBpb8YLnj1VrMNOB8wmXKPIQicxXAYMlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pdZyg6HB;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF765606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF765606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pdZyg6HB
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c55ba309c2so1135427b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797963874; x=1798568674; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g3zxM5hUt8eoj8H5Z79ZVJb/xcsg9OvZVnFxpQmnx+8=;
        b=pdZyg6HBlDZWZ6esiqsu4T44XWDAE79Q1fT2pxxeKWFt/RX+ft6MDgbB4W7FCX14Bq
         9o6GN3/kDVMlXLqiHYjPzjcCqfHIKTAyqTpx7JONOcGACz4YocxdNzDsIRB9BBZgweZS
         DQ+m6e1XqMI2ryou96APdwwtH7LZ03IqqLhq5N4OwUxP7xicTtDpd9RJuzaxEr+Aorr3
         BVvDR9TkEJeAdfRmpR00I2uBI6gFi58eC3dhLIINxx7ewfhFjLNAXbYl5UHS27vepmoA
         3pTlFy+iTfvHSRV1pnfFu3F2Zh6cqRUppaXktYiIOmGd2nDTRHSXBfC34cIrVQouLu+C
         /fog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963874; x=1798568674;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g3zxM5hUt8eoj8H5Z79ZVJb/xcsg9OvZVnFxpQmnx+8=;
        b=xH3DL3ffGfrXZJ5w5s1aUsTU4bLXnKvISu1NDTJc6GCV1bIGAGuVWIbW2CXOtqA+ka
         UTDzvRRLzV1LOy0T/JleoO6rIytzUA8JYBNQ+uTylmWAJi3k3SdE9QuVhqukPwhhpx3h
         vI/XeDckZ5lHSS8eCeOhYcJetvPxHzT8MYxUdEdZRKMZmBw1qpEmbcDliFUL2v5ylIla
         qjVh1suu63E3zUE+uUpZF1GeYBrWOa6TVFU9goFZ6QsAmxZ3qQi3NxWwLBwywaPqjmNU
         qLB6cQJjONkeZb6UwBt6pxbouxkcqjjwn9wxIU+x+VhQtRkzFK1XhlN15dCg4CAQp4lM
         zXjg==
X-Forwarded-Encrypted: i=1; AL+hErFH5FX1ao77Bi9yQ+DrgGlrKBHzZWqzUdGfssaz/H6ouW9zQx35/241pRymPDlbi8SLpXuvb/NuYUtY3rU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyenLN8kLacN0BgyQvTyIw04uYxU9isSu5u8U375eQPKdGGInu
	NWKYgsEFrJgzEGGSTGu/NZaMqk2xF4gwf1fwCIa+o7VIKIOXMIoAwSdo3fEyMc2+toYlqW+QRTT
	hxGAztTx1RodqjsUkMemibGO3iIbNsz6E+A==
X-Received: from jagn26.prod.google.com ([2002:a05:6638:415a:b0:624:4147:11b3])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2209:b0:57f:d85:2393 with SMTP id 5614622812f47-5899a08c60emr2577353b6e.8.1797963873446;
 Tue, 22 Dec 2026 10:24:33 -0800 (PST)
Date: Tue, 22 Dec 2026 18:24:32 +0000
In-Reply-To: <20261222023749.299493-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214082234.52772-1-zhugl3@xiaopeng.com> <20261222023749.299493-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222182432.235884-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3] efi/cper: check the context information record before
 its size is used
From: Priyank Rathod <rathodpriyank@google.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>, Liu Weibin <liuwb@xiaopeng.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-efi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, fangxy@xiaopeng.com
Content-Type: text/plain; charset="UTF-8"

Hey Guanglei and Weibin,

On Tue, 22 Dec 2026 10:37:49 +0800, Guanglei Zhu wrote:
> From: Liu Weibin <liuwb@xiaopeng.com>
>
> cper_print_proc_arm() walks the context information records of a
> processor error section and takes the size of each one from the record
> itself:

Looks good to me now. The size_t arithmetic and collapsed ALIGN_DOWN()
check close the signed overflow and avoid reading past short sections.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
