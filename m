Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271700;
	b=M6YSNz8Uxs0tFUXa/snLrqdSMw2MdmGl0SkYJZTLoUICfJMs68fRpB5qYPOpV/zpN966
	 Iz2kdJwnAvkAzgFYmU/4hd/Yu6rd29lJpKKYp5ocND2voXieNJ6semi+8X8kbcR2R+ADZ
	 dyXv1Jy4ImxBJE4rdfgW2KcKxKIOIueU1SRL2A08daus37Rks2tTBY5ImYi68uNevncv7
	 tjHgblGt4a8ETgQWYPEKtqJm9UOVUtm47qznKCY/ij90zRmWn34RRIDHiiugM+btF2nbd
	 Rl0smSUyo7/YBbZ6JIjfXJjzDOlUMmwDm6MFVg6yOx/jSfjq0GQ4bDicwDpbK6NoHdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=is4Cia9hze++46UDio+bwNLCrgK86A3jg0nVl0w58fc=;
	b=v8VjFbQ/mMyadYaXLmSBAEGKqUrzHWHaWLzrTQOX32F0RfkRZxAG042NLyU+9igcCrqC
	 KbB0kT8ogFpmHOE4vHmIcEPwZW+RejJ0J/n4z51lXGbSAUiMRUl8C4xASfnOy6f9yGvtj
	 eo0ZS7xFLCCKd/QOl1Tk6LbSlwhKh7GOC/xBCKFJoa3nVtjqFif6mlaZC8zm/6fQGe4+j
	 MwrGkN2kt1s7T/VPZ0uy2ha4s8Mt6JI0dHfnC7JlxfE3j43QK4Fo4SD+bqQrKi0XPsmxz
	 vMbxau340jtAUHmWhEGatntNfLJFv6quKU+Hi1tmGcgQYkjuCMr+TlWFK3XdJiJGsiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOTgvhaI;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0388606A33A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 07:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0388606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOTgvhaI
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so3087951f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:54:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798271698; x=1798876498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=is4Cia9hze++46UDio+bwNLCrgK86A3jg0nVl0w58fc=;
        b=SOTgvhaIoKCUgnE/FbLJqc5Vc2uR5350of2dnSl3s7c30cqVPLOZ0Lm1qwqkXxdPG5
         Pxl/Xf/BCLGU4MIFP4kRlbW02bhpVPyjKmjLA8f3LHc47NMf09W2kVZg4wPmv+9j1BjV
         jg/PFPMfJIgVhnG9gVmmpBHVq+9NUxuxdGpWGSpMjPQWmPmGsFmj+4Lfa4xMexkXzDnp
         D/nBV90LWl9jUe3oANFKQwM3yeh5ekiuhjscnbL+MXoueci07Xksy/O+GjAeZiMjtj5Q
         5d+H+JORZoyMsqo4/+WvX1TLgnPjJBElXiSTQ+5iqKWPYsnjL7zjeKpQHELVt4XXmqxw
         6Q2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271698; x=1798876498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=is4Cia9hze++46UDio+bwNLCrgK86A3jg0nVl0w58fc=;
        b=JCZ5AYMovtJ9KnO59dKgLjZ9CR5d3XKBiwqpXhNe2SL1nzny2hQsvLr6MQj2niTuns
         iZIu2/ylxhb7fK9Gf6UgJRq5iLEEbgWDToUn2bSFIKk41dTvWncq7K0EjUybXGHYUSsF
         gdGxz0s4yAM7j6IHUDZSj6dRoJUTqmsimBGHOKVv0VSJJmhzKidBBIjVWYSlD3o1qy34
         LqWWk16vmjTrZ9uMV7OpPu9Qr7Wq4680qHJBTZVfa4NBs4hdK9fb8gHY6t9STmjYhIRC
         BQnUk/I8ESaEK47AVnQFtZ6hdsGBx2J4xqDGI38mU2uy+aq1ySsPQqdB8zCSZpqxRWXa
         ngFQ==
X-Forwarded-Encrypted: i=1; AL+hErE4o3AbRRrXjwbnULbaGgMY4E3EtNq1umsy3Pd8dX7rvQ6mU7/qLGe9EKv2FBLPOVSyUFHr4NV0TCutm/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA7LDPIj92wKZhfeJIUGAi8uydVD3dCOi7Dg7BfZJQwkfM1Ox7
	dysY6SO57y4Yn72YRxni/K/wfddgWpRrirgKEaRue97gUpYLY4fi0AKx
X-Gm-Gg: AZFdTZduH4A+wkR7aGyGQE8d4cwWPls3+bgcw3sDgDHKNSjnu/aPvlv4Ws4gMa6QFkl
	KczFMnAM990icWUh5rKSQxHH1JJ0rCYzadbeTfWyC+ahpASxrYAY+OJOXp1Jho4HyQfg+8Cd2t+
	IJnr2zMfp6vQ04LYaT5y9VkIu7YBYSwmzVhxrXUghmZcngFO3P5mbNZA/8ceSQpaHvk3xmNB6Lu
	XCJ2KpBb5SligR00bTDAx/2/yqQCRJvW70R92PFkmOMd2f7F/RSDKtkT8pzYQTJ79XrzM77Qcjx
	lFv6K+N62ArVndJyeIUpWvHygaxQFi5lLQyG3b0Spp/susNpEEZfZd/wJRwWVqU+EMeIcLO/5xV
	hRUSXfVJK2JFewTSoAMia3EitJD2I2vlsXr5ORmWmMmdUT3A6yGb2UvVOTJwlM6DBC8q6dCsts6
	qUPTfgGFjYroow7ik40rjna97FI9v9bfDjo3qsO54goRgri6urjGkyZRdQA+6I81pCEv0Ys0u6W
	RfZ+iWBpPNDd/ocmrl1AnOHMVc//Xppq/592kg+WKpTCRNZ7uoHnqe7EQt+gElQEWMV2KAikeGG
	rppYzNhcuM2tA7lHJ+zuCv7hVrX+ZPPE3z10KOf7dzI63NJBB4in4RdHFnAexF4ZG6Cd5CqJKme
	T0E7ExTMXkoOBHdAbN9dYSO+gLI/TzBDY/Al3vAbaxNaW8TYKD1lkZ5UXRWetWaeNb5AzdIxyLL
	KOj9rJd2OWt2WWPcUBaTQIJuGVObkuFnb1Dw==
X-Received: by 2002:a05:600c:1f94:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bdcf8c07b5mr220434225e9.17.1798271698320;
        Fri, 25 Dec 2026 23:54:58 -0800 (PST)
Received: from localhost.localdomain ([31.223.72.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm396521875e9.1.2026.12.25.23.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:54:58 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Logan Gunthorpe <logang@deltatee.com>,
	ntb@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] selftests: ntb: fix the check for -C so that the exit trap is set
Date: Sat, 26 Dec 2026 10:54:46 +0300
Message-Id: <20261226075446.55545-3-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261226075446.55545-1-kaynak.oguzhan0@gmail.com>
References: <20261226075446.55545-1-kaynak.oguzhan0@gmail.com>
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

The script is meant to unload the NTB test modules when it exits, unless
-C is given. The check for that reads "$$DONT_CLEANUP", which the shell
expands to its process ID followed by the text "DONT_CLEANUP". This is
never empty, so the trap is never installed, with or without -C.

When all tests pass this does not show, because each test unloads its
own module at the end. After a failed or interrupted test the module in
use stays loaded, until something else removes it, such as the cleanup()
call at the start of the next run.

Test $DONT_CLEANUP instead.

If a memory window test fails with a window still set up, cleanup() on
exit now removes ntb_tool in this state. That oopses without "ntb:
ntb_tool: fix use-after-free of memory window debugfs files on remove",
which is on the list. The bug is in ntb_tool and is not new: without
this change the next run of the script hits it, in the cleanup() at its
start.

Tested in QEMU, with that fix in ntb_tool: after a failed test the
module is now unloaded and the exit status is kept, and with -C it stays
loaded. After Ctrl-C or SIGTERM in the pingpong test the module is
unloaded too.

Written with an AI coding assistant (Claude).

Fixes: a9c59ef77458 ("ntb_test: Add a selftest script for the NTB subsystem")
Link: https://lore.kernel.org/ntb/20261126031954.168544-1-kaynak.oguzhan0@gmail.com/
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 tools/testing/selftests/ntb/ntb_test.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/ntb/ntb_test.sh b/tools/testing/selftests/ntb/ntb_test.sh
index 321fe0603169..fa5837195ade 100755
--- a/tools/testing/selftests/ntb/ntb_test.sh
+++ b/tools/testing/selftests/ntb/ntb_test.sh
@@ -601,7 +601,7 @@ function cleanup()
 
 cleanup
 
-if ! [[ $$DONT_CLEANUP ]]; then
+if ! [[ $DONT_CLEANUP ]]; then
 	trap cleanup EXIT
 fi
 
-- 
2.34.1

