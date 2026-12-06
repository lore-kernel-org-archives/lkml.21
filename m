Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576268;
	b=V1uEOugGvsqfTY9Ls7kzYWuaq1sNOA57eW4TikkQEP9qvEsIZ1fG5TRbnf/TRKImBTWP
	 74+gSCZQvbIRxoqks0de1QqzDS8u/mWn/tb98zmTyTvnOKsJE2XjdJ3oMotK31M3MI1w4
	 y8zGfPsLp7VqyYiEgySJtNX1cA162sSZbw2i33uFGqMZXLJH+/9PHjlLnBFVFwHqecq0k
	 1B7ryZ+oSnPOG98/AsSlVyAX7nNbBtfRf1EpBsbzu1UvurHPh68I5TLXXMZY07srRplm8
	 GjW55EjbX+PB+6cc/XBZRuci0VeCL9fdRY9vGnMXBmZQub9O35kKan7gfCb6WGeeRBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
	b=SbKlyteZApvB2tfruGWoOS/gimK6aD/IHMkGueuvOEy+nhha9XUtv8/6Q66nj0MQFDC1
	 ziS8IF9ATeIS3FNUGg/8veD1LJiJjejUvfj/65hXy7g5D5a2wlSp95xrydsBwQRzTH5n7
	 KhSO99tCWcEs3F7uAviRz0WJ+Vf2ZfaqpHP+7fRVYrMyHF4LLRLXaH5E2nsNqh3pd2dae
	 C/6qDiTaXxs4GAieoPZ9F45BCygEERlXa1UQy+oRK008AQ6epU+y6SHbxVkoiVzdmft/F
	 wxTvlGZLOweftGwY+nGebxrfurzCyiFgciABQ+vVbo3V2sery8pIKH2QDRnthaQzMFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nprgaNCv;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B83D606A693
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B83D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nprgaNCv
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2571821a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796576266; x=1797181066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
        b=nprgaNCvait1/NaxKiurzskYiXvXqON2qF2I9UNHUyP524mgtHZKWNeDt04wO9FbDV
         tkDR3dTa87d8zQD2YTiQRezJgTIyq1Er434dkEO9ZvM9LgvwA/2eZMH7urqBpNunBIEj
         gS91aQnjDcSYNyHr8yPEz31ONCebxqfzuTrivjblYW9dojB3zTlHcSRMCSwZvk75w5IX
         sdEmtHB5n2gTMXb5fPtM97n4QU+XkPxlAebowlcpSOeMYu7DEpkLilhhRc/Y5SJLhUef
         rxdu9+psW92AWkNII+kXgHELJqScrdIRz1nVzOz7Ov0o6/yD4xYeiSTvuC2jOYh0Be+9
         D1oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576266; x=1797181066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
        b=0WXIQGTjXT7asoqDNgQnHHyRmGON3FTlzCf14Q5+CEa/ZmVQOkpQTHhakh0Goj5tze
         9ohxmtRIbZk0n8pRM5VIkOdTDXve3kQswiLWDBKqatcRKCfJb+7r5SYgoxpD8zS/E8e+
         +GZtFk7A1N0sQve1GYFSuwKOR07g3dcLdnIyN0X48nyQS5TvkQrf+dN2qegC+jcQntZj
         4H6nVZokx9J2VJHVhirTA5k2UjrH4e9lSUP9hirQ0MLtKmBeDOPUSaBJvvlfEXx3cUnZ
         e6Vv2tJRzhhOSbmWN1/Re+tdR5m2OO2fAv8G92+s0WOR9lUTt7xrWvEUGpJYZJ26hkw1
         xsBw==
X-Forwarded-Encrypted: i=1; AL+hErH/QPqktEJx1WmJzgF5HaOa/gPeaSe7iSHYLeSfl1U8hSqZYT42QRnkveJ6aBHJTpc+IZzIjMJnn+36+UI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtNwmN6y1kWaHDyGnQWd1cTS6wmRbQlot7KdaSEKWy4UOlQ/iY
	cxGgnsy/tGzyCcDRkrwD4+sRazAnNCTTEOQ716eL7tumNHTY9o3xZzkggYuQyOXGCA==
X-Gm-Gg: AZFdTZfqj7owAWncWw6+JXnZu3a6MvVtJi1NuofDuIVMLWjcqRA12MtmIdu/bgCmrUe
	2TBQO1UWMFWDb3sLPb0UhBK0z337x6Pa2yVJ/8lyWK+XmiYbXZfc/Wkh8sE8N1v8s2Qrf0CEUYa
	LnGosNis9Fyx0kDub5qaf5+zAZps4vAcQ+Pyw4duN1dd8lOKPJtIeshaGCgp3aorKfz9Quu3vP+
	lSvL4pH78YYpXfGAllMb7DQ40USAPSqYIf1XxOSAjQnsxISx4AxmiBIduWggR7afQeiwL3OGMpo
	K7H2fnjMl6/4vjn9BGMt6VPJr8Da4MV6homopyBzkvvQGXDar5oBaKrFXpv5WG9uE57X4dF+SMl
	CUGLTEoXE3VOjcFRCMTCRhJMRJmtxKgyApbCYCosaHrgJCk5NpssJlXD5raL4TZEWQTMAfWPKr7
	6Mn9BhSZQPyxSXLHk5tS7VbB8y3x3V8NcKTH6kJDJunBb15WAxixOOKYkljDJXnTGCtW6hdtU08
	3ReBUvWw/WoYPVkIl/g6txu5IvFBUN1fK4xZbIsgMTua3fWu18JqdKnBSlLvFEH+hSXXHlsjI+3
	EGUJzBRH4owOHRGsJ/1o4+UQySNPqFSjReVBF3onhjQ1bICF0QcWyn2xY3Bk7WfG8HdVW+/H0jw
	NBddO+r92COHypnRxwINIY0OhTk9QT78D6jXy6oLyF4m/DayQB1F6heK5tQQFFvpuBRT3TXtt3U
	xou5aof/w1ZytEZRqEAxGVEXNj4e66/5ZfoMgoQaR9AfTqwHI+VKORNo7zRiOBiMOrybOYvqvLN
	i3Pp0RU3wHz/oxd2yE6hhUuwKuKnj83k6lmtyHI50HAIckMX6tzzZ2jBfRwHztbuqWsxC1fGwiy
	NeQnYoMKfHX5LJoEV7ooxhzuEwledR6A3AF3Tnxg6K8=
X-Received: by 2002:a05:6402:4501:b0:6b3:baae:fd29 with SMTP id 4fb4d7f45d1cf-6bcc1837ac9mr5136795a12.23.1796576266447;
        Sun, 06 Dec 2026 08:57:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3572sm2475166a12.2.2026.12.06.08.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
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
Subject: [PATCH net-next v6 1/3] xfrm: unclone the header before the offload path sets SKB_GSO_ESP
Date: Sun,  6 Dec 2026 17:57:40 +0100
Message-ID: <20261206165742.2696132-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206165742.2696132-1-julius@bairaktaris.de>
References: <20261206165742.2696132-1-julius@bairaktaris.de>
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

xfrm_output() ORs SKB_GSO_ESP into skb_shinfo(skb)->gso_type of a GSO
packet it hands to an ESP offload device, without making the shared
info its own first. A packet that reaches it header-cloned shares that
info with the clone: an xfrm interface advertises NETIF_F_GSO_SOFTWARE,
so a GSO packet routed into it is cloned by dev_queue_xmit_nit() for a
packet socket on the interface before xfrmi_xmit() passes it on to
xfrm_output(), and the clone queued on the socket then carries the ESP
flag of a header it does not have.

Unclone the header of a GSO packet first, as iptunnel_handle_offloads()
does before it changes gso_type. The write goes back to commit
d77e38e612a0 ("xfrm: Add an IPsec hardware offloading API").

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v6: new (Sashiko on v5 1/2).
 net/xfrm/xfrm_output.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..f4419ff8dda03 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -796,6 +796,13 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 	if (xfrm_dev_offload_ok(skb, x)) {
 		struct sec_path *sp;
 
+		/* SKB_GSO_ESP goes into the shared info */
+		if (skb_is_gso(skb)) {
+			err = skb_header_unclone(skb, GFP_ATOMIC);
+			if (err)
+				goto error;
+		}
+
 		sp = secpath_set(skb);
 		if (!sp) {
 			XFRM_INC_STATS(net, LINUX_MIB_XFRMOUTERROR);
-- 
2.53.0

