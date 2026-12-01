Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104763;
	b=ZlKU9CZ3ZVT6VbwFNtvwrXZk2jK1PU7+cvxCKi3H+veNak49pFF/5RFKoOuzo0LP3Vyy
	 dhA4QuI47XfyyaT8YbEAa8k/mO+Au9taeoDtUTYKadQ2kl1cHPV3SUk+SbUcHDVtLhO4P
	 boWEQGRAKYrd8R7AlHp3KvKiVl7MblOfnCFvN6jQciBF/3+HGPHgNI4MlX9oB6COkarnD
	 H/KfMW5XFLwsLd/1Gs/uLmbmYXKh3W9J3ez2iB8xpTkjUuLJQLJjCLaAegVjud10VquGp
	 nqhvqoxop2LZe72c4ad3j3lApWCTeimLdia5aAxWHp7/FqHiyqWZHGQAoJFilYDIicw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=yEEYdBkYboL8VuKw7cUH0t3imRtUf770LELhG//uWec=;
	b=1X2OAYuw96+lmb9SLYe/6laPDh6rM6MUQA7fQkJniM4DJX3wJ/4AsiirW1uHcrqymLxE
	 ljYxXeBf9WWZ2Qc8SCUEOFxsCGmQ1ew7oSVsbi1wzIPryBf/PD7uB4unVcp1/GX8p/H9z
	 X9S04RT9SUjHKNm2RhbjbGy5jlzsqDc3gTOyH2hSCy6tWk1lJ6djePwUlSl62vrRU+5NL
	 zdMDMnkuSJSdcPVf1+M03g92h8afuZ1wLykf+ux7/sfVSSRSaWbDjTCWYArLqpqWpVeu2
	 yz7rMbSljk2lUjNaSH1hMF77ktSQYb+8GikzzD3wef336tBqETDDpMbcqvvJK9Xfjjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjlg8Pgi;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9034606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9034606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjlg8Pgi
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so21399453eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796104762; x=1796709562; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yEEYdBkYboL8VuKw7cUH0t3imRtUf770LELhG//uWec=;
        b=zjlg8PgiHsKDDUbWGxbDs/yMwkhnHcqgcWLhG9pqAKXv0SCz2sXV5VOrDTa2jfkjzw
         sZRWUmZLapChcddQaoSFLvoPSSNVSDVbmlbPCVYlNAWYhRt9h/idURmJtQLYNyMNNiVv
         dcCFlZtCh9mHEnXZL5ddHq7WMd5cGxQWVEbmRfmS4lyjGhnvJ9lJYl1h/Nxf7bSygOhJ
         24Hw7hBd5uFXMDJm7Np0KCt0bCmtcb6U91jQaT21sxC97cnhGXn8Ha+xyM0pUk+B5szG
         NBHsY6PZihZOhDQqAIGQqdPSHr7e/D1c0vaL76w6XBK/AL/ZZuc9ZXgPxn2cujmB0sdP
         DaYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104762; x=1796709562;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yEEYdBkYboL8VuKw7cUH0t3imRtUf770LELhG//uWec=;
        b=pSX5lL+SEtu6qTm6rcRvGoqICLwY1+EVZJ4pt0Ox1/gP+IMkIPCux+cVSkyqWdyf7m
         OhXk87cvwSyISiyMYkQY7mp1yPbCLmyBzHiQF2xHOTc9P+C9r9VcL6HY1tNNtfaaxqcc
         TjOehZQ1ePqUqzOYhdcBPRH34Wum0zNH7DyQzEPRgiygkAQDUcPYvR8eGqMRH0AE4hiy
         CEymAlL7eWXXl9nYlUzJdxUrUMcGSFN/FO5LfH0gClhncYYCZCMljn8nUXCPb45UCLFd
         MCLST+yJoNcetd9hZupfI5ENjj3dLEkOqhlBwE4DyPYeL4CPTOZaE7xwaTmXZgcrBWhu
         EtPA==
X-Forwarded-Encrypted: i=1; AL+hErF3wzDgAFUg2LFbwWhUSwDlQgvgNFSjglMh/s+44BU7129/xEPb6Ppnz5CIWKQpifBF/JU7cKefmeqKTTM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+l8MdjHXBHROoKDIcApbsCfokvO8LxuW2vg5Bfkhz43asDDqYO
	mOodPpHgywBLyXVaYIIhhTdd+K1xIm3Dsq+oR8mNyculL/7f5cIapGMQ
X-Gm-Gg: AZFdTZecFP2j4YrxD2owxJTINI5RNeoT1x3bldyVXMgz78tPHQSRYbRlwvH1/4epsKL
	/AIX3S2OciLxQj7b2AXdMQj4eC7/Rm157WFtAY1BfMKdr1m1WD/ec1LPVzBhU1L1/cmTDi8NtdL
	LN3QjXw9fdCKzzDjbzQDK67yzHTFxmHtWvhzANxOCwKztIzpkiOza/OwGqH9/H0uzVKy1ddXhb/
	OsN5aY+2ro6jgm1jS+OoKcXJqiZMMtaTtxcGfy34w8WjHzxbiwe/Y326kUpyHoqhGz1VcOJJuuN
	wdpmK6fTPm38MnGY8PyOVSsQnPGMBudKyAB7HDGbUreoUHckgDpAG+awgFuYuQX9CKB+gG/xO9g
	+o4438MEjOmnY0Yue1ra4ZnV/ekxHVAVO02iPAMSlcXy16I2tdUyz8hy+OtUWtM+D7W07m+rZTp
	OIEkBZhCxvQ7se2ShxWbQ1pfaj+yF/RRbqjBhF4EeOQUTk+mtza19PB9Y5ifhn9p+2W+XMV7RRP
	yy7pdYhB7rpyF5b3Vaj8Nyaif1KiMfZS4PY/Dbuj0fmzwQVw3vRoczEHMk0f0Ggot+EZ4GMhYQ0
	4jCf+tBiOwyQc1RPMiOvbG5SN5CyO8d6lQTn8eD99qHC73SBmouq1nKsFdgSNdUV0bXHnxWqC28
	EQQlDwwPAAbJ7qMZe0Vqgp6rv9VZ8BrXhuCKKNQ==
X-Received: by 2002:a05:693c:60d4:b0:37e:fac6:7ef1 with SMTP id 5a478bee46e88-38571120627mr36207598eec.39.1796104761677;
        Mon, 30 Nov 2026 21:59:21 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm68633957eec.0.2026.11.30.21.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:59:21 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 0/5] regulator: arizona: clean up Device Tree and platform
 data handling
Date: Mon, 30 Nov 2026 21:58:34 -0800
Message-Id: <20261130-arizona-regulator-v1-0-727bc83b897c@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAtiDmsC/yXMQQqDMBBA0avIrA1kIhbSqxQX0zjaKSWRiZFS8
 e5N7fIt/t8hswpnuDY7KG+SJcUKbBsID4ozGxmrwVl3QeysIZVPimSU5/KiNakJHu3oHXW9R6j
 dojzJ+3zehr9zuT85rL8RHMcXP6KEw3UAAAA=
X-Change-ID: 20261130-arizona-regulator-c910d92a3591
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

This series fixes a Device Tree node reference leak, cleans up Device
Tree parsing and external DCVDD detection, and removes internal platform
data usage from the Arizona LDO1 and MICVDD regulator drivers.

An earlier change left the child ldo1 Device Tree node reference leaked
when acquiring the enable GPIO failed in arizona-ldo1. Fix that error
path, then allow Device Tree parsing to run regardless of parent
platform data while short-circuiting early when no Device Tree node is
present. Next, assign default init_data directly in regulator_config
instead of staging it through platform data and drop the unreachable
empty consumer supply check in arizona-ldo1. Finally, consolidate
external DCVDD detection and flatten Device Tree property parsing in
both drivers, and tidy up minor coding style issues in arizona-ldo1.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
Dmitry Torokhov (5):
      regulator: arizona-ldo1: fix OF node leak on enable GPIO error
      regulator: arizona: always parse device tree properties
      regulator: arizona: stop using platform data for init_data
      regulator: arizona: simplify Device Tree property parsing
      regulator: arizona-ldo1: clean up coding style

 drivers/regulator/arizona-ldo1.c    | 91 ++++++++++++-------------------------
 drivers/regulator/arizona-micsupp.c | 60 ++++++++----------------
 2 files changed, 47 insertions(+), 104 deletions(-)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261130-arizona-regulator-c910d92a3591

Thanks.

-- 
Dmitry

