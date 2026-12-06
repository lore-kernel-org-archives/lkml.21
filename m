Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569109;
	b=BqZ660ClTH0M8TTUXmgrw7vXQ4KlMi4FdxfwAIwt1/xwLQIl52jTaKVvt6hrjHIhcwQ7
	 FhAFs+V4LZwGVSslh7lpBT8nTe5y2B8RWzC+CcSKz/PKJCRApO0utODnX9aAq1B9XVCJT
	 xuY5SaQof3Tzzk9msEto8e1vRGCl+mES3cHh5hjPIHKD9QV98ZfgLesWyByox/4uqYUYv
	 jtWfxsVzIZTibObk5gMORW8opMCGAo4orkyM8oI0I5B7WMHScged91v7C3rD28qk4KX5K
	 iSGN6ICGxslv9zf1cTYcrNkb//NkDzUaJDg+GDolhxreOVr2i+BdbgUpnYoKmPU17aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fOaKJ9iyXuYfpYH/8aYwjFrANH1lWxvsf7fVbq7kw0w=;
	b=U9vH9Gh5Rc9n9gdmaGX96sIeI/aTg4cVYgMw+PdnQqWt2ZlFHEKJ4rehlxAi0HFQUatT
	 ulG9zCUIzrpunX4Db0exYomTuJsKAf/A0d18wLXP1jLPfU2cSaD+ERmcYIihbSYgCw5WH
	 x20oGjOs94UlQjj7qIHmz7opM1m7S7wnzY47Hkgln7OLApvOvewqZ6/DeTE6O1eMw3D9y
	 DnpZzwBqI/U3viNjpKgeTib3OK2GeL4hHfg3yGWgihVfHISk9304odiMTc7FemCu5HELb
	 Ll/xWIkZqBc932wu9yNqZepeh3hYYS5fYrECstCdhHpR0WPgcPF6RgLho1aDYMM0JKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqiZCPbr;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB5D606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB5D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqiZCPbr
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so21180745e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569107; x=1797173907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fOaKJ9iyXuYfpYH/8aYwjFrANH1lWxvsf7fVbq7kw0w=;
        b=sqiZCPbrY6wkTHxwadMnnfZ64s6sPHSj5Fq7OaXKpeQUvEQxjwT1Xl3rCKWoKdoxrn
         /C7e12Y0m5Td7afHrJB/nGbkatp+WNyI9do+NyDL21c7Ij0gNaf5EhZb6K7X9Cn97gbg
         vhud1F7YF5yCPE0zDiiOsKTBBiDC8rddPI/Qg3zrY1vLY9Wprw8KoL5mRpwBVy+fmZRS
         VPK6azBZCVVg/xPuGN/wR6E+VL3t5vDLtDOfeWiUyYLCqBaUPQLjwQwuL4QLJniwR0sp
         N4/cSM8iBKISmEQdphmTX8LQpe/F6l/TvS4XKnS/sz2c1E70NA912jw8LfiSmYcSX2mz
         giEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569107; x=1797173907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fOaKJ9iyXuYfpYH/8aYwjFrANH1lWxvsf7fVbq7kw0w=;
        b=tF3BoZ0R7r35c2CSSE1DlTpqz5B7PFlV8qafMNLZNgBHQbf3XFAfHHz2/p29GrzA1s
         OZamv5jAo7AWrupbsnWYJ3Vo0HGI3hwI++P0DFv/g4rtbD/XhhPu6aKGlOWpkdZCO2j5
         q3kU+IVMKSJmqe04ECnwdLsu6cI2xTBZwPinZlOuAi3LwSnewgR0WwaORtIY1rqMjj6E
         4nrVKyLEcBlDtXCyeAZ6ZUyf4ojU9io4elFEKXNgYXjx346uO30kkFpbWwVsijKKzCJX
         atQi2jqmWokLA1PswqcKYmv/M7SfqpbksdZBGx6j8zN527tSOGvfK4uZtPsqEqUQ9K91
         RX5g==
X-Forwarded-Encrypted: i=1; AL+hErEso30XeOPujsrkfp/jjDrzcal7pwv83bhan2NUviB842umwSY3cWHoHThRnYxmvpMWgq2NfEZ1jPKg3bw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fDE714XNDINL6JdyV2okEe8jx+79na166G+NMtUwZaTlH2rbN
	fuhHcxfgoESQ6EUFSOJoSzf5Cay0eGWkcExNY6YLAMXbKNUKSBXirR3y+6DOWtWg
X-Gm-Gg: AZFdTZf2nE8nBt2oxiBlVisq+c2+X2kAQvo/ftUn20bT+Eaj6mIT2B1SOi9Zow2CJWQ
	+L/Hjtyf2zdbeQcuY9AweaI4KMl9oKLjlbKUkKBXbUgVZDDxfENbmKPoTJFSpkkMU3C2dKI13/z
	y08L9MXKs+9o3DhValmTppYz9Z17Wja6pb65BFCmYqURPPF631lyUYlTyiEgpd50Gy6eVbSM4QL
	d5zVE/yarCiCwV/UrV0KPJ4AKrwctfdaIxj/IgznRKdRO1huUEmS5uJ8NgOLIIyDZ3Mr86PUbgn
	S0s5cqlcqgpKhUGfb7Leam45R/Tkdds44TJU1WVjsXTv92r4umYk5t/CjNLPFdrnPSWT6aigSkg
	Ge16vP/M5Q0wC7RqUw/TAfVW+bWCJ0YeyuBFhiQBiruHPivWYiSJ4f9P/v4x97j8TP3GdrvjO3W
	lc0vcwZHbJpbgRaKX7W7KQqpgVLSMTdvejTs/qWUWXik6kBGF1Qrh9tJFq+nJ6YrgCPAWJEjQhO
	Vsq/+bRhtz2Osf3s5LufvX5Bi+9l8XBHHeVLL1bpiDXPpVsy+WQiLrqoAprRro5IGh5/GB+d5PH
	+WIYAHiv/QyD4ydemzoLio7Y6H0hrtdD3DlacaoIEA3uCULaUg4+ggkAa6qk8HFW
X-Received: by 2002:a05:600c:a16:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bbeb879e24mr154589595e9.13.1796569106928;
        Sun, 06 Dec 2026 06:58:26 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:26 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	sparclinux@vger.kernel.org
Subject: [PATCH 6/8] serial: sunsab: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:43 +0300
Message-ID: <20261206145751.25751-7-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206145751.25751-1-bramwelbarack89@gmail.com>
References: <20261206145751.25751-1-bramwelbarack89@gmail.com>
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

Commit 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
converted the driver from struct circ_buf to kfifo, leaving the
<linux/circ_buf.h> inclusion unused. Remove it.

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/sunsab.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/sunsab.c b/drivers/tty/serial/sunsab.c
index d0a070c23704..2c01cc7aa08f 100644
--- a/drivers/tty/serial/sunsab.c
+++ b/drivers/tty/serial/sunsab.c
@@ -25,7 +25,6 @@
 #include <linux/string.h>
 #include <linux/ptrace.h>
 #include <linux/ioport.h>
-#include <linux/circ_buf.h>
 #include <linux/serial.h>
 #include <linux/sysrq.h>
 #include <linux/console.h>
-- 
2.56.1

