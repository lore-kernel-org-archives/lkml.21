Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701752;
	b=WCN2wJYqJMzIh1EZfkYi65nHxGVlVinQcpzlLTfAAW3yyQtAWSgYWKKih2rJVzRWDH26
	 HSvhfQHbkyFRIjWolGOY84UTtweIx3jbb1xkDYtkMb5uLIIU+nfnvzbwLr2Ki03q0mOUh
	 W5WzCzp4wV5nzk9Pt3g8YN6etKulUGCo+d8i+gzhUNq1RVUMdMq3vHXEpM7maVsACJaVI
	 uZcMDIPMWd+FQufDRcacwrzctso89vYuEmuU/dxxc6vpUbynXmXkoXPcEpWNt4FcpfkhL
	 klhUlbj51XF7z0jzfoeogbigYg1+K8QF8DzpyhO23JUSbi0m+nXRCkYbnOOcYmSKw4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IyXmZb29jdNkHIvXLeRBSyzO7cjLXeObqolFvDnscs4=;
	b=c02qNvF6+gLHcSxCvxVFGlfm6SZYcZGx1CpaMLkGI+XYsXCEg7wC4yoBqU8jd4guKg2P
	 KKV7ju+vfMOaSD+i1DApv0WncL4JY5c+xONhzd1mTzo1kFOa/80VKdc6wuBBrtcCTy4eX
	 WFDT4MHmehrQrFgxaJT8ccHmJYibE5i0YlYOU2D5otPAlXvrXx+VrcCf/bLRssmCZHzpZ
	 agtRSa6W1B+HbuUbKi6N0oNqfLRSjiHQq+Y++BieivULRNghH0qG0YVwGXmQc/YO+2U5C
	 sdEmfZ8TzFqDwC83goiPKqDkL0cT+tynNjJl+bRIb87BtABpRe7/HQWmB+xAd9dG58Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=dCTdgQoW;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3206F606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3206F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=dCTdgQoW
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so28218155e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796701750; x=1797306550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IyXmZb29jdNkHIvXLeRBSyzO7cjLXeObqolFvDnscs4=;
        b=dCTdgQoW/txnBthE8KqOTjAyfT3mVYJzzwU61fn2u3krb0UmuKTl7jYMx2mE9JR3We
         WK+cduH7l+Prm4dkQEKvA1ZRMBurv1B3bWtOj4YkF8AfI2Rh4edEIc246pjYXIqWchCL
         hAD2nyDOhGD7LR5x8NwTg4Pl996dY86ksIkFyGTnJUd+QJDLzFMnIDa6infWHI6YoA/Y
         vFhWG5xZ4psAW84DrescGptJ1FyGgbwjwYN3A8owGlll4V+aSIi+QvHBAc/vjAxHidZt
         YGVtRVlhk+5Cp7mvVISF6LgAjNkDlzQdiNSJCkK7IuHldGzhDGN22aSr7jQCIfscdb6Q
         isDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701750; x=1797306550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IyXmZb29jdNkHIvXLeRBSyzO7cjLXeObqolFvDnscs4=;
        b=dhIBYE3cYxiHVsSY9l6IH8/3RmAAdvE/JOkL5fZEr/y8Zh/M6VXpl3lwGzjuuZjx5u
         Tncc2FPr4CmjbS+Jkk3+9KKPUf6DmV5n8AHb+FC1sWyaErHXNaI2jMirvEQQXoEXziWT
         X14nhKZqvK3BwWDX5zsR3W6PHyfuIXCqLZFppBMHnQ6pEufruiVOxlnK+earlLQ71zFx
         cZcn3e5DiP4uoqnWandnh/Zn2/rso8kAaZfinF+gB8HAZPiSa0HtVVat2I9EE+J6nh6q
         OQ8pJgSXmjKnteRu3VXC6lMa1GDxbMNqpuurRif8HEyvs0MgcA7jmpnR+LP2PQpfhZ3h
         GRrA==
X-Forwarded-Encrypted: i=1; AL+hErF3aFZ3xKNXQls1+Q7BPLlrDDsOp0UluR45Jj16cxrJiRnX+v+2Z+m8yAQDxKP2HKetQCFeAKqMfWWVFLs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ExR1z49qM7hIh/zjg7KekjUIR9mnfgNetjBObK74IVBly0o3Y
	N/8hc9qYr7Z+FvBIUj6SpU1hOXbVlqknqnwuybv4gHhiwOQnsZxz3aqFcgipHUf3Y2k=
X-Gm-Gg: AZFdTZfQi3O3G+krElEunwZtl0IyQzMx0WX1BwPiUA1L6jv/PsGeEg8MWp2XXyesuVT
	h/NqTo6NTa4CTKL5ldJAuI8e9XVlGiGtbIqcF2JAepPrhmLCtQIH8q4ZUmr86oG9CUuhMFBysny
	sytAYWRrFfQ3XpBz+gCuGuwklWVsa/xRJN4p6Llx07G1s2yPEgQBPy4tiBMvqcedTtifeGifjRX
	t9X2jeuKxwKgjQZX7zYmqio/Old/VEDH/0eztRWvSX2K0Ey18NvZnmpnS4lyeM8cQo6QN14TPkq
	DiQsbaMxhVlgiCWSBt04XDiXCyYMTMDdxdlYN6IZ5KJCKPyq3pOYLbA98Cn1IiJrgXMLgcD62KS
	vgJqun+XrPA8IgautMyY82fZO9g0AFlcYg5Mh9/fM7B/NoaSUloNs/T3UviQCEWZ+uu3KbuZ3Tw
	0aBMW9977gG6gWUFfw1NznDQzfZxZHuhOLP9NDgsXpgRJEH6VsPD36smEoGQ/QqSpQwlpuxWMi4
	yrwmPpl8oDADI6J62cynBXoACk3rDysXIfybQbCTInIm4h5Ap0/mh9sDCnXMdYyEZD0gs1mkkvW
	6NLVzuruysiKDodfeG74Vwegzg==
X-Received: by 2002:a05:600c:c8c:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bbeb8bda06mr259701125e9.6.1796701750611;
        Mon, 07 Dec 2026 19:49:10 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4d26sm12809955e9.1.2026.12.07.19.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:49:10 -0800 (PST)
From: Andrey Misiurov <amisiurov@cloudlinux.com>
X-Google-Original-From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: krzk@kernel.org
Cc: thorsten.blum@linux.dev,
	linux-kernel@vger.kernel.org,
	amisiurov@cloudlinux.com,
	stable@vger.kernel.org
Subject: [PATCH] w1: therm: restore kstrtoint() parsing in alarms_store
Date: Tue,  8 Dec 2026 04:49:05 +0100
Message-ID: <20261208034905.894692-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

From: Andrey Misiurov <amisiurov@cloudlinux.com>

Commit 761fcf46a1bd ("w1: therm: Fix off-by-one buffer overflow in
alarms_store") fixed the overflow by dropping the strcpy() copy, but
it also replaced kstrtoint() with simple_strtoll() on the sysfs
buffer. That changed which input is accepted:

- a leading '+' is rejected: "+25 30" and "25 +30" no longer work;
- a bare '-' is taken as 0: "25 -" sets the alarms to "0 25";
- junk after the second value is ignored: "25 30abc" sets "25 30";
- a huge value wraps: "18446744073709551615 30" sets "-1 30".

alarms_store() returns the full count on a parse error, so the write
reports success and only the kernel log shows that nothing changed:

  # cd /sys/bus/w1/devices/28-665544332211
  # echo "10 20" > alarms
  # echo "+25 30" > alarms
  # cat alarms
  10 20
  w1_slave_driver 28-665544332211: alarms_store: error parsing args -22

Copy the buffer with kmemdup_nul(), which leaves room for the NUL
terminator, and parse it with strsep() and kstrtoint() as before.

Fixes: 761fcf46a1bd ("w1: therm: Fix off-by-one buffer overflow in alarms_store")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
---
Found while reviewing a backport of 761fcf46a1bd.

Tested on 6.12 with a small 1-Wire bus master module that emulates
a DS18B20. Before the patch "+25 30" fails with -EINVAL and
"25 30abc" is accepted as "25 30". After it "+25 30" sets "25 30",
"25 30abc" fails with -EINVAL, and "25 30" and "-55 125" work as
before.

 drivers/w1/slaves/w1_therm.c | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/drivers/w1/slaves/w1_therm.c b/drivers/w1/slaves/w1_therm.c
index d8751b29f420..e2e6cbf3fca1 100644
--- a/drivers/w1/slaves/w1_therm.c
+++ b/drivers/w1/slaves/w1_therm.c
@@ -1852,17 +1852,15 @@ static ssize_t alarms_store(struct device *device,
 	struct w1_slave *sl = dev_to_w1_slave(device);
 	struct therm_info info;
 	u8 new_config_register[3];	/* array of data to be written */
-	long long temp;
-	int ret = 0;
+	int temp, ret;
 	s8 tl, th;	/* 1 byte per value + temp ring order */
-	const char *p = buf;
-	char *endp;
-
-	temp = simple_strtoll(p, &endp, 10);
-	if (p == endp || *endp != ' ')
-		ret = -EINVAL;
-	else if (temp < INT_MIN || temp > INT_MAX)
-		ret = -ERANGE;
+	char *args __free(kfree) = kmemdup_nul(buf, size, GFP_KERNEL);
+	char *p = args;
+
+	if (!args)
+		return -ENOMEM;
+
+	ret = kstrtoint(strsep(&p, " "), 10, &temp);
 	if (ret) {
 		dev_info(device,
 			"%s: error parsing args %d\n", __func__, ret);
@@ -1871,12 +1869,7 @@ static ssize_t alarms_store(struct device *device,
 
 	tl = int_to_short(temp);
 
-	p = endp + 1;
-	temp = simple_strtoll(p, &endp, 10);
-	if (p == endp)
-		ret = -EINVAL;
-	else if (temp < INT_MIN || temp > INT_MAX)
-		ret = -ERANGE;
+	ret = p ? kstrtoint(strsep(&p, " "), 10, &temp) : -EINVAL;
 	if (ret) {
 		dev_info(device,
 			"%s: error parsing args %d\n", __func__, ret);
-- 
2.43.7

