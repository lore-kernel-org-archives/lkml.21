Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016488;
	b=lWIW6zSWpr/T6I3/kjZ6GsAh5guTFq6ANGAKKFJbMTogAz9NKLNjdzOB3Kf008XNKyfN
	 NCK67WXIs6xnWukPxLu4ucU8EjijoAFYnSwf8q1s+wDCl7a2K/sQllE9QSswF0Ed3cVPx
	 cCq+SpBnQtV7BkwJocpmpBeu0omo5piMknDr+TocMbOQa/9b5B+cZY7EiNdrR++VVwx20
	 ssMzieqoS9oeMonvx+EirPocsep4S5MWk5WJRZDTmbU9pEbINhOYe3NMdiek5/Qt+0u0e
	 +CjstZcce8hZ67R+OzJ1s5y/keT3wX4hx2MHlBxN5zRIbt3spIExdsRxb7jG2nZ1S/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=D1GdOwsN8xTjIppwPV5c6f7yow6xqrQ2f7lvehhfMZk=;
	b=xehQQFfumFLvblJVLmf3eRHd5xB3CgkQ8pvuPD8YTm5bInCxE7FdBQNcoYclIxKMK1qO
	 w0KNTQck8dJ4LY6deKZlbtlOM5rrBcFofBzi9OfwCEp+1JfJzBkJDsvfs4GOtKn06T9k1
	 0vjmcmnyNUGe+/yu3YpJG7u2RnaKrXBREZwWXBSZ9SS5zvBZpgOia46MAMZxc0C10dCx+
	 vgAXLst98P/xPAxIMsMKlFpJKkPRbKmd9WpoPTlA8TGnRlSHphyatVfjpplnTEtPLMdvM
	 HniZc5cRrZtoaSwjqL79mQ/a1klUEoVrSBw7SDLpDebvFyAXShBVcp2WjAZEf1GJ3YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qW/YNL32";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C639A606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C639A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qW/YNL32
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso6564187a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796016487; x=1796621287; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D1GdOwsN8xTjIppwPV5c6f7yow6xqrQ2f7lvehhfMZk=;
        b=qW/YNL32FYG2CLTGIkDf9+8fDgmZkjA5//1lfpmhsLKuWP+BQ7ccEy7g2icW3/u7Bs
         HB3axj/8F8F+Nmmcv1X8gOu4Hb1PHvlgS1CK9baAmQnIhg+VECHeY1duX4Ys+6QwSTdS
         jMAl0SdfK9dPw7aTGusQtoBkIhy//qEwvOnWfDjnHSvL6ikDKkPlpIGWQLw54u6gV4kf
         SKtxHprkcY66ovyE9C1VaTN5IvlFHCIQl1S1cLfU3VJcqCWE6QMXsvys336o3nQYvNaB
         AD5Z50GezjxV2WpK0k9bhibPvLm8Fe8LVz1D0+Symd6fbiKW3p9MLCsV1P6Seu0SbuVm
         iPPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796016487; x=1796621287;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D1GdOwsN8xTjIppwPV5c6f7yow6xqrQ2f7lvehhfMZk=;
        b=zf4U89nQak3AjQxOpPeq2WWZqcjn5m+DscBA5VDU3hsXjFNAinaT6aPTH/eztMWG1w
         WlBYGiP7/AGZ3T5Wz8wxB3bq5dwgi6U9SgL1EirQV/kPEhFDdyI2bYNKz3SdG9uFFZMX
         qnXIvhUsZ5CXmb9/3dMj7TZBdz3IUkn1nbdq+NHGGnrI5mCYJ6E+r/J1ABpa/7ULWTs1
         RtKGFv1YHYTQgDK569MVNAP8Befj01fG+d24fzYAF4n85DK6T5a9vyt3rdwQoElHsDjD
         5Vmgs2vNii36JmFG8eMnBketLeiejo7GPNtJqA2b7ZM9AUYvy1oJdJ+jeLYGQSqKA62X
         wBAA==
X-Forwarded-Encrypted: i=1; AL+hErGd60/kL5SN+cx4ySFtdlbRKgPv181ixdaU9hM93TBoZiAHfy6DZf0xwz/aG4Tz7hkwa4+LhEPsybkaJNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EhJ9eRZt95ZtmE6NnU0KCZ6XHu5Y6QFYThQBAs2EWwGY9Mfyh
	aKsxYhhz98M23Oor1LsmQ0kPH7ZWbiM8wrepHXFuMKt7yar0EqcknMkg
X-Gm-Gg: AZFdTZf9nvNBBFy3FtUTxm6s5BrBESw9ZPzRtejx7QNTcuKEEEaWaB+eqiXeArJA1Gy
	Dj4VakZyBv3LD0rSDyuAAXN/GWfDtzLKsj8NsSGZMrWO9XiVQiEfLgEUqC3u0KiGhElJmKtZF7Z
	Ac0ev//G9LJBuhMxO7Fvdme+KmW3CBfmvMnwGiYPaNNofNEwYpH4AdCaLl8jye144zH0fhu8vYk
	nbNEc/O4LFv1eLgTv81y4Q5zVHP2VnK7A4feVhlowmiK+lVtAeATFzA70VHRlvPeowbzfH1PTHb
	ARqQXJH+sZXbh5x/Tu2p/Rno8fESkVxuib+U101mKwJnHUjPj4L5slG47VDRRSldAhPeJHzi/eU
	wiYX58nHlRjvf+1mRbD0j6ar8P076lxX2rshlFkefP5m+lj9xD17yRYC8T16lhMdd5I/brRwsn6
	N8pdiXeaQ+NG4ugc0x1cx7S9Mu4ikec8mYDNH0ddRJz6QuAfgTHeoA0w1pDPfFP9RBATaIo0T90
	Fl+GoJPKyA7CnljEQ7LeRNA68ym3Ggfg0w1ej+t2/xYgqb9oBrjnVQulCXOIOHF08WTUngTDHHS
	vQDh+IMvjOEY5C4rnuPBRr1/dkrvMAA/fCmcL7QbDjXWAP8JM9+CwH33K7BAeYyIDaDHl8vz5xC
	OHGor1aYEB+gr9Gfgehom8RiYamK047hacyA=
X-Received: by 2002:a17:90b:4e83:b0:3b3:ff70:4d06 with SMTP id 98e67ed59e1d1-3b41c9b324emr31183123a91.16.1796016486889;
        Sun, 29 Nov 2026 21:28:06 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm7087888a91.14.2026.11.29.21.28.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:28:06 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 05:28:06 +0000
Message-Id: <DN8APJC61A66.1KO9ZDY5IPHWL@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Stanislav Fomichev" <sdf@fomichev.me>, "Willem
 de Bruijn" <willemb@google.com>, "Chris Mason" <mason@kernel.org>,
 <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: Handle unset mac_header in
 bpf_skb_adjust_room() and bpf_skb_change_proto()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Hu Xinyao" <huxinyao@kylinsec.com.cn>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>
In-Reply-To: <7917559651CE563A+1796014802.205272-1-huxinyao@kylinsec.com.cn>
References: <7917559651CE563A+1796014802.205272-1-huxinyao@kylinsec.com.cn>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Nov 29, 2026 at 09:00 PM Hu Xinyao <huxinyao@kylinsec.com.cn> wrote:
> On L3 interfaces such as IFF_TUN and wireguard, ingress packets enter TC
> BPF programs with skb->mac_header unset (~0U) and skb->data at the
> network header.

No. Both drivers call skb_reset_mac_header() before the skb gets to tc:

  driver     where
  ---------  ------------------------------------------------
  tun        __virtio_net_hdr_to_skb(), from tun_get_user()
  wireguard  wg_reset_packet(), from wg_packet_rx_poll()

skb->data is at the network header at that point.
So skb_mac_header_len() returns 0 and both helpers work.

> Found during a GLM-5.4-assisted code audit and verified manually against
> mainline; compile-tested only (not triggered at runtime).

It cannot be triggered on tun or wireguard.
Pls don't send fixes for bugs that you didn't reproduce.

pw-bot: cr
