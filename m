Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077651;
	b=RkjXVnuWgNRTx+1aNsKrjigC4KupnIhyA7Jr7OTjKpemIm6DWtxdxU4CofYmNx/ugrH3
	 Ilk8qnTjZ9Sq9dDoeKV+TveSQ2qVOSSgvg2eFGmt6cD/KpPJoDOkypN0osaOTNpFZZxok
	 2NOBVpayOaClYJoGp+3xiTSn44HBxgRq7tsaymU9JhaK/7bNJ+jat9l6/AkJvPdSlCq7E
	 87stTrjcP2/OctHEHAaPpU5POiNy9qhCSzxrqRQz5mm2yoC9YkWf9yKLM/e9K4YkNmWlT
	 DxSC0YAGXwBK/jY5/kQMIL1KA5V0RxH34FdhcWxH0h8WWPypWqHM7PkQFi1sXSbuGHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077651;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=uf3U+fKjbVbQwP4SHG4cQYMWHu1hqct47ouC1875pXM=;
	b=hjzri9lregIJpqs66NIp+8l4ZKX5VL9xm8hRV+le/w/CFPhKkU8LvxrZS8sOZ9KZw1Wn
	 WqtzCsBJTKA1W3Htk8Wp9tIekCDb+TcisYDvUp5m2VTdglbzUTnyu4pdSvQseJJYYJTfS
	 fFgi6ieUz5nhO/w0ONzNpwBHl8/oe6r/2JiWcmXQxW6cTMFiTxwhYZlNDvR9I/B4LdY5c
	 0a+Ae2ph/EY78XWUqF1IChA3bNaLoN0FgqwxcAa9NgRUn1HgNbJxA65+LHcjbeo/dgPHL
	 NkFl5Ow7e+XDgl79SwXo3c5XY4fDK5nJEuOQ1+tqRetMrmbieZV10ZZl7hG+mAS/AYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EcUZzxjQ;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C881C606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C881C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EcUZzxjQ
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-38190551625so20836413eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:27:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077650; x=1796682450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uf3U+fKjbVbQwP4SHG4cQYMWHu1hqct47ouC1875pXM=;
        b=udJvg5oVe2lZQPKomoy5sONGaTYizg1DgVNbLsSngc7oeebbXj6lYddvQtP+xD6TZa
         mmc0PfZ8CP7/mFsAu+0V0krsaWi0VN2BIm+8p9GINxVy5epBwVK0FUHmlB+7p7jSH+Wn
         c+PL5OEo+fGjleGLWpa/nUZtokgNKoaukzq/pbB8O17BTmex7OkxA32/Ycy7XjLS5wjm
         Qy6r6UOH6YSAI8pzYRH2kIALCs18HR45aKiSIvMDZRTLuQyj+ocTF6doquiAukkoMe/1
         T6H1k3tMW18dXWyuFQUt951dmTnqITJGnUvMTnVUSk+3YcxRXQfW2wRta1Uog8Dp2eCX
         pwAg==
X-Forwarded-Encrypted: i=1; AL+hErEInGhpqHxxzSoPgQg7xeSXxwrQ9yialF9l4muzqaB6NBd5/4sQi6t20P5dCAMFN8xtG6pIH6z32RQWu6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Oti1QnUau9dh6NF8ufHTzUr7It1MS5ZkqFm7nKFiWupYvCVhG
	phAOMVaUej2n1fA8tGJ/T0AITNk8nwXqJIFj7I38MPCk4/7qrjJY1vVt7tnezBdYWJl2KSiU2vS
	UX//SJHWjd+qZIpuO2J1fnDfxgIuofG7WxqmLm5fGyZNhFcKJi3hwOD9/BLGk8kDSRJvSkL29Qc
	nmG4TY49TFe4NE5arCzBMp+xJ01q0ZfHws8tOUkEzgXgYxFiSGdVpuQERK+kDZOA70ICIfafzZ8
	Ed9mb5kWGAtBpVcWOAcpVEe
X-Gm-Gg: AZFdTZeqVTxm0rzJYGV85l0aPbcojqOSe0Xeq1yQtuvati4+nOZNeK+DGSU2AjxE9mI
	d7ILvNWk8G1gA5M7Bsm5ei7l2uKgGQGqlI6SKIXhN6BSLOzmLpGv+OEVlABRkAmv98ybLlro3Cf
	6OBQoq0ZfrwJAbjIgbq5ctHS7xcv4QKtOU3e39kRC5i3hnl2AV3AjGn6RqCo/HuwcIclhtlyXwl
	8pPvfS2zTE+rrU5lNWb2KtfUXiTCqQB2Lim4cM/rnQtI1kE0fx9qYtfHTU5bqiZLJHR0zu/PL36
	+ncQLBWhCfvhsjPZveZ147RpyWJrlmz2WtbWRWLXIHMoXKOHv11AgNP34sYgcq4gaGhFqsBHitO
	zYPeOJhu91r+7NuAMvaU2+6X9VAmk27pqUppy5sYEX6h0YcsJpGyvQ2J91PLSZi3nTpX5HLxlSk
	4b476ng4Zql0NQnAf2vZoOX8IsKzCBrPdeBW9FFPaODJM=
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27118115eec.36.1796077649457;
        Mon, 30 Nov 2026 14:27:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385666e7f75sm5634901eec.4.2026.11.30.14.27.29
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:27:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55db3f05536so90326531cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796077648; x=1796682448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uf3U+fKjbVbQwP4SHG4cQYMWHu1hqct47ouC1875pXM=;
        b=EcUZzxjQXFuGTSSUqZZN67HKvRC8M2DvazH4wVoqmbYgjqLGEMd/c3E2PzBtorGQzx
         Iue3cRhTqV8WGX3upR6cClwceQfoXB1Y903uiIvSiQDYOTLQKD2iY827sL1p38IGKDR8
         +iDAcMVVmaGYOl2UQcixh03jLxITMS5Cptr8w=
X-Forwarded-Encrypted: i=1; AL+hErGSQyr5vZfKOod/m1JmbmIQyRq47MvGdVUgwLzx3b7/kf0TwHu5C3v7bWwKHqd/fnZTLygu1BLXMrwy250=@vger.kernel.org
X-Received: by 2002:a05:620a:701c:b0:949:a254:706a with SMTP id af79cd13be357-949ba96eae0mr6099516585a.14.1796077648160;
        Mon, 30 Nov 2026 14:27:28 -0800 (PST)
X-Received: by 2002:a05:620a:701c:b0:949:a254:706a with SMTP id af79cd13be357-949ba96eae0mr6099510985a.14.1796077647633;
        Mon, 30 Nov 2026 14:27:27 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213514d20esm308051906d6.23.2026.11.30.14.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:27:27 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Hideaki YOSHIFUJI <yoshfuji@linux-ipv6.org>,
	David Ahern <dsahern@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Angus Peng <angus.peng@broadcom.com>,
	Maoyi Xie <maoyi.xie@ntu.edu.sg>,
	linux-kernel@vger.kernel.org (open list),
	linux-kselftest@vger.kernel.org (open list:KERNEL SELFTEST FRAMEWORK),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH net-next 0/2] net: ipv6: add strict RFC 4861 6.3.6 default router selection
Date: Mon, 30 Nov 2026 14:26:29 -0800
Message-Id: <20261130222631.1786545-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This patch series adds support for strict RFC 4861 section 6.3.6 default
router selection along with a self test to exercise the newly added
sysctl knob.

Angus Peng (1):
  net: ipv6: add strict RFC 4861 6.3.6 default router selection

Florian Fainelli (1):
  selftests: net: add test for ipv6 strict_router_selection

 Documentation/networking/ip-sysctl.rst        |  29 +
 include/net/netns/ipv6.h                      |   1 +
 net/ipv6/route.c                              | 101 +++-
 tools/testing/selftests/net/Makefile          |   1 +
 .../net/ipv6_strict_router_select.sh          | 507 ++++++++++++++++++
 5 files changed, 637 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/net/ipv6_strict_router_select.sh

-- 
2.34.1

