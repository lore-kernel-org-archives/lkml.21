Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283318;
	b=M8Mej803iK+RdBLfxpethQG4VH/sW+fGbl1tBBeSpMyq7bxrVf+isK7J9HPtey6ueKJf
	 yLwiCUPVs8v6Rq13IRfTb9WFCPWWu025gh/+aiVFWQprvjHU/0j0DWd8Tn0yNo/24Sa6d
	 dROhCliKKdqQlMT7LRzwVCmUMVD9F9vDn8xMv0QtUcffhYRt5Ijb1CvERWkCFSwgPl3Jr
	 8FCLOgAFDFWTI3DOy3K9EdCYu8/GKxg2YvckGL9EgImIDVaxR+tYfIqzyej07f3cDEB7I
	 CkOCZrt/6DsG9q2kqNabEjUTvI5eZNh0w3OE+Dzje+fuJDD3/bW6VpaSw+V8phwn8Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JFcX1JtAFcRR5WYAqR096dOcdgjB+K7hrsqb0oy+V6c=;
	b=3xtO/bZ2BB2unlwWM3uCSgyW2XXtRL7uitFoef0jJ+QF6pwFClVTyB7dB9t9ViCzvJZ5
	 LPa3ivIxX342dOeeiMuZE1Isv/EvPzh5zWSvq6LgpkVc2V3NFWfPPUyy7Yfn531RoyFmv
	 JN9CohVuc4rAhldgF8xI+xv5+3lGv5HUXzKdZaLqVuFgf49ZtqicW4lUAB7DcEiQ+KVqm
	 mIfJGz/9zPCTDrHrgaUmIty3jYugUKpEKBFm2k4UR0j+XJnRXL7tJlKDqdKGkM9jS0hgS
	 9D6HWqKUutmDsl1VBcV/yfi70u1wH0v/MGpXJh+2TzX9LOwPBZ64Zx5dcKmIyYcRZwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=yjI7eH4J;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DE8606A324
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61DE8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=yjI7eH4J
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so128471c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797283317; x=1797888117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFcX1JtAFcRR5WYAqR096dOcdgjB+K7hrsqb0oy+V6c=;
        b=yjI7eH4JFjk+rP0naVV1tJ/kmwRYEP7hQcLIFoRoZOKjuwYcmGxUos3NEqEY64++Gy
         5fynDD1vpaOjgKJ4YDXPGFyQM778ujO9uejWgibrgYwVzdi0925T3nugGAEHLn38sYVj
         x7/g0Cy5rTiwOLG8H53OLzlFyzn1Uu5FnDkNOvkWIHasPhY3hkFRcP9E0ujyYjG0nBLM
         XQBkhI1uyDIrV/t5nEKEtKlnuwrLptKtvC8HjcvdWQ0AOS6WME/N4o/65KsT12KFTHeq
         c4LUN4dIh59HR5VSHOtoR6hI/V2wTyDiZAMC05CeMugTieZAWbU+qDYJjHkMU0rGUgN9
         HqbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283317; x=1797888117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFcX1JtAFcRR5WYAqR096dOcdgjB+K7hrsqb0oy+V6c=;
        b=xMyxBWb2zhKZr5ilwnRSgoHuHNuSiJJaQqk1dCJvI9xB8XKDPvJN+DjWATpATOOsvA
         OlWKLsGjh3RCegBCsup5jilup4fcZdzKVsvkwLfX2z5euSI6bSYcvQHLerzYrXaWu9Gy
         3RJavX2ZBdh1knYte5QHm8hjRH/CXoAFliWLCgvAA1j1n2ODFI+2HqDBDS6P2XlrlDxl
         ufh5R1IgLzm1l0SBap+TxNg/xwHKFqI7PFh5wQHgzuq2o5vcs0/H+j1D+eeTeioG9GmE
         N7QaN6UO0fQN8TGCJR1J+NzH5O4m6Rgixox+oeNpfxzDibR0iglkejDzfW8vd/r/Y9bT
         XZDg==
X-Forwarded-Encrypted: i=1; AL+hErE2uCAkt5qqQ3IRWY0+4LhWQ8PaHY+BPA2VecEVFArdPAbkch6AUKhyrkFaowimoBZq0Nv9NPqt9Q0jtxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxkoobW2YElU4MJXz8+lLOGLVWgzS+2PCaH0Mtss9EXxOXamay
	Mo8MBq9rv+J5fxQasPCS48BoMV6pq4RGevs4ieVW43ZYLB5lRJ9W0Di0ZAzF/L8A+pk=
X-Gm-Gg: AZFdTZdU39vhx8Yu0daCpa2gLmr9T6eTToCXQD+ctw+6pvxJRi/kt1bIdZ0BvtJEO7X
	R5EVXc2X+hDlDFnkmt9I82Ru4PMbsq/rJFsZ3rkYylx1rId1QSH1tat1bageLaLQyJC2IH2cdKp
	rIuzOPzmmB0ClukgnQWkmfhunM8C+ueRtk1hqDR5nNOOLTXpUepKYWfgkOiUK/D0jBCJ6/Civ9n
	HiQ61Ro4OUoXx95w1/APNhIFqXYVBEOiKNIKz/T5cxQ6GtYluFqgif9DjrDwUZ4usNcPEFO0MbU
	+TbrRjgc99XtDxWgsr1FtZVcQvxZuzRGpIXMwprhvifMIc1XpPI28nW93MJRpKIXQtMHL4hhBFj
	SeCaU62N8PFdazJbX9HjP5J9cTBmU/1/qAyPVuiK2/lsyk+HwFL9ysseNC+d933oa0tysFJiM++
	LqwR7sHit8YVkYfvZwF8Xjhj7FcJBrP/qvyjtGCKLvyNiguzx8J+qOCihV868Gu0Sn8TcbT6oCJ
	tLDOva6TZKwS/XWCK5Ga5Pl4DJIe4GFXIBD4KbmmpZvaP0SMJHxKxNltqGF8u0QQe9DcWFxu+Zw
	vk7fgsOx8qZBdpoeY8dvk+7eYcU/x6U/uNfIOZqJjUhjXNL/aEkZfjI0R6U6/FNMKq1JV9US512
	Z2W+TpyqcZhS5a6kK/7qlgV5nxG8=
X-Received: by 2002:a05:7301:688a:b0:372:32a1:b384 with SMTP id 5a478bee46e88-389f642580bmr10661056eec.33.1797283317341;
        Mon, 14 Dec 2026 13:21:57 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm27668427eec.9.2026.12.14.13.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:21:56 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: willemb@google.com
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com
Subject: Re: [PATCH net-next v6 00/12] amt: add an IPv6 outer transport
Date: Mon, 14 Dec 2026 21:21:53 +0000
Message-ID: <20261214212154.1957608-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.24374502a8ce6@google.com>
References: <20261202043200.286260-1-omar@blockcast.net> <willemb.24374502a8ce6@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 22:20:16 -0500, Willem de Bruijn wrote:
> Please fix the shellcheck errors in the new amt_v6.sh and amt_gw_v6.sh
> selftests and address or respond to the two Sashiko Medium findings on
> Patches 5 and 7 [...] in v7.

Thanks, v7 will do all three.

shellcheck: I saw no error-severity findings, but warnings (SC2154 for
ksft_fail and ksft_skip, SC2034 for an unused loop variable and RET) and
notes (SC1091, SC2317, SC2016, SC2153). v7 fixes the loop variables and
silences the rest where the cause is the sourced lib.sh or a function
reached by trap or slowwait, with a "source=lib.sh" directive and
disables that give a reason, as other net selftests do. Both scripts are
clean at default severity on shellcheck 0.9.0 and 0.11.0 in my tree.

5/12: the DF=0 case is a real gap against RFC 7450 s5.3.3.6.2.1, and v7
will fix it in code. An IPv4 payload above the tunnel MTU with DF clear
will be fragmented to it before it is encapsulated, on each tunnel's own
copy, and every fragment is one Multicast Data message. One with DF set,
IP options or GSO stays dropped. amt_v6.sh gets a case for each DF value.

7/12: dropped on purpose. The Discovery and Request pass no netdev, so
they stay out of tx_packets and tx_bytes as for IPv4, and
udp_tunnel6_xmit_skb() returns void, so a drop after it cannot be counted
in tx_errors. v7 adds a comment at the call.

The Sashiko Lows from v6 that were correct are in v7 as well: the 3/12
and 8/12 messages, a comment on amt_udp_xmit()'s dscp, the 5/12 drop
reason sentence, and two 11/12 test nits.
