Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835216;
	b=KScf/+6NEDnIPaL+qwOtObxGmMSWASRPhkX0rAIjovw94Z7iOfzbOiTJOwSX0NY/mUre
	 61BkmSPf3UIPwUxZYUNpHKxHPZgr6TxwaJI6u/cLfvZa52TFkA7wIF44vmTAq325QE4fi
	 DqdlEDzQs99XDLYlJ4ZhqfbPpduN8lVjGbDCdPJCjU0S25b+Qdp0Ojm5xBjXts6p7flqP
	 wkCdO/JQJszmPeMCuGRPQXt46/j9WYTw3NcPDHIamqnCwCVlqkbZje9GeW9Vu8OeuIznc
	 IvlO9WjvrJEUo2YPYrbn6+sZJ4Pk8LcTAlcqepnwZlmlwUOHTL7GzNbqMfjKRIGeT0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=U962Cyt7jkC7JCdXCFCaMLmPTsuaJQXqVr68vm4aiMc=;
	b=jlLIa4XmKWj5nm0mGvD1FfEfXfkqgTg+JuizM+pCxcYT/9wBV74zDdXOI+ytVbmAW9ni
	 FgZvDdb4Zv3jrGRk4AsbE4zOxeLLAivoL6el5EwOQnQx+XdHfAtwOP+o2nogTp42Pt9dN
	 srroLAiJGTm6OuE5OBXoesSo+m2edp14zFe/nPy8MNesrmjyQptqI3kcI3Gh81MROZH5G
	 1jcPWXtAIz+Q/50Dgp3ZGsg7KwkA5mkmayq/B193gw/A24yZ7M5grLgsJWKkGafDOgXhF
	 LkfGypncCXBuQwmoibEz82ifwkP6VE13ebgSQgYypMRxVeYZrkaCVMm9Pd1H6OX58Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6s7oQ2K;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2EB606A686
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD2EB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6s7oQ2K
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1358760c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835215; x=1797440015; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=U962Cyt7jkC7JCdXCFCaMLmPTsuaJQXqVr68vm4aiMc=;
        b=t6s7oQ2Ku0zk9JnVh3jSNFzEfM3sNtAz9W0Yeg2rf41bfopJfIk0s+o/fcfAl3zrlE
         +vj9rGp1XWlxfJ9AH3JMc5MQHuei4rC3ibnSFxroq8zkW4bbRLQOUA1Em/jDYX45YRgq
         rGUZ2I3wqTFHSrOA6ofmv0yo/dX2wAxBhphP7PnzuJ/DLvgBUWOfoTqb6L8zhs9MsraE
         4gPsr6h/eB5wm+ggVANdV3Ml8V6daI1lG62PPYlcnesISHXCi6qkVkTap0+Jvidx4AN2
         VggbWMLolxJ3D5vEzOgNMjA6wTi30K/AeGCZlJDIZPdNJiF3b5q4/Tq4z3a9l+Ka12/4
         2SGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835215; x=1797440015;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U962Cyt7jkC7JCdXCFCaMLmPTsuaJQXqVr68vm4aiMc=;
        b=DjgB9jIFHMAhdjv3LdClQ8cvcZo4K4rjVQUy9CkdH0366AFxmV/fmpPMl1VStpU+pT
         cIi0SIKa49lZpuVV1zVbvkjN1uadFgbbl0ZpV9scHsovgIsfp0wbx9cCSkbavhmjA66+
         5TgfpP6rCzvUVw+BTDuTMpLv0C+PoxbtZBciV9K/JEhy+h7l3NQdCh0DPuT+UXNzsz4z
         XcLrS39TLX/XqrE0xjVnfAIVwoLGbRzb/zf7kWF1YmqsmjoF7+1rCpDWLMQutmDUtf2G
         Sc1Fwvg8U6Zq0i55sWSdJyPkFJsIb5OKgYVbnfmXhWa86TKndmzOpAgA2wZGr8MEm88W
         3LZA==
X-Forwarded-Encrypted: i=1; AL+hErGOPiNafPCTrRAlK0k9hZEzLnnxvJ28GektMBSOVvcgLPLvhvKsVOVxEaP09RXld8vXQpJKGrDseHHi/wA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nxJ8GLFUOaxZ3fkW6HlbhX20+RbwXtiUphZLybanK6ff8BSek
	jemfEzAEAMi01ZwjxWL2ocpWRho9iYG+1SQ53E9Z21FTdxsyxkKqWJsb
X-Gm-Gg: AZFdTZe8bfNoME6qSNVKAIrDtXYlaXy5MFWkE2JKW6s0zs11MOkCVLVOD/jFwjgYSmg
	1PhDsDgPO1ezNs8BahVZz/D3XUv7ckk7e7oDEm0rIQdq6mCGYuhRsSYn/OZAcRvS7aAKsyYwTyf
	AcsqKU8zTOrhstMyVowAIaZXOtaPzJfMiUI0XXpwIJXSL6YLZjh1QjNEtJyDmSGhgMMZXASjV24
	NTYU0FUwP3vs8nvP5wui/TMPlx8GomdV5/jKKfo2JAgWZgGREv2rcsmBXNDIx9Bm95mblE66FIe
	ZyHP/odAjwjb/8qHljrTFU8MrdwXWGkXU2Yp3C1tl9QmOeiE2FPoYdNT1RtDzVW+nuXkPjR4Nki
	flG12c/IOQZ5ESFonKHOq24OPPHsD3chDO+goUoL0z7quz2/OXhg1n/jzFuJpdE13UWLcBUX/MK
	P/JRmcz6M6FBVVbydFjxjgdyd5M/bCcEj/kDYeCfPEnjC3Z8szi9HMBv3VZSjt8D5i+vDBHlbB9
	W7s+uwHx849DezAhtKPy7vbgVznXpCukmlo/kkkwKzZMwfqH9/AP5JQokbxtDvjC4Z5gh3nbscH
	vugFS6/hS5eTCb+pxdaJ0gfPU4f4M//RM+kuzcyDJMa7zW5rZlrYdUttj7E33MtE0K5+X0P3Rv+
	fc4e12XzXaWxm/iIjBPuvp6exSe6qFa3w
X-Received: by 2002:a05:701a:8148:20b0:151:2e62:fe6d with SMTP id a92af1059eb24-1b5fe844150mr2441659c88.22.1796835214729;
        Wed, 09 Dec 2026 08:53:34 -0800 (PST)
Received: from ?IPv6:2a03:83e0:115c:1:1711:43ff:7032:1957? ([2620:10d:c090:500::4:f067])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6581e9sm8871226c88.4.2026.12.09.08.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:53:34 -0800 (PST)
Message-ID: <040361ba259c6910bcb6c5d598e88bfd7433d874.camel@gmail.com>
Subject: Re: [PATCH bpf-next v3 3/6] libbpf: Resolve kfunc variants by
 prototype
From: Eduard Zingerman <eddyz87@gmail.com>
To: Ihor Solodrai <ihor.solodrai@linux.dev>, Alexei Starovoitov
 <ast@kernel.org>,  Andrii Nakryiko <andrii@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Kumar Kartikeya Dwivedi	 <memxor@gmail.com>
Cc: Alan Maguire <alan.maguire@oracle.com>, Emil Tsalapatis	
 <emil@etsalapatis.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu
 <song@kernel.org>,  Tejun Heo <tj@kernel.org>, Yonghong Song
 <yonghong.song@linux.dev>, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev
Date: Wed, 09 Dec 2026 09:53:32 -0700
In-Reply-To: <fe08250b-fd33-4bca-91de-f5307da63e01@linux.dev>
References: <20261124224811.16134-1-ihor.solodrai@linux.dev>
	 <20261124224811.16134-4-ihor.solodrai@linux.dev>
	 <a5ece3a1e01d2557b4b39fc89670df677e4f3b0f.camel@gmail.com>
	 <fe08250b-fd33-4bca-91de-f5307da63e01@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-03 at 21:51 -0700, Ihor Solodrai wrote:

...

>                                           kfuncs  objects  kernels
>    kernel types before v6.11                  15       43  v6.1-v6.10
>      BPF selftests                            15       39
>      bpfjailer, libbpf-rs, bpf-tutorial        5        4
>    stacked ___v2___compat names                3       46  v7.2, bpf-next
>      tools/ and selftests/sched_ext            2       28
>      scx repo                                  3       18
>    bpf_cpumask_populate()                      1        3  v6.18, v7.2
>      BPF selftests                             1        3

Selftests are irrelevant in this context, the question is about
programs in a wild. With selftests filtered out:

                                           kfuncs  objects  kernels
    kernel types before v6.11                   5        4  v6.1-v6.10
      bpfjailer, libbpf-rs, bpf-tutorial        5        4
    stacked ___v2___compat names                3       46  v7.2, bpf-next
      tools/ and selftests/sched_ext            2       28
      scx repo                                  3       18

6.11 was released two years ago. We can follow-up with bpfjailer
internally, I don't think there are many external users.
The scx breakage was agreed upon with scx folks.

My preference would be to avoid accumulating name resolution rules if
that can be avoided.

Alexei, Andrii, what do you think about statistics above?
