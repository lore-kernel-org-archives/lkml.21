Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797474960;
	b=PVgDMM8HacmsA47YAiB9okkV3YmgopXd3f61r+9DS9PcOknN4Hrx3TBg8+tbUj3bWDup
	 dj8qPy9l8M0A2Sg8qMam6GCGMi3H4pnJ+okILH/JKLPPkLRqMEvI3BJFUDFDoIZFU+yYL
	 AWbe8seOP02Fs+JURmq/bYIzfx3MRVpcGo3zUqCa8UnjaJBvDWC5g1z1e2RbsGenh/16o
	 HwovBXpYAvr7uVcCHd8+Q1Gn0E2DUXL1o+Ahob/kTglwuZ0VyASR3cPqBmPpmyPQGnRMq
	 PFDEKIGUA3vgh168EjT1rlkTNHbFPelJ33kcMsD0wBAa/g8goYdw9CspWmAU+KjX7eQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
	b=UIHhHe+IpFjvjJlbcgV0mqDi11aMWEA8cUf9t+UzTUFecayhHfal8WyAFaXG85wNfpdK
	 GLMhSF77jiltldym2b+I2JQDiwsP8D+xxUL8jj6T9cAuTTLbDpvq/EmjDGUjXPQ5sJ4da
	 plhNN5erKxsiHN6Uo7W1iKCAgwTWa/rCCXKtaUEPDqubMJgnO4iDBQaCVHN1R3yZVlU8n
	 VnpX0XcdiBTFGWFXXVzwmIz28AoA/UxZdDnD+9HdU9zwBBwvQ8ZzbrWHDflFFKR/bWMoE
	 Ob0ZgDOKFjahVair07Jf4rDpZIIrnSwrt2OVxlvUGIeWXgIeqQUEHdDY50CG2jHYm6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiKGkGKL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74981606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74981606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiKGkGKL
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b589050416so331389c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:35:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797474959; cv=none;
        d=google.com; s=arc-20260327;
        b=WdmhALsfdDWQdf7kupuOX0PzlqwRJ0t32E698PIoNAJpOzME7M/o/FdTmJ0XAo68RE
         q7d3/Agtv1OXSqP5+SI5veoBwnPEx81uWslYMnWc3d0zaJ5mFOmI+mfUcTeOFzQSt2qt
         j4I3wh73qSb1HWajxDJS1qPbB9q8lTwmtnm3Vu+PCONMgfffdYt1a1+AQSu1OwBkn3bc
         mLzu4Q4V8dJgzCQ8+wLdu7S9J7NHaPrXD71vGuSEfVdNKCrQwAc9L7iTXH9ro6PshOjY
         aO5xV19nuGbN7bx6KQ6Szb8RVmH7Cc7kGRpHuixT8cQOGGZub++Kb6PSQz+YgpeEyA/C
         iuzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        fh=KHMUIwCKiGFMl8gML5tdj6CFLPTzB1F2t/RpqPpwEss=;
        b=LU5qohN9NrIgcNHVJ1HNkEepRSX0k/3A9cI+otWRn+hf5kV8/hhNn+RPJATxqr6UrK
         m7880lwhzSLcQTHuD7/rN1gvbzJPBXyxcdIOTbg4hA1a2T6H6jlk84n0VubrXvlCTCq8
         pkrYKMoVZmqdELsgvsq5RihDkdWzDAiyH6C+0kpWco3kMgkGHSfaiiyZ5Sxz8JK1P9Rn
         xwjw7OVIiMGiJd2vTQTEhjB/x92nh9RpezcEn9iYJwWA40z0rhVgfMPodXhf1q95Evbr
         LfofwJ1FYoK/Ln5Tl/v+cV8cdWlA95xpVgTcWKxNsGrv/qGB+7u3+iwWUtYFXJG+VPLV
         TUJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474959; x=1798079759; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        b=qiKGkGKLrucBkaglybgh9IhEpbcwPiFeUC3AF3h5xBwqYHWQgSwwnWnzB7GuglxEMQ
         N+gn6It96aL5TWdrVN7CCnf8jkxHIgYISmufZ9zeC7BCmlIcs7sU8SsizEAzC5E0kGPa
         ++EM3Ei/iHJ//iCyohLXW8+gkkrUwtuMz+cYY+6OjtddkOGyanaKUQqjJ0HE/aSmFSWk
         cI2tVRwSYz17dNgvJ9OP8Uza/ipuJoFE5OONVy/pOLwDZHWaqpJy3RPWrnBU24LmRAPO
         c+BSmPoJL9LqIbnJXLCH33IV/yG2+1WspcwIy52OhT8FQQpZrz1ypNPYJW4tezLnYPlC
         jJXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474959; x=1798079759;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/ZCoty5yyRAQUnM/3mqQj3vHCw3pZKWbU762zUnk83o=;
        b=DBOYbzNaQGlwTTiTlLvGg8ZGra8qx7jy0A0t/h6vMH5y5m68YN3zs6hLYqPr7LQEKo
         oSdp5dff38iesvrHvTr8Zjq9i8evqBXr4kfba4Wn5hVMqU+gPF302vESpN016W0ZLP0v
         m6Nw7f+1YWYwxs0m7mNeU24yRu3OpSTGX1PWNfzIGcesyzYytMIGpeB4afcKeoziGKjq
         chAnknVTbOlMQCJ2x8ZrQKCjSRjc3N3OUx9pN9HqHFqQpEOoYjMvGx/z+xItNNJYwv8R
         t+cbB6PuzdJ61wBAq1k8gtfuM8l3W7euPHGOSofPsePlMpj/Ryf8e7fGZpWOh12UtbP2
         wEnw==
X-Forwarded-Encrypted: i=1; AL+hErH0/ApVa6k/RHrazpB8Wxp3gpYfsC4m0gI3myj2MCY1V1vER+hOY48X9wgje9GCqR2pi7ovfTu5wWCEQy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwmktPVYltG9R/PuJWgnKLjPwoEMB7Dfo/ViNrXqp634VAQOv6
	2gk8dyFMW8JvAswj44kePUduNmhjt/vXGwL2ym9yI0KuA9IGS45yQ7BgQy63EdoHHMHFvsTPQ7L
	pEyEqjK+SGZl4iM+HloQMCOPBo7t3oB/FmxB+llQ=
X-Gm-Gg: AZFdTZf8N+a3x9KD7wQCvnh4bRmNL4uq6QWX3zcEi4+q5RE1r7YpWTQkSslCZrghzB8
	n3KA9pkrnOPW7NJWCBTsyzXTKU3sc3lPb6AgU/TG+JREXMcbwOF/AfNwSOFN4jaQrNQ8fulTCLk
	avexfCl+6rwIJQVYIQPv1EXfABHwz8qbPtLigjNf8kVg7D+2rxKg95VULk0QljVqsE2H4NCKSTu
	ih3+iuy9TlyXeuXKwtpkHqfTWH3CLsV5nD6f8oipq9mTWZJOQ8q2fw5mfML+79I8nwe/EtAs+vU
	QbTfVDjTLlIpPIh0/4oydrlWGymi6YcvSMB7urfKG0rtCFYS1D+hk7f0r0z0/To1IxN0k9jjQtJ
	YgFywTQy8D35gwnDIBsQRRvm7CCWuEnGoe/Zr/DZIt99lYCY0XrfrhLZQE8VrcgHU6mHKpzVcmL
	+NLuv7
X-Received: by 2002:a05:7022:b151:10b0:1b5:e104:d0e0 with SMTP id
 a92af1059eb24-1bc0bc408d6mr305886c88.28.1797474959092; Wed, 16 Dec 2026
 18:35:59 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 20:35:58 -0600
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 20:35:58 -0600
X-Gm-Features: Aa3M54rspExrVy6CMt51nmIft3hdfFdeKRNFuaHXhhSXuvWJqxJHlM85BjsziUc
Message-ID: <CA+TLk-7Ep8k1zeOocsPA_Xn3i+qmx62-nBj5wYQY6TxRMF0-ww@mail.gmail.com>
Subject: [PATCH net] cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk
To: netdev@vger.kernel.org
Cc: Potnuri Bharat Teja <bharat@chelsio.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

get_rxnfc() collects ETHTOOL_GRXCLSRLALL locations until the
caller-provided array is full.  rule_cnt is the array capacity on
entry, not the number of filters installed in the device.

A caller that asks for more locations than the port has filters can
keep the loop running with RTNL held: cxgb4_ntuple_get_filter()
returns -ERANGE past the filter table, and the loop ignores the error
while the index wraps around.  The command is available to unprivileged
users, so this is a local denial of service on cxgb4 ports.

Walk the filter table once, bounded by nentries, and stop when the
caller's buffer is full.  Return the number of locations found, and
do not dereference a filter table that failed to initialize.

Fixes: 27ee29936443 ("cxgb4: add support to fetch ethtool n-tuple filters")
Cc: stable@vger.kernel.org
Signed-off-by: Hanyang Zhou <JusticeUphold@gmail.com>

---
Compile-tested cxgb4_ethtool.o with GCC 11.4 on a v5.15 source tree.
The patch applies cleanly to net 3caa9b7e43fc and net-next
a53bed0517b2 as of 2026-12-14.  No cxgb4 hardware is available here,
so the hang was verified by code inspection only; hardware validation
is pending.

 drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
@@ -1801,19 +1801,24 @@

 	switch (info->cmd) {
 	case ETHTOOL_GRXCLSRLCNT:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->rule_cnt =
 		       adap->ethtool_filters->port[pi->port_id].in_use;
 		return 0;
 	case ETHTOOL_GRXCLSRULE:
 		return cxgb4_ntuple_get_filter(dev, info, info->fs.location);
 	case ETHTOOL_GRXCLSRLALL:
+		if (!adap->ethtool_filters)
+			return -EOPNOTSUPP;
 		info->data = adap->ethtool_filters->nentries;
-		while (count < info->rule_cnt) {
+		for (index = 0; index < adap->ethtool_filters->nentries &&
+		     count < info->rule_cnt; index++) {
 			ret = cxgb4_ntuple_get_filter(dev, info, index);
 			if (!ret)
 				rules[count++] = index;
-			index++;
 		}
+		info->rule_cnt = count;
 		return 0;
 	}
