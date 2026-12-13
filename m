Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134631;
	b=Wl0Pdd/hrQXTbvAdpYwaQRJCvB37R6dgQUqrGy30JzJhxjBkdXLOVb/GCER/c3pEsSbI
	 yvw6jL3MfTIThp3k2V4N6hyIvVe1YE5FZXhDsoOpe2ZLA8JtiOm5U95ovIodULzK1DbEO
	 RUxzv5Tbp/GAUKaqcyqA9Ui9B/YaKgzkfAcio5n0BUl0kXvpS1/ABay8H4AbOABS0ci3e
	 Dnb7FDpqr1ZdEFyhJrVeCk9jjP7Y0utAyfs167vr0l9SPcXPwtKwY74WQhmLiT9f5UIs9
	 UvraZgkS1fbOeiHtkAsbN3wbiKvxIr8nB+5JzqPpBOi0NOg6Jd4WjIJYPeMyPF+gLlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Content-Type;
	bh=tmFI8vwW8bB/S7ptZRm5FoRDPzV83EHy+RUjFw40D2U=;
	b=uAYUD8IXaOdLL5NhhWvfHyL5bToSnjtOkwA9pcGROofR5ckvvHrzyhMuDdpGSpZ0HHND
	 +ehYTNQS4UKayUKZ3Pg2jSy3Ph9IARgR2lfGtaoQ2nuunZE9G3m/6zOec8CBrHbRs9Mze
	 xBMA927DUa8W1Ip53YnHeFmWv2P03BdjQ5Hl3elzWDHYShJT9X3EAGyP97eQUmYbV7ejv
	 FAgRTvu8DhiNK/zkVyZaDuGB+CWHhfKdahcpY1usEoJLBpJQtjaTWgxaKGW3ypjTDcpW5
	 BPdW6VXCN0PdTagiFs/591yjH1TqiSgFBSsTTCJwDi16HNsjBrvGq2q/mrSgP0N7kAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QFAoJVmT;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69EE606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D69EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QFAoJVmT
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921d44e2cebso29327566d6.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797134630; x=1797739430; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tmFI8vwW8bB/S7ptZRm5FoRDPzV83EHy+RUjFw40D2U=;
        b=QFAoJVmTSxP8bJdG+OvIS0WyJCivLrrkVhbTvM8xq+fXricIPt4nE0biEJp5ihxOXK
         WD1lCpFWi2xUgfFihSimZU95qUdL6sTW3y+ThxQJJlI1XoOFgetR/lmAt1gBjEad3PI9
         BRsyHLgbdUtxLCRke3Shu/GNd+Sm9O9n3W+xSXgcNvSfuK8XcvARBQM9e3+tzVawiFkG
         zRHy3P8eSlMfYmyFABkzJjY5gSU9Bisu4aKxFr4uOPtSzGG8Y8ZDHL2FF49VBxblq+7C
         Y9Kjtr0veuawOqyDuqXDm3bxlZtYBZ4u6znOXYbfQCzcW1m5LNKBxbtqJ40ffOTAkEsh
         s/LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134630; x=1797739430;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tmFI8vwW8bB/S7ptZRm5FoRDPzV83EHy+RUjFw40D2U=;
        b=kWaNd5A0g2jEZOfWuGoe6s/uBVoSSR1EznAjg8AoEbKbsyYTgnF4P/LQqw4tlNtUIV
         ZS8ISsZSuluEK46S5eA/s5o88PAcjU79r6CGTA0mZ62eDEHEJq8xnL/qG4Lr/W5mp5x7
         bPyZJvNzi0d0WgRYDjcsBuLaTdkiHEI8YyaCi4g0kUnYZwFBv34ub+85+aL/ryij5U1l
         9GkoFEmdoKvo0t1AumJL9SnerUOMIkmTqtTgsP4DMnoehA38SDiBx58mkwioE0DiuHjJ
         G7lia2mgMCznP/+7/bqvmiVHanWvlV2WFS00T3Gz8pVz4i1mJX0J+OLQjiUIhP/zMJrq
         hbSg==
X-Forwarded-Encrypted: i=1; AL+hErEaXvOQ6dTy/qtlcS4mm7G683WM4DD0YY5bkN3x9sS2sd5SARUCfI1IaVaUc6+a0A/zg2plBD5dvNuFXtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4XytsiomBK/5MdGmYMxppVn/h2qKOrOElFb0HOnSDn8Cx+3Ug
	218WS3EeCAijKTxE+jhJwfCZ6bi8mK4xHBmwHj53ZY+D9sWy1rfVXwkbdGgzmae7WEUwkmlGfxo
	8OQb78edqiQ==
X-Received: from qvog10.prod.google.com ([2002:a0c:f84a:0:b0:923:f5c2:deba])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:500f:b0:921:ddf8:c2dc
 with SMTP id 6a1803df08f44-923fc14f883mr49174226d6.51.1797134629532; Sat, 12
 Dec 2026 20:03:49 -0800 (PST)
Date: Sat, 12 Dec 2026 23:03:48 -0500
In-Reply-To: <CADCevRYpvwEk92nbVTE3=iLrDhceXGQ3n1Yj7TO6RSc1gfwRNQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CADCevRbDr_WvspUkiwNUHOdumffa56w3iBuu8N0gKDDzfedytw@mail.gmail.com>
 <5ef6a06e-cd2c-4190-b2a5-2413539d8b38@redhat.com> <CADCevRYpvwEk92nbVTE3=iLrDhceXGQ3n1Yj7TO6RSc1gfwRNQ@mail.gmail.com>
Message-ID: <willemb.38137c4526afc@google.com>
Subject: Re: [BUG] net: veth: null-ptr-deref / rtnl_lock deadlock in
 napi_disable() after failed veth_set_features()
From: Willem de Bruijn <willemb@google.com>
To: yy d <dangyuyan0427@gmail.com>, Paolo Abeni <pabeni@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, netdev@vger.kernel.org, aisec@cuc.edu.cn, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, linux-kernel@vger.kernel.org, namangulati@google.com
Content-Type: text/plain; charset="utf-8"

yy d wrote:
> Hi Paolo,
> 
> Thanks for the pointer to the syzbot report.
> 
> I have just sent the formal [PATCH net] to netdev with the Reported-by
> and Closes tags referencing that syzbot thread.

That probably addresses the same as

veth: check NETIF_F_GRO in dev->features instead of wanted_features
https://patchwork.kernel.org/project/netdevbpf/patch/20261210010619.2951903-1-namangulati@google.com/
