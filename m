Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932893;
	b=kED7Q5tgnRF28n5GOUCzZf4qnp+Up+B8DeFAE6Y4dcWTjbG3L6POHob+N297/vv0EIG5
	 5XD3Zr/qW+7ooC5rGhRAL7Y2yqISps0g7hpdKPWzmDeNLIohU+HJyU8u9ShL+xLnamkqx
	 USpF+c+m4rcMRUFQbnGLnFPUjHlOwOUBRKCunCHUzEYWh2NAOsxg4WPZXTzW4REyoaufb
	 kDayRKRS3p+RU4Pe5os5fancTOv37M/1904Via+LTGCjsn/MclMw+9rm0NHF/JLV6oLEd
	 vSW17aWx76jgAbmRJ0BEO7gwAvMVsMjOQXw63cLpW1PKfOwAL5gcEEJdRlRSAH83mww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VAYEVOqJwJigeTJbkh4A2FjbusFwyxcCDdRJ8kFTEZw=;
	b=a1lq3umgiwnINi2RJCkIAmi2uRz7MF+812l+yUSgocxH5HN4P7IpzUwzxSMMuJEle4/s
	 SYL3iJQDWgqFdO09gT2P8qE4YdzFO1NpiQQYf1ybbhjblCmXU9fqROMFIiZumTE3Hg3eE
	 pFBiqniamV0KooWMUPOiDGzQ+f/RCYwVCAatLLCCEo7Pv4li1dyLTJfQJv4jwzk402lrb
	 doIM93u183SslFdrRfnUSguMTQJzUrYL8iLwi+ASUbiy65VVgKf4ae1STI/jk8azpVeO/
	 mQDdOI+bq/L6Tztm9LhiUz+xjMVLMVrYOcCFs9vBEHBgziazRLFluJgaoigPFfbUAdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKKyzV3U;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31739606A68A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31739606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKKyzV3U
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso136930a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796932883; x=1797537683; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VAYEVOqJwJigeTJbkh4A2FjbusFwyxcCDdRJ8kFTEZw=;
        b=jKKyzV3UzMCI8AmX3Umvwnck5lIGfTk1mJvKMfnD0whsDQeDd9qs5jHJURZLHQrM8O
         sJRCZurWTD2ADm/VIRUYSyBpEajhwE8mBITgC5twuJvXrot7r64ZY43Npe5RLX6byT+9
         tNin8uxeNUPx1k6HnJL1PJbKeZNNMPKDa/pT9X6rGzZr3CkS0HIgYHrXmQceH+qMAGnW
         cfC3ZkBmMq8Kiq+UlKwBWSX1KX31ZHhNmRCS8HjPagoNMgXnaWP+FSKwhoKB3ZtcXJc/
         KqB1VXM0k9EQr2b50uW6la35ddHvD2x5TxOBrhRXTH6/WKeQm1QSDhSq6lUav8vQsF27
         ilCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932883; x=1797537683;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VAYEVOqJwJigeTJbkh4A2FjbusFwyxcCDdRJ8kFTEZw=;
        b=V6PCPuWDpf0aoze4aOQOazExQF2BjRd3TML3N82I+DrKJwSXDyltDV8FU7MHeWeO4x
         W2ueQvti68TskB7nyYSTGBrGayjYoFG3Df0+hqGJu8EAtFmakcV91MeHMtOJhU7ca1zy
         TL6hI8kYROAwcdqod3hyLmSqEQuauQN7i2ZzgmolaMD7x48/eeBfu3oCR2xm5IhE2JqF
         I/EludfVQAuAJv4KxnLfExpucDsF6klqXbvKYOtZkYtIpoeOH7AxznXYJpwWzfaHwxlb
         pPTemRx7Vv5rrG/uQcYH2eFXcYtpZb9dyX4cj8GYI6anqWgPbWfRVMBZMZ/UB44pHGpy
         qBew==
X-Forwarded-Encrypted: i=1; AL+hErEuusS7MAOCdJfkuvOuSncOdtn2j5qS5Y3PQBWi1MYC4Ns2GjyOnvO1NwbpYrQTGpVOXAilAztrB4sVfXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBojWvblxNYwMqseeQQF/m/2VPXQQesWNcQqmhrQvEWVklDWE1
	P7sRp0TekrCFfYTjzHcmGNCVXSPHQ+wUuijnEXKXeu0s74wCsFi++tOf
X-Gm-Gg: AZFdTZe8xtStoxndN21Ygrxk1LVbkgdb8mbp2m5zmgEdJ/LDYuaNDqX7uzFdUGArtL3
	UbE4mYt65+qLY20WXe8J6ldtyCJX28eeGsP1PRok2TMs4qdaGuKs7jPhRNHJLvRvwbhmQXAHOHa
	GbuijEN+pjiJT9XfTR0wqps7HAItLKZzfQvyBEQzcuiHsgpDY9grlL4W5FwEFyCaTeDOk70JIbo
	Tja7i7hgROQO2pdX7Izvd7NyFfEREiq1PjGB5tNd9RPi8Tm1bYwmCzA1MzL8ZCEBfWKX1G1GyvI
	pL0hIcO/bRhehiIE/e+oMibOKjY2BC9orPu035hit5W/0zp6tqOMLFEzd92bOT9V+n6A5IQuT2z
	QQS2FXmnA+GHbNs3IAs5GXmZDUcc9smYZRW54z6VmtBtDEEXS5Rd0oX1RXGRsHevz9QUVRCvM/s
	XsvjatdyC0JGlCKe+fdit76mOc3RjLyX3SAUA442dyxdxr8twHzxlchjJZsUeCzUqNcRi/P1RxU
	g3CZJsu8zVU5VzjiRox2Pvnp/sW60szsr8uX8yCuxSRnq+CCRWXv/VWrwCUU+o+oQMyULYaqNPv
	qKHdf13Xme5uYUabZ7SLaz5OAo2jajSr
X-Received: by 2002:a17:906:9c8d:b0:c55:6817:dd2f with SMTP id a640c23a62f3a-c55d10feb0bmr20798366b.17.1796932883202;
        Thu, 10 Dec 2026 12:01:23 -0800 (PST)
Received: from CachyOS ([176.88.125.40])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d097d46csm9265866b.40.2026.12.10.12.01.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:01:22 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MAINTAINERS: Add myself as reviewer of the coretemp driver
Date: Thu, 10 Dec 2026 23:00:53 +0300
Message-ID: <20261210200053.1232375-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The coretemp driver is marked Orphan and has no dedicated maintainer or
reviewer. I have been testing coretemp changes since October 2026 and
reviewing them since November, and have a hybrid Intel system (Core
i7-14700F) to test on.

Add myself as designated reviewer so that I am copied on coretemp
patches. The status stays Orphan, and patches continue to go through
the hwmon tree.

This changelog was drafted with an LLM-based coding assistant and
reviewed by me.

Signed-off-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
---
Hi Guenter,

My coretemp work so far, for reference (the October mails are from my
old address, ycistak@gmail.com):

Patches:
- Document sysfs numbering and label meaning (8e9bd28236e6)
  https://lore.kernel.org/linux-hwmon/20261015171759.704526-1-ycistak@gmail.com/
- Remove unused for_each_sibling() and name_attr (in hwmon-next)
  https://lore.kernel.org/linux-hwmon/20261120165926.579575-1-asafbertizlioglu@gmail.com/

Testing:
- Fix handling of isolated SMT siblings (37c1974a0ec4); missing sensor
  reproduced without the patch
  https://lore.kernel.org/linux-hwmon/20261018205140.34668-1-ycistak@gmail.com/
- Your "coretemp fixes" series (0f9c7ed3b500, 95638f1f05ce,
  9a6aa085c94c); regression testing only
  https://lore.kernel.org/linux-hwmon/20261031191059.1425111-1-ycistak@gmail.com/

Testing and review:
- Fix missing sensors with uneven core counts (19ed1ea2376a); bug
  reproduced in QEMU, regression testing on the i7-14700F, v2 retested
  https://lore.kernel.org/linux-hwmon/20261204163014.194618-1-asafbertizlioglu@gmail.com/
  https://lore.kernel.org/linux-hwmon/20261205111622.100456-1-asafbertizlioglu@gmail.com/
- Keep core temp_data on a list (in hwmon-next); hotplug and module
  reload testing on the i7-14700F
  https://lore.kernel.org/linux-hwmon/20261207140858.152531-1-asafbertizlioglu@gmail.com/

Review:
- Pointed out that a coretemp comment touched by Juergen's msr patch
  was already wrong; Suggested-by and Reviewed-by on the resulting fix
  https://lore.kernel.org/linux-hwmon/20261123133338.39023-1-asafbertizlioglu@gmail.com/
  https://lore.kernel.org/linux-hwmon/20261125141912.120978-1-asafbertizlioglu@gmail.com/
- 6.6 and 6.1 stable backports of the -ENODATA fix
  https://lore.kernel.org/stable/20261204155635.67418-1-asafbertizlioglu@gmail.com/
  https://lore.kernel.org/stable/20261204155654.68274-1-asafbertizlioglu@gmail.com/

I use AI assistants for test scripts, code analysis and English drafts.
I run the tests myself, check the results and decide what to send.

Thanks,
Asaf

 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ffbaf454866b..0f578890c8e9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6909,6 +6909,7 @@ F:	drivers/firmware/coreboot/
 F:	include/linux/coreboot.h
 
 CORETEMP HARDWARE MONITORING DRIVER
+R:	Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
 L:	linux-hwmon@vger.kernel.org
 S:	Orphan
 F:	Documentation/hwmon/coretemp.rst
-- 
2.56.1

