Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029707;
	b=znS8w2Kz5z/rQFnRceEGGt1NnC9y8M7CvnzOvQHXBZ8VusArY/IZGqoQmmJDKVtonbaU
	 UB5JBmAnf/dq9pJ/n4Ciey2FKutTjaFVwHhCzxYnttMKWG9LbYA3fcSCIhAUUE1QOAfin
	 7ErX1dl4IQySgaXCaJAbeXQv82sRCGtE8dyWLJSp+GwTDOSFR9pt3PATHf7l+czyorcXo
	 gEVva17fF9DkJpcqi6QpFUwJ83z80dGj2ojqlLSPE3xncOM25MwJnhxqvzwMztq0dutQ8
	 FzAJCmhrIVmldUdS1Pl0I2cIXHyYjA2s2nFEZJPTJmHHkZeBLNYfk3CUjsrbAYU7YiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3TqvHxSuzXFaoWrU4mfoxPSQoErYdX10ksWbzvmFRaY=;
	b=iD6oS/xiBuldZ3VsWKTV9aimINq5WY31fl1NXpkP40sDt82YdpepWjp1VBzW7lZ7qZM+
	 xb8vNFkCGxU40EIeq1UZlkF5zquWbXG2sWckLYP/6MnVYSPB62F4lHSiUEigCs4NrwF2Q
	 84pq/zHhe9mFbACSbLiM9Saa6hGGSby0EcKrOLaFD0+YF07MdkQZLglp7T1HHW3GZlER4
	 5rqsv7WQzR7/nF9yWTLvO6djG+b5sFSRehqqTfLJcdSvHYhcqiCFSZaf2+ubU4yjKKnTf
	 NGecq+WuqYvHXnw7gI8LPSRKmC1j8jgXyhGxt8bCpXzrpgiMx4ubdirxlnni9MCW8qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A0V0ZgSS;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2211E606A330
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2211E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A0V0ZgSS
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e0fc747a7so6533399f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796029705; x=1796634505; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3TqvHxSuzXFaoWrU4mfoxPSQoErYdX10ksWbzvmFRaY=;
        b=A0V0ZgSSJnQoHCpkHENAiWeiNu0pCbPOrMiEVhszcL4NX7N/SQK09LoQmOEYCjBecs
         qCdWsapdhUbAVDnsGxaeKAzn3vdaq25N8hLJlzK1IJJFGSxhmddv5yTwySOTXy/O93hC
         igTY8k2lXUTeM1eerbnCrf/OTWEWs33gKPwRQKcymblvb0n0R+Rqi5GvZ2k63i9vuRpJ
         +zFLKScrLwDC0K3TPsgJYPpMFQle+PdICvoEHMRGfbGGbsXQCl5lrMDcZK+Sfpnhu8de
         SLoPhcGvyuWk+Yk4sMHmIXpsYEgbbD6EJb86tdu5yev0dNm8B1QxHR9Xz/29omyNZ6Zh
         DfFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029705; x=1796634505;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3TqvHxSuzXFaoWrU4mfoxPSQoErYdX10ksWbzvmFRaY=;
        b=W721XfbrdpdugsztDI3seDAcgsmrcaqxB/e5Q3wV4EkqW0jinPqYXhEZn82Hs7i/zQ
         nAFx6ATBRl6Vek1IMz0cSWSAXbQpjbOuIjVbf9NhfGfqotkNJ2GmD7kyLs9tBECb0fVh
         UsiQGsZgewU/cCnBro74IeeJJPUqIXZYIpLQ/0JZtcbIezjBzzFi2Sjg2GzQEetG15Dn
         lqaFSPBuNQcc+HybxaXQwe2WUrcChbm6tSYVnXJiF1WieGxD7qgBSjDwHpklkuYt0ZLS
         zBY3Y0q7SZp0jZYPu+1y7zOgMfeZl+dlvkT5bBpaadhhVBYm/9NP+x9YOp9bBMj7+Lh7
         Uraw==
X-Forwarded-Encrypted: i=1; AL+hErEnJakUa8qVthrfYDaZumGgjg6xXTB2Cy0p+klEbddVtbF4QUhyWKrB6b9zEJZ6TbrsRZb5VYkNFyXtAQo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IJ5phZ0catWUDMuo8p14RB1XWi6Sv0VTxwNB0XLXaja4gxltz
	AmWEigPaJMsyvogW69goag8wcSkvDlsl3V9csXJrRY54XpVzfSMP2FpWppyU+A/2yTS/PmbEloJ
	A6kwaQ8402ZuBhTNQxQ==
X-Received: from wmfo3.prod.google.com ([2002:a05:600c:2e03:b0:4a2:8ef:a5af])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8184:b0:4a3:5a7b:6002 with SMTP id 5b1f17b1804b1-4bb8881e969mr635533825e9.28.1796029705080;
 Mon, 30 Nov 2026 01:08:25 -0800 (PST)
Date: Mon, 30 Nov 2026 09:08:24 +0000
In-Reply-To: <tencent_1A58B9876E7CB92D87222EF73098C40AAF05@qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <2026112915-cyclic-cadet-1924@gregkh> <tencent_1A58B9876E7CB92D87222EF73098C40AAF05@qq.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130090824.2980912-1-aliceryhl@google.com>
Subject: Re: [PATCH v5] rust_binder: free minor on binder-control creation failure
From: Alice Ryhl <aliceryhl@google.com>
To: Chao Huang <958028483@qq.com>, Chao Huang <huangchao@kylinos.cn>
Cc: Alice Ryhl <aliceryhl@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Carlos Llamas <cmllamas@google.com>, 
	"=?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?=" <arve@android.com>, Todd Kjos <tkjos@android.com>, 
	Christian Brauner <brauner@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 10:45:19PM +0800, Chao Huang wrote:
> The binderfs_binder_ctl_create() implementation in rust_binderfs.c
> allocates a minor before creating the binder-control dentry. If
> d_alloc_name() fails, the error path frees the device and drops the
> inode, but leaves the minor allocated in binderfs_minors. Repeated
> failures can therefore exhaust the global minor IDA.

Thanks for the v5, though this fix has already been picked up into
char-misc-next via commit 16ecdcab15fb ("rust_binderfs: fix minor number
leak on binder-control creation failure") [1].

[1] https://lore.kernel.org/r/20261102144532.123432-1-adhyanshverma2010@gmail.com

Alice
