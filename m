Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797576672;
	b=A+EhCu5hT/wNUx5vtYQss8E8cOLiV3F10rQPDduwz2R4wMbH8h4vNQRGjNYduqvVFJYs
	 bj+WJtH+lQuTu0S6lGPIQd/PRipOhcrAc+bT1QSGk7gv+v0opm6Ynr6V0eTU9VdZFgNG4
	 giG2mtaqTQbA6t62uUwR1rPMo6e5/Aunk2JiQt2YXyf+qxcS0h4c0wvSx0sh950GJtuzT
	 3o12b7o1L2SFKjMlBCCdPHjbUAlNpD6b3fMz6AgZx/GK2830I20oxfNai0bPbieSoJgHX
	 uYVeoRX2DfwQlxAKECMKCgSpOw82inYOASkyge8+UjjIrhu3nUKnwui5TOr9PGIjnSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
	b=yughaxt3INfsgwsNokbMSwVw8Jg5fLddDr5SBeVkrCfgyWFxvqdJ7krXs9hcNr+88L7A
	 R2u3sc1DccNCQ+VCw4q0KAMb2hjEaVQNpLXJs0L9QfIXBl7epOb6NfqN08S2rgkjQ4LVr
	 OsABvdjJK03jeLKPmlXCTXscmhFUsOmQ0t9mpq4taIvGVYIGkipG67eQ6kf5yALeMCp/u
	 VuVpErm3wWzccWK97H6K2rX/zlrf9/NGRlhByoK0k640/D1vQiAJqGL91hppj8UdW87gZ
	 o7NFz1759CE6BEdTe9yynCHZmA9KAxi3aQkBXUA0ZkAnOLmMeqQVEMxtD3eUd/wwd8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=BPMhysl6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F3B606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F3B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=BPMhysl6
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-923f5ac8741so15953876d6.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:51:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797576670; cv=none;
        d=google.com; s=arc-20260327;
        b=dGIe8TH2w511ZukTRsJq0x492lwojl+h0qO7QiTa1gMgPYjme2BhdwLhP/Qbvh+aNh
         p6KDhmmXYflRCIjwv4ZQwY2+ojXzdgTAei9+HRtWunwfLYrs4yOa7fBtQ4fq3J9v3Pmd
         jiI4Y2LKAaqXENzlBckQEn8SKK6Z0HVyP7QZuxUYGYc/k2XlEM8o/VzCJC8HhHEJB1NF
         BLZH4JgvRT95ijyEtCtMA2ENZI0py1KZldp9B78lfKTRZZbHI0yH2gJ6x56H1MzKF/Wd
         qRCjk/2ZYOCS76FTsQADaZc8pfk80xBYPM5ZQa4Rfi7FMT+Afa+lsmvuH4a9crqMCXWt
         jlHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
        fh=wYUp9BUk8groULQlhKIeW89CORGTnyclfsyhtJPrRUE=;
        b=SYhywiyJe/sbEbLMzOl6CaTy37/+bQ5ZGk6Ed8bn26lF5Gf3fCKoMe8jrLq+Unnn1X
         QYgvViNxu6TH9LCv+2YV1v92Iop5V4pnRm8TAGqwDT+ZtwChHC6y1JsaOuJBkx8AVGM0
         M5o7mr/21iYKLOohlnEziODXu9DidKCN/USHeUX08DN+WLL81PyZQ3WrfVMvqUAfcNOL
         Kc/vXH1mhpl06xKJEePVA6N2EAJrlpX9hGRcO+VY+sWOpz6elXrah533BsTW2V6tMUed
         uou3nLk8O+/IwrcVW2V7DVHgQWHDX8+P6JW70QOl1CEpYrheIlPK/+YkMm8uvS3xne4N
         mohA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1797576670; x=1798181470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
        b=BPMhysl6gyxLyIlMbT/hTE/HoYEGCgOoboO/4MCKIAap/uj/PmvPtqdx44l1TscVyA
         jRdyNuFhGbv2LfYzXMXC5zamgZA3zUyC8WPRnU8+0SeZpEIILsqjJqi6dLzeBo141CYI
         xj0Tjux231v14YmjkQVg1/atfEPTbB2LCBXoXfK2nTpc2tfKmZpXKcWGSzur9F/oy44U
         0p0pl5o07pPLHXdUN0pG7QcTQh2G+kIXpluIUzbbO0r4DasnfnHqTqTvjlWroywlDj/4
         n4qn2CRagUsjIYzXhMRPKtN8tpf+UM/2NCZOUoE/ZDGnJN2r6Bc5ErSkwheP9aQiK9cG
         UwOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576670; x=1798181470;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QY4OMUIfoJZs714zZyoIGsqVdRbqCf9q8ZWHmpJObxs=;
        b=TjJLTK4pEkOAa4lzbqRNnFjZxFdY0Ga3+R+rK+k8tXni9eJTelJ4mrxZpcgpGUx+Xm
         yPLoq9824dAhjq07wcUIJrH85QuNhNpY0D/bcW1sjbNFrW29KqAKr/md58/DkVLPfin5
         3fstVTFUm60esoIkvB0CDku2nyScvSfZZ7dGWrIepS19wJ0hcUcsLba9846I4KOopSxy
         qlUvHBpgsPFgeA3LqEbWsBlbaerCUUiGMn20vi3mIBb+Uc+HaN8Ih0D0kSmvKEzKOKQz
         +gb0FBytcclq8fJ7cV8eMUaxtfq7R/6LmP2cidVzJzOr1AsPzDGf/Hc8Q8NPQy1TBzZd
         nI3g==
X-Forwarded-Encrypted: i=1; AL+hErGGkPvj/sK/xTfcuiM5rikm5iTMh8LbXQAyL/eqIj4rBoNePXEtMIpUHrReod+kM5gHVIfKz4NW0ccavfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3cJ0Nl7N8lbPnAv13R+pyJPcTtmeCfktYTFGQlW1pbxzKHMEO
	7oqdKT0liNPLBom0yJG/08QKia5TIfD1PHXr//NUp6PhUgGmXdueaCgU4EWudwWsMX4zmtfuBlx
	zbfW9SfnLMybwr+vZmAJj/pwl5g1jFaNQD04qftBO+Q==
X-Gm-Gg: AZFdTZc21fQtiXmYSIEhFyfLWZD08Bv/AeEzmjTHvNB8Y6QBTP1RLzSO6kOkvmiEF6f
	LWKdvHHhR3Kza2utlf5lxZR7G1f8/0Q8XT/jX/cfcPC2p7BhIWAmeqsJW91mLGH34PXVL/CwSL8
	o/pEugsM/JKJgi4Wh/pOoRQVfbJYPckwDOoupFYk5xcNkv9wbdnhPKy5plv39CXDRSGkcYCMXO7
	ZdoFHz7DKjQOjLmqDutOKEUFG7Kt5Gwocgcmz/lG2WfDDAgnuaG4ydOpp4u7VhTF0mlB39DKbVg
	XoJ24Q2PAlW3Q7e8BunHw9SQiPkur9VW+/tSrGa911EhrmbcT1nV8Gaq4hVoSUUyPqxJA6C4zvv
	i9jnXxLk1VNtATuvH/gQbRBz3QOE3oZueWyY8uH8flJi2XxRLXRt2VKSESY7hLUCZOqRwlXeQCh
	KeX0Mxr5C8r2npawFHew==
X-Received: by 2002:a05:6214:2685:b0:921:5fda:931c with SMTP id
 6a1803df08f44-924534e2eeemr87720756d6.33.1797576669889; Thu, 17 Dec 2026
 22:51:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
 <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com> <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
 <DNHM77LQM2YG.39LDH8WJ0AC1@gmail.com> <0a83445a-3f5f-4aaa-b9ea-10f561518071@linux.dev>
In-Reply-To: <0a83445a-3f5f-4aaa-b9ea-10f561518071@linux.dev>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Fri, 18 Dec 2026 06:50:59 +0000
X-Gm-Features: Aa3M54rcGz9fzi3SipECEc2VKU4vt4tAHI8K__vv5TdWBJ8f6En_D3I6M1Q8eAA
Message-ID: <CABFh=a5np8-9gRD2TriW=VqFo1QgR2pwOoCUyr3ZY3KEi1vNKg@mail.gmail.com>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Sechang Lim <rhkrqnwk98@gmail.com>, 
	Michal Luczaj <mhal@rbox.co>, Mattia Meleleo <mattia.meleleo@coralogix.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:39=E2=80=AFPM Jiayuan Chen <jiayuan.chen@linux.de=
v> wrote:
>
>
>
> On 12/11/26 12:22 PM, Alexei Starovoitov wrote:
> > On Thu, Dec 10, 2026 at 08:11 PM Jiayuan Chen <jiayuan.chen@linux.dev> =
wrote:
> >> sk_skb verdict and sk_msg have real users, so I'd rather not disable
> >> them. How about disabling only strparser here, and fixing the bare FIN
> >> case with Eli's patch? The rest of the table is not strparser related,
> >> I can resend those fixes without the strparser parts.
> >
> > Can you disable most of the sockmap and keep sk_skb/sk_msg only?
>
>
> The map itself, as a container of sockets, is stable. What is not is
> the sk_skb/sk_msg progs on top of it. They run on several protocols,
> and TCP is the one I know is in use.
>
> So my idea is to disable the parser plus the corner cases below, and
> fix the rest:
>
> bug                                       this patch  how to solve
> ----------------------------------------  ----------  -------------------=
-------
> 1: copied_seq passes rcv_nxt              gone        -
> 1: recvmsg() moves copied_seq back        stays       fix (few lines)
> 3: empty sk_msg blocks recvmsg()          stays       disable empty redir=
ect
> 4: UAF of psock->cork with two senders    stays       fix (tx mutex)
> 5: old data after reconnect               stays       disable reconnect
> 6: redirect locks child before accept()   stays       disable redirect to=
 child

Can we try to make this case work without disabling the redirect? It looks
possible and is needed if we want to use the sockmap to bounce data
between local TCP sockets.

> 6: map free locks child before accept()   stays       fix (unlink without=
 lock)
> 7: apply_bytes after a partial redirect   stays       later, not a memory=
 bug
> EPIPE on a bare FIN                       stays       skip empty skb in b=
acklog
>
> Disabling the parser also makes 1, 5 and 6 easier. The copied_seq
> accounting between read_sock and recvmsg() is gone, and so is
> strp_done() on a child.
>
> The parser patch stays a single patch for bpf. The rest of the table
> comes as one series after it.
>
> I'm fine with cutting more, but that needs more input on what is
> still in use. UDP and af_unix are the next ones to look at.
