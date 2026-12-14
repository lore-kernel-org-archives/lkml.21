Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291318;
	b=rPDbIpTEMTGB32qSGcjWc/y5qFLNpul6CuvOCSdBQd8GLt/f4WqBtW9SBTWHo/E7UIph
	 B0vDF5lOpLQXOdb8tnByLgHLc/MFAX8VW1HF8IZezKQtYAO+KSY7EArJiyndyNhZWH1iu
	 a7CBEWkAuV+J+Dn9JpRIBFA5cVSxAAw3j6tlkiFnAZnfk8YqJ1C2plLhhDRM39CIsJPbL
	 8Tidc0NaqD7qfy5jPBOxsPRuCZTJqiVHeumQuytup4dUa419E1Z3IicHFSZjsoSiz5eIG
	 tA340fQVsMm4Taz9L7ICwbABPRy3haT3ollIdnRTmEtJJoZRXbkKZOz4+eDUH+XKcGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wHKmTZzQaP7KVEKAiD80loqq5TYsSJ5y26P/Q8IrlRc=;
	b=td/h6QkTikXBvWxTYCtY0KgdonfnvpAeVi6lYeStltKsDjaGXsgIoaFsFiGwvOGt/kNH
	 QJgGM6DCSCLVtnB1xn7WWd97yPcEBA+OrkRE2eFOKSUtvpNK/pCSxlL/r2ZSLwpIK9tFl
	 fYqahHZA63iONRiP61B5bVFjzhukumosSG8TPEhyW7eXJpUqMWapMZZFdzan4qGnwlB8O
	 XzxlLSxcV+lNSOrIooKd1nvfTzqV05ASCNYrSDfw5Uy1lBNrIYHrOcwXStuNgTf6QbT6a
	 WGwEAEkwVYQdYTAgdiWM2n6LrEjOqyxS+VDCMI6ZFwpXXdaqP2nHMD00kUKV1wVCZ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=nh55ib+E;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 867B960A3825
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 867B960A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=nh55ib+E
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2a394335so114624eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291318; x=1797896118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wHKmTZzQaP7KVEKAiD80loqq5TYsSJ5y26P/Q8IrlRc=;
        b=nh55ib+ET9lb2Sn8TtavnvFOQtYBxydgLKPyv65upz5YdA7+aMPVA5ulI7uV98f0Vh
         1HSR0WwHMLakpRRCQvAfW4up1Q7M04uHXIq34BqRRODbPAl0Os4kqOQPwT2Ku+2eEQzM
         SJX/KQcfbuId1OKBeK7TEvPdWbXC6kkcinM68gEN+PZSLectsBygS1UdEfJq2TWGdEQL
         AHam+JTuESHkdWtre9HP7kzEex+EV4EdrABjH19qEiQ1uN0pw79ZogVdgOtBdmVsPx4L
         jZvih+Zv6pcMPwJwDSQcbh4TN7ZzrIUNdGPXvV1bjAwI1cvO06hT6gBkHAC2CjRtIx+2
         ePXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291318; x=1797896118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wHKmTZzQaP7KVEKAiD80loqq5TYsSJ5y26P/Q8IrlRc=;
        b=GU9UPwRuU/xC/13C62dTnPO0znVdYutMVUyvxn+p1j7t8fdpmmzbvx8aobd2YreA86
         Y1uvw3Na116W6nLP5TqszkfD6hxy9bkN01qgLRTT8tpQvRkdKdAO8AI3sKPHuB1AIVlq
         XSZHgLYDFk+zUQFzu46ti8x3lTgRq8qLLqUDGdkqYnrl++QNBBdann0ePq4r3fp/c29h
         LouC/hdy6dzoyQ/O/ZsgXaN6V+k7OqTOwhesR1Fx3q+qNLV6ZAAhiR8pXRNO5Zy29176
         lwDYxu2VhT23a8d40tvK+iEkO6L5GGYI+VWo84avCjxbM6detnQQs3/uK0hto6pyaIjj
         dVuQ==
X-Forwarded-Encrypted: i=1; AL+hErH9iN6g44xuhoAoWvoNGB1bKyTszwU1vpJDT+hCmaxiQwMzXOXS+sc5Hlo9hf97drs3y36UaDwI838Wbj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPmd5XFEjaDY7tyELhKsQcp+4S4h57PkphOAuT4DacFh0+o89v
	ASAfwDBiSNXWF93aeTmvCmgDlUfpdIU8cPjDsOrVeqVO1R6qDzY1T2QMcOm1GpVd0kd/Q0clRFv
	2fhD/qxl82w==
X-Gm-Gg: AZFdTZfPY+a2Bg1aPpj0RaNlL6w6N0cA2wxTE5N6lrBVQvySYj32IUkSVRJz+OinVkp
	8AppoL/TkZJLb29BnpxCyIGLoLYb7gwrkLGJfaALXZzxNA+KYJyyT2sQUk1OiHbtQi/34/OTRXm
	wvHJKtM7BUZdT8qgBjHnOypwwONbrnev21b1nG6tMRu7fg0oakJUHPjbBJpJUFSFJ1s5wOUa8bW
	uxVIZFi2yjZNYXEOO1iffRb9B7/SmkWkSLlw9i5uDsfOXK1c8ybA9ZTzj/M9ch81whRN/IizUum
	xSE1Z4P16YUp/LUkuWkdH6fF8EMJPtWRPVi21WT2vx2z92w9SHumxal0JABt2YYhd8AXlPjtBSJ
	HCDkoh8Wi+2LLD3TPJqHKY7YbDSB/Eo70ORAyMJg7l9nfyZLVdseE4W4SeQ8H6G+FBp8OfLgEy+
	JsVZcS5m7fqCsr6SgNMghMfpgXLvn8dNbkpFFos6MD7L57WWy5cfAtzvNAmMW97ucyaJjmZRzJK
	rLGCtqlWdJkCNjm3f53+YItaoYXo7Eq5EukTaTtCFytFmUP8JvIpZPjnsf60RoqT/R4m8h3hmE/
	X+ylkZiESZ96l7fnfdAvP2sit88DPBtYuKIy07qG6f0CH90MNoBdr5Gswra2HL73xqu8+AONT6J
	+nkrPIUWE6XQtiLl+V8yZBdsxLEI=
X-Received: by 2002:a05:7300:2391:b0:389:c2f3:b1c1 with SMTP id 5a478bee46e88-389fc9211a1mr10895493eec.7.1797291317607;
        Mon, 14 Dec 2026 15:35:17 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:16 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v7 10/12] MAINTAINERS: amt: cover the amt headers and selftests
Date: Mon, 14 Dec 2026 23:34:52 +0000
Message-ID: <20261214233455.666983-11-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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

The AMT entry lists only drivers/net/amt.c, so get_maintainer.pl finds
no AMT maintainer for include/net/amt.h, include/uapi/linux/amt.h or
tools/testing/selftests/net/amt.sh. Add the headers, and a glob for
amt.sh and the new amt_*.sh scripts.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 MAINTAINERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf09..deaa85000 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1505,6 +1505,9 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git
 F:	drivers/net/amt.c
+F:	include/net/amt.h
+F:	include/uapi/linux/amt.h
+F:	tools/testing/selftests/net/amt*.sh
 
 ANALOG DEVICES INC AD3530R DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
