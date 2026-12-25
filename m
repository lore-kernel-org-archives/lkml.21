Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193431;
	b=Whka21FSPBgjlamED3DPzOpoGvNNjsXqkJ0FiipesfaMolrzn4Ntl4J+zABWFHZLxVGM
	 NvfF3JAWWfsjfPXKYzvu9S/SYIU9Cs7PN87ZQdQLxCmJbuNjAGEUTGV9ruwBuu1GJVTDx
	 RoHZy1ncYjm4WjcpZ6bPyy80abxHxcbleUQGvOS6UjrnR/dmjVyKcUkxG1fwxZ0M/xYO3
	 toKV4PK0LZFgFj3H26X2FQU88nYQabYRnwH4HCnfzrvLuqeBXczx1qhBbLATGzPHc86r0
	 478cyev3/wta6JgAFQUCNr+QOykXUSEsULWTjI2CwhXi/7GwIKOwZcXSScq9tlYvo0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1le3lstdvdacRTHoyTTPgsAQbrKCwAxRNNtgi5zuzFg=;
	b=S2olEZZyT414LGwvc6KdvZJ6bWcHpOVAsHuHhYHVYWsrmSuysWaYk8ZdCoNFqkYlgJvx
	 kcETsjslLTzKEr+6vJXO5zoTqYnSEyJkd7HgBj7y1lNikPad0tVtVc92GAEf5ockUvyjh
	 fpAQPyymkxE+5XZhZGINO5tVatFLB/klyCfbxWWeE+rqbkCANmEQQd7r1R+utkAvrDvCL
	 +g57Z6fuQWupXv+v3wAd2rNioioxAonsLLduQePqx/aYIvTCWEroB9RU9LpeYV/bAyu2T
	 k0tG3U5xHr/LDvb2H8A2IPfbjnhWi+IoXyA/5gpHkkvOKzARMjT0oPF72yhcX5Em31g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajrn69f2;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBF0606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBF0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajrn69f2
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa699ce1cso5820223eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798193430; x=1798798230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1le3lstdvdacRTHoyTTPgsAQbrKCwAxRNNtgi5zuzFg=;
        b=ajrn69f29H90Fw9EVLKkzTopENMliIUEj2FN2AnuoCEu+htfNISQD7+LRSve+SY/tn
         81nXR/lhAJI8qHcauJYpVKUILk5g+0FlcE4/P9/eYuM2Jj6KZ9vWHILCIxYsUJGV5ddB
         zNtTnUlIB4SHb2YAnoGlCKbg21bpHFHgP7a3MHwDwC1ol/3atFA6OZp3ko5GJJa7aZvo
         1/b5onLWM8AoCnFwSQctsoePgKFzYEg1vz1OhB3YUeHIQ9EjTQJR/5vCCxoKd2SzSsZn
         fZAHDp9sKugFFIqTGInHab3TxKapTyYcPWKWbtZ1UY0xp4li5dxjc6j9G41T04I6RFtJ
         952Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798193430; x=1798798230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1le3lstdvdacRTHoyTTPgsAQbrKCwAxRNNtgi5zuzFg=;
        b=DctdDZISnAqXO4DByT5eh+kfYW5x6EXYosu5BmdzRWCNJJlpemMnOZ0roFbSkxgtcG
         7FKEq2ur9f7RO2cVmXG/aujeIlPAcjz9Tlxb6lp7NX1po64fFIFdeZDBD+8mSfF/PazP
         SI72H3/ioJJ4WahBCa4lx7qpIeIK1Gzvf/bqq7hYvswYIVquDQy02oazJjbfEzL5/oe0
         F7mF0mGP82vRWn3K4rOzZ1xGRkOtyEV6ydgbGf6Y7jsCb9MM+6PiSafJIiXCRRpRb2pA
         w/NdXw5HDnO4/Tod9iNI2Mo7cycVcJUcmji+wrvJhvh2jneZR2mhYUEYT26UcZCJWo9V
         K8/w==
X-Forwarded-Encrypted: i=1; AL+hErGgJyWW9/qrZDZ7S2NGmi8I18T7wZUQwzLV2gB2Sps0+arAknOYn5UYjc0qWzzPDetjso4aQoX2AM1doBs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCFMemP1mLkb8yf6zROkfVj0+f6JaBuSA5FpxHgFtkHT6KlDXo
	Bt6WfJw/c+ohtD5ktA2AH0d2rsEfqQLnkGezEezzy4VjTleYElHN/NhE
X-Gm-Gg: AZFdTZe/EjxovMWxnLkE7snLZOblzdl8Wkra39QY4tAm+P0PxwgLjtMj4NqgQ96SmPm
	NHNDbTYgWPqHeFEkzDwAzVIU8ARia3aFPY1Ij1q/BBz9HJw8KJm2gpvpbBsr+ciZEzKTgmfSO5v
	ZDZPb/5cgLm2Y17o3POeEW58Zi/v5LZ2v2V95IftttVNJdmG5OGc7z62MrXW7BCrSIMb3R17EnV
	vg5bkYu7MDk5B+rzsS06WICwNFHLSb7AY8LhywfDZQCt/prfPRTMJL5WHIfs6ypRRQAPFG1rm7I
	kR9yk2b6ivgv+OAiKnUOQ2z6imqwcInQmVXNy88e3NASmpsPBp+7X232XTzYVnSyixAw6rBe/u+
	50MitVBt9aZrcOu7V1/f/F7LX62hvARiLE7+iLRBKWUz8ATdJuNjrqyzGyNCRJ9YDyWuRjwA7NR
	p9KTEQuvLizB8ckLa2JoU8AjYnnfY1KLjuTn0f1s90Hd3kNzzOyAoQ1jQ1y6hyejaphAGJSEc6H
	Ct/Oi5R27RL39ZKSrcfPg/CsiAYAgt4AabWxoUKNjfhN0qixPPCZZYZOcGd9fDU88lCacNs7SSx
	/X6cdQho7fpvcmmlDo3s0tU41/vRU7yGArOlj1jbrlB0FrUR4T/YV4AiL8b7m1VnMquTbPBbi48
	uS8JVXH6F
X-Received: by 2002:a05:7300:2d07:b0:38d:1698:8bd7 with SMTP id 5a478bee46e88-38d16989053mr9530883eec.23.1798193429633;
        Fri, 25 Dec 2026 02:10:29 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm31624827eec.0.2026.12.25.02.10.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:10:29 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net 1/2] net/sched: sch_htb: avoid signed deficit underflow in htb_dequeue_tree()
Date: Fri, 25 Dec 2026 10:10:03 +0000
Message-ID: <20261225101003.286565-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220183654.419829-2-jbt24@mails.tsinghua.edu.cn>
References: <20261220183654.419829-2-jbt24@mails.tsinghua.edu.cn>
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

On Sun, Dec 20, 2026 at 06:36:54PM +0800, Baiting Jiang wrote:
> htb_dequeue_tree() first dequeues a packet on a leaf class's turn
> without checking the signed int cl->leaf.deficit[level], then subtracts
> qdisc_pkt_len(skb) from it. If the deficit is negative, it adds
> cl->quantum once and rotates to the next class. As a result, if packets
> larger than cl->quantum keep arriving, deficit drops monotonically until
> it underflows INT_MIN and wraps to a large positive value near INT_MAX.

I independently reproduced this on linux-next 20261211 (arm64 QEMU, no
KASAN, minimal config: NET_SCHED, NET_SCH_HTB, NET_CLS_U32, USER_NS,
NET_NS) and confirmed both the underflow and the fix, as a user in a
user and net namespace, on a dummy device:

  htb default 9, class 1:1 (parent), 1:2 (default quantum, ~1000
  bytes), 1:3 (quantum 200000), u32 filters splitting traffic to 1:2
  and 1:3 by destination.

  1. Flood 45000 64000-byte pings at 1:2's destination while 1:1 has
     an effectively unlimited rate, so 1:2's deficit is driven
     negative every packet (~63000 bytes short of quantum each round)
     for enough rounds to wrap a 32-bit signed int.
  2. Lower 1:1 to 500kbit, then flood both destinations for 3 seconds
     and compare how many packets each class dequeues.

Unpatched, class 1:3 (the properly-configured one) is starved despite
its much larger quantum:

               final-burst packets      backlog left
  1:2 (buggy)        ~180                   4
  1:3 (good)            3                   4 (stuck, never served)

As a control, repeating step 1 with only 20000 packets (not enough to
wrap INT_MIN) gives normal sharing instead, which is what points to the
wrap and not some other cause:

  1:2    4
  1:3  121                0

With this patch applied, the same 45000-packet run no longer starves
1:3:

  1:2 (buggy)        ~45007 total           4
  1:3 (good)            179                  2

which is back in the same range as the unwrapped control. I did not
verify the clamp at the exact INT_MIN boundary, and I have not looked
at 2/2 of this series (quantum > INT_MAX going negative) closely enough
to review it.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>
