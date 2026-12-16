Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452269;
	b=BcneLJaQDG5iSUw23xdzAhIoyjwIkKl4oZDCnta+xNVYiebzrsG1QcBufCXFRdHqVWxn
	 9qFY3VRjLoKy5MfKVdasJAlN4Bzp7iPmSpEHqGKXk4LG10xrRkYBa37Ft6lL5mp5Y6DTo
	 INbz9Lpj873PNy/IDr/Y8vRZ952tkdMJJBSktX9t9VV5YF4GyNqekLnT3wg3i96t7d9o2
	 jogNR0FZuyjBgi2QSSQK7GCx72ZKW+aE6TsyG4c+XiPCWypiR7lqOJ1x0mRpPtldo2wji
	 PmeZ9oCtz9m5c1wLGrFF9z4O7lw3aOyq+Neb/4FPRV2TpX/rIylFYnX2GMh37jhAdfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452269;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=lQ406t84cmA1X4WmfJoDeO20jVkud1NmvA5nYA8yMHc=;
	b=WnRFxvLbRi/7GDJKel7SQQcSIsfJlQ78DyTij55Oc3A0xJG29XhBPl3YN3jau1/N2Y2i
	 HqK3ieq5l7QIbdQCtYSXcuDBhPUdj4xD9WXlWo6Dtfr7zWZMONCBekxDeJ99lsgoKVji4
	 +M7DWtTsdBKUQDKHFkyTT/1+UzB+K9rRsKEZhq1BwiCeyeqwMecmmmszfI8T1S1ATzhYv
	 G96NtojP0B9Lr2X/zNstMw7OBrEiWFNsZ1CsVlMxd/Ipfa6X7nqABnbFZUv65UL5pKCm4
	 WK3zyneHUpPIHuXX6ZjkJO2T4HOy36aPFzg8WX/C1GEUBgHZJNVTzXgAkYPbjbu/8lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=LGzFIAwM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="P2mB+ov/";
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BB1606A69D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96BB1606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=LGzFIAwM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P2mB+ov/
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id EAD4F1300195
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:17:47 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:17:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452265;
	 x=1797455865; bh=lQ406t84cmA1X4WmfJoDeO20jVkud1NmvA5nYA8yMHc=; b=
	LGzFIAwM6K/jAbiixotxXykUzSitNhfgLhS+0w7Y16WEg+OGW6YTl8FbJNunlIv2
	sV+qDJPo04XN+CzZkfF2feL+qpYv00zrq81zFhrRjP2MXHe+ZqROt1rKIrdtLLoO
	SJuliLXu20tFEOg6b7s8PnzmU8UTU/w0Fq6pp4uy/K4YxAkPaLk/iduO19e32n/V
	NjNtKoyX4c7W9ct6+wVl8Q+iqa4yiRDusV9b58X6dmGPTF1GourjLVogBtBuaz2b
	elvGmDQtlTd2qbCNeusPjCQ8FUr5LBMiVJMXlXKkiD8/Z9JEeVnurcTwngkrRPXx
	SEs6q4Y+HZ17eQ9q69oZqw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452265; x=
	1797455865; bh=lQ406t84cmA1X4WmfJoDeO20jVkud1NmvA5nYA8yMHc=; b=P
	2mB+ov/LXFYC0sXZqjG9eBQ0sszTG3QnFoBeGXedWYtFQDvl0iMoJAvvPblgLmJD
	XjHym8j62doQa7VbMXxO1ECsLQY9KDUt8rByC+sGR+fQMhCOP179VzYHkv+VxtXI
	48PZ8nJRm10XI6f0rx6/no774pqspIOzmmKyHExfg5tWyJBK2n3Md+5ReWRIT9r8
	RD0dgpxerZ0VARWxwcSYzYCPSy2JzAaLyPkjIOcuE3bXQ6cDVVk3p3e0KSB826ua
	SZI4MsLPhmwlI6YrDwzTjFkQYg8LGN0YsNnCHE9imyAdtU0nQC2VHudGw9mJj2Lz
	x5Zkz10qnqtpnAT76bxmg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452265; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jyunDTiqs1UwIKRWnqq52oa5XsaR0mPr6TBJ1lSQ7s1RTlD
	FhvqaQ/AUocfFfZxoWnx4D6LJu0+77TG6WmZvMrfD62oZ1Ek3PpcQZxP10ZNU9Ef
	AkcvZQD6MzoymGQTbvvJDrmZmIXjQm93RUoPHprIPxWruPrKuA8gD/JH7kXHLtK0
	1xtROCuLAENc8gFHlpc2U6F0fhgj6kbdDVGCvp5yZbN7B6kfp0mGYEfK2k8Potec
	Z5QD232qo01ePOx6xnF2Lcw70g7upuEs5QvnJbBptarc44nO2aClNUXcuZ04dVRZ
	klkI3cBTBXW19ONXR4i323BAaHl7nd0y94ubF4A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+B1n6py57AT/D2r4FFarrUztI2Oojkq/S+yT++l6elM=:ZWZIAH01DOVqdPbkl9IvSXwktwPuRGYnck1HjPC7E7g=;
X-ME-Sender: <xms:6PEia-juEJxiajRGEEEvyztpR8fHrPGijPOT_9O2cv17Szi0udADCA>
    <xme:6PEia538SPPJHlVyuc3fpeObYUP0Tx920XbpWkuWHzU_gfFMt9t6vlPbEBVX98Nnh
    HahBjDqZX8QvV-8lRJg5ffZPcmy59Wvin2ToyPnPzc990zL8c1XvW9P>
X-ME-Proxy-Cause: dmFkZTGLeD7rwT4ulgbDRsDFwPLcL8AzIhWBxLyZDbyXmrOBwOgtz3fl3lyHxo026o4eZR
    TInj4CviyNQjn7tiJ5zDOFgCOkgtietjwjCm44IU7+GAsn2l59VuKn5jCScb0KYrA/6hcN
    SZpg+Dz45AdVSzEI1PZHFdKFVElNG3gNZ5w3jo8IYrM3UqIttEz/MqTUtc4q0RyPZcGSIW
    aJd3X0fsEI6HySH/p8noBqth5a6/9SYFTVZAD00eQ+AjJyqUknAxqeuzNowciFuPIy6bef
    zX/4ZFs8UMlR83JKUoXw4Lw87+2zi482yGN/f9ktuxQU3YIGME2mznnxLfefGPi8vHopBp
    BTVNBIzdnOm8+cJe2LVzvbnw7yGN02uSUiLOaQn8JwOWKIc4LYCCkAMbQuh+Z94YXgM6qn
    yu0UHv9BSlqTebkho1L2Ea5mvhW1UWmtllc0juimZEtUd9SRHNFTmyy8JOQPDU69Iliek6
    ZpQHbPRI1q3l0pPP6UMBpnlmdcakMPWX3HOTnkJng+cnCxeXvOyeFB0mF+2E+5uOeNhpdF
    SDmugyqseEfYoQIuFdKCcMKaVvBYLnHWF/MX8VJQ2KWb3SB4vVpXL4RWww3KMpEmqNS+Tf
    cASpkubvTY8vaUq0ME2ttXP/7I6XTt4Ccg7ci4BAdBXl5bkqTdhP4bDMBQQQ
X-ME-Proxy: <xmx:6PEia-S5n2opbvxvrxr5BKh5Tb1QypEXwMQvOyPJlxQKpV89OkTu4w>
    <xmx:6PEia47ykxdaMx7SRu-NBDHb0O1LeMh5-GJEeDLWUrtrKE9puPyPyQ>
    <xmx:6PEia-yxozEkjch0b-0EJ_AfOY8j3i5j7_vknKZEIiMv2P4uWUWwAw>
    <xmx:6PEiawASaRV-R5vxIFhA4WwU4B0VigwAYXHGtDPGyLD_qf7Rz9P0Yw>
    <xmx:6PEia4o-RnDQ6JAtHqg20NJ-he0cRsF1EeS8CCcz1nV5LJdDf6RE8y_2>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 788E1B6006E; Wed, 16 Dec 2026 15:17:44 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AQXcXJPpgadc
Date: Wed, 16 Dec 2026 15:17:24 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: syzbot+31ecad7f62245b251cc1@syzkaller.appspotmail.com,
 "Brahmajit Das" <bdas@suse.de>, "Jens Axboe" <axboe@kernel.dk>,
 akpm@linux-foundation.org, david@kernel.org, edumazet@google.com,
 jannh@google.com, kartikey406@gmail.com, liam@infradead.org,
 pfalcato@suse.de, shakeel.butt@linux.dev, surenb@google.com,
 vbabka@kernel.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, nbd@other.debian.org, syzkaller-bugs@googlegroups.com
Message-Id: <1797350932.b611530326074063@bacik.io>
In-Reply-To: <ayFielH3MWeSmOK1@gremlin>
References: <6b2160e3.7c4039fe.7e963.0177.GAE@google.com>
 <ayFielH3MWeSmOK1@gremlin>
Subject: Re: [syzbot] [nbd?] possible deadlock in hugetlb_vma_lock_read (3)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 15, 2026 at 03:55:30PM +0000, Lorenzo Stoakes (ARM) wrote:
> But it says spurious - 'they share a class because reclassification was
> skipped. The class name has no -NBD suffix, so nbd_reclassify_socket() bailed
> out on !sock_allow_reclassification(), i.e. the user-supplied fd was busy at
> that instant.'

Yup, that's NBD, sorry about that.  It's the same thing as syzbot's other
report, and Brahmajit is already fixing it

https://lore.kernel.org/all/20261214084930.204893-1-listout@listout.xyz/

#syz dup: possible deadlock in btrfs_search_slot (4)

Thanks,

Josef
