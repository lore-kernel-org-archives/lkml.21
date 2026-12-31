Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721185;
	b=iVf5ZLBmGKcKcX2WuiZnoaJq4CfOOAZSCUOVPtA+pbOFvlHB3uzRYvnJWGQcrQCIECVT
	 gS3kFgPusrepjvlGYn23obX8/ok/ngY+ma1CL1AtTrNx5Qq27AgkeGYA3c3CrUkDJGdlu
	 2RhVZjg3TDVvTiJFW2nwCPMClMbaCy8kv3oDVOKdni0sZGLiVNW52RiVLTNImZ65VMB3w
	 OfnqMKxQDSxxGZuhJtqJ4uQgJWHzCE9RoUCBzFC2RdrEt870z7LebrpQQBQbK9pk+iIWa
	 iRRmgKh58ISiRq7Vgh2v790SwUBGrvU1DavKXl+hp9GaKhk0XnqMvUjmqnlBOLnu3bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZ8zXiRTsakv5nF/l4a+Q2Ima9JX8Cdbds6TkLFhJDM=;
	b=wXyMjyA24+dajkYL5lGyDJJDU3ZNimJn5/cOu6R+PdDWUt56OssUKVi5THsmZSqMgp9m
	 CovIO7VHGOVVpERVULRfvs3VvdgHVjU6gJI5lUvraHio0lrRDlgnezrpSzeiqrzK7jwHV
	 kZ3bnOzTeUXl01gJvEHNZWkM/E2br8zhV3QvC8jvZosbqS5ColxwdzMLlN/EMSapXtUUW
	 jn5ss3o3B70+aeWb5f1JJyBBKMzqLFyqFM/ukqlojNmQIFHLUWmj5D84QjERsNu3HomAO
	 mkkiyhnAeBij7eW8P5c797DhhYNrAFv7VWFOMEyhNDcDSh0SawQR7xXoZYXYakAkPIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o52xEcox;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D2C606A689
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D2C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o52xEcox
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so5940109a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721183; x=1799325983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ8zXiRTsakv5nF/l4a+Q2Ima9JX8Cdbds6TkLFhJDM=;
        b=o52xEcoxJZ4PmpfVsIYWbeHhYwiDbeq7rL5DFvwsuMGmCkynkun/DQKrtKgcs0dXfo
         iIT9uODYW8iKtHRxHsky2EPhSTCYrjHQ7qLa/0RL3p1p3A9qahKXyCiqEbky7VL1Mx5v
         QoWM16iA+aI4sbER9gl2mwVY3PlbGVivi2psRueKozJ+8X90kfEJHAFW7PikBEeSYoM2
         KtFPv9goEA8lH32SY+pVkyuRj9gHbdZhrjibE/9h1sTsOZyNlq6p54M5NlA1JC41g8p3
         coqssFgsN7OWySsX82ywhkjZl9hft67UAZ7HuNEeOddQpmEKnnQveG/3Ppwb5/oe2d1E
         5fMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721183; x=1799325983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZ8zXiRTsakv5nF/l4a+Q2Ima9JX8Cdbds6TkLFhJDM=;
        b=tqi2wl9vY22VcWTfXW5U9LrRcfgY420g7jbJXcbC0zmNesfhC76eJBt1aSCw0DZppZ
         VQVW0delfBkT/jjy7REcGO/suiQuerFY3vrl0fhPhFVaUx/O11IVvIpdfFWqsg1bHOCu
         vxtob/EDj8a1UELRF9lvywVWY1+pG9fO+Bk9ZHvwLkLjbuM6aHniPKz+pI0ExLu+Iuk6
         AmWqE+v7lDbuV7HvE87YOU/gPdpV7lntDDKfy2rjgg4n/UYjREQs5I2UO+AcJPuKT/jt
         I0EdDaR7nvu/dwjV54J2FZCJ6HTkG1vz9gZ84YYA8979G+nCUKfbisjw2IGU+CN0EhWL
         01Dg==
X-Forwarded-Encrypted: i=1; AL+hErG0dYkoAdpvceaOp+XZzsifA1pHD1+i0WHIAXb5y6QgGh+w0cjx0b5+yaBilCRGrPKvC6ngJ4KdB0PaAsA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdCaFpDrrtrxAbAZnaYwnPumCajfINNDjMnNGNEULH798vy8M8
	0jNQYGuvh2BrziXyJo6WxkRGdeONai1yyE5AhCjM23t9XKwaE9tHIW7f
X-Gm-Gg: AZFdTZcd7wQ3m9q4K0vn06U2F0mNcMhHhY9XrYe+aaCVwkqIdeLTMt95iXGgnUqGVJN
	K9gydE6qBHixGOW+rN+z34vHu6vzVtNegqJIOZZUNwNQhkO0R3xg44Fwf4Yt5GMrdMu+bSE0AXC
	MewZks1+Y0yYQ8ZJPl8ThCVZfMm3ZL1dSBV0O8VdWXCQw+OYL7HahyEKYlm+Mcqe74Zdp/MNOHR
	DKvAoW02/OWdXPUjeBdagHgV+vwL/UeT7Q09xyWVujfBTEl0O0mSFwh4PK7hmcLysmKSQwyUO9j
	w48Ztm7Nbr7XzKAm6iUstMuMd72RuUxia1+177l7lIXGUXxkQ4QI/pZW/s8zMVzTZBQfmdJ1fod
	v/fsiwAoTk2LrI5W4aaEpeR/EmND2w5/DsNPthOMdwyd8VOfrhlcvDsfRNSpWj7WuPGEEyAVohp
	GOwnkfKBxRAY1NUV3OzTPLtKJxRTPt6XRbUjzJscGTD5dad2fqLHZ23q34QNS8cOWomKaiQedwh
	lzaxUHZVGdsSrEwM9LGdW9PTQRIj9eFOVsvJntPsy52xGk/6BR/Y7Eo1YtJjIrkbZcnl1oCtOSw
	YaASghDMggUhHw4phRuysWNhB26mXnKaIlZiep3GVzI7g6DNse14mHghCNdSIv+PiIfsNxEhpNr
	suITzVdvApWE+tciUdy0Z2TTzBINHj7X7oMg01A==
X-Received: by 2002:a17:907:d643:b0:c50:52b4:eb04 with SMTP id a640c23a62f3a-c59ea7f87bfmr1875668066b.16.1798721183235;
        Thu, 31 Dec 2026 04:46:23 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:22 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/8] alpha: fix strncat() termination at quadword boundaries on EV67
Date: Thu, 31 Dec 2026 13:45:23 +0100
Message-ID: <20261231124614.1639465-2-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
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

When strncat() exhausts the count at the last byte of a quadword,
it must clear the first byte of the next quadword.  __stxncpy returns
an address in $16 that still has the low bits of the append pointer.
Unlike stq_u, stb uses those bits, so storing at 8($16) can leave the
result unterminated and clear a later byte instead.

For example, appending one byte to "abc" at offset four in a
quadword puts the appended byte at offset seven. The byte store
then lands seven bytes past the intended terminator.

Clear the low three address bits before the byte store. Use one of
the existing nop slots, keeping the code size and the other paths
unchanged.

The source need not be truncated.  Appending "d" with a count of one
uses the whole count even though the source fits. I know of no
production caller in the tree that triggers this on EV67.

A new string_kunit test, added separately, fails without this fix and
passes with it on a DP264 EV67 kernel under QEMU. On an AlphaServer
ES40, a userspace harness running the kernel code went from 57,344
mismatches to none in 788,480 strncat() checks.

OpenAI Codex assisted with the diagnosis and testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/ev67-strncat.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/alpha/lib/ev67-strncat.S b/arch/alpha/lib/ev67-strncat.S
index 8f313233e3a7..6c52d2a66ab6 100644
--- a/arch/alpha/lib/ev67-strncat.S
+++ b/arch/alpha/lib/ev67-strncat.S
@@ -81,9 +81,9 @@ $found:	cttz	$2, $3		# U0 :
 	ret			# L0 :
 
 1:	/* Here we must clear the first byte of the next DST word */
+	andnot	$16, 7, $16	# E : __stxncpy can leave $16 unaligned
 	stb	$31, 8($16)	# L :
 	nop			# E :
-	nop			# E :
 	ret			# L0 :
 
 $zerocount:
