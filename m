Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919964;
	b=Yr3lRzKicOEDdb4Su8IPCrJOPsSNYX/hcwc+aUYj2/NJwwzoW1TbryrczCcLiDm+cZeh
	 6P68XE4LWDNdDA4zOwfZiYiDvokpp6qlDaQHepoorgW6fwcx/bmGMreVISEOa/SHHsPl1
	 YF1otMOCe6iEMjmJjeiJ2sIS/KB1SU5SjmATq9AL1A5SzTIh+TFztBId+uH0eQm4i1rfF
	 jMtYG49Ls47USsgwfDzPIIC3AQjDCyxku1LGwdjosG07jXmoBrn710wFbJef8e6tOg4r8
	 2J10BkbTUgA7XUQAU94BtXyZn9mYLZQ2W+sknlQZW5UFr54QSqxOCUhXZmcAQOhJH3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=C6QwT2YMWEj/+FPOZ3iHSM4LhBWzaDMTU9J7FGp1hoo=;
	b=Ku2AJK3pmLz8vpnQut/K9tladQs0bCl5+VKmD3XXc7d36MiiuxYDiPFz+K/WNAHckAiU
	 oGG94e6fB3MMxPuzfXfiCmORTRCtdIGEFyZH75VP+uWuZKXH9tf6vOs9Uuli4mNmuUKKD
	 2StnsJum++BkmdSeS3cOI0h253hS4SbXF8J/woBn3dn9aXtx/JRy/YfMLGSnSUHFwQb2Z
	 D99NIbqijStqdGdQYYI3e/bKMQvDZk7X44JoXRsfcKn+Mk3ZoKXJs9bC2c0GBtuK2ZkMS
	 h2/ZHh7jgZJKSq0R5AfmbWfmoe0vEY1LOIuIsVvzei2+v9gx+07dXt55pOz4CroTGmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O8f5Bgo7;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE38606A6B4
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE38606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O8f5Bgo7
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so16365425e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919962; x=1797524762; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C6QwT2YMWEj/+FPOZ3iHSM4LhBWzaDMTU9J7FGp1hoo=;
        b=O8f5Bgo71aX/vAfSKXpdQD1BVHjFE8xHZFS+FFwnOYdm7giuI+VFcsgNl7Sp8ZNS53
         +RET7BMIx1+5fvQdCUcUnWm+kWclJjA7PGFlUcApvFBv3+rvF9sGS5uPi2/oOB0NHoV0
         LWocIXviIzaOeg2JyTqXoxtePE/TFtqOh0HGNfOCVVoiwm4ObT0+Ae2PnuNjM0o9XQ0o
         Onr6HwFnKWVfyFM9o+ucfHOUWN/IEF/uK/V0+VB7Nm7ES7KHZ5TNISvMtBQ6RIs1bbUY
         uKgMp/uZtAjo9T9INz1AW4jjbz+MjnGEYEeeWi+mWyYiuiD2b8AjIhPcPikr8hKiKCBw
         yasQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919962; x=1797524762;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C6QwT2YMWEj/+FPOZ3iHSM4LhBWzaDMTU9J7FGp1hoo=;
        b=2mWWz+Ihh1ovwOd3AeoIST3T2BghLEHgrb7FNkPRih6IGYHFY9Ww7mN6/0v4H09XP7
         wyJPyIF/YPZPkjnOm/LIkaUXZedYsm/Ar0/+PIMcEH/tbu3E+lATqpAt/nOpnGtKzg2Q
         +4ztuzVUp8ynJFnFrNOO5R+ryY4DJX1Y1ahW6eO5+hAn/CZylGk8kR7ElRs6OiSn36eN
         +oeoGNJ5UBYNzDmcLUFK2GSwYxHm3F6YJCetB67d+Y2ZWqqCHkJ6U1hi19B11B+2Hh04
         3Ubm8uvVXxazt5TM8zPZ/DNn8+yOCdlvpLvbfHQuaBOoeR4RNmmBagZUISanLJAokjmJ
         5FFw==
X-Forwarded-Encrypted: i=1; AL+hErFMDQwsBPqJye4YVUEXEfDw08yFjBnMowSshxf+8VKHwBE4dHTQ36PCByuWfBydud8SbBzC9yO9jWLfZGg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bGceuw10AhYMh5/9xIuaQWlYxQRQBppSvlTURQOUJY1X7yO+9
	SYbjSxXMEg5mSdrPJnI1sTIFze/r7bHAJumxKkMc0abZszODisR6F7ZqKNjv1OIVDrE=
X-Gm-Gg: AZFdTZdR8DPKo4OFZV+Lf5kStu2y0bU364xzutf94meOD1oT6U1hi031NfBmHa7kxES
	31XbWy8GkK/hEQKdOp/ISl2nfioU9ID17h2YVb0fDbbPqWM/c7/1pBlwqf0001xOlQgZX6KA+wy
	tgofv7v7u+PrctEuzczIpNWZjpTtlWg5V8+nOwoFvqn0ZQX5wl0muyYG0zyPS9pys3AKlHcRMVA
	9dtSvOLDPA0YdyBppXOPdfwwFB5n0kl3Q+/bDvmuCBOohYrnL3wIBQmEtck6B6oiDrk141ZMX29
	yEMcEZbfPgEUjjRzL1vfRhqsDYwSEqiYV1H+G/wxS9zpHNgnU4pmIIHCjgBA12vQu1nILH53WQw
	RJs/y7wS5CNzlQ7gduvxcLG14l6hMRYTuv3R/DIblc87ifmMg6KSMu04R37jd1VlCc5RDOdcbAJ
	lRRJPHVVpJ8LEq4J/M8YRdiXfo9KeJgLllY3uZVAbd28K2xWxTnIz2sWgv/Ug1H/r/CQKj1w+4X
	YIj+DkkBqgzFNOjfQmQ7PuSwM54xMiEDoRBBOwl5zZCq0r+5kN39dNOwpy3P/Ru2N1SEpbV5ia2
	IBPBF/iF7yQptEuhbupQvN/d/kAHpTnjMM6BXMsGWH6lwLdoCIfTAA==
X-Received: by 2002:a05:600c:354c:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bc0ed1dec9mr135864505e9.12.1796919962004;
        Thu, 10 Dec 2026 08:26:02 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:01 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:26 +0000
Subject: [PATCH v2 06/35] perf cs-etm: Don't read past the end of the map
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
Message-Id: <20261210-james-coresight-jit-v2-6-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

OpenCSD caches instruction memory one page size at a time. Perf reads
this requested size from the file on disk without limiting it to the end
of the map, so the page can contain ELF metadata from the file that
wasn't mapped. If a subsequent read for a different .so file falls into
this range, then it won't be decoded properly.

Fix it by clamping the read size to the end of the map. Now when OpenCSD
requests an address outside of that range, Perf will load the next .so
file rather than OpenCSD using the mis-cached data.

Fixes: c9a01a11dfe6 ("perf tools: Add support for decoding CoreSight trace data")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 0bc54c281ad4..0cc525e88b06 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1215,6 +1215,12 @@ static u32 __cs_etm__mem_access(struct cs_etm_queue *etmq,
 
 	map__load(al.map);
 
+	/*
+	 * Clamp to the map size to avoid putting unmapped ELF file data from
+	 * the .so into OpenCSD's cache as map data.
+	 */
+	size = min_t(u64, size, map__end(al.map) - address);
+
 	len = dso__data_read_offset(dso, maps__machine(thread__maps(thread)),
 				    offset, buffer, size);
 

-- 
2.43.0

