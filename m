Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876078;
	b=aMy5Ntg3nnJYIVPY0kjkf5Pdz3V/QkkzuOfsEPFECc14NfvTCfA6gY1MFGTu7as6EW1Y
	 ryPP2WkrMBAL8EgFDN7A/RcPtHygLK4Ai/iD0WFEsfGe8dhyTj1AXUFDCrb+aIa1RzjGX
	 Uw/9NMUZw+pK+N0R6HJxdBGmHr0MTjfMPhqTCv7YksgIR97AfG+XVMincpMEVaykhuGaW
	 Z7W1UXjdKZ+rBaDtv1ZDqSs38LedFsStURV3z/x1L2dA1LTh4Igy8K4eTFFc1g60kDrnU
	 3KQ6INDh0odLB9SVySxKIHhyvDRtzn0zJVr+XN8Rpci7q+QrE3LjMFROYISyltlE69w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vOXQtdro7Y5CJalFac/ps7Sa6gkIgJEz6fByXj1+Okg=;
	b=LccuyO2pXL64O2r8tivzrGqGh3lhTkTbXgqqwTfNw3RHMk+QiVS47BezWKd7DDqPExo4
	 UhAozJL3/+0JaVuhw1RfJVRdiKY1pk9/Y8Yz9LR2jL+DtBxo4CWb9aLt59fA6sRiWb9rB
	 hUhYHgFRD8HyFzCDXVf/YPiLXiI4oSlpu+yQri7sj3wiOuEqKQ+c0Mx9xk+rCXRtlMUUo
	 JvlbmBRai7dAVz9dkSwYS+D3XWBGIRfz0YalD1wqGgRA5wVwOI0fwZXIAE3+HR5ql9ROu
	 k9cMElpK7Kn7zVSyZy/4K9TNWU5RxyngK7st0E85tFR81aB6y9aRZlerT/m9WPHvr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZIiRRA4J;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B126097B0B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B126097B0B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZIiRRA4J
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso7654156c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876077; x=1798480877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vOXQtdro7Y5CJalFac/ps7Sa6gkIgJEz6fByXj1+Okg=;
        b=ZIiRRA4JSisEWAOSl0yMdA9/sgPiO7WHyTizlTS6RL0YB6Xllr0krvb9ZEkXisH8o0
         ipSO9Gl7ZqXRRUDfSTWfPG8lHVZNA6aeVL+StOvp5UdA/68p/SI9wCfLvWQEdN0CWI5A
         Ll7vXYxYwhcBy24NWbNKP7I4OdDcAmSEfH5UDhJ54b8Qsxqw+a0Tml+o4NBELRyJzxJZ
         6tz3FbmsS18Ej7by1mZLzlGLgPDKdUdBY8b6t6JQFuVHNaGRWUuz/gNK8+xyzKEjKHDj
         6UWWQlvErZoYamDzF4CGfiVoVJO6tKShXPTPo28b3V/KWBYoL7ZK+aUKrXxwvfDO8d32
         sqvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876077; x=1798480877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vOXQtdro7Y5CJalFac/ps7Sa6gkIgJEz6fByXj1+Okg=;
        b=FUoHyyj5RkHSOVtqZBvWRu9lSLpl1Hjv3KXzUpG3Nr9ne+aGr+tvoDlf1qt/BNuzhv
         yedjYk8QzrGiDBfLfTCQzA0vKevN4LBS1PFyi2SqF5mK7VflmEMLeyvj6HG/juIkmEZs
         AEEJzv8oEe0Sf4/Z5UcCxGjsNxNbYLt/LMJt+snKWXKhTf3brVb0HxwjKp+BcmyMWqwi
         nosjYjERp1gki9XskgHifVnBjfv75f+mxMqwpya95msLx9wamDmNgxImTirouzoR+l6U
         FiDXRrGfiN8rQco9sIV9bARw6lyaj99u5YIE2AmQhqdZh3qBm1d0LRJvzAJOjJVh548y
         0Aiw==
X-Forwarded-Encrypted: i=1; AL+hErGLTRinNbNjKE918u+hZVC9s54YKTlbLQzcgIPlbVBK3PDAst/64tzA2I4miL2OjDIpNK/nE+IpRBpPEmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0yfUw8jy7A05R5i24mpEgTAjPpcFBrk+uYmoF8sxxrIghQSQp
	lKBOuK9zlyis8F+aHq0K8bLRlgZhc6OEZuWt8B/O8XCY40qQSdNIznnb
X-Gm-Gg: AZFdTZeqSsBxYQeVEXWDJtYE4MfOJ2u0LOp4AfRfm5uDMmSu4H2j37ZOZwaHmqcmHoh
	zqWhjjV+g2Wddd4FirzP7zGmf4LhSNcj88387Lw46zFZly7DjcRpvGkRT71kYSZLQhn/5+JT627
	zS2Fk3zxlA2NqLMmq8PPOUUmMETlDwVt1bH8QJWyydz4fGjL0KqOB6uYVWOICutTw/Uyn5kOMyi
	Ye/B6x+sNx4dtKVYa5l7q3EQgLgeAndvyL2f/ztrOdrh0crU7r0YT9THtB0jhuAVQpIp06DcbkF
	3GctW35P/aaLR0E0tx0yk+xS3nAetNA7IBwcNLGvlNxsifuN3prFwKHbDOCoffZcM1kJPaFxy1p
	TCC/ZCqzdQ3fMbBAycqJIaFJ1flkUekWsrRu6EhUH9XcinXpmAJvoV2iHg28Ug2QtSHWiq2MR8Y
	ofcT8RsS6+Uupc3XRs9sXY8BuTiBEXO/DmLGYopx0SlGWiJgAfHGyS4fqy6SylRt3kHDRk5o3Iw
	q8OVIC9OGTeC7RPwmSN+ZuFktboX0v59DI8tSqUrNSrGaFi1l9io4/63fKpCqIz8UxrD+1lkE6+
	zWYIp6kQb+TD6Ju3ucEE5/hBBHhLkQ==
X-Received: by 2002:a05:7022:b156:10b0:1b7:89dd:56fb with SMTP id a92af1059eb24-1c14fd130d8mr7651570c88.26.1797876077157;
        Mon, 21 Dec 2026 10:01:17 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm27093253c88.0.2026.12.21.10.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:01:15 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	kaloz@openwrt.org,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Subject: [PATCH v2 2/3] MIPS: Use the generic compat signal set definitions
Date: Mon, 21 Dec 2026 10:00:58 -0800
Message-ID: <20261221180103.2650564-3-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221180103.2650564-1-f.fainelli@gmail.com>
References: <20261221180103.2650564-1-f.fainelli@gmail.com>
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

The generic compat header takes the number of signals from _NSIG,
which is 128 on MIPS. It also uses a 32-bit word for the signal
mask, just as MIPS does.

Drop the local definitions of _COMPAT_NSIG, _COMPAT_NSIG_BPW and
compat_sigset_word. The o32 and n32 signal masks still consist of
four 32-bit words.

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
Changes in v2:

- added missing Signed-off-by

 arch/mips/include/asm/compat.h | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/mips/include/asm/compat.h b/arch/mips/include/asm/compat.h
index ec01dc000a41..7e0a9e848ce0 100644
--- a/arch/mips/include/asm/compat.h
+++ b/arch/mips/include/asm/compat.h
@@ -20,10 +20,6 @@ typedef __compat_gid_t	__compat_gid32_t;
 #define compat_statfs		compat_statfs
 #define compat_ipc64_perm	compat_ipc64_perm
 
-#define _COMPAT_NSIG		128		/* Don't ask !$@#% ...	*/
-#define _COMPAT_NSIG_BPW	32
-typedef u32		compat_sigset_word;
-
 #define COMPAT_RLIM_INFINITY	0x7fffffffUL
 
 #include <asm-generic/compat.h>
-- 
2.53.0

