Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353301;
	b=QWF/umddF9m3Uue+lv4Rn2uathGE7tHSPtH4mxRUsTEa1Y6yERvWrhU6yahVamA4QnxT
	 8mI+SDTYZAeIZ3aydHRCK7DNexcHhAx6Cs5e7c9zPhEmA0fPlzqDH+YS9L/QjbpjTeC0k
	 dmU29YBzsYudybd0WsggdDW6BEAm46KY8Evp4qn7BbuGOGf6iy5BmuPPtKBHVoAnYMqR8
	 yjS7Z8zqIq9Jzr6kWYLLQABsoNNa5vGWNSH4yDF62MiA7Ly/pV66DfWkcurErXa1Vxl4Q
	 YKlu57RcIjo0SMaWKj7tCMUIgi1aFx8gP8Y0s1qIQy+F0pvr/fqbL70z7W298qLY/cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353301;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=6bKQ5AvOQQLPMHg8L9O/vnIUgY9AzHYoFGLPPWtN558=;
	b=yy3RaDyMEpLJvao7UVg5WMv/epU5FGIFRsBVmsAirJi51Sd8rysefrJDVBU6YjOayi85
	 Rm4oq2KaBGWIu6dl/u3Y38ux8mN8/NXEJGoVhu9VNzq/m4dCj6eqQvvQCZPLt3jLe4gJD
	 jvOIErhxefkJFBST/XiTqte/seKIBdZVuM0SqS9i0Ja2jUjbeeLGadMvh9GKvEfA0fGsA
	 OiBikVXXmEBZh5Dhg3RqRxnlfkEm3V6dcJRbxjxPbrmaNxjrprbIrIK1EDS389rC6js9T
	 akKJmNh5L9UVMaXvKv1rBNAVJACOVFhsLyFMI271mekPhawuC7IJXEfK5LH3tUScZEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLUs5OhB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A75606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLUs5OhB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77C01F0093A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796353300;
	bh=6bKQ5AvOQQLPMHg8L9O/vnIUgY9AzHYoFGLPPWtN558=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kLUs5OhBAbtJhlU0RFIgVazlzSytE9bh/PH9yyQlN2+38SLUJANXGLBUBSF1NxGJT
	 3Dfv9uj7BlNS/XXitxvfVGflS0qayh37jIkTypvD4+ob74w2ChqL3YAaQDnLZacGbk
	 CzrNfP1JsO4EcLRtQywQ6/8hacX4iHrDdF1pFj9y79I/R8DFVmdjyPcU4Qt9AiAy3o
	 6Z553HXBsa5bL+D07Ycyr82y3YY5RYxdWWi1yuovhjC6vqJZlHcoCQFzZVcEV5QsnW
	 yqUvMUH5i/7/swww8HWbPdih0nGlDf4CTPyf/TYrG+AHlWcm9cMjvfRdaKJyGQXwqo
	 pL9OS7Q4iJAZg==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c4d581da0aaso71234166b.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:01:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErELVAOFolvfUoBKsluhYIc69saDRWQ4lkOwHO+LK9dL0ubKUX+GdpWQ/r8iGvhRU05Txu3sHmBrrJYsLjY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mBLDXBr0IX9hMOBNKs/c+PpvmYiytNAypa5K3gPn1QGn0RJIH
	0sjSXG8DoOuMiUPU3T6Bi/lezqgh85hNQECFHshMwmTGrRWBrLOaHg0vLscDl1jupxNBCruyvfn
	owoxOM8fAeVg5PFKbp4yl+zb0n7Xh65Q=
X-Received: by 2002:a17:907:8b90:b0:c49:c76f:dad4 with SMTP id
 a640c23a62f3a-c5262470b42mr32251666b.31.1796353299353; Thu, 03 Dec 2026
 19:01:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-ksmbd-conn-state-rsp-v2-1-055ed29234dd@aclaesson.com>
In-Reply-To: <20261202-ksmbd-conn-state-rsp-v2-1-055ed29234dd@aclaesson.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 4 Dec 2026 12:01:27 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-7F-JLOWLVYPaJe0ZKhkKoyvprTA-agJ=dzkQ_51ukzA@mail.gmail.com>
X-Gm-Features: Aa3M54qrpv4LIm0whX-Cw-N16ufhd5XR89yQ6kioObotqYpnf8RhVb0Q_wIh3Do
Message-ID: <CAKYAXd-7F-JLOWLVYPaJe0ZKhkKoyvprTA-agJ=dzkQ_51ukzA@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: build a response when the connection state
 stops a request
To: andreas@aclaesson.com
Cc: ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-kernel@vger.kernel.org, 
	linux-cifs@vger.kernel.org, Ian Bridges <icb@fastmail.org>, Tom Talpey <tom@talpey.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>
Content-Type: text/plain; charset="UTF-8"

> @@ -179,7 +177,7 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
>         int ret;
>
>         if (check_conn_state(work))
> -               return SERVER_HANDLER_CONTINUE;
> +               return SERVER_HANDLER_ABORT;
Could we return credits already granted to earlier commands without
charging this unverified command? And could we validate the request
before signing this error response, or avoid sending it if it cannot
be authenticated?
