Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285370;
	b=rjlUcUv1+Q4NxqoZ+zjHdkz8FB4ZJiIX87ouAp/SVMGecu4+lguauJL+p48k6b9QTNiJ
	 AKO+k9BG25t8CRNb/DnsXb8VsczYyLArhrOIa/b6UcBdnBXsFCw3fKXBABWAeFSUr7L4Q
	 Rn3cW1DsR2O9E28Ei9G+rTXqK4xps83QZSmVeVzPYiCKnS0FufYE51GjPEWpaJAVrkn9U
	 JE+Cas2kKyeCmqJH7YHWiVRB1MFbjDhIWcdYoHikJdn71QRj4HUtDasDh4A9e3VV9EjNf
	 JpJQZWYkNeXhrk1NXUNpfxgzS/bryCI1tcjyOHArciVnOhnyUEBLfN+TzB6CXZs5bSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4qOWiwAXSugL5/IU25UlH/SS/jM2Tnv8vU71JK6p+XU=;
	b=lDXbksO++ZwjIUdEDVruQJlTKZw0Mb0buQ+qDg8RfoEI+X59IzW7BmV60tX4HfhGinlc
	 VN9nSFnfeME8qF8jMVtLRvbFSVzzHChuYMsYikcKSA6tdsHPcaJLMwWaEtAzLlJ3fbqo7
	 NJwmVoM/10STBhPo3KI/xY8GFm05yI/bHmvXLi36kU6DJ0k6Cq/T1bczj2ATdmNJORLjI
	 yFFJLbMQKNcNyQSaenUddtFZo6nVyoBx9N59Zi3znurdMO0PFp3B1WUP1aMlJMgTx7zdC
	 bBS8XYMW8EUlev4JWo3uRPJzyBxWqXhTCWXEMyjIkPw5cwBMzFxH4zVTyyR5QADK4dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djzb2dsy;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5F8D0606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F8D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djzb2dsy
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-89d6bd67045so386470b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796285369; x=1796890169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4qOWiwAXSugL5/IU25UlH/SS/jM2Tnv8vU71JK6p+XU=;
        b=djzb2dsy2HPU21/qeC6qHW0vSou5Td449N+2pplLF9hTwMC4XgmNeV7FOVeiis7XEf
         YonO8UB+aBAtjcJiLDh9+QeenRYGGgllpxiGxyRpqepblujzCR596RCOG5/3VjKq3XVv
         eG6LUv9MO4SJHQ+viUz8sscneBm6rB7knk8Mmi4nZDNlgohoKkEvvua3lzMA8hTfQZJJ
         94O1yBaxFTuKkna1IwuKY69jIYl6U+ubpNnEY/P8K4jOVJr/Yvf3UYrCqX1EnbGb/JCm
         7RdAz9B9T8VnJcg0XBly75SSxU7BgAl6AiohMpkx3D8menMxdzuc0Oc8vNOBE7hoza0u
         9kKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285369; x=1796890169;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4qOWiwAXSugL5/IU25UlH/SS/jM2Tnv8vU71JK6p+XU=;
        b=V9ELrjS6o/tQa41dvFeMqRplRWMONHp0tjpN+tL/qoTk+mO8z5BeA06ZPr6lvhUTJQ
         Y38lmYdzzpBB1vUztNbeC9Fn66PuNbTaEf7NOG49p5ed2HHiHvz5iwJZCnLKuYcIwlpz
         PoamyPdhstEnQB0hz54ReoztK7zKNJYEZxkjoQzxxa6bet9MLBwTpKvlNsRU/eCd/0sU
         HSbfA/wkMtQG2CONRqAPQou3ITr0/QTYFkaY04mSDNY/wK0u/xB7ihKnUEF104HCsT0x
         vm8JpK3Oy7LFYAjdl9PyUYGszGkqY1xGUu4BYcGlM9zCWp1l5V3zPEDJjCwFI5ghYVnb
         YERA==
X-Forwarded-Encrypted: i=1; AL+hErEjjaYy4yTSmKSmJjW1ZDX8zmQerX9mlvB6XmL5gTpinBcArhEte33Gu83DZkbB3k4tg6l3tcWOppIFbsA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8h57S0MNllLVEGKV6/kzIQsv/UgRjCAAw+9VQlHeS8bLhj1PmC
	ZsfsLe8L83KB3n+VWU0XB8ah+0T190ngy50EIctDWzb1eauzfxwYZfjJJJjGCQ==
X-Gm-Gg: AZFdTZdSjfHbM2Jsv8LJOkBOgqZqZtb2NkCQW73VJXn5d2sarpeNoVxHLcc6KtVuxOi
	S1WBVQXTBdr8hHk9ufHcGTZRKViVgP+htHBhzw7HQZSpdDTPit7Tt5KIsEiR4V1sEle0oERGwnY
	SVi47dIIPDAy+CLzaSmaOCJBB8lpyt2BuWAAqQuOL2XIQuiC2gfd2BVoeYL+3YW/IgmJZmERJQ+
	y97DBcByQB/CXhVoNwlOVnFy5vcn51TIXUuNeHdKiKtW5lQ3KTSndAtGoCw99t9nuH9LFTKUPn9
	HveT+6OJdVMZSvk6TnPmj7KnJpeIc1vCiXLfXHUqGzEkIIoR4Ea57NI+OdncPygzToJTWEFn6yD
	bGInLOQM+2hzq1zaivYodSwkVEeBiteFaf9rxXjcYYSdWqnADms+5YPTmKihtCUr2FQXDoyUljm
	JT4XArmTIIVcd7emFzUG8RG0XH6HHfBm9SdyFIw1ACUuLJfqeIi07lkxI401X9kerEljmPOFKFD
	b3oWKoFXWWy3MKiUL4pAldoKpPrxHsd9MJt3J1aIxCZOSXU2Hje4ecQZAXHA3DqQSYIqIy3/Psa
	QXLHjvBzrDoJQap7CuR7xpoHv+A+BzmmoYDUNew=
X-Received: by 2002:a05:6a00:12e4:b0:89e:9d69:c0bc with SMTP id d2e1a72fcca58-8dccc20c885mr886947b3a.27.1796285369563;
        Thu, 03 Dec 2026 00:09:29 -0800 (PST)
Received: from dell_v2_final.eml ([177.2.22.201])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87334890csm23430949b3a.33.2026.12.03.00.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:09:29 -0800 (PST)
From: Haoran Wang <haoranwangsec@gmail.com>
To: Pali Rohár <pali@kernel.org>
Cc: Mario Limonciello <mario.limonciello@amd.com>, Dell.Client.Kernel@dell.com, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] tools/wmi: dell-smbios-example: fix 1-byte stack buffer overflow in find_token()
Date: Thu, 03 Dec 2026 16:09:21 +0800
Message-ID: <179628536137.12336.17075012915006817243@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

find_token() builds sysfs paths for Dell SMBIOS token files with sprintf()
into stack buffers sized to the formatted string length but without the
NUL terminator, so sprintf() writes one byte past each buffer.  The paths
are built from the compile-time-bounded token_sysfs literal (46 chars)
and a __u16 token formatted via %04x (always four hex digits), so the
formatted strings are 57 and 60 chars plus the NUL, a 1-byte stack OOB
on every invocation, regardless of whether the sysfs file exists.

Size the buffers from the inputs rather than by magic numbers, using
sizeof(token_sysfs) + sizeof("/XXXX_value") and
sizeof(token_sysfs) + sizeof("/XXXX_location"), so the length is provably
derived from the data.  Replace sprintf() with snprintf() bounded by the
destination buffer size and check for truncation.

Fixes: 9d64fc08f6fe ("tools/wmi: add a sample for dell smbios communication over WMI")
Signed-off-by: Haoran Wang <haoranwangsec@gmail.com>
---
Changes in v2:
 - As suggested by Pali Rohár, derive the buffer sizes from the inputs
   with sizeof() instead of hard-coded magic numbers, and use snprintf()
   with a truncation check instead of sprintf().

 tools/wmi/dell-smbios-example.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/tools/wmi/dell-smbios-example.c b/tools/wmi/dell-smbios-example.c
index 1f3e7ab..ff2d400 100644
--- a/tools/wmi/dell-smbios-example.c
+++ b/tools/wmi/dell-smbios-example.c
@@ -26,7 +26,7 @@
  * application they're hardcoded
  */
 static const char *ioctl_devfs = "/dev/wmi/dell-smbios";
-static const char *token_sysfs =
+static const char token_sysfs[] =
 			"/sys/bus/platform/devices/dell-smbios.0/tokens";
 
 static void show_buffer(struct dell_wmi_smbios_buffer *buffer)
@@ -52,15 +52,16 @@ static int run_wmi_smbios_cmd(struct dell_wmi_smbios_buffer *buffer)
 
 static int find_token(__u16 token, __u16 *location, __u16 *value)
 {
-	char location_sysfs[60];
-	char value_sysfs[57];
+	char location_sysfs[sizeof(token_sysfs) + sizeof("/XXXX_location")];
+	char value_sysfs[sizeof(token_sysfs) + sizeof("/XXXX_value")];
 	char buf[4096];
 	FILE *f;
 	int ret;
 
-	ret = sprintf(value_sysfs, "%s/%04x_value", token_sysfs, token);
-	if (ret < 0) {
-		printf("sprintf value failed\n");
+	ret = snprintf(value_sysfs, sizeof(value_sysfs),
+		      "%s/%04x_value", token_sysfs, token);
+	if (ret < 0 || ret >= sizeof(value_sysfs)) {
+		printf("snprintf value failed\n");
 		return 2;
 	}
 	f = fopen(value_sysfs, "rb");
@@ -72,9 +73,10 @@ static int find_token(__u16 token, __u16 *location, __u16 *value)
 	fclose(f);
 	*value = (__u16) strtol(buf, NULL, 16);
 
-	ret = sprintf(location_sysfs, "%s/%04x_location", token_sysfs, token);
-	if (ret < 0) {
-		printf("sprintf location failed\n");
+	ret = snprintf(location_sysfs, sizeof(location_sysfs),
+		      "%s/%04x_location", token_sysfs, token);
+	if (ret < 0 || ret >= sizeof(location_sysfs)) {
+		printf("snprintf location failed\n");
 		return 1;
 	}
 	f = fopen(location_sysfs, "rb");
