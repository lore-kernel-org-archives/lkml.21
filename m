Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974659;
	b=kpgxGsiKOWgp0N4EHjYODS2rupls580Y1ACiGnkcU8etru6tyCqtqkPWfmgAMGpz6+Ly
	 /gjzeD7p9mn4cKrtIMF4x+rmZy8dW3YLoeqiirxuIeE5XkecU1Z7ffeEghYlFj6NQ3zZl
	 zMxSjnW5zrrLSEV7ZJxNUNBDZ6e4mrxCHP2oYj+EWV5DbJNhkS5c4zmvhKTU1Cn2VebQJ
	 53SNMo7kDsh9plQEkHWPzQS2ybulTDz9ExX8kckrWFShb45xzpivjDIYALMKlFe9a1AKc
	 GuccJkpCrpQsODDIsLTK6k+hh8fqTKgRBP1d9QRpfNgUxxDXPS+0ofVBZL2fKDuCrcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sdO/M5ZweElRduDxT/4pMKoL1u+hre+kmKwwE4UA6Lc=;
	b=2Z3vHgJXONH0ShuuBpzR/4swm6M6McHmMCHCca0Xm4j0GjOcmQGjQTWKUmlndTcfGPsP
	 gCPhheotvrgOCBM/4ILUWE9Ee6WeDEuYViQKvdvyiCjpxQpIV4wLAY/eXaGsJBNe9kRtD
	 CDlTazuV1aEDAIo0nVIInNmN6cyoya3D8igZwAVZQPofz/xB1PDInrlDc+l14VgxWkbWi
	 SwubKALsSD8xt+7w9+9JwZXM54JdSnRd1xirPL8E8X2P6H92bESrcfC4n7kF1Q5kF7AmQ
	 A0VadUUccEXuGUkvZc3LyNgWDTyO4+4BhpaErJ3gHvby7d4pHkA39IDnFmeb/1pQgRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=MIJLLu1+;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC749606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC749606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=MIJLLu1+
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3863db981d4so13676942eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1795974658; x=1796579458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdO/M5ZweElRduDxT/4pMKoL1u+hre+kmKwwE4UA6Lc=;
        b=MIJLLu1++MUVzQ7x9H9fCKYsa/C5hIbylQDM/YcMHRTnx4h407JVS4FtYpVijPAw4L
         MrwZxjZk2RD13S0JAhngmRXXeAsynY5qcaIewLfN7A8dKOLrkH6qxXOxnctKQhiSKNAZ
         g08WT6gexH3wqUJsfTwOMXFFCc2iAyNjknuPw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974658; x=1796579458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdO/M5ZweElRduDxT/4pMKoL1u+hre+kmKwwE4UA6Lc=;
        b=dzmcvgaKnTYJYfVQCTq9+5XxGA+R7+9DGCHpQ473UiIgRVnMQfpbIzHcaJ1p9g5swX
         FkS4rVncFx42r8KWKxiCjS6JTNeeE+Cm2d70DyrfHRPsoxKJpla48Ccz4uvVeoCucHA4
         yeXuq1hk728wbbWSytnU0RKrc5Am0vuZ7XaC2gyPqyyifmDtsWDvn+c3nxIc1T2s0cVB
         TK7I2ksAK+mxnyATP56c+nUhxWTFuPhh0CnP+EKl6vXfAKbXzVWJfthpJBWMVWm+chve
         ujSSSIAiSKX2Aug3M9sZdxUe5LphZL7Q6bBcjLvNhdsaqJZGa9p9PO1oCJuHqnvBPGVY
         8HcQ==
X-Forwarded-Encrypted: i=1; AL+hErGOKx5Uol43Qxwac681VC16Z9BynXDI/0Htr1v0Pia+EQNhnYXMqeZLsI5FwZq2vpJZ5vXjxyoH536M5+w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1dUguHgWtbLWGgbnhJj4He1OBV3l+vxGY1NfoueeSe55lk7xb
	/ZLzwXr0g7BcJKCfUye0TY5OVVUtChXdFXR6ir+s2QIh6DbVrZA3sxe2mFczECSFaNw=
X-Gm-Gg: AZFdTZf2Dt0HmuKkUcrHTm2YGfvW2t7ZbB+Sl0kDD27wHxahYm1MKrHqSOaTMTk9F/b
	dTGibl/uhpKQAdYfgkPnf2XbpEbOgj/jcY+zw/DAmb217olNMOalt8lzs1CPqMOoF3veW7c5dxq
	KpmN8wPJ5TmlcjVJE7G+Zsdbdu4AQf0zE7AP3OlBcHzovWnzjNwHX+BYf4GQxuqBNmNXacGmMh8
	T1nkCFw3nIWnNn6pvATLNGsPNplYSk6OX+X+eHgAkbn5uEotgJqu4ehnPEfhw1V+fF1T+d2fjtK
	kpFv+uE1NEhg1jUR/oSfkPD6zGSQXpqXlXGRwYFy3Q/3oPlnw7y1QaKCAu52iCk84q9xwv/MuEW
	hTM+zC8Sw+ptEqPUKG5/L4O7mQbN7165u8hd0QlVSC0hjxiikXYCt8MHf53a5tM1EI7W4FV4Rrq
	0YRMpemgqNX9pWdDXIGxBUhHimgRpsT/TSb3v8OZVzgelrPcPne6Icl2Wwy6i3ZxA6hnveltY67
	1dAPoLGgl64A41PIVEk0SWkaWFxPklvnaGMeA/hs1Pk3aMc2JpyhhDEDYEbrKhrzmQkGWuOv6Wu
	mVclGvXKaBto2rj3HhjQErrGZUBkAm7+EVTcOOmdvFNyHBlREI5/i27tPmbRAarA16ydjKwA5QG
	f2bBPmuPGvxk5/V6W3tg4TmUp3YuMVkL2NlcLbD0nvCyRfPYbW6zXiSnypu9G1slUgqlFi8ztqV
	kCBMm+qw2mwQ==
X-Received: by 2002:a05:7300:430a:b0:382:7375:1306 with SMTP id 5a478bee46e88-3856fc603eemr41288039eec.14.1795974657785;
        Sun, 29 Nov 2026 09:50:57 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm35681030eec.2.2026.11.29.09.50.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:50:57 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH v2 3/3] SUNRPC: refuse a stream socket that is not listening
Date: Sun, 29 Nov 2026 23:20:41 +0530
Message-Id: <20261129175041.1907678-4-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129175041.1907678-1-piyus@iiitd.ac.in>
References: <20261129175041.1907678-1-piyus@iiitd.ac.in>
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

svc_addsock() takes any unconnected TCP socket.  If it is not listening,
svc_tcp_init() goes down the connected-socket path, finds sk_state is
neither TCP_SYN_RECV nor TCP_ESTABLISHED, and marks the transport
closed - so nfsd builds a transport only to delete it again, while the
write() to portlist reports success.

A socket handed over this way is meant to be a listener.  Require that
and return -EINVAL otherwise.

Suggested-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
 net/sunrpc/svcsock.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/sunrpc/svcsock.c b/net/sunrpc/svcsock.c
index 17116b188db1..d14db642f6e1 100644
--- a/net/sunrpc/svcsock.c
+++ b/net/sunrpc/svcsock.c
@@ -1641,6 +1641,10 @@ int svc_addsock(struct svc_serv *serv, struct net *net, const int fd,
 	if (so->sk->sk_protocol != IPPROTO_TCP &&
 	    so->sk->sk_protocol != IPPROTO_UDP)
 		goto out;
+	err = -EINVAL;
+	if (so->sk->sk_protocol == IPPROTO_TCP &&
+	    so->sk->sk_state != TCP_LISTEN)
+		goto out;
 	err = -EISCONN;
 	if (so->state > SS_UNCONNECTED)
 		goto out;
