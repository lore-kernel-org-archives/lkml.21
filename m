Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008250;
	b=P4PdtTO4iOkx8YJZtTA79ccy/y6CB3DVsWHafhi9lhtTl5SedusBp3j0pn0q4lal8lJM
	 32cK45H2liDqBSEO/Sr/orLxdARgjbrFEhqmjO7cazRwR+SEgnPxFu+ktZs3kazUJlqm7
	 PlUccpOoGoTUc/W1QRVrr7zi+SxVChhVD9O9aB61L+omDsV9Wvlb+MVVJWvcdfYkSKHDs
	 vqfB5V9TwGpgHxJuWONFpGvmWyUdr/jgz/YbjnDeClpLm8sGTHIlzjuRNmRHK8R9gFqhh
	 QAMgPbuimJDdLHJSJdyalytfo70cSj8UtSN9rKwgN6V68p8N7jfyLTLztl1xqAJLe4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LQDL00Sm/h1g8eyGtrzEms/Wxzuba/qpD/irwPbYtv8=;
	b=Yu0YBXK6AFfAVtVMAwxfla03SNv4R0YW2IT45jFXPh9ID3ywlvsBlvZq2Wt/+yqUWuPG
	 4Srgl+yTYLthOQMksXex/7zh86JbClAEf22ylJYCjprpIuHhCNv2/a69Pbmo0ApLticl2
	 heRi4T3OPmW7IuHFF7QiSngird66SrULnSBMkVagxrg0Zx4nLggGJFvp8KZc1FCWup04o
	 V9MTv5d+WjTYpnxcV87W0JS15JMo3f0GQgMnIN2kh3igqCpIhveECrR5nxv64TEjYoKfW
	 RMdJrOL7HH8dkEqzIvMwV81sPS4ZuCjoEBO2UOoOIeVbZTkm9WUSaqjV+oF74GF9M7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FyyJgYrP;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA36606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA36606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FyyJgYrP
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1997d1e9cso195464a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008249; x=1797613049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LQDL00Sm/h1g8eyGtrzEms/Wxzuba/qpD/irwPbYtv8=;
        b=FyyJgYrPQuk3f+LFeGtlbD2wU6QGP5BsiqkW0JeTlripoO7bi1IohH1dsMvtj9e3Ek
         f+uHeVCQXSq7ZiJVrwjyBFVCOMEOplsjDpe693J36APW09xm+l3uuB5Ih34LRoi5OT1p
         bkYliu9l5j4ahMAuJq8kaJHN4JCqkqVLXWfYGhLHfjYIwLIN36AUtDiSRkMWHAvt/wH9
         r/SoGyKLwOWOOiNHF1oRBVcaQgamqSCjLEQIDRn8QmXEYtqh1Ahux/XWWXerQdGgB80/
         nJA7O+3E14C58l+efFMfTxouqpQdbZD0LTqo8H3exVKWnZLGfQtfJ6c3SsEl9u67io+V
         XAMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008249; x=1797613049;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LQDL00Sm/h1g8eyGtrzEms/Wxzuba/qpD/irwPbYtv8=;
        b=O6VCAMFFBzeCMmvoICmcv/nII869n7o1C4LAtLrEj6UujwPPybqk2IuIvhqK2zYZuk
         XsCOEFPC+uEvYJb/lbqC9zxfhkKGp7vtwTkxm6DQatVUfQ1LZdR2ZEUDoBba+plRql7v
         a3zsTnuecwMmuaf34kxiTDtrpnRE5ZtFPwZVB+73Rv0tBo92/hm3X/6Z5vWtFesIgjJd
         phxEk7RqJWti4tLt0Xc+3PW4mNiqtX9RmE3SFrpu8qFG3ONBp3Lauu2qKrLHJrDwAycK
         ctkPzpi0tsHV4i3OGWX6S4TDKYmQar8i+/lckpojGvHjnTKk75fd/ioF7bhw0Zm7jaPD
         68xg==
X-Forwarded-Encrypted: i=1; AL+hErF0ElWFf+JWw57uIZqYbP5wHJ8mSzSCtfYSprzJEW/kDjpLR4S0x54YB/4STmyG0AZAJocAqSfj0w4UK+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uELgjz4+LPGWCPZmZGDgT69hueMTFmPtZacd+898ApssxcRMfCQ
	Opf/qgN5JBIhsRLAezNzrRGXRUwd5L5vnRcQT87qhQKy2hKwfKu19xZb
X-Gm-Gg: AZFdTZckYt8EruNUShZVaYKFMNcJC+8LHUjm+K4ZQPL1jFMXhfPZbl5GAMDnHLHpcLT
	NiE0VYx0G6KCO0VOHy9eOU78Smir0A78bAV+Mi5OSbBp4ye4sSZynoiScqiu8Pq5c17yhivJkYb
	kPbHikXr+CbayXKP85bDno/2k4AloG0m1kle2hkzgl9QQTesCGNGYU+hekb/jJQOU0t6obeJnKG
	zAXJ8ZwUdi09A/qrvTKOL29QlHhm0aQjDPZauUio+YV3atyww/2R+AxVgrdz/yPRwqm0UGdTTx6
	xBk3RHgQxTkj0DP/JP3ULR3/pLL++8dLG1CdHYolqkoHYir5e2io86f611qq78tjjrKZrlC6dSb
	yIbN/RMjlnMn2u//RDF+WXNxs1psIMmWc4NRK86UWAWNCadq0vWOko0r/NX+r+E6mlZ9jGImBf8
	WDjJ29KpMTATq8msXlJOATwIaGWi15HMseC79QlvAwBt1luKETgNO7DVD1DfN6LKya1RW01U7KJ
	4Q0hmieJHTZF5x6pdkx9EE1QNYAHRn7spU02X+xuHmZfToZvP/Akw65m2RoqFhFDr4e4KnxWOMl
	j+zUxP9o6x7jB+/7IXayNU8fR3i91AdrQ8x0xOSY1I095D67NUOxkUeBKcA=
X-Received: by 2002:a05:6a00:4b09:b0:8e3:fef9:e189 with SMTP id d2e1a72fcca58-8e7c809c8cdmr3527056b3a.50.1797008249476;
        Fri, 11 Dec 2026 08:57:29 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f283f5a8sm2195716b3a.45.2026.12.11.08.57.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:57:28 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: julianbraha@gmail.com,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	info@daylightlinux.ch
Subject: [PATCH] kconfig: diffconfig: ignore comments resembling unset options
Date: Sat, 12 Dec 2026 00:57:11 +0800
Message-ID: <20261211165711.57486-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

readconfig() treats any line ending in " is not set" as an unset
option. For example, adding "# Status EXPERT is not set" below
CONFIG_EXPERT=y makes diffconfig report that EXPERT was disabled.
With -m, diffconfig emits a directive that can disable the option
when the output is used as a configuration fragment.

Require the complete "# CONFIG_<symbol> is not set" form before
recording an unset option.

Ran seven regression cases in regular and -m modes. Comparing the
arm64 and x86-64 defconfigs also produced byte-identical output in
both modes.

Codex identified the parsing issue and assisted with implementation
and verification.

Fixes: a717417e7f96 ("kconfig: add diffconfig utility")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 scripts/diffconfig | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/scripts/diffconfig b/scripts/diffconfig
index e6b949002..2c300853e 100755
--- a/scripts/diffconfig
+++ b/scripts/diffconfig
@@ -8,6 +8,7 @@
 # last worked on 2008 by Tim Bird
 #
 
+import re
 import sys, os
 
 def usage():
@@ -44,8 +45,10 @@ def readconfig(config_file):
         if line[:7] == "CONFIG_":
             name, val = line[7:].split("=", 1)
             d[name] = val
-        if line[-11:] == " is not set":
-            d[line[9:-11]] = "n"
+        else:
+            unset = re.fullmatch(r"# CONFIG_([A-Za-z0-9_-]+) is not set", line)
+            if unset:
+                d[unset.group(1)] = "n"
     return d
 
 def print_config(op, config, value, new_value):

base-commit: 1fe824029e30e5192eeeee71c4259ad2d8d64b00
-- 
2.50.1 (Apple Git-155)

