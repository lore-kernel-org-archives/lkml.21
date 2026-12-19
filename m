Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654800;
	b=fBSOryPKhvH5h7plSLv5qcxfZXJ30RLBsXPsZHy6cSpRYXcR+xZuFkQ7br0nFLgacOxc
	 6cpYNsb7xbL6adgEnJyv9ZJx16C/3C85n0gTQZDEqP0Yvhd3AteUxQYPPr2GQk8jf/3vd
	 Fbpohptd3xkJSFR0Hz0+YSXlVmT4dq4Op9/FrH9kkJYPkaafwbjYVQQ3dXhDAF7DnGIm2
	 FSJILHabHAIcvLkkbsAaPSjixsNBXZhkbcQPmDqzmLvZGYEwAyF0Pr4wyqSXYvBCZ+Qwq
	 6yh/UArT0P2uYp5EZOoW2Smj4Ixt9xV/h7Wmfek7rirUSPlSg39dOQLtxZY+v3MDX5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H18siwo9aCkM0d6sjyLSvas09jxWQVyK06gy0e5yoUk=;
	b=EeBipi7YeOpyPJ+brxfM1ebIZyHj9KRP40IkNnmTk+xtoPvyLsH+peW2YKQiFiJV+R+U
	 MrVQNjsXKAXrkrGA2OcXdrbsTUOEmN3V/NWwWB+0SCz8n4o8FyVPut/deDNwsAJukLtK8
	 D35N6euMslPcmGSAReo2NxevMkQuFSiZGAi0Z92cDP0C7HXR6esysXtdZyUW1oGj7bkYT
	 0bkqaf5AoXrCkHa15sM7KuK+yU8SDEOaSVp+K1HI4vM7Wuo540qn4TLglevO8pgxuEE+3
	 Wk+ocBUhoRL6fvrBx+/MGOzWsNu6f1fdqWREQrpQ0+ej6retYjdnhWRAsmZaCdqE0yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GDiz7Gc;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5982606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5982606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GDiz7Gc
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f542823243so6635645ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654799; x=1798259599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H18siwo9aCkM0d6sjyLSvas09jxWQVyK06gy0e5yoUk=;
        b=0GDiz7GcK1vy4+6A8WABKAq5QEfGLAGCHA8Ztk1gqj0O+/Sn2oheNftxT3pEzExCT9
         3UWDPOGflkf+9Mf3rC27qlzbKLGLypd0UDPEk7Of/GC+VeTmyQtf8160OlNcPzuvq8Be
         HxQdZqd6j4Mou3Nx/7WxLhfmFzcqTx4PwHCOOEiDHScvls0jSP90KF0n3Oa5hhChmezl
         Eor3UPZUJ/wv7QZZ+GRLeOPUhuJn/5FtWt6nYk3YMrV+2VAokuu+VjofbZntt1XrN1Qc
         NcvlMB8lFA7hI5I5Ac+IijgXt4uc54DcAcdGTJOjXbBxibnqMlD2UmUB06T/gUPs7TF0
         RPsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654799; x=1798259599;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H18siwo9aCkM0d6sjyLSvas09jxWQVyK06gy0e5yoUk=;
        b=bgUSSGi9+pVld9pMdmVuEnjnrPlupMm4M3Yyrsak9DGRTDBV33oL4jZsVvKTheqE9N
         Iovp+eN2FbyuM7oktx5zlqOLAdTqROH7nMp+TVUR8tlV21xFiS48Z1CUb74Vx2K4Ul8m
         VClSeWddoPmn19+bI3XoX0U/23fSDC8KIWzQoRvyGxg62YkzHqtwhFzqi91JTxmJEf48
         C3ogdB66wuR/QWkrA41LoCp9+AkDAvL53Nmu2s0BYHUqeG5xAQN5yhGFcO2on6t806C8
         knxLGVS99Pp/WphRHK80l1lY488S8XSDVvEYBL5YsOW9mzKRTIAhtFvek81b5CmPbkjQ
         q3nw==
X-Forwarded-Encrypted: i=1; AL+hErE8+OUqcNUS0hUYOq4FEjYBpR8W4MUypK732CQQUYtNaTO+G2lWI6y9gkS79ty6sRd8BUGS9NnOIwmPJQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6f0Va8MugHBBKXCPUQ8JNPJfNB06fcaavvcs8/E0xlr7BTKPY
	0Z+fYmiRoCxeQ3Viii7XRbo7uengb4ztF9vLGaUQHzpc8/OSoectfLB+
X-Gm-Gg: AZFdTZdQIoASxmVDO2Rum2GzTcQ56k7zWqd6xclWYDFiy7y9rov7uP9mep+ySno0T5d
	KeVCm44MuzB0OfSe93jYGOfK+HmYaMJoVkTQD35zaSyiqrEAatrCYeBAf8vMPOKbwyCpH45rCG+
	VIInzFrmknsCvAkLIy15qC9haqDNsepcgAWXLzzRI2ZSC/o8i/vo8KpNcn7y1dLARuLAA7Lk+tr
	AlalIFznqS5/T6sV3y7glqcoF8a7rg4+ze/7K7VS9CftZdf1WWXHq6OIxT69F///ZecI+mz+vFs
	+Gd2x0A/zqYc8UNmRyeL2ihNEQ9dBUvKkZpaVm0FUIJH+LL7mx0qFCpqkhpVV51HAO1th+Yz2a7
	1veZ5T2ZZkrhpHNf+HYkHP0+ddHv04ppLjTxaPttujQuGr/hvQtcBQUGUtEwsLVkBO6Mfk09SEi
	6oJ654GyiVu/kdYwjEcLyCYcEpDE7sq7wkzTte/fYFqGyUcBfQXpf07NES2mK784bDKumpnAeoT
	hMS+/eFUBsjPQz6/WDIrcIikvczvKpolnpp9fZMXmXHh/scmF2/686kUakweSnHZ6fxIMpQb3V0
	9DFNM5q0y9OUVnA4CkJaiDDRHtJbPeqgkc0tSooLU30g3wyKwCAXkPjLhY0=
X-Received: by 2002:a17:903:2448:b0:2e9:7ff5:5459 with SMTP id d9443c01a7336-2f590d922e8mr4372355ad.15.1797654799130;
        Fri, 18 Dec 2026 20:33:19 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51b9d2sm3245595ad.64.2026.12.18.20.33.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:18 -0800 (PST)
From: l1za0.sec@gmail.com
To: aconole@redhat.com,
	echaudro@redhat.com,
	i.maximets@ovn.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] net: openvswitch: only export ND data for zero ICMPv6 code
Date: Sat, 19 Dec 2026 12:33:10 +0800
Message-Id: <20261219043310.3857143-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The packet parser initializes the neighbor discovery fields only for
solicitation and advertisement messages with code zero. The netlink
serializer currently emits those fields based on the type alone, so an
upcall for a nonzero code can expose uninitialized key data.

Use the same neighbor discovery predicate as the parser when deciding
whether to emit the ND attribute.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 7c988176b6c1 ("net: openvswitch: fix overwriting ct original tuple for ICMPv6")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 net/openvswitch/flow_netlink.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/openvswitch/flow_netlink.c b/net/openvswitch/flow_netlink.c
index de0053f..783dbe4 100644
--- a/net/openvswitch/flow_netlink.c
+++ b/net/openvswitch/flow_netlink.c
@@ -2207,8 +2207,7 @@ static int __ovs_nla_put_key(const struct sw_flow_key *swkey,
 			icmpv6_key->icmpv6_type = ntohs(output->tp.src);
 			icmpv6_key->icmpv6_code = ntohs(output->tp.dst);
 
-			if (swkey->tp.src == htons(NDISC_NEIGHBOUR_SOLICITATION) ||
-			    swkey->tp.src == htons(NDISC_NEIGHBOUR_ADVERTISEMENT)) {
+			if (sw_flow_key_is_nd(swkey)) {
 				struct ovs_key_nd *nd_key;
 
 				nla = nla_reserve(skb, OVS_KEY_ATTR_ND, sizeof(*nd_key));
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
