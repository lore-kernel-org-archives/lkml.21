Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114401;
	b=4uGXz8bgy5m3XA4CsYWOsbERuB8DUKtHxb2PVSloSmUuahUwIRXS+s95bxUihTQ2SDcK
	 YCDU0tyTibmDjQO3kMF0wFphefH3ei2n/+R7AkhyDNLkoxH1fG5JKTlWsjzYK4Otnei2z
	 3f4WaOlHR+stQSOUK2tREYcCcRs22vtAz+QJIr4wct3Ka/TjCTNmztW8lzCm3t+MjCiE1
	 Mju53BwjCaltwljlasqNxXiYGc9+sNn5UV+28YG96damBAxsrQOlZpjGnvDke5evCxEPV
	 pl1brkdJUfTkEpMz8YOqoNCu8oiM5Vay9uPiZor+sl/JhFJZfQwEEwV/H1kANshyfLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q7g0KHNL5drVX1lZb8pGjmAF0NrBsrB1gG2lDqfKoWg=;
	b=Dye49R4ABHRNjCBS8+hlrCye90BYCq3cWEDP6Ix1yro/GTPiGy1FkOZHh1B7X9KjYa40
	 qc0aSV5vQNE0NwbIXSv3EVcbKKmz+vdvvlEJd/zlw1NljKIbtHdZ03vqmyoenaR42og9M
	 kLi5VzHbYijDvw0s/YXG7v+nIHThsvjyJfShlUrGbhUCrWnV8vdkftg0FxQLtAd8HJYNo
	 R2RTIZ6CKhowlskaEGK2Lwzu1nwzCJLB497UqvYX0ba3oYaVsL84rPWNJLtYL5VUuzqAw
	 ZHc76lfnD/RF5qbxydUAVdYVhncscCMSlaDRsZC5l2iwwUuucWrSE0areicOyKdhUDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ByWLIj7Y;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B3860A6F54
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B3860A6F54
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ByWLIj7Y
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso60548485e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114400; x=1796719200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7g0KHNL5drVX1lZb8pGjmAF0NrBsrB1gG2lDqfKoWg=;
        b=ByWLIj7Y8pMlvGX05cIqbtdnzT5l+Y1qNB378ioSm9Md06nj9qjdyVNCHd0OKtjcpl
         uV7lrvHA3MovYkN3cs6/FBEXX32PZLv4qLT0H9KzTaSrLtMykNKHCnlh8f7Ugd0mvX3m
         9Odc62v0lDXdorq97hLKVPAd/JYqbfXcqJY/JbvjXMh5k0rwcFO+OGRQ+j+lIJQ7Bilz
         z1j+U9dwwKTsqjl9zafUis/HkpEL4YPAZvkBKuU8U6gIUKWpRiQvV1seVs9ZaVDzP0XJ
         wn9kxN91/9iku40FF5sEn+m98h6B8b/Owyr7HSPAVAhXmLnMPOXaCJ4TBIga8bHm+gUC
         bzQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114400; x=1796719200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q7g0KHNL5drVX1lZb8pGjmAF0NrBsrB1gG2lDqfKoWg=;
        b=hBeZJFbJShYopyqc/cF/3FLCnwcVqcXVugkfiUpL43oklSgsFzlbPcdNlYN6SbA6zq
         8hnUcnA4H9DW/ic7zAB46tIDrXuQxvgzoy+lnxqOn1a0r5vElddqxuPZ3Z7x/hqv9hl2
         jRgMW/4O7egYkXdhB4T0XHuwgI79dVUOcc9gYO+hXeMmuOsLgmQj7o1i8OEUf0IFyy8/
         DSgoI1Ya64bSFFY4XeY6aL0S63L/YvHwr4viKyrGceQcL1/JZGhDUZmXaUrKbd0CqCUg
         W5n6P7zTim+vcHtvfIKHwcHSXI+UEp+nGB3uMeA5uA6mpSaqw9MjHhI3WiaRXnv7H0/N
         +mdA==
X-Forwarded-Encrypted: i=1; AL+hErH+NsE/yt6v0yoXc3B1c2ixwkch9tJP0ShIxwiW5bJt1Srl/bAz1UNHUPML7b+bJa41+/O1bKOvf/ABBG0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9XjZZr9ZI2mGxXuA6CGcQ6QgPZScpicbN5ApNOELlFLYEveuv
	/zHp6mO9dqFy1u5R7zPAI6C0gfHGF0Z2DSRBGmPaPgWJWcrU+/ZUoGsp1ubuKxuva3A=
X-Gm-Gg: AZFdTZeE5rEAl5hAj8XSbePSJbWU8uzkcx6oaFiC86o4m4wQ1r7BR2rnBwVczghok5R
	yxG3tGpLiAVwpOIE9RxPr7aj0RdapwPgWYEajG3Bwi44zE5yfU9IyLF/7hYp6mtr+R3NqxLu5Dr
	wMNI0XQDy8Co9yuvhSmHdq0Lt+TnzOVLjm6q8Ywydi+Dra8JdubtXtHryNKN4CgU5aH8+3e75M+
	lnXlFTTY4OSVqNlcFMplaPENwH2PUs1JK/qblluwAyFLVrpCISqLqxBT502QFxy6svBsAZXuAry
	rh9jXo8zn0EJD2hRlfazxnPPj6whYstzGhueS7IeuwpaUIxZYEeLU9hhzNWhGypdfOPes/BgivS
	pBDhh6hcg79TRt2DqdIFL24+N0HexUBu5Uv+Obvkq+ax2+aU4c7jmq70yLouViCUJVcvfl+eNoo
	xDXqKuf5u2BejLswLT0qvnr8nm62MAuFVfH1czlyMLasPbi1wAj7R6J8nLUbQ/FRyqIfhMI798z
	QvGm3Yg4mI9RpvhoX867Q4JOAXuNcfKPsEMNVIGuAp9qgHj3UNhv2fl6Pi6qVLPEaeT44xSDRM5
	6AcEou0vw1MrXjz75N5du8pbNSnqbom4KgOYr0fnWi+ASGlmNw5zajM/gOhsMvnZgMbnharFEyE
	BCmEzrD/Xsttg9MxG/uoOG2GrhMD8hVW89GQ4wZQ7SaJZ2IXwunh7jFIeE+QOh8/0DEli5ObdxG
	U2ePsRq+XrTTr4WYGy5nXcpqrNXQC9QQu7z56oMh4BPNZaGSip/VyfVKkahWt6iBbweQ==
X-Received: by 2002:a05:600c:3ba3:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bb88813444mr829296685e9.27.1796114399433;
        Tue, 01 Dec 2026 00:39:59 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba3d3679bsm236328035e9.2.2026.12.01.00.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:59 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 12/12] MAINTAINERS: add myself for the cw1200 driver
Date: Tue,  1 Dec 2026 09:39:48 +0100
Message-ID: <20261201083948.2283803-13-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

The driver has been orphaned. I am adding XR819 support to it and can
look after fixes, so take it over as Odd Fixes.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 MAINTAINERS | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6e7b5f6beba4..3ee6e717bfc2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7209,8 +7209,9 @@ S:	Maintained
 F:	Documentation/process/cve.rst
 
 CW1200 WLAN driver
-S:	Orphan
+M:	Arthur Heymans <arthur@aheymans.xyz>
 L:	linux-wireless@vger.kernel.org
+S:	Odd Fixes
 F:	Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
 F:	drivers/net/wireless/st/
 F:	include/linux/platform_data/net-cw1200.h
-- 
2.56.0

