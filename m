Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424373;
	b=Qc83D925fMfxa/+ygu0vlfCC89y0Od/4ecUUAPJY3VGXDHpV39jH1akvXSGrL+B93AZl
	 ZWI3J2pG32IwpHjZxCasa2m3bYNYO5qInVz5gS7GWuTZ6WmSk8iaXHzNjoBBlIf5Rd5C0
	 WQs3MXaH6XBuXGbpMy7SIKllhHUe0YgMIoaVjHpU8G+eU7i/WS0nZce4NAAvgGkA9qRiB
	 j5LeTlZsbedPm7XaVk74WtJQzisHjg4hUim5jekcW/w51iO9USg5h4ioFfeHBZ74JOq7h
	 gNCaGO/bhWigmuX2FTjjwYT8O81Cx1/SDRt/HypmECmAIbeShDglV1tMUJNZxEnjSEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
	b=dGngeD+s+4aGBC0eDJa/NVZ4bHRgLSxRy5FLuGR89O2AxRSe4Rk1M4yD1z4H7hOCyrL6
	 ROgBGL4oJzB7BEZyitKHxma0Um59YYWD+KfnfTo19SHrcHHQF0v2E03NhKw1VO3BXgDLX
	 VvLKeyT5IWOhZIApoxLykpM/AcHApf0e3v3WfhKJittoAq60qHFGBCJ0TL048tdkqdVdp
	 URRW7VA9mQ/R9Y+JyASzkZJlA2gAPMWz29GR2KqdKMiKd4xBPtzjw0eRbwrrnV190c99H
	 BlotXOucv/nMD+BGtIRy2wWgyqIMJXUCL18xwc3o3hYgOQWMH8K5FQU+Dc2fLAuUwLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="L/oV7YTE";
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCB4606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BCB4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L/oV7YTE
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so1482810a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796424372; x=1797029172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
        b=L/oV7YTE9NrFmS0cNFak18rrcaAPGOonWu+beuM8YdRytt/IgipuPAeOpIMME1paVx
         6oqPrDTSGX+6JuXMg9MOSwHWpnUSugWy97xlcfsueWT53JT1uDLkebV0Z89YyAjA8oGL
         QK0F2armRddmie8PXvfMSI0EJgc/ATqEd/1tRGVFERMHy/3STW9Bes1S1bMBjNytGC7z
         /LWRs5u3AjdwM/7nXSi0fTxswoThoVqhO10gz+2A/jeZ9EPDle3DolYos05Gu8mi5nh+
         Qutcph892ai7yWe1p6gqBn8KNe5N0NSaK/9gFzcSpU+ugS0RoBwlDxau5+MyAB+3XBLG
         zkSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424372; x=1797029172;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
        b=rps4xHqGNCMwoU98+HCocW35KQZPb9khB3CGCO/9BZHae+FsZwnKptjZ0psFb8M+e8
         VkXgKQf84+BEBpwp2SG6NmE/Ck2yWZpXxdYu8hoKZg+Gpq44kyrcxXfWRpvGjdRefMAb
         Pv1+/+uAYk9GiYsTAcDqiqvwP4tDSlB9jD4IxdNaU9f+5+Z+Le5nxiRUL0SZ0fwxJHad
         xylzDjPw+Gk2e7refk+0gCkn4GhC5mNkH4DUD/zK1KtmNu8zWrs09t/bJoOfawx2G1Vr
         7U9wFvxjtkfLAKgAMBbFzVMG0qOUktZXOsWiDpl4tofNBVZzmawY2egsY0eKSRHtNKkA
         XGKg==
X-Forwarded-Encrypted: i=1; AL+hErFAvXOS05yTser4P4VsCkmpQPuuM+BApPiYFbSRyM/cXFYaNX5MUWSo8uoRPgoEjmInBPUSieqj2/vmLlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsVS5EkdAhU3ZcE2O7X0M07LCVh6Ylj8A9vCgluUJOUChXpJhY
	3zp/FDOvB1x3fIXEpbN1GH8QSlUM7pMHyCJ2/WPAbTpn77dPWW+Kpgn/zzzbqvf/DA==
X-Gm-Gg: AZFdTZchcQr7ZcI4QRaVi/69V/vH9mtZ1qMH8TSWQ9tQqblq70CGS/dyBypavvRpHl5
	12XJdVPIuVBeAmfjAIFUkkW47+5LzKGim1TtYqR383sqrLj4RKX9Y34LPvjjiawXLJH+UWYqj/j
	YAFbqYy/0H5VnAOdV7pbWlu/6hAeRHyBT+WqnyoCHB4UsdJMANhU/nfDmMtLTihFjmqtQVF7m2v
	LaAxGM309y8K+WVzdZb6Fqco+jsuSjNVd54Ow0UNidp5vjTkUz9/USGjnDe1ViZtFrDFmpdMNNM
	doGiDySnRtw50v+lyMrrJsUbKd9NAfOBK2k6wy0W2FKDU52ZuqyBYgSFwhMay/AhFdrG4JBfjGl
	gJXkrxtiFg2SiOqfo12fzx95uTyCtMAyeZD3qt73gdFVzgkcni1pT3JjajurQE8tLmo5UEb4TEz
	c9/+5vZxmNoF/YVdTNxKN8vHJAILefrmH1k36SqWFnqTF7JLolSQ7utFWl+qqg02dRSGYP5C1nR
	L8imUC5lHzaxJY6LjYS9HVDD7XmqK3W9YPGVjJCF4f1ISsaMR0gvcr/aGce2hOKwZqnJgQfotlG
	G9sBdJL8Vti3VPJFcAsLWvm5O9WHHP70J8BqtX+p14G09aulBH+WZLxCiIikDX/FfmR2Cng2S5V
	hUcWjUUY1+DtgYZlopgrBOW0KUgFF03cylOUav/D5GoXCt1/of7Dzo6XBlh3zOAQKWScxItIT0H
	lvdsnnZJZkw7yXlX+eZK5i3917El5fdUQ8tOLDS8D8Qrb3WtCWqq3mJjoI4wA8Shop9ttKfhlhb
	D299mp/nIKIlyfJQ1An36Q6KFZj6s600mvtXKy56MRqFShwNIg0z9a7hJRUwueTQ3Jh8aDEgT1A
	JSXMChzcAupR/SRczfk4eUZSiCbDWD5tH8fhR+gLsbA=
X-Received: by 2002:a05:6402:c746:b0:6bc:3179:8ed4 with SMTP id 4fb4d7f45d1cf-6bcc192da07mr2111854a12.17.1796424371566;
        Fri, 04 Dec 2026 14:46:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfcd34csm1311998a12.17.2026.12.04.14.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:46:10 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemb@google.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v4 1/2] net: keep the TCP fixed-ID flags on the header they describe
Date: Fri,  4 Dec 2026 23:46:10 +0100
Message-ID: <20261204224610.237968-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemb.26a81c70aad48@google.com>
References: <cover.1795869698.git.julius@bairaktaris.de> <c9ec995833aac63f552441e4a60bf420a0a52275.1795869698.git.julius@bairaktaris.de> <willemb.26a81c70aad48@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Willem de Bruijn wrote:
> When !encap and a stale skb->inner_protocol remains from an earlier tunnel
> decapsulation, does skipping xfrm_output_gso() without clearing
> skb->inner_protocol cause xfrm4_tunnel_encap_add() and
> xfrm6_tunnel_encap_add() to skip saving the inner header offsets?

Yes. A tunnel that decapsulates clears skb->encapsulation but leaves
inner_protocol set, and the xfrm tunnel and transport mode outputs take
a set inner_protocol to mean that the inner headers are recorded.

[...]
> qdisc_pkt_len_segs_init() then sees a negative or invalid
> skb_inner_transport_offset(skb) on the offloaded SKB_GSO_ESP packet and
> drops it with SKB_DROP_REASON_SKB_BAD_GSO.

It does: after fraglist GRO inner_transport_header was never set. v5
clears inner_protocol in the crypto offload path of xfrm_output() when
the packet was not encapsulated on entry, so both modes record the
packet's own offsets. The selftest now forwards a decapsulated VXLAN
stream with rx-gro-list on into offloaded tunnel and transport mode
SAs; both cases lose every segment on v4, transport mode also on
net-next, and pass on v5:
https://lore.kernel.org/netdev/cover.1796423662.git.julius@bairaktaris.de/

Julius
