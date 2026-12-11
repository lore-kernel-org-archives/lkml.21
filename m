Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003545;
	b=L2TY8WFZNHxSg1f3r15FLv2B7Rr9WHuK9/QEaZM+3HBuJY1Rlv8Va8wdqamdkDDWzKJe
	 tK4mGf/uC0AoidIpoJphRhyqsP8LrAN5wSXQamF3V/TrG0k4FqXkcVzGqA8DCvTmwPiNb
	 MERvOUx3DXKzOU4/PjPGEJxppg4tgXRxZQ3MzhaLtK4gdvgRsGZs4pbPzqSwSVxKyAHJV
	 xQwejW8lIRPPAJCTT4Ulkr34MmMuJBcAbsHpOe22BJ66e9oIzLX7b9QIvYZ4PSnYmimw4
	 Raxx/4tVK3aggJUFEuXWXQlMPCQoUiMygmtL7BwDnqnAtztyIbeHaB+AbGRXY73h0VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003545;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6YpOGEpJsINDBoCJNk4VY7Mq3tOp1GmgUarlsW9+B6w=;
	b=l2EBx3MtqdylEyLvSU13pEiJGP4bNSAZUk1uxlLp4cznaQ2aHxzQ/Z9ao00ynoTWCf2i
	 tiaPv7x/YTEcoPZinhChoZZAVrdHgP0tEQm5BoJ2cxUJAxfsT+MDsFTvsp1ZuTmDH79pW
	 KYuCxr2O5hY5OQhekMkJCgXqWO51/yy01+ShXdI/JLpKCLIrSJrBLuyQGSW2BZScoFOvL
	 S/eCmKnIbC/DOmgCd+Gt73f0e9Bu/tjaINrNcoyQwTdkrRwBGegM7gD9kVms0dObQp2RC
	 jKuTUlYHbygBy2JBi+/Ta7xm/GE3Ylawvnv/tqIiUzFjIesJgLSq+DrJt1lfPr7AjIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mJdAaVL4;
	arc=none smtp.remote-ip=95.215.58.115
Received: from mta1.migadu.com (out-115.mta1.migadu.com [95.215.58.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4653606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4653606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mJdAaVL4
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3uNKT+CbOPLnQM3W/qs71PeYaMa80cpHRk7toKaYBak=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797003542; v=1; x=1797608342;
 b=mJdAaVL4TPj3dIJ6BoSRWKmsys+zZZonxwqvjIuXA1nD3yGFKOd9raxt19MeIrzs64ghhroz
 OlAS0GLWDsWrl/Jap+d3+8xaxQibrVb4blGLsRHu5jNJBJ2aGdbTw180OM6SHbbaJqPxe40zjlf
 fPG7/LmzHJ1yDH246ifgmCd8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3b6c3aed2955c9e6;
	Fri, 11 Dec 2026 15:39:02 +0000
X-Mizu-Trace-ID: 3b6c3aed2955c9e6
X-Migadu-Flow: FLOW_OUT
Message-ID: <0a83445a-3f5f-4aaa-b9ea-10f561518071@linux.dev>
Date: Fri, 11 Dec 2026 23:38:47 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 Jakub Sitnicki <jakub@cloudflare.com>, Sechang Lim <rhkrqnwk98@gmail.com>,
 Michal Luczaj <mhal@rbox.co>, Mattia Meleleo <mattia.meleleo@coralogix.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
 <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com>
 <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
 <DNHM77LQM2YG.39LDH8WJ0AC1@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <DNHM77LQM2YG.39LDH8WJ0AC1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 12:22 PM, Alexei Starovoitov wrote:
> On Thu, Dec 10, 2026 at 08:11 PM Jiayuan Chen <jiayuan.chen@linux.dev> wrote:
>> sk_skb verdict and sk_msg have real users, so I'd rather not disable
>> them. How about disabling only strparser here, and fixing the bare FIN
>> case with Eli's patch? The rest of the table is not strparser related,
>> I can resend those fixes without the strparser parts.
> 
> Can you disable most of the sockmap and keep sk_skb/sk_msg only?


The map itself, as a container of sockets, is stable. What is not is
the sk_skb/sk_msg progs on top of it. They run on several protocols,
and TCP is the one I know is in use.

So my idea is to disable the parser plus the corner cases below, and
fix the rest:

bug                                       this patch  how to solve
----------------------------------------  ----------  --------------------------
1: copied_seq passes rcv_nxt              gone        -
1: recvmsg() moves copied_seq back        stays       fix (few lines)
3: empty sk_msg blocks recvmsg()          stays       disable empty redirect
4: UAF of psock->cork with two senders    stays       fix (tx mutex)
5: old data after reconnect               stays       disable reconnect
6: redirect locks child before accept()   stays       disable redirect to child
6: map free locks child before accept()   stays       fix (unlink without lock)
7: apply_bytes after a partial redirect   stays       later, not a memory bug
EPIPE on a bare FIN                       stays       skip empty skb in backlog

Disabling the parser also makes 1, 5 and 6 easier. The copied_seq
accounting between read_sock and recvmsg() is gone, and so is
strp_done() on a child.

The parser patch stays a single patch for bpf. The rest of the table
comes as one series after it.

I'm fine with cutting more, but that needs more input on what is
still in use. UDP and af_unix are the next ones to look at.
