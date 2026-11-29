Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924033;
	b=U7ZROWkipnM4FZPpPBEMy1B6lN1YQx2LOEbUZu+IDiZXCOLrm5nCoRbTY7eiQG8Q9kVH
	 dyyqII6FUD2hK0d+UWoHUYlsJAtEBdMysaWueknGuZK4Aff6ni8IG68lnDcgJYPQZADrb
	 tR/3VJtC0Vi/9SYWke6mO8pczFHVWpRdo4uHCvxUZKyFmLP9VHhKwhkssrz19i6eLMAEj
	 hCr8+LJN9ja8n4nRkOXIClKfDeiE8kiJkwVEUC9TtdrveVftJIB1Jhz8TxD7Q96drnHTE
	 XoxDhRlq8Zlc7PnfZ0Gart3PsbSmasyFXUtVGfOQM05mpAdZ2hNYMHsfQa8/eTFyiVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
	b=lOPLU8dq8CczvurePZ1N+j8WuM/IZh0d9c4VKBFuGfbJRdcHYwqrFgfpNVAk+w7GOmYb
	 hV3Ps2P1iikb4jYh+HKm2LVujFjKYHoeyDtMsy6Abpkig7n9bhAd9C09Tpqi9psGRyYh7
	 ZTpVL6xBN0MjA9+OvLNGXmwQHNeNDXYQXE7Xd4XvTgGRExIVnkBSuS/euGfPI7w+WLU1K
	 XmgUygAY/7yg9ZMlzdvFh1n/FpV+HQSgIhNjdIg+OtRCH40SftcITE+tQp4iXSsE0/20/
	 FUbUWF5z0+OlWs8sQE8Z12qrFBomw52WURrC2dLSDMyR34X5kuESdtyrwmZCM5yfxbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=eQehnOGk;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D867960A2600
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D867960A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=eQehnOGk
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1ae58d17cd9so10696432c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1795924032; x=1796528832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
        b=eQehnOGkzF5slz0CNlJA3yQ+oq/1QHVsrdomrAFmTE9eL2Z+oRgtFpZ56jp0MAzSYA
         CZHt8lwmQuqT6PbUqam0xlTNyDtu3YMdSbpP08E9Fj9Ty9fIT9QtIQFKH4Nw8F6AXy89
         wcnLWEGfsZ+RUveaqaevRjncWrZzkx7hXtdAF4qrCOzUZCk0Ys7yp0tqWcMVOUlbphM9
         iAtW8WRdAkI+PQkNedOSX8QpTIAvkpTxR5JtwNspDUYZJ5mcoS97OTqbAQRkZ/+sXm4G
         L9FweQyGG3MHy4Wjn4ntSXYITgozaF0DcsIYtO5scU3EYBwpMfv1XHBcbetPf0eUoJTB
         Csgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924032; x=1796528832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
        b=JCypodxSSsQSwcspG3JwXJbbmZlg+ydYS39PgI0/zaSUncSAU8JArtQUnZCURxXQXk
         +lEdZePc92uqjQiIJgrol68Qm+PqOl9eESDfuUiPhXrOduWyi6M42ZvKKDJ0qeRFFcDw
         gVW2GwOzra64cqmlTS8MZ06YuALVQ5EOrwW3GUmRop1owbiUZBzvcxXevRnVnYHZDSXJ
         R/dtDvphgO2MtYTnSiGRWSY0H8YWwlJOj13Yx7MphXnT0Urd9TLf608lDp3gRth+nOP9
         Md8fyYoFEz8v5pJ4pDANwW88pDSLIlML0RspGv/fXrniftCce0wP5oYCWJ8M0YnUZLGi
         undg==
X-Forwarded-Encrypted: i=1; AL+hErGIB/EW4Z6uQJuZoHtq81SQZYzvW2C9gnwkCIkAZB3guaPxoD7YYc5nqSmtZIVVX4I0uTwrkqM5jqIEUeg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Qi0hNDKflaTD1H4ucmWk4FjJ9LTR4p+NjUqC/sEf2DtiGndVT
	+N40ctH9c11q9KnmOcK38QbIkYNA1/oNAoa49sxv9uoDPWawZ8+OYl4u01kku4QbnZs=
X-Gm-Gg: AZFdTZcdgxnADUG01Dcm30QrmUlNKa3pQX5HXAWlvwe9D2/QfqQJqgPmRgHhqWafhpS
	HUDAxv8SG3Cnfcs4KWuwhLirMfQvtpKkWf+N8Yxw/v6gYL4u5+wSQgWr/J186eAsA8ijUwraeiS
	CWf94mnV1BoLJmMLLB4hKrg/WVjAh+67ANRHPlvU4JcAHeIhnexMDggc1ZI4W4Sm+80N68gsnJI
	Nk9RXIMrT6LoULxASxXRK9EQjUkEdb3gQfo02qwu1D7hJPkZMfLZb81UodfYXJrGLMhl10hT+hn
	Vug9LFwrv/ASPoB/Sot/SoXzf2yilLIafNvUsmGMeWs58wX91D+fYJzw3kS42FbbWLPu5Z68L/B
	viIc1ruSm6V/2d4fvzrAjMy2tEeEUPZ+PikrRfidoe5LRGY6zlMPTpv5RsgG/lhhRd9/v1S41Dx
	QT+k721YDMuDqDFzC7i4T5CdiJVXsH6rc0rBJgAaTTeGaVT2u7zsQX0ztsRlDmcB9TGvjODCae3
	nvcV5FSZIHVOvP43Lw7bjJK1+xLFUeR6wbAkZ6+SGbee0jEwjmk8Xd9Isgk8bbEnM0DUAsdCaWz
	yTxEBb/9scVjPOYOVpFVY/72/g4PTmdfNouqmNDfHMfQK8pTfeJ3PuX/hj5n5pZG4r9+MF/9vJ0
	Z2KlsLe956cIt/oARez3gN2/qvOk=
X-Received: by 2002:a05:7023:a8b:b0:144:e535:3ef6 with SMTP id a92af1059eb24-1b5568ef837mr29970293c88.41.1795924031945;
        Sat, 28 Nov 2026 19:47:11 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm61119077c88.4.2026.11.28.19.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:47:10 -0800 (PST)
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
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v4 10/12] MAINTAINERS: amt: cover the amt headers and selftests
Date: Sun, 29 Nov 2026 03:46:50 +0000
Message-ID: <20261129034652.1853485-11-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129034652.1853485-1-omar@blockcast.net>
References: <20261129034652.1853485-1-omar@blockcast.net>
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

The AMT entry lists only drivers/net/amt.c, so get_maintainer.pl does
not find the AMT maintainer for changes to include/net/amt.h,
include/uapi/linux/amt.h or tools/testing/selftests/net/amt.sh, and this
series touches the first two and adds selftests next to the third. Add
the two headers, and a glob that covers amt.sh and the new amt_*.sh
scripts.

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
