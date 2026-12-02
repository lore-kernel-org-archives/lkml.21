Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185941;
	b=iE35+faqXNOVKdLV/7e/Bl3Snx9MiMfK2xqKx0Ob/FMDyDF3yLyUFBWfBUrp95TDP+F3
	 8TNA2Gk2mB9LdW+gqgLLW2j8HmeYqqUNAeRJtJL6UcDtEA+HvJWa78OokRSHTfPR3mQoR
	 ydW8Xp/SRj29C6rY1EUWtJLHdSY7jCPdUMwzA5hJiJnzOWWNVwF0+9JrFLWGkmIIbSEaP
	 ldjI+6H1D5FA02FBS9wbWQQ3FedFrLP04c1gzhaWOG4NWubnNqI/owl3fKLhhWhcbu1rj
	 71bufexUhUN0DekT+l3UvYFh7MbCRwO1XPH6jkraPbapABcRJEIUAJjGjzm4evZv5Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6U0TM4SNublGvdGFRTsgEdHGQj68n9FP0Hlxu35WdaQ=;
	b=wiqJJZ5fbhpynkTGCwguG3FQMbtm1/R1MyREhmvVOMQvXVjmhpCwbVvLd7Z9Gx0tZZTe
	 JgieUZgWxDz+PdxHcUsrYBhVDK7Su39h0DlIYDtPinqfRxHDNJCdQ/H25Pvn2zF+qBPVK
	 aBdJqlSDYJqQngU2kaBaseJIf87vUZcT9McHJHlITXgy0d9xytkaXecnjTCox0MEGclNd
	 dvUE21pJxLYygmsOG1Tbdb44J+VB5O0eJqmmjP/oRjHHs6elwvD9ZFk7VTphXR4hISkaB
	 EdHQZjxUWMPOFn/I1mohIrd1cs5uBYPWSAPJsIe3my/OuQ4idJJJlptVDjlznMgUf1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=SutZbaYN;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F380C606A6A8
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F380C606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=SutZbaYN
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so389304eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796185940; x=1796790740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6U0TM4SNublGvdGFRTsgEdHGQj68n9FP0Hlxu35WdaQ=;
        b=SutZbaYNuuEyEF3BCFy03q4DVOVXXF96356MfVdl1PSjX2Y0YaIqVl3wL2z/5pO4OU
         LtK0r4nRLu6F7HMscAKpl9dfb/S/3zJAnae/VU0FXsS9SMYVpanjlpTsr+DUi45m7hGr
         cqTZ+vIS3rAqoFay82QUtLPe5DS4oehvo1Gj5xJ7KlRSjYCukS01xVYUiN3nKOaMpiex
         SFR7GjPHePuUnfz0LBlm3lo2Wt89E9+PrtxzXZSW0cgi36e5PKTeajhg7e/YYicu4CuZ
         Jm1EbM8qhGRCHdBQXyI9tPydCZ8+qmr8GeMw9Gvp0PsjVw7R4psVK+XNQ1ma5lZS1afz
         09mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185940; x=1796790740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6U0TM4SNublGvdGFRTsgEdHGQj68n9FP0Hlxu35WdaQ=;
        b=irrhAz0TSIUnqHkxLdAjQ2ab9yVU3IF3LL1zcWDRQSYfZita3nf3yYR0vLI250FvaG
         1+dFTTWUPpqdCQlAQU8OugNbnOPkaqRyY0Wb/t2h3AGDHGxcDYeeG/FKE21vQ3gJhCq3
         QtGCUzcvXYQBgBhLYaKUKn4VoGButBs40WcL2teDH5xPSyd9DOh07pHLRgPXkE10Kx/l
         gubVMFsCfQNDmLlrIgRk7RkfRbf5OI/LjQlFWuM6I/dNk8Rvw6fbRUo/XTtQVz9ehseY
         W6LKZi4zSC+BQOS+OG136+AsG6nvONmqnWmYm/h//7sS/dxSidJY0yPDcVP7V3OcMXef
         n1NQ==
X-Forwarded-Encrypted: i=1; AL+hErHKxzJT5uk1Du0IN69yq+B+EsZmolgsuwsUSA16aR5LIifwUVjFzhKD04MF1ZEUt0QW7r4nTGTITkdgVpI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BlZhrxN9HfBaSVytd5KCbPQ2qVSMNuvaIkexM8oFMhco94UIq
	udb7n2Bjq+yQ4ytu3qebMK48bx9WNuwHyxpRphfTBHhfBQgE70zenKDXzI2O9+pjXoA=
X-Gm-Gg: AZFdTZeu9VxpLAHyaIXV9e2fr3RSVJJ/B7MIbUknQ2imFNHO9xXClpXJ3mrAgZ8iV/l
	6CaBJbFFsCq84BC8bpta8yCyOJpEo+m63fB/cgcsgqe2omQRrHvIrnMPfvZMLigTIjCrNNFntP4
	spMj1X5kcksgFKymJXYBEo4HCRsT7O0sLD2MQtuVpBZKBkaEu8YuVO11vxLg01Ge6HtfnOVKRWo
	3/lbwkw4o82KDi+GHeTPCi7LasXB8OrIATvkB+bwcJMZjorBItpf72e/sKmIlKVJYndxp6WZiWL
	y4RxRitDUSFdcTmyNIbR8cUXjx813KEOwCXQFklAh3FuzgHTCAC7rL+ZfLTjehusPpCNIDh9wiU
	oD2Zgn3O7nTvsTCzgdUsDBriXIcBuGUUMUkKzpDUjV5W3pu4jRyuK3l1G5V3Q8IvH81xqD9Bqd5
	NUi7rLODRMkLc3llFd12NI3tVpmCYK4qywz8R68EpRGUu2rNOS1auUNN2wMUxsEbSgy9yJ03iYW
	fWmU1rpYEwis6RRLkrrL/M/Z4ia8wtkuNZjJtZqc8vz+sh26wtJO0bqvg4TPqX51/J6ZGoIjVO4
	HRWNbdQ/ZND/QbzTaDUv8dGrk1NAeCAdayNJGL+F3CeQETMvQSEN+XDGyT8Ne5kPueU2wk3YSy7
	xnyPU52haxhlbf9EMm2hX2wTN36Y=
X-Received: by 2002:a05:7300:d108:b0:386:c6dd:2616 with SMTP id 5a478bee46e88-386c6dd29ffmr24010425eec.41.1796185940165;
        Tue, 01 Dec 2026 20:32:20 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm54632028eec.2.2026.12.01.20.32.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:32:19 -0800 (PST)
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
Subject: [PATCH net-next v6 10/12] MAINTAINERS: amt: cover the amt headers and selftests
Date: Wed,  2 Dec 2026 04:31:58 +0000
Message-ID: <20261202043200.286260-11-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202043200.286260-1-omar@blockcast.net>
References: <20261202043200.286260-1-omar@blockcast.net>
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
index 05b2d9e36..067271943 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1506,6 +1506,9 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git
 F:	drivers/net/amt.c
+F:	include/net/amt.h
+F:	include/uapi/linux/amt.h
+F:	tools/testing/selftests/net/amt*.sh
 
 ANALOG DEVICES INC AD3530R DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
