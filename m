Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527510;
	b=iEA1qhk5TXogToqAQaCZj4MW4G5mbrq21jB1wXkKWLERWV0wPRSx2A1IFCL7uPZ+8FCZ
	 Cf6okRp8PeAmlf+OPGogAWmglryBLEyhCaLfVw9eO2/Z6W7miuDKmuEhVRlWPT1RQRnnu
	 kSfn595DCJDhDSWvlOUMKdwhk4rYrarEf5ty0RQO4gEaDkJdcraQJxLzQKf6YTOEH9Zph
	 nx2xJ58pwDnZvs50upSaZaG4wFkVmyv/Qq2oyRJvUXCSwO2qU/DRXVZEXmO+e8ixJTDPn
	 yhjhWgOyoHemcZD6dEwk0UTrkLhfcP1GFaR67A6S4fxlfpRxDYCurDdsBhd88rvfS/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pkPamppEdi3X8khJaTNnLy6mlGXm8gkJYhk+1xytw20=;
	b=rXuD8eqaP3OzAHM9EUMVJnEGBjvXOea5/GMw9gGrMm7c770JBh/KnhYyWJPo02EmN91n
	 bZMdJvQy1LFzV1GhdBDMowgND5JzjkvVtVsq6Yh62YdcrSRZ1IFceKKPBa28TUyptALB2
	 uuJ2pO2RPbok5EzwVUYsmQaLFJZgKaEdUUgx5grHPGoV2lZ3sFfiO/m/yHNXrXxQL4XOY
	 SV6hg3wbHXoAr4zTyxsB8AJFDSNpPGKNo4QNgLOvsi/hb5JngOui+81yTAnunm8vGSmC9
	 vKtC6nOufhHGLiJD9KIY1gWcV7jujalu0ROpBYMpq4zOjHNg1tveQaMsMDDDzk9Ksbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/epvi+C";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229CA60A6F53
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229CA60A6F53
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/epvi+C
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso629982f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527508; x=1798132308; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pkPamppEdi3X8khJaTNnLy6mlGXm8gkJYhk+1xytw20=;
        b=P/epvi+CR6P9sFHrjzxMLFZqE71JUMnqlPwe0NQ7Uz4TWSTZQHEB4a5uLDOy1Tx6HS
         1VOyZxN+NniarwOWBQ43Yddsq/GG99gnxi8b9R6w6sWGK5qKuoIs5mpmE+MyNvr5ipWS
         EXsrbdgxB0E0lnk6rY31XFggELbTGBwHV2FjM6Ck0jQq1RHLXWpKfgZDhw3cp1JHLyyv
         68ROErICVlJRJNZlWXvKr7ekyusEIFvO5LvON1JGtqf5iazqc+aLkeCh4K3l7wWauoeK
         pDfe+niumpg+cKNYppm+LQv099tGrH6JkIm+f5BVxrr/4LKhc/Xat3/+8Ha8EPozG7cJ
         n1XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527508; x=1798132308;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pkPamppEdi3X8khJaTNnLy6mlGXm8gkJYhk+1xytw20=;
        b=lghfrrvA7PBDkhRHX/kpXBFbNJkEQtHcmZSYMwvck4u7b+iUtSy5Ka3Oy9OXLBA9ZF
         JNT5CNuL13mQ+aPojS5KDEc+l0E14MXXrRmXj/iDbehAnSY+8rD4MqVP0RArWoEZEAVO
         3x5DRav5SVitfTMmy5b9p/CWxUF5SxLZ10LHhrCyvrxe/lP6hRR4wAxu/LwyWb5C7sOH
         HriSwI8URuu3DwaMyIWL6p07i97pRGz8X/fNEOOWndePyuCzy1BbeUNfgRd4rYLx6rzS
         nvgRtI60KIHL3wc9twVNorUZOSc3+E66AnO6pb9SKCV7jfZo1xeSg/0hdWw+qRt0b+XY
         Jbwg==
X-Forwarded-Encrypted: i=1; AL+hErGdPOayab2uED0uBurXptnBgY+qwaiPBJSCWzFcouv6D/4HTOW8hE500cLYwuHoK1ozXOqv3O3yYbRpxBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgpTKO1iT9uVjMm6B67l+O50HmobqFlPHDV3yoJJsT9dodEGXv
	wyakeqk98WWRTF4MWrLbbIKJj7ysIKu3sMlZBq9y5J9U5M63P6axeP/C
X-Gm-Gg: AZFdTZc8+dxV6J7JY/i8tx9LSCtY1L7U98y90uwqmnL9BtFhfgltVRmRFOVXlxkwphJ
	npFIMw8xw6nt1U7sfVxHINrdvJ0G0laLPTUUmIDPgcJjHBpjthJVIeqL7n/xLNKbHPSIHlCvgGm
	P3Lrt81tNHsn4i/ythYkPFg9mJ2ZGpToFxmu3/JQNUYhU6LQcKKrcIi0GLzujGttpkmJW62589k
	GRhO6r+gjg+v7xmoXqOK1LpJPqhUEnpeD4zjVrF5U7sEaNyhKuDM2R/dKm3SX+aBeU51m+eqs3r
	q/XrTYZppAJV+mhX1fF6LfD90kQjyne8tMbglpfiOx5bt9ekyixY5Q4t4V161HmXApgGx4lHX1N
	0c7MUGcEdfuGrZt5r6GlMQxxSLJlEoIFREg1oiWQv+sItajFHFOIw5nG37E+TbKIB+OFWcQqHGi
	rPw18TwSwjYvGM/445cQuBwk9THrX2LJZALF2p5SVVa15hg9N370c+v05ueYn0vsQuy+NInu+tK
	0ZKkq/8ID1PwfbogJ4+8RIypVsB/XKVuY5Hj34Hd8oMr2+OIb37zSndX3waN7KA51egsnV1AKu9
	IQKdUn39cVxj0bdKnU5V08y/oTQ3OKdOvQYjZmbtla1LnBZwZBoWuy6oTs8XuZTZO8uTLSvuEMM
	ndIpDDD8Ei+TFg6ElEkJX
X-Received: by 2002:a05:6000:26ce:b0:49d:7e8c:e89c with SMTP id ffacd0b85a97d-4ec1d5ae8b5mr4497911f8f.42.1797527508508;
        Thu, 17 Dec 2026 09:11:48 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm13044785f8f.42.2026.12.17.09.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:48 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:04 +0100
Subject: [PATCH v3 14/27] selftests/landlock: Make audit_message large
 enough for any exe filter
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-14-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

audit_filter_exe() copies the filtered executable path after the
audit_rule_data header in struct audit_message.  The message buffer was
sized as PATH_MAX + 200 bytes with received records in mind, but
struct audit_rule_data alone takes 1040 bytes.  That leaves only 3256
bytes for the path, while the kernel accepts up to PATH_MAX bytes, so a
long path overflows the message.

Size the buffer for an audit_rule_data followed by a PATH_MAX string.
This only makes the buffer larger, so received records still fit.

Also check that the request fits in the message and return -E2BIG
otherwise, in case exe_len does not match the filter's buffer.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit.h | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/audit.h b/tools/testing/selftests/landlock/audit.h
index 1e533b4e26db..173dcd1088db 100644
--- a/tools/testing/selftests/landlock/audit.h
+++ b/tools/testing/selftests/landlock/audit.h
@@ -41,7 +41,11 @@ struct audit_message {
 		struct audit_features features;
 		struct audit_rule_data rule;
 		struct nlmsgerr err;
-		char data[PATH_MAX + 200];
+		/*
+		 * Large enough for an audit_rule_data followed by a PATH_MAX
+		 * string (see audit_filter_exe()), and for received records.
+		 */
+		char data[sizeof(struct audit_rule_data) + PATH_MAX];
 	};
 };
 
@@ -171,6 +175,9 @@ static int audit_filter_exe(const int audit_fd,
 	if (filter->record_type != AUDIT_EXE)
 		return -EINVAL;
 
+	if (msg.header.nlmsg_len > sizeof(msg))
+		return -E2BIG;
+
 	memcpy(msg.rule.buf, filter->exe, filter->exe_len);
 	return audit_request(audit_fd, &msg, NULL);
 }

-- 
2.56.1

