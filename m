Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679113;
	b=dhTJEi3mFQFGQ20IUt6NXofIoiueJPXDhcR4Plh1flKdMijQYkHP517eJzqVQoo2izqH
	 sp4HLKFiUB319xOQSdnqSe3KHcg2z69Gqdgf6XgBdmgsbOSCfiQEX7R41QJDXkObBmQ4M
	 5kWJRQgd9vqAcnQmnxOky+r2BGvhQEo60aEzwK33gOPh6cHQJSk9gntNKiXT9y2hCB7qp
	 xKqKrEc1KU5rxA3MBOBpAk/Vltmawm0Z4o0BXUXaNpkBM4mF8P/9kWs9N7cxbN1veyYQ3
	 gSO/xjmMOBlFyxNheqL+aytHCPSDpfwEiMmOjK3H3rRCowjR3DpyjbXEE1G1EOhp+Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679113;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vBMESyONLuJOBFukD/1l5mqSVzOQpO3yiYpgHly2jxI=;
	b=T75+4XaOoGdmtfYqNOy9AYUWpArv6HjBCqeoBeuAw1GCjzfxJe690dWstDVQmCLfksc0
	 XB8OUKwrDv9tyVJ9lbm9ijQaJZlANrdYT+gCQXhs2FviYfVJUEIJhOVeNp7C058gng0jC
	 UyBXWvbeFWWD1iorQbmYHkI4f/Io67RWfMoZzhXPKkpy27K8GqmVA4UkhkKxXvF4bIFYd
	 2wfza7Z4cdduWICxzijLeM4wEMkBwt50ZeBtabwQmBQvscpbf5DmRffICe6d+VfpZUJfX
	 S+FgOT7HmSBKGtEsK08nOcjCZXQdBUQFnLZF1j9BK4kkKIyZRLJzjid7isvOpgAuaeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqxm70gm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFC1606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqxm70gm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D0C91F00A10
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:31:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679113;
	bh=vBMESyONLuJOBFukD/1l5mqSVzOQpO3yiYpgHly2jxI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kqxm70gm7JvLrLB/0wAEEnaG3WP/hnYf+EkOPXMRO8+7QL6PChn7mJKQRzPcZ4vgb
	 FWWqLdSWuUESOOEHZRkvQ7ZMq660oLD+AcnOTn1F6+cOQR9QCdtSO6PyGysN9F5F4A
	 /dn174yHU2tUMiA5yFo0LtQTEfphbZWe6iHnWpYHKwNROTys9ryI71IPEI1Xcb4GuH
	 WoluJxF0X2WTFuuxs4OXID6hYds+lgfAG+Yv+Ig9P20MDn2MIIgLTyr4a243/oxdb8
	 sp1Fn523GpqoT52OtwDFO7F8qk8Wn4OzCI0nVNPfuTBApCC1K+Pd2QtfwYf3ZeTEPU
	 ow918N+c9PEng==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so222721a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:31:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE6QlmSgETmpm7ZMNsPgNeLCNnBaPMhL02QJD5E6gvTiyVr/iNC3Cjb+wAGKZBSxc7TdrD8R9TthQBXUn0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa7zuJ9vloBQ3pvCFzwoWH/bYUBr2ckTjoix54hnHXj8TmII9D
	nFi4RBenTiOMmXMqsck2Sw/qDwQtrqNfmY87W2oQ7hd9nJaBmVQakURLP/xoqR2rPz6IvY+VbOX
	n+DXufZARP7WqMthlqhhgaksJVxbSPHc=
X-Received: by 2002:a05:6402:4286:b0:6bb:9224:d502 with SMTP id
 4fb4d7f45d1cf-6bcc22538e3mr6318451a12.37.1796679111929; Mon, 07 Dec 2026
 13:31:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-ksmbd-conn-state-rsp-v4-1-fc78223c05a6@aclaesson.com>
 <20261207190257.3215720-1-icb@fastmail.org> <179667299819.849650.14310097680122964499@aclaesson.com>
In-Reply-To: <179667299819.849650.14310097680122964499@aclaesson.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 8 Dec 2026 06:31:38 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-sn5Ve2D3Q1Am2nWe6BEsONawFLT22DHYYkiknK=1=2g@mail.gmail.com>
X-Gm-Features: Aa3M54rSgESJrXiyPAyKRl4TzsZQkof9COEZM-UGFex_i0GlHfhIqCCgDyE9iOg
Message-ID: <CAKYAXd-sn5Ve2D3Q1Am2nWe6BEsONawFLT22DHYYkiknK=1=2g@mail.gmail.com>
Subject: Re: [PATCH v4] ksmbd: build a response when the connection state
 stops a request
To: Andreas Claesson <andreas@aclaesson.com>
Cc: Ian Bridges <icb@fastmail.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 4:50=E2=80=AFAM Andreas Claesson <andreas@aclaesson.=
com> wrote:
>
> On Mon, Dec 07, 2026 at 01:02:57PM -0600, Ian Bridges wrote:
> > work->sess is NULL for a single SESSION_SETUP, so this block does not
> > handle it. A signed single SESSION_SETUP gets an unsigned response, and
> > an encrypted single SESSION_SETUP is answered without encryption. Is
> > that intended?
>
> Hi Ian,
>
> You are right, and it is not intended. smb2_check_user_session()
> attaches no session for a SESSION_SETUP, so a single SESSION_SETUP
> skips that block: a signed one gets an unsigned response, and an
> encrypted one is answered in plaintext, because the encryption step
> needs work->sess. Both sentences of the commit message are wrong for
> this case. Sashiko's review of v4 reports the same two cases and three
> more points on credits and on how the session state is read.
>
Hi Andreas,

> Namjae, before I send a v5: every version has added cases to this
> function, and the reviews still find more. A much smaller fix would be
> to send no response at all when the connection state stops a request:
> set work->send_no_response and return SERVER_HANDLER_ABORT. A single
> request got no response before this patch either, and it needs no
> signing or credit handling. The cost is that the responses to the
> earlier commands of a compound are dropped as well.
>
> Would you prefer that, or should I fix the open points in the current
> approach?
I'd prefer to keep the response path for v5 and fix the remaining
review points, including both SESSION_SETUP cases Ian raised.
And Sashiko found some issues on this patch. Can you check them together ?

https://sashiko.dev/#/patchset/20261207-ksmbd-conn-state-rsp-v4-1-fc78223c0=
5a6%40aclaesson.com

Thanks!
>
> Thanks,
> Andreas
