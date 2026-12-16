Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402084;
	b=yyFRrniDVznn6E9TnFK1vY2c1RvCLRGhxRSxQxBaLOFXOxiNKpWI3tAScblvNSorz1Q9
	 020UsKPdNTx6jZRhOm2RtrydfMz59rQXTzShmslZ1WNbn35bwHfwELUPYPAqnVfiBeD6H
	 Ti6f88rvCuYi9qOCUrThS8dq02Dqv7j4aT9MqsT7slyCfcoRj5txlelXbivqgrJO/2eYC
	 VoazM+so/7EAZ6dl1T1Ns7CrCpI2N0zKdW9sE8Qzhbbh6UEgv40uk+hlTOq8gOUVNBWzu
	 MSn7ObKtAo22O00GkngapMRgl6n7nSRIoupSoGHztspvSL31yqZzEd7QAwys2CQYJ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w3GmZoXzz1RBkIVXiUxs/+tH82llxQzpf1d/fHXlXzk=;
	b=wc5eBLOiD0N90Dm0hvQkeUxHAh/kLQjHAOM3auLWra9Qg1HKzDznRjjK+EAdU3LToEMv
	 Glis/qSRciUMN66mmyA8+NyBQm/wtT5ZnoFTjNLFd9nzw5idNK3btziCOnwt1Jj6kmXMa
	 CZCIXDHQIGt9zN+1oEfPHXn7aIlqa1WnjY2Ys5yUiG9aX0j1D4dWeUI9QofCsYdJcIr0z
	 kgevo2laGvSf+79Y/k6Ii/1ISP3oWw7xQCH6AG9A1LPwRbfX1OUNp16iPb7onj2aWD9e1
	 HDziFVYebYnrjWjJnrNXxECdxGkusMWGtjNx1P/prGomr84JbijmUwS4rwixwC6BENQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GrWUOqUV;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACA8606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ACA8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GrWUOqUV
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1236708b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797402084; x=1798006884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w3GmZoXzz1RBkIVXiUxs/+tH82llxQzpf1d/fHXlXzk=;
        b=GrWUOqUVQoKgktLPm8UoJzMbyvE/qNqvxXH+ktmC6bdsjHamMQ9nOq2vUU0j5Jw62+
         EL1o2DPlHmbW+fHO6H98yYVwmMs7VI62Fpz2ELFSlSdMlhtYTwMw+54PPVx5u7+HxUJq
         OmQajq99sYJpaMUsZZf5VwLJzJRPw6GaeC5iuNhdHyhBD3skOAztLWiODEiggWDuLJYR
         vTjkWR5/DJM8IGQb8qvr3hjoiFDYrTctYaZEijM1SQKGBXZTnEWkZDuOjuQIwwEZdvOP
         tfYz8sY5EM+hD/Wy1L4ShBgu5mjQSSi4PIN1WpwulDxZehzm2HalU1aER1zaJO+N8xnt
         KP/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402084; x=1798006884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w3GmZoXzz1RBkIVXiUxs/+tH82llxQzpf1d/fHXlXzk=;
        b=zaYbGx7WqH6K/eUZzZH7RWpbK1F3iJWbqs4qioE34I6NMP0IrqkT+YhQkj+at42001
         sXl5e+qa68Q+Ffk8WfFHSnTV3QaA6aQ7SSZWhUZN6N0462xaOglHU/SFj3EOSqpQu47O
         82QgnDjc75aG936SNpc5l3wKoT3Ske7EJewCnZBkvma23U8Ttqr5jlLF1T6fy07Tw6zG
         l3xyq4u8I92oYXnW1FApGxXrNQosSTCud99Yv4lyWY74a99XUBLliE2TPsP9bXd9SfUZ
         uWU1Uylk9LZibmoavObd/mdMac9nKPDUliLeigWr8avDd5QoKPcyO73qari1XsRR5u+Y
         XnHw==
X-Forwarded-Encrypted: i=1; AL+hErE3FbGm4l2UShy2P9BR1F0By5ZjP+jvFCZMND4AV6Kwgrky7WNmO1T2+dXFy1SBh6j0dy/WzE00tXMrSy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRM/HhxdL56jkJStzC0mu50jcgB9k56pgWD0zzrc+kalXXu5ZY
	ICMNrVLos4Hwi3YFK6bbOapWghm7yRpWXHVUkCk+9lRm95STX+3FR+K/
X-Gm-Gg: AZFdTZd+RZuBfpOebp1wx2EunHVJf2QEvrXcd7Jt8ezuPjyl/C2mayUdxg9o3lIF/3S
	oRs1HsTDykMb8n363PTpsezP2UvPVxlekOH03QftH+YVFKQkAXLwjCzeUB2qlV4YXdvx2pLlGxF
	yU6JEPqmcWTcMbt/3lbSlbkIBkwkk38pr8IYlKQMM94WVfOYM7aKEbqbwtWbM988jI4Wk0nd8Nb
	/GxpM9f5nHMuImeEraEkcKtH0ZacRV+K6n77DyVAcszjQKhFuIkUm/vv+SMHOeJY71o4bpeJYSB
	3U2UCvdM0zuHfNKlBdernc9gICabwaqVZONpdPKCmhecWV8G036KbvRBxroRK1qeHm20Zn7a+zn
	fFOSxkfu1QX/fHr/vnmBr7LyakyZNz7ggnxagPf05skiJ75XfnBnTxR6aHinoyVKxDd6chsqi6X
	m+l16FHk8/PadthqyxhtT37qhR/uJcm9tSZhKT8xZI0OuaXLD28PsyuZJKPcundWgRWr7FJ1FNu
	DcbuH9iJVHFCZwk+Ifg06fBRjsxTolQ/j9dqebr8TblC6eh2SUrh9RoDl917ZY2XbhNC6GgUtDq
	NKIRnfo8YzZoSJsQfu9Ma/dNleHI+JGvZ5B8PfyCTR2dTnL1v4QYsK+Ow0wr+6Hd2tdPDaHw1Yv
	/W+3+l5ve
X-Received: by 2002:a05:6a00:9a4:b0:878:34d7:697b with SMTP id d2e1a72fcca58-8f0a3133378mr1018397b3a.41.1797402083686;
        Tue, 15 Dec 2026 22:21:23 -0800 (PST)
Received: from localhost.localdomain ([2001:e68:82c4:9c00:d8:9b5:ffe9:bbe0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm3903719b3a.34.2026.12.15.22.21.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 22:21:23 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] docs: c_lex: fix error report for bracket back-references
Date: Wed, 16 Dec 2026 14:21:10 +0800
Message-ID: <20261216062112.72213-3-syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216062112.72213-1-syauqicode@gmail.com>
References: <20261216062112.72213-1-syauqicode@gmail.com>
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

CTokenArgs.groups() tries to log an error when a back-reference such
as \1 is used on a match delimited by square brackets. CTokenArgs has
no log attribute and sub_str is not defined in groups(), so this path
raises AttributeError instead of reporting the problem.

Use the module logger and self.sub_str, as the error at the end of the
same method already does.

Fixes: 9aaeb817ef4f ("docs: c_lex: properly implement a sub() method for CMatch")
Signed-off-by: Daniel Syauqi <syauqicode@gmail.com>
---
 tools/lib/python/kdoc/c_lex.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/lib/python/kdoc/c_lex.py b/tools/lib/python/kdoc/c_lex.py
index efbc23c01ab..aeba72cd6c2 100644
--- a/tools/lib/python/kdoc/c_lex.py
+++ b/tools/lib/python/kdoc/c_lex.py
@@ -411,7 +411,7 @@ class CTokenArgs:
                 elif tok.value == "(":
                     delim = ","
                 else:
-                    self.log.error(fr"Can't handle \1..\n on {sub_str}")
+                    log.error(fr"Can't handle \1..\n on {self.sub_str}")
 
                 level = tok.level
                 break
-- 
2.47.3

