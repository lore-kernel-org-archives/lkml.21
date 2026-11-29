Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916476;
	b=yhirupMYTE8081Io9QtlHfXwwX6v/hVzNn2wTCopPXOqHvGnCkhOJGBVwjxMO9Pci5nH
	 XKa+pqxj1oyXq4/2KYRIspTjYg7UeineETZZnclYFp5z1TVw5uLFEbVW8uMOT/96prKKM
	 fh1GoQOwj3FcK9/rrSR7Z/mybZ7XqnmyR1lt9k0B1Pj528OwNZWC4kjHvoYXV5DLunlpM
	 kGeLNxyUYdgwN/WrFZHDGIf6tsftt0/0FrR5CgMbHnCcuD3NP15xM62UFmw8j6b1ZBynk
	 fscmzzFLn5K6MG2YqhO4ClF5XgxmWxpugUrArvWWBeovI78zz8HIwN+sGMO5G1LhJKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0zwwAGLhKoVqdvjwQeoltNKnbHV0DMQ7mOMabWk6sng=;
	b=AaPDmd/8MIAbpnkYp4vxU4RyxDiiTCAulEJ/xwuYtJD+Fg2lYdhtJbqElOnDxA1G3icd
	 qU+5Bg+9lKxJOlF8HZQ/UvQ4p+xS0ZG+VAVRkrcpZkjOIr+3XGAknIy0YkW5UXHaKcYJu
	 RJmJ90pK65HRli4WLsnu2bkW/BzunbLChSDOu5Bjqj2RjYWXnkSAk3BuZkaUS7HOJGPyL
	 G4FaaUX2V10l0mARQ0JPR4YmU190KZ7DpDZKygbWpe12b0vY9XRlePjyOVjlsaz4YuPan
	 zAoxwk+YHlaNr+rlpXjRtQo95e9cdEodWnq1pWziUJtcpk+zS8eZRiae3fzIfzIXMrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABIjRcot;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932E6606A686
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 932E6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABIjRcot
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5361e313e63so128877051cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916475; x=1796521275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0zwwAGLhKoVqdvjwQeoltNKnbHV0DMQ7mOMabWk6sng=;
        b=ABIjRcotmqV2HvCpRDSTCWf/yBpO2a+90YF88DNdr5O07BAYqKOsxLETomLzCD8pp3
         0fuRHXZt2hYnBidy0gg4JOWoL5nhC3b2ww6H9tX+tRpYrShBsrzzNRgB2YOhu8CpIP07
         jkyTox834M0cHff1vR1EKxkZlqfbJ3FTcfx1SOIynpKkLSFHllpL7JA30svborM1x8Mx
         xkKkPndVukX01PrzhK1Olo+jeMDHY9zT/35465BmnyEWCZv+MOXfaLGcdOeCyxsN0/es
         qzb/Kt1yXMuEvMeqlh+voNR+/ECph26qQvv1uJKAUcfsuaigWTFj1StwC4O21fjTROnH
         TYqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916475; x=1796521275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0zwwAGLhKoVqdvjwQeoltNKnbHV0DMQ7mOMabWk6sng=;
        b=v3CFH+HGjcLzsWGCok8GkAs1xhpeNMA1DXCkoBqPaCIUtUH2jjSjjPVrpTzbcpBhen
         F0U7Ia7K0mxh8leUGGmvyW6qGkH3mwPUEZEo/6z5tlWyQyZWbGWgX3ZW4Q6bk6QtBZAz
         pX/x8BqBd9qjY+0SWg60057O4xRXy/RS8j5gQKMb9iMQOR37YWsClHIx+elARWVtnQ4c
         ENSqWLLqmBEZaKKZWm5bGbTTkr8WTNPuraUnqLSiAtDEPs8z0VGXK5XelOB1vivNtAVz
         lMOlJYFRzXC3V5/qLxCrPG/86FxhTiBaLs5rJV3zEKFco61N79UCIfQfmAQb0xchBVrM
         HWIA==
X-Forwarded-Encrypted: i=1; AL+hErFf9elj+yxGqKaHJcGJK4RFlmtIS2GRiILaWb9Yv/ft2l6EleQkClCTVbZbYZ/RAN0fVAPG8jxBD/Tb6BA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jtuvXT9o94WjoHDghulXpBbxobSrez0C3nzZx7RbRXd8sQe7S
	TnD9oJzv7kLTsZb6EbdXvRq42KLdWmKTgasOp9cGUq8A6JBDIbvpOkcjMfpa8Nbeov60nA==
X-Gm-Gg: AZFdTZc5KebfwY2dX+X90b/YgudLu9+ooyiAyDBSJKjPZhj7w4Fb+Zjho/Dw8g3xAx2
	1fJDRdF8hvrlmaMc24mnno2wwpbIlQ9Hi5PXu8bAa7ZeCUu3/8kGz0nTJi+/Lli/nUxL1dHhlIw
	4bL8FM99vqQz46twlcekgxHejBUXDrnaQwiXmRQ1J/3ZJCdweJTomBt6Z+hsz90SkH6wNgmDgtd
	LX4RsoOJn7ML2/ztv92uLX7FMXn9Rj567in27CU3I0vkWONwptJRRisf2Qfble7hUtFtFGrjhol
	CNeilm/sFFM511WgzMcjK7sAJDRaBZC3hvJycPwmAzRgDpYeRReWttbJDja6r8KHgSNtjbrIFZz
	FmM4t5nxcS7CZR/cUBslTL6UcRUrVcFaXn5qMD6OnT98YMJqdzMey2rpKzMKkmOVSuNjjPHgbCI
	sgc9vxKYI+tnahhT4KdD1O7xI0uzcxe6riqpiGlyXlQeIOSJz+13LIVSsJQiWaO1BMIYdwjf/na
	BzTyLLJtAagK0aIBhOhqbbBoMq5fcErRbQmwuEfw3ZcmWwG3faz1d5gBlfnv1CUadRFWH93PZt3
	Bb7GIui6X+y89iPruAu6isELOk2XZf50LFnqJlFaWHGsZVRNduU0nWXvOfuFoyP9q06UmrZM4Wh
	7YjfZ
X-Received: by 2002:a05:620a:17a2:b0:949:6170:b78c with SMTP id af79cd13be357-949ba9addbbmr5236024885a.39.1795916475510;
        Sat, 28 Nov 2026 17:41:15 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca846322sm2016757685a.34.2026.11.28.17.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:15 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] cachefiles: drop the remaining histogram documentation
Date: Sun, 29 Nov 2026 04:41:13 +0300
Message-ID: <20261129014113.57320-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

CONFIG_CACHEFILES_HISTOGRAM and /proc/fs/cachefiles/histogram were
removed together with the histogram code, but the document still
describes both in a "Statistical Information" section and lists that
section in its contents.

Fixes: 6ae9bd8bb037 ("fscache, cachefiles: Remove the histogram stuff")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 .../filesystems/caching/cachefiles.rst        | 36 -------------------
 1 file changed, 36 deletions(-)

diff --git a/Documentation/filesystems/caching/cachefiles.rst b/Documentation/filesystems/caching/cachefiles.rst
index adfb7d079027..8c3c84350a16 100644
--- a/Documentation/filesystems/caching/cachefiles.rst
+++ b/Documentation/filesystems/caching/cachefiles.rst
@@ -24,8 +24,6 @@ Cache on Already Mounted Filesystem
 
  (*) A note on security.
 
- (*) Statistical information.
-
  (*) Debugging.
 
 
@@ -423,40 +421,6 @@ for CacheFiles to run in a context of a specific security label, or to create
 files and directories with another security label.
 
 
-Statistical Information
-=======================
-
-If FS-Cache is compiled with the following option enabled::
-
-	CONFIG_CACHEFILES_HISTOGRAM=y
-
-then it will gather certain statistics and display them through a proc file.
-
- /proc/fs/cachefiles/histogram
-
-     ::
-
-	cat /proc/fs/cachefiles/histogram
-	JIFS  SECS  LOOKUPS   MKDIRS    CREATES
-	===== ===== ========= ========= =========
-
-     This shows the breakdown of the number of times each amount of time
-     between 0 jiffies and HZ-1 jiffies a variety of tasks took to run.  The
-     columns are as follows:
-
-	=======		=======================================================
-	COLUMN		TIME MEASUREMENT
-	=======		=======================================================
-	LOOKUPS		Length of time to perform a lookup on the backing fs
-	MKDIRS		Length of time to perform a mkdir on the backing fs
-	CREATES		Length of time to perform a create on the backing fs
-	=======		=======================================================
-
-     Each row shows the number of events that took a particular range of times.
-     Each step is 1 jiffy in size.  The JIFS column indicates the particular
-     jiffy range covered, and the SECS field the equivalent number of seconds.
-
-
 Debugging
 =========
 
-- 
2.43.0

