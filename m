Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655668;
	b=eK4pzpYlMKiflYAWPlZaUpmFJLzZmHlMvNUCB2V8qnPteg33arGN/KJNHIvMUQ3FxB86
	 MTuGQkGcMxUWU92XJ1lip8jKtQIF4Ye6JqRGdoiVtv2yn2RilSoEZlg7RlUdGb3aYNIJA
	 33Y6ey1LedbnPb+mjSf9iov9gGSm4cEonLGSxMbcB4lc4hCeP1Af1oKgIYsUoroNM9y3/
	 i3fKauNKKJ23QBuIfKoTgmriC+sDRcvivRUhnpDAmyQ6mu+zQKUaUwmF1d9W24V6rruif
	 yUyUHni2c3W7jYm9BgyYqhRCBByhVyphGWKRq1aeta7B4/cWDwjV5lT93MS5vjvHKbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=663jbswjo8xnidY+UYuI3OboMAa2Wju50/l2lPeTvI8=;
	b=WbVjieavoIhCL5YEDy0YFR5Wv+o+Fa7xSCK7RB7/U63w9bakIXnelCpN6LKytaINy9D2
	 ycjBmndH1kJ/GaiFXc8lqov6oOf53j7ymbJzre+DcPtIn7CKs5sJiV0+rlojqOrnAMDUZ
	 lJi480fS27ryxYUXywRY4TcC3MgFL9PL9aICZ4wPtfGvo6eGBce/gnQjKqGQiNbphEg1O
	 J2gQ77jTdt0oKa6EwddL6V4y+Rij5TAl1fgtXhK7bSQZoO/MWwJH5xGFyUxxy6DFgqTTe
	 hjQriaI2lcfRrAsJCyYPRK5DmEE82EPm3j4mhkrLzzA4shoaNdJGl0EXTPCf5tBFyXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vjq6pJV1;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271DA606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 271DA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vjq6pJV1
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so798435a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655667; x=1798260467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=663jbswjo8xnidY+UYuI3OboMAa2Wju50/l2lPeTvI8=;
        b=Vjq6pJV132CvJ4uOhqUbks2s0jxzl7plUZwz8gY7U9c8N8T4o6cV/jjA88Eg8+dTEP
         KD/FZTifFdImeDKqzIhsae6KVm3EoPg5gpAq/r3iDt0k0KjjWtbr+cO59HEXFlQuo4m+
         k74uZns3HkEgS5eIz4cbqvbEtgUOaSj6ZgKPWcT3vvAdQKP4b3VX2N7zSAtj//F18ceG
         cFPjf44VI5ZI5VsDCJl8s4omto0MxhhsTl/5Tg2SlJSu7vq+IzAFwAE3Td+hNEEK9aFV
         AeduNkENdDcLf2QYDXbTY0N+fEZ75X7f4QV3F65WC+jkOhJkhMfpLrXtWGtB+/1ZoOJS
         I3Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655667; x=1798260467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=663jbswjo8xnidY+UYuI3OboMAa2Wju50/l2lPeTvI8=;
        b=ynNgZktJP5v7qJiYGemmoRKFtoIaHU4KtFOczSS913iAL8XvwPFq2kAhcJufq4q9ZY
         9REIgvPUzG32fjN/aG+U61NXTq5QPvHfVeSO/r/pMDTo+0KAcYMZA9nN/CYeXKw2E6X9
         6c9xnBM5CWRh0a0K5IW0Df7Dc0qH1poXvPw1MJlCeNmNYvJbuzTpihyq3jmhQw7GGWa8
         XF54uGSbY4VPD1RZP+jBfd8krOFlZs9DuIPFwjiawlp5JXMftnA8oFj7fjNFApW2xmQp
         kHlSfB2D+igFWs/1I2r3XHJIxCb+VxDAJjWxZ0UUjqrp4MKSGly53ZFGMP3/kFKQgS52
         T/ag==
X-Forwarded-Encrypted: i=1; AL+hErHMYkwdsNiuxnu+YqUXekotwSJW037+lgLnWEPrJN1AUwShsQkFIdTqv3JXf0c/7J1Aw4DOtzVMnZgsxIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH01bhqPzbxYswS7/4XnzR0uLidEKI4ipDvhS3wxDe9265fFv9C
	vP3tLDM844qf/uhNvGrPc1V8YM0M2rYEz0DcNRHzfljGC/jH9KXJX38S
X-Gm-Gg: AZFdTZfA4H4t45VHbMYVPM3d6uDFNCQTnUHgXTFgmqtchMR/EDDuHR4MP/KcN3BPoJJ
	BtsqMV61ntIitQpx3zv1Mr7671ONlQoktuHjON/SG/7DiLiZNMxhJF+ZKqBMPX9HAR4i3TNmeue
	TaSvSQEdkF7rHb6QxWowjSZ0Wjxg4GLWJhORqsEZyEmvhJ7WWivPvRutnmzgSZZGzaeFpCbciEj
	zcAjObkszkk3mR0WB4k9GeH21bujk0Fg3N+NNEtg2ERGnqPmmMStgGae4FAA2z1EJJNNUXUHu7C
	fccwuumXHt5/GKxJx97zrYiFTEcj59DJ7Wi7pCZC67kRRVbbmTHCPt3m1Zht9lD1lsV92ORkHTN
	odfTStr/jkHk/y6c3RVBfR4PcJcKOnbFRk9YB3ZStKLOP7ht1KBsdzmIz/Q/ZMOnky61E+GO2sn
	30+CmR60YYvHdWJAbv948NY2/N2i9msbhwhmAaK/Y9RbPK7CqXY8XP7EBbwrDzz0P5exeu6zG02
	sxYTcIYbQWedH+O0WIZylekeQzqHSmzh/CE9kDC2cfWAA9/q2I090KCWsmjDaP4mv1Ikv1Jmg+j
	15XaxtCV/yZ+DgPeeZKOFR34OO54x/IJJWsPJnqzXyR5G/5Jb811WMeJiGxJ
X-Received: by 2002:a17:90b:35c7:b0:3b9:4bf6:4d6e with SMTP id 98e67ed59e1d1-3b9b4492330mr531376a91.63.1797655667436;
        Fri, 18 Dec 2026 20:47:47 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm505872a12.21.2026.12.18.20.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:47:47 -0800 (PST)
From: l1za0.sec@gmail.com
To: marcelo.leitner@gmail.com,
	lucien.xin@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] sctp: include the last complete chunk header in OOTB scan
Date: Sat, 19 Dec 2026 12:47:38 +0800
Message-Id: <20261219044738.3926117-1-l1za0.sec@gmail.com>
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

The out-of-the-blue chunk scan stops when exactly one chunk header
remains. A final four-byte COOKIE ACK or SHUTDOWN ACK is consequently
missed and the packet may receive the wrong response.

Continue when a complete header remains, while still excluding a
truncated header.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 0ead60804b64 ("sctp: properly validate chunk size in sctp_sf_ootb()")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 net/sctp/sm_statefuns.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index 6a4205d..c319a6e 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -3799,7 +3799,7 @@ enum sctp_disposition sctp_sf_ootb(struct net *net,
 		}
 
 		ch = (struct sctp_chunkhdr *)ch_end;
-	} while (ch_end + sizeof(*ch) < skb_tail_pointer(skb));
+	} while (ch_end + sizeof(*ch) <= skb_tail_pointer(skb));
 
 	if (ootb_shut_ack)
 		return sctp_sf_shut_8_4_5(net, ep, asoc, type, arg, commands);
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
